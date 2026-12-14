Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270426;
	b=hKL4JfYx70LK+ydzwHoTFQf508IiT4TpN7pH385awONbzrVUQ02uUR8+gmuJAvrRGC4A
	 DiC6W7W5/X8wnt4u/VxbvRI2JYX39HduvtxyKkiQo3SziVhKOn+IWo28iiMiuZ+IyIapB
	 bWjZbtH9bZ8jqSQd3iauZ4R4Gabr2tlyUwn8OxZ+enA1bu5Tm3IlaIRvDihBdxJ/oIEXQ
	 jhZQFtiCB/P7/OThAOP0TRSx4RuRNWms0psUbaXJrBqNEFwhCyekM2IrWkMWCnEsaABE4
	 tBGUkngHImNvuDYVcMHxDKe4uG6RyBUuIDAgUvTKhB44yrsLhbKhOxlKst/fCODNdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270426;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IvzxfGQks+CPnbOKLVUUzcnyo2G4XPPbyGxz09vz8qE=;
	b=0YwlbXn826O6ThNCIhFS/+/Rtr2qXrH4rlyyr89MDuoj8lvAD7vfOEuEST/Y3pZL0M7l
	 5s4ldu778BljY+nIgzjPUjYUVzZe1h/o/C1ynMEHc4Sv+WEODhzlxI0a/rpEFkkVxYKCx
	 8hk5Dp8cQPUhtXloX2AKt7cvXy3Mog1djehxxKrDoeDf0c7/z9NRO6dRkgBz7lr4pRlWE
	 jKcD08Sd1Jq4sV0WnTmLCcHLCN8CxSPh0knBWrQG2zi3R6NW8RS8b60ZdiV4VcmooYpaN
	 IKQCBfebKiwkM82Oc/nv7KWBkiX9Piq4ss4CPri9hHPFp7Om7wTKY5iLVS2EROTNIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFEE606A321
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 5B4836028B; Mon, 14 Dec 2026 18:47:04 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 15/15] payload: fix underflow in payload_expr_trim_force
Date: Mon, 14 Dec 2026 18:45:53 +0100
Message-ID: <20261214174553.4796-16-fw@strlen.de>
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
 off = round_up(mask->len, 8) - mask_len` wraps when the mask's actual bit-span
 exceeds its declared byte-aligned width, producing a near-UINT_MAX offset that
 then passes the > 255 guard (due to a second wrap in `round_up`) and corrupts
 expr->payload.offset to 0xFFFFFFFF.

This cannot happen with nft-generated rules, but it could occur with
direct netlink api users.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/payload.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/src/payload.c b/src/payload.c
index 4f1834a02f56..1f81c4656f03 100644
--- a/src/payload.c
+++ b/src/payload.c
@@ -1154,6 +1154,9 @@ bool payload_expr_trim_force(struct expr *expr, struct expr *mask, unsigned int
 	if (payload_is_known(expr) || expr->len <= mask_len)
 		return false;
 
+	if (mask_len > mask->len)
+		return false;
+
 	/* This provides the payload offset to use.
 	 * mask->len is the total length of the mask, e.g. 16.
 	 * mask_len holds the last bit number that will be zeroed,
-- 
2.56.1

