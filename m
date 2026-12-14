Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270409;
	b=r26JOLTA1/slu5eh6N2wr9GKPlgGeL0yn9+oPR4SBa5C1goEUweH+hUMKUqkOC3iZhfV
	 EPgJ6zz0uxAbCCH5z+s9nX1IEahIW0cUNn2ZAAy/Gbh83+XjjBPAyyxOBw/vBNfrXpWsE
	 LaG9MTxrmVl6DrFxasVVpsVFQOp2eTmm0SjtsC1lCiAFhku+2ZLf+sK+jvaziTeSs6PMQ
	 VvVk9agZvKBVZtRgAP+BBTOB3AhOpxf3lUywqM8ihGR0GGruYxSxPttb69iJvB08pMgwf
	 temW5zud95XuK9RRZi+QdeemKf8d+sE40bMZmxTFKLr64pkhxLQZdou1I87JgTBlQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270409;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gnJjzNBhcQ1EDoc1GGUDAis01EY/32+lpqU3wUFeUhs=;
	b=PoLW517kyOqUu3HCeUfHFD+7DNFwR5pJIKHPHYRQy57Al05e04Bf5oTskgdaz2cZcTs5
	 fnuqV/vF95JJ3Ir4XHFuP7KD3CLf1BGGFq6coaRgX9ySbCeTPy2YuJkB7/qn+TyHq4Qs6
	 I25UOO0aDk1VDcsTztXOIOGJm6wXmuR0SOcXWhsjllEFtvyzsDkJCWs37iOyFkI5UwSqe
	 dfdNyxSr1wJdez1HUN4rEAYcDqVyH9UgSG28EL6qKKTRua7h/GvOO5B+1t9K3Sxn/LR25
	 4tVN6k3YkQ1GXug8RjsMPanJZzLIBHIi3HRBYpLiqXpb3WuIQAVxMB9/t7QCK1Trbyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8078606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8078606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 2DBD56028B; Mon, 14 Dec 2026 18:46:47 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 11/15] datatype: assertion should consider rounded value
Date: Mon, 14 Dec 2026 18:45:49 +0100
Message-ID: <20261214174553.4796-12-fw@strlen.de>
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
 For `expr->len = 65`: guard says 8 <= 8 (pass), write is 9 bytes into 8 bytes.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/datatype.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/datatype.c b/src/datatype.c
index b772870f40d3..269b4ed97e04 100644
--- a/src/datatype.c
+++ b/src/datatype.c
@@ -250,7 +250,7 @@ void symbolic_constant_print(const struct symbol_table *tbl,
 	uint64_t val = 0;
 
 	/* Export the data in the correct byteorder for comparison */
-	assert(expr->len / BITS_PER_BYTE <= sizeof(val));
+	assert(len <= sizeof(val));
 	mpz_export_data(constant_data_ptr(val, expr->len), expr->value,
 			expr->byteorder, len);
 
-- 
2.56.1

