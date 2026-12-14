Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270404;
	b=WXexICfts3SnNOLvF7M7cSBy9Wje2VcuLoR4/Lx2K0Nqdj+egTnAcmFoU07quJZQCocE
	 2nkNO/W/+4POjkOPuSdg1z8r7cEA0tGZTY0Sf47mz2uvGUlNZ6xlMKXneQLqzg2oc1JIW
	 PeQ+R5xZhTUIMyfZiZtqAkvmzH3ztN965lFGLPrEeTSq0q1MAx56+M439z+1W4uH/hWAN
	 m3zyARAd6orP9YZ1xjJEEj6DJkczO+3GbuzKvGU9zUpQNBTTsB/uCsGVGDfwTVbzIuf+V
	 21NUKx4za9rM7bQiVt/EC0Uo0FfgMjC3cnBAUrHJtE7qFd5o8MY8uvzs/Lna49/E0UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Sa8+7WxEy9YnIlax0S+yXfNvuG0dOtotIDzphOosabw=;
	b=NBncW89byyJbzDl4KFq8hWDUzVXwhm/8nIG7RK9De40MSOGc1bF74/3EcqlMqD7BsjGD
	 flMjYJeCLh/nSzGOlNRYCaKoz9i3J7n4P+4Xd7vygy3OCiBvLxMZLE8dJG4nuMwJRFUE/
	 iIC0/4BiO3kKAYcoLQxXbvx0meDPA8X1H9i0ZxrlyaAyqJCzUVWznxx9dNBViIGVl9fH2
	 Rarli+FcwDQen0dGAYIkHPdbo4rtu7up+wVrc8mGh6kjP9pXVy/a6ACy5b8LDO4mYZyvy
	 xfhIiHkXJqCx8g9D0avlRSuBgTDBqs0dBiOm1wa/eqVtW6nZy+ZtXEPppIZBiZ3ah0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73756606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73756606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DCE316028B; Mon, 14 Dec 2026 18:46:42 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 10/15] rule: release stray rg_cache element
Date: Mon, 14 Dec 2026 18:45:48 +0100
Message-ID: <20261214174553.4796-11-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214174553.4796-1-fw@strlen.de>
References: <20261214174553.4796-1-fw@strlen.de>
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

LLM finding:
 set_free()` never releases `set->rg_cache` (a heap-allocated `struct expr *`),
 causing a memory leak on every set that has a non-NULL range-cache expression.

Fixes: 504439a02da3 ("monitor: Fix printing of range elements in named sets")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/rule.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/rule.c b/src/rule.c
index d232582b6080..beed76f2f681 100644
--- a/src/rule.c
+++ b/src/rule.c
@@ -214,6 +214,7 @@ void set_free(struct set *set)
 		return;
 
 	expr_free(set->init);
+	expr_free(set->rg_cache);
 	if (set->comment)
 		free_const(set->comment);
 	handle_free(&set->handle);
-- 
2.56.1

