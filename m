Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421751;
	b=rvKTqhvYPoAdFHxyr9E5gqs314xo3BIIpqmnr9GT768At++RQMeSriqgS29Pf0MuTO/B
	 nKrZDT4S8ugAQt17hPND6cR3IKo8kekP5uinFeVM6B6WnEIPD8cdK3SemkejmsdTwPLhD
	 SfN8QXCOliOyy2PRrLfKIaffRX9pbRfw4JyafuLljXZYhmjXNllyePDD1YSLtL9zWbSRl
	 NW41CIteKG6vbMLXK3YlXN5rsAnoCv4vHCSFbFpIKZOzQoys3E6WN7NCBhkAzgff1gKXS
	 vx7hHpJ0VEFl/ugodNFgKADrDIgH1w0nN9CXV7C4ML9XrKUifKKZWQ2rekwrZZvh5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421751;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=U3GH+HCR68PfomAPupJaTO4pGteRIbwSGMwqzmkIC/M=;
	b=QAy1n9uLuMCVaaUoWw1AHpj54ke2Hc2X7NzoDUdKfSj2UBcVAecGLDsyb/pYTx/nqueD
	 50GFM/vifW2UPx/DzeSeuWs8AOZmUhAf+sBKS+tOIEfW1kNCa4PslC8TIryJJN+f6MXGQ
	 C1+IgaMEup4mxwOQWcEdIZWZAkD+2WE6g8J+F6rxtmh3PJfCAV8LobKfQEM6pEcwxs7eO
	 RRXyzLNDauNgysAuj5OSmPDUQzNhFrKNCHy4G5uumCT8WxMlH5wlEDrBZNThPJwsltUS9
	 mJnsxg+tVNVSeIAaX5MGz2tvXu8ZUutKUyWlBwlAKHIlxko5lUcriKU0ZAgbn/e7lNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=manycgN0;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4404606A322
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 22:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4404606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=manycgN0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796421748;
	bh=U3GH+HCR68PfomAPupJaTO4pGteRIbwSGMwqzmkIC/M=;
	h=From:To:Subject:Date:From;
	b=manycgN0++euKe4y2MSUeb+TU7LVNjGhwQGT/c4fgjMwBMgb7IMLa+6ClI+zanODQ
	 5AQka5lD1cwTIdbQevr40tS0wkzPV52Pmc41/FW07MgcmdsZibgS2SnOqsFSQqpwXA
	 WknMHg7BnEb7X8fRiapXISi17oC25YYCGmBXK/lFUZeAoRIcKQ2fxu+COi5dKfMXkC
	 b+htY5IMnzdIy6zi944vm/TxQwk/bWXmGa+kcPesB491TVptqyJQzrPnG9yb0M6Fj/
	 u+/efyszezARMwlBeZQ120Eos5832crys6pZJugcUESyYDrb2XtOk1aTe04K5ifRYz
	 l391spxl5zRGA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 42E4960085
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 23:02:28 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_tables: linearize IP header for bridge and netdev family
Date: Fri,  4 Dec 2026 23:02:25 +0100
Message-ID: <20261204220225.1768516-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

ipv6_find_hdr() assumes header is linear, linearize the network header
when initializing the pktinfo context structure, so redundant validation
in every expression is not required.

Update nft_exthdr to use pkt->ethertype, because it is possible to
observe a skb->protocol set to ETH_P_IP or ETH_P_IPV6 while payload
contains a truncated IP header. Skip in case nhoff is set, meaning this
skb comes with layer 2 encapsulation, nft_exthdr does not support
parsing these skbuffs yet.

Fixes: ddc8b6027ad0 ("netfilter: introduce nft_set_pktinfo_{ipv4, ipv6}_validate()")
Reported-by: Xiang Mei <xmei5@asu.edu>
Link: https://patch.msgid.link/20261126001151.13793-1-xmei5@asu.edu/
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 include/net/netfilter/nf_tables_ipv4.h | 7 +++----
 include/net/netfilter/nf_tables_ipv6.h | 7 +++----
 net/netfilter/nft_exthdr.c             | 4 ++--
 3 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/include/net/netfilter/nf_tables_ipv4.h b/include/net/netfilter/nf_tables_ipv4.h
index e715405a73cb..5df31948c42d 100644
--- a/include/net/netfilter/nf_tables_ipv4.h
+++ b/include/net/netfilter/nf_tables_ipv4.h
@@ -21,14 +21,13 @@ static inline void nft_set_pktinfo_ipv4(struct nft_pktinfo *pkt)
 static inline int __nft_set_pktinfo_ipv4_validate(struct nft_pktinfo *pkt,
 						  int nhoff)
 {
-	struct iphdr *iph, _iph;
 	u32 len, thoff, skb_len;
+	struct iphdr *iph;
 
-	iph = skb_header_pointer(pkt->skb, skb_network_offset(pkt->skb) + nhoff,
-				 sizeof(*iph), &_iph);
-	if (!iph)
+	if (!pskb_may_pull(pkt->skb, sizeof(*iph)))
 		return -1;
 
+	iph = ip_hdr(pkt->skb);
 	if (iph->ihl < 5 || iph->version != 4)
 		return -1;
 
diff --git a/include/net/netfilter/nf_tables_ipv6.h b/include/net/netfilter/nf_tables_ipv6.h
index d7b8c559b795..06c0a57d54f0 100644
--- a/include/net/netfilter/nf_tables_ipv6.h
+++ b/include/net/netfilter/nf_tables_ipv6.h
@@ -30,17 +30,16 @@ static inline int __nft_set_pktinfo_ipv6_validate(struct nft_pktinfo *pkt, int n
 {
 #if IS_ENABLED(CONFIG_IPV6)
 	unsigned int flags = IP6_FH_F_AUTH;
-	struct ipv6hdr *ip6h, _ip6h;
 	unsigned int thoff = nhoff;
 	unsigned short frag_off;
+	struct ipv6hdr *ip6h;
 	u32 pkt_len, skb_len;
 	int protohdr;
 
-	ip6h = skb_header_pointer(pkt->skb, skb_network_offset(pkt->skb) + nhoff,
-				  sizeof(*ip6h), &_ip6h);
-	if (!ip6h)
+	if (!pskb_may_pull(pkt->skb, sizeof(*ip6h)))
 		return -1;
 
+	ip6h = ipv6_hdr(pkt->skb);
 	if (ip6h->version != 6)
 		return -1;
 
diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
index 861bab93f435..0ac7afcdb3ce 100644
--- a/net/netfilter/nft_exthdr.c
+++ b/net/netfilter/nft_exthdr.c
@@ -52,7 +52,7 @@ static void nft_exthdr_ipv6_eval(const struct nft_expr *expr,
 	unsigned int offset = 0;
 	int err;
 
-	if (pkt->skb->protocol != htons(ETH_P_IPV6))
+	if (pkt->ethertype != htons(ETH_P_IPV6) || pkt->nhoff)
 		goto err;
 
 	err = ipv6_find_hdr(pkt->skb, &offset, priv->type, NULL, NULL);
@@ -146,7 +146,7 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
 	unsigned int offset;
 	int err;
 
-	if (skb->protocol != htons(ETH_P_IP))
+	if (pkt->ethertype != htons(ETH_P_IP) || pkt->nhoff)
 		goto err;
 
 	err = ipv4_find_option(nft_net(pkt), skb, &offset, priv->type);
-- 
2.47.3

