Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386048;
	b=JifqgMEdz43NOrnP7WIu/xsTQuh3xdqOJfCUjGPG/mG9jPtiCLjSfdztPrhroRM+RJ5r
	 84DblZq2dSe5TJX8uGn4ETh+PiJDpSVcn9L83TruMtkadfqJCOf4BsYU3GJuxLHhqggNG
	 In6n4UEPjIbkrBMwhDEHf2M0Ay4G6BMVNOGFyI1D6uot1Ygy+MvJgDWG2XTYMSHc4sBu6
	 S69tUxDQrY3m0EnOZAa4tOE/JFKrQF0WSXcokFwOV/1WcLvI6Vet5Eysu2BUem3T992Kg
	 5nngFLqu98f9w1dwaV5KIcQVzLLQBxKn1H9bHwlxFj9A1qBOi3Z6IBa4RPsgOmcFzfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=KacmAAGCqFZbBmX3uoEscHJPeG4X/EFIrZJxw4i1GVM=;
	b=N3k7FxmQ8htCZ+7w0cI4Cmf8rPJSz/BChZe8wO9qwlGN0WLESWq20l5Ztb2ost+ih3Lr
	 NNR4miZxCnxJDCUPcXKjldedhv6arzbMgDlqIDjTvCOARD1SCj7WEP1OnQbYd5gYCsyyb
	 XJVSCEyCq4oL62f/PSXkiOKQysrW8+AiOd4t4ZwM1mrXWE8DHf03wdiYxD1eyq39cQoUV
	 MNyhQ3QWGn+Xqq1fB2KCKtAUIrJO+GWDSUWQR2r6YYR4sWpQiSyl75RuVo7NS9OQQ0ICA
	 86fF/LYQ/llK7E45Vi2vAirsULrFCeOgbiZSdYPehTa8ujz9gTFB3k1oH/n8czmdGHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=fpNq1pY3;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1FF606A327;
	Wed, 16 Dec 2026 01:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=fpNq1pY3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797386044;
	bh=KacmAAGCqFZbBmX3uoEscHJPeG4X/EFIrZJxw4i1GVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fpNq1pY34L15C9OIbOBqBzyhwLTvm4jG9EvFDz09qN5rtrcS9Y0qYzrAMn/k872+R
	 IexaCi7UKyz7G1CzgrazSyqCnNR7JvdCAH+3bO4rTu57Xr+KjkkQrOGVqkz2uWb9yo
	 GnODRqJ/sXMefnP1gtVXGoApZE9MU/gbxTGGFOTzxTayOPj/TcI3pa95k0Cjc1DOLh
	 ifO3b7qbhyWa5qT0KuC6MR8aAUw68bdNAyvOEykQ4p6/hEWIC9kdxnsYSOjqPCvUpz
	 nKR9xanA9dOF30ayE3ohH4os+tsNbHO/nbHrE0gwyqColFooLzeLMEdlqYzYEQKy8n
	 2ir1c6j4vs6dQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id C0F796005E;
	Wed, 16 Dec 2026 02:54:03 +0100 (CET)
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
Subject: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment search at AH
Date: Wed, 16 Dec 2026 02:53:54 +0100
Message-ID: <20261216015355.3183366-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216015355.3183366-1-pablo@netfilter.org>
References: <20261216015355.3183366-1-pablo@netfilter.org>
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

[ Replace ipv6_ext_hdr() by explicit checks for HOP, ROUTING and DEST,
  and remove redundant existing checks. --pablo ]

Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index e8830a5d6bb8..5910596727d1 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -417,13 +417,11 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 		struct ipv6_opt_hdr hdr;
 		int hdrlen;
 
-		if (!ipv6_ext_hdr(nexthdr)) {
+		if (nexthdr != NEXTHDR_HOP &&
+		    nexthdr != NEXTHDR_ROUTING &&
+		    nexthdr != NEXTHDR_DEST)
 			return -1;
-		}
-		if (nexthdr == NEXTHDR_NONE) {
-			pr_debug("next header is none\n");
-			return -1;
-		}
+
 		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
 			return -1;
 
@@ -433,11 +431,8 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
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

