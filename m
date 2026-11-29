Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910872;
	b=ord7iqdXWg0PLms1FFsYVokklOqT7UUgm7ud1LBoRuCZcw54F5kL7+gP+8xS5phRv1q7
	 7wnhvJHFrZK4/tkmRTr1I3nmVo6NgtFwyoIAd1otdulTch3ZGFEJ1m+JxYKLVyc3dWWid
	 ywdeGK3RT6FaiYxYlgGWXnySXFTKsSfIDO4sG3GUdZL/2PrhncJYB9eIE8nGG+ZnCRAjK
	 OOAKgCVbUTe9dYWIgwT5cwXd/KrzxbrRjBGWzOdNgBDnVqt2YpkIc+m+WIVQkQPMazWvI
	 D0EjWYsSZLxfkc5DAuvTxUaaIalFh/Hh/v78wQcGuzhqWITDDotfyZ3RAkCyAn95NEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910872;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=ZwGh6dAo3y44a3GCHZLfDvUy7YxmL350LjJINS19gPI=;
	b=2onqCyorvpmwPXGzT6RNlQvLe+SDpkvKWycJWVDiLLnvUK9CI67UM9WaeVSG9nR4/CcA
	 /3jx8/RbYONreiQQ4IuNCEmiZdFQbemf7nKqoGu7gZjjRw24ZsY18iTZ03VYnJyI825xc
	 ifccz9HAu7+4p9RLF6dPVoF3eHer/AJ1txJwC8fiU+74JFPj4BIdLnLJaqKBa35263Anr
	 Uodt8MHCapWFtMg/C8RqsIrY8xZ23vwam0GWrUfw7wVMdLTrnSp8p/6JgrQ31m2ydNL+L
	 sGvk8x/8aVO89vIjQEXLQxkfGEsuWVhtlT4lCIuCndCAsB3s5xFDSj9E6wYKHAZD5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="qBs2hk/J";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AA3606A332;
	Sun, 29 Nov 2026 00:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AA3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=qBs2hk/J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795910870;
	bh=ZwGh6dAo3y44a3GCHZLfDvUy7YxmL350LjJINS19gPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qBs2hk/Jn6Jq1AN8bOUGXXqdO7MDP9wuiswbjx4xQt8SIeUvpofEU1nNExN7FVIAT
	 Y6eXPrXX/y6C8ipwFQt5hR1Y5l4WsXSEjT5HcQO58r6+ez0Ds98V0FQoUV+UTDs5Pr
	 6/GVQHiZhLkUpaEMC0BC7WTsmCN91HFFcU2MmpOdAS9OIuFXShvXjOqFGXpJ13Ca/Y
	 grFjFnScUG/dFmVUZ1Jz/B28ztNcCHuehhvgRecVEUL36XhKLcwvFNsF5/W4A2F45q
	 D92e8UFOSZ05XhPVDdzNcWPg/NwgzqTcYL5SqAqEkQGewXgGAgLCWDHCZw02htnCbZ
	 Lru5cO2O0/NvA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 6F267601C7;
	Sun, 29 Nov 2026 01:07:49 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net 14/14] netfilter: ipv6: stop the conntrack fragment search at AH
Date: Sun, 29 Nov 2026 01:07:24 +0100
Message-ID: <20261129000724.797425-15-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129000724.797425-1-pablo@netfilter.org>
References: <20261129000724.797425-1-pablo@netfilter.org>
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

From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>

find_prev_fhdr() looks beyond an IPv6 Authentication Header (AH) for a
Fragment header. Reassembly there can change data covered by AH before
IPv6 input processes AH.

Stop the search at AH. Conntrack still reassembles fragments when the
Fragment header precedes AH.

Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a12a82..893b250b99f9 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -410,9 +410,9 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 		struct ipv6_opt_hdr hdr;
 		int hdrlen;
 
-		if (!ipv6_ext_hdr(nexthdr)) {
+		/* Leave headers beyond AH for the authenticated input path. */
+		if (!ipv6_ext_hdr(nexthdr) || nexthdr == NEXTHDR_AUTH)
 			return -1;
-		}
 		if (nexthdr == NEXTHDR_NONE) {
 			pr_debug("next header is none\n");
 			return -1;
@@ -423,10 +423,7 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 		}
 		if (skb_copy_bits(skb, start, &hdr, sizeof(hdr)))
 			return -1;
-		if (nexthdr == NEXTHDR_AUTH)
-			hdrlen = ipv6_authlen(&hdr);
-		else
-			hdrlen = ipv6_optlen(&hdr);
+		hdrlen = ipv6_optlen(&hdr);
 
 		prevhdr = nexthdr;
 		prev_nhoff = start;
-- 
2.47.3

