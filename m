Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636998;
	b=Ei8u9o50rz3kVZP6lvsewmcR8MKUT/YUNY8EtQXhgRa/dFRgobu50UiuuNsVMt/7sBx8
	 gA+ccQO/yD85NpGiWdpn+2iKhA33U8IQKiBOqkWAezJ8D766mJi+GaMVpvjBJhWhk/T/f
	 DI4Q6M5qPktEQswKHteqd5dy/H1gKf4rbXO0Aw1NKmveVxOfoVsJEkLvZIlMkTQ4A9hek
	 yuAc/H8NCIza23vZqYa4tH5HtLkSAnNIshu06MeJOVwUqrHbhDTBoRMevQKWIu/V4W5um
	 fpGCkr+MY7+FADORoW7+q9IBYLlDWRrtqJLqAvB/QqB8CUkKPL13lonFOILXiWpilpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636998;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zklh9/u+n4/g9zrgBpfTV+i76rf4sn5czINEutBWnnw=;
	b=ji2PRDFGTZWA6z2p8HwuFrHAdukCaZwMLKJxnp2N1EDt7ikqc8Vy4yb/yCP0mS+ymfMd
	 e2jhNpoTTLvuSGEux7Vx+wfr2DoKM7c2InPIWQrYajH0ak7nRZlZBCfEah6f75CY4G2vE
	 0XB4SrGmY5iYbDDYIA0+tq6vCOP85xpfATtFNN/K39m2dX2RJH19BpQ6BKJT8bmCA11Op
	 HIV+a8iihRiFfZccfH1tGCMPh1UF2dIuhK/lLS4OFCM1m3P7y9FXxQ3piHg/q2WuhybCa
	 VT7MYmYEfgk9/jIK3PwS+SH37mytShV7Ns1F0Ir8MJvugss69yWlVAC0lJO4sLXrEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855BD606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id E94CC603D9; Wed, 30 Dec 2026 14:23:15 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 02/10] src: batch: fix uint32_t overflow in page buffer allocation
Date: Wed, 30 Dec 2026 14:22:49 +0100
Message-ID: <20261230132257.26319-3-fw@strlen.de>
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

nftnl_batch_page_alloc() computes the page buffer size as
batch->page_size + batch->page_overrun_size in 32 bit unsigned
arithmetic and passes the wrapped result to malloc(), while
mnl_nlmsg_batch_start() stores the unwrapped page_size as the
limit that mnl_nlmsg_batch_next() enforces.

If the sum wraps, e.g. page_size 0xfffffff0 and an overrun size
of 0x20 makes malloc(16) succeed even though the limit is
0xfffffff0, the bounds check in mnl_nlmsg_batch_next() always
passes and the messages written via nftnl_batch_buffer() run past
the end of the heap allocation.

Compute the size in size_t, which removes the wrap on 64 bit
builds, and reject sizes that wrapped on 32 bit ones.

Found by an LLM based logic and integer-safety audit.  All known
users of the nftnl_batch_alloc() API (e.g. nft) pass fixed page
sizes that do not wrap, so no existing caller is known to be
affected.

Fixes: 1c9b43818b9c ("src: add batch abstraction")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/batch.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/src/batch.c b/src/batch.c
index 2fca5fc698d7..d84c228d4f81 100644
--- a/src/batch.c
+++ b/src/batch.c
@@ -24,13 +24,18 @@ struct nftnl_batch_page {
 static struct nftnl_batch_page *nftnl_batch_page_alloc(struct nftnl_batch *batch)
 {
 	struct nftnl_batch_page *page;
+	size_t bufsize;
 	char *buf;
 
 	page = malloc(sizeof(struct nftnl_batch_page));
 	if (page == NULL)
 		return NULL;
 
-	buf = malloc(batch->page_size + batch->page_overrun_size);
+	bufsize = (size_t)batch->page_size + batch->page_overrun_size;
+	if (bufsize < batch->page_size) /* uint32_t sum wrapped */
+		goto err1;
+
+	buf = malloc(bufsize);
 	if (buf == NULL)
 		goto err1;
 
-- 
2.56.1

