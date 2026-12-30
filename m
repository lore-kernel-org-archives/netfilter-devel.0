Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637019;
	b=Tw+iltMbE3JIbVlrbYOsRH4pkWiI6TIJ0VsLpZ3lnPZdnSAmNol/jyEtIgzxdkW96fOI
	 8JrgWLOmge4A400YCZ8UASEP0HSEMoihMmqMq9mGaYZ0CdrFnqUOpVCq5uZKhT0WspBGi
	 WplPEo4+84Hz1pBEjEo8esWHBgzLwF425nie0K9x6H6ZnUMi7uyavSpIOy/m8OmoWW6zy
	 t6HQ7w4fbS3Z0d7fEM0KNuMlKZ3hBMq8lBdOSXmZDyreFGpYfa5aEQrt5wiJ0DEU8fnIG
	 FcByrBf5Zo5e3YFf8s/C9rZmFTF16no1I3gpwFHL+dSQrW4t0de9J0wgsehXThbpFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637019;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=THO0FhKy0+N679WFkBYStW5YwjWpJ51Ud8zLre1WTTo=;
	b=kCb3JmQ/GwIXAPITjLsaFQ0y71VhJu53uUbtmYC5LkZHwjfNk9mlB2L+eHcGZu46C+rI
	 xZoGssNYVgm/an1+XCnn0jgZ7oT2cqFyhL8S2ZBZsFxJ9LpR4UQhkXwGpSmwgXaDTjbap
	 ZUWD4Gd/tNYxHCe1b7bEnjWZfVlEVtMHoNtffmbfSKoDCwfE8J3Hg2WncMEbiUWs/V/Ut
	 9O12pTkjTnjHZ5pL2gaR4y+vjnXCEbRNuQbnqUXw4HuSPHK3n8Wk44GAgYR2F5u8xAMem
	 wrgNrmFzAfMuAgdLJOfkKIEHxVPytxoMgt4HPZq9seg7WWlIIM8g+Q6H1tNe6NM0oQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE3606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 7CC59603D9; Wed, 30 Dec 2026 14:23:37 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 07/10] src: batch: fix silent drop of messages larger than page_size
Date: Wed, 30 Dec 2026 14:22:54 +0100
Message-ID: <20261230132257.26319-8-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230132257.26319-1-fw@strlen.de>
References: <20261230132257.26319-1-fw@strlen.de>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nftnl_batch_update() spilled a message that did not fit on the current
page by allocating a new page and copying it there, but ignored the
return value of the second mnl_nlmsg_batch_next() call. If the message
is larger than page_size, that call fails, the fresh page's buflen stays
0, and nftnl_batch_update() still returns 0 (success):

  - the message is never included in any iovec, so it is silently
    never transmitted (e.g. a rule missing from the batch), and
  - a new page is appended to the page list even though the message
    cannot be committed to it: the copy spilled to the start of the
    new page buffer is overwritten by the next message the consumer
    writes, so one page is wasted per oversized message.

Return -1 instead: a message longer than page_size can never be
committed to an empty page (buflen == 0, limit == page_size), so fail
before allocating a page.

The second mnl_nlmsg_batch_next() call, the one that commits the
spilled message on the new page, remains unchecked: it cannot fail,
the new page is empty (buflen 0) and its limit is page_size, and a
pending message larger than that was rejected above.

Fixes: 1c9b43818b9c ("src: add batch abstraction")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/batch.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/src/batch.c b/src/batch.c
index d84c228d4f81..8cc24d18f77e 100644
--- a/src/batch.c
+++ b/src/batch.c
@@ -109,6 +109,9 @@ int nftnl_batch_update(struct nftnl_batch *batch)
 
 	last_nlh = nftnl_batch_buffer(batch);
 
+	if (last_nlh->nlmsg_len > batch->page_size)
+		goto err1; /* message can never fit in an empty page */
+
 	page = nftnl_batch_page_alloc(batch);
 	if (page == NULL)
 		goto err1;
@@ -116,6 +119,9 @@ int nftnl_batch_update(struct nftnl_batch *batch)
 	nftnl_batch_add_page(page, batch);
 
 	memcpy(nftnl_batch_buffer(batch), last_nlh, last_nlh->nlmsg_len);
+	/* Cannot fail: the page is empty and the message was checked to
+	 * fit in an empty page above.
+	 */
 	mnl_nlmsg_batch_next(batch->current_page->batch);
 
 	return 0;
-- 
2.56.1

