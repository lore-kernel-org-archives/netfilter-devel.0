Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693498;
	b=NGsDvBlUCIMgmaJQEUOTn/6uLevmdjz9BQqokS1HA1fJDkDRU70hMQylqfcc7MZEMdNW
	 F0EQq7LNxrMWEwY5cJ0NmUufW/ctCk2yiyrfHte21cuRYgqU/nLxw+q6nidQ5jzCwP2X6
	 XOnKiS8CLVcYx439dHVhq5N6avSpsX+1FxauNS3w4ygvyiGwL2eNQ7dof++aRXRrX5ZiQ
	 LbCw0qGADCYy5PdvOnxfz4nqqxSCzhR8iMjHbdPYm7ZTsqKUYstc9alDh0nWsfv/A7v1i
	 9jNzXY6MbMyWlFkXLKrl2TX1wnGqSWKJSnOuSddjZMXGC6oESgdOYos8ymQLvN4nAIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693498;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=tYUrk7JmcDvxRbk/n4zRl7+CYl7e6tuTvM3LfZq2d6c=;
	b=ciDZ23tyy0Rn+qtMu36v/nl9vEwc9ljdDbr2tmcHQkRx7ko8eAmii2tluwp5xlnJ2wSw
	 1/38biWtRwioJ5uy/X0IxXGI0ArHN9KCnT8lHks4yzXQX07AMoFa2p4aQmYGXM8dBdYJI
	 gfGHvT4mhARQ+aNVt6RlWFxDmw8hxm/28F9Dnl9R3PGMUAd5WDDy48Lus7Ocom+rfKDRw
	 tDfudiyArQSvcxiHuCG/wEevjcmTo3753cgUAVT6zNlOT2rR2G5E9R0pOAqHugMJ2xEBm
	 V8DcSyVYVQRi5GYn8hiysijeYVSC6nzOwqbiHEnNBYcxxLJsNibfOVENOj91naRMsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=PN+WxWjs;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5706606A32D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 01:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5706606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=PN+WxWjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796693495;
	bh=tYUrk7JmcDvxRbk/n4zRl7+CYl7e6tuTvM3LfZq2d6c=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=PN+WxWjsO8jYUy5jDXh5aqVhC0h2MH2JpJA0iyMca/HosLdOumY1lKtAEC7HHv82n
	 UbnqzvBjLxBA0iVJxUre587dHG9PhPohJBXsfrZG2ORvoH99rWF1MEe0ZqWuW8Vx7L
	 uNjb/0XSRvbnMRa3Qx3e7OdAgEOvjam8wWG4eLMrMhGX6+Jm70rVpFoEAL3Qq/pnyK
	 JtfGh6rJsc0ksQfWyglfA32agw+I7Ba/X9VshCz/Fm+/vzMF3zEEIxTXtkql9HlOv9
	 Zr1M2lVo/Vb7EU2hO3b7J4LltVB222TAe1+rsDTRBdl6bfPtHVPjPho+ncc2CfTQJd
	 NHiVjcdFzElBg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id C0E8760088
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 02:31:35 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v2 2/2] netfilter: nft_exthdr: skip truncated IP headers
Date: Tue,  8 Dec 2026 02:31:30 +0100
Message-ID: <20261208013130.2183800-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208013130.2183800-1-pablo@netfilter.org>
References: <20261208013130.2183800-1-pablo@netfilter.org>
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

Update nft_exthdr to check if the packet has been fully validated.
Checking skb->protocol is not sufficient because the packet might
contain a truncated IP header.

Fixes: ddc8b6027ad0 ("netfilter: introduce nft_set_pktinfo_{ipv4, ipv6}_validate()")
Reported-by: Xiang Mei <xmei5@asu.edu>
Link: https://patch.msgid.link/20261126001151.13793-1-xmei5@asu.edu/
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v2: use NFT_PKTINFO_L4PROTO to check that IP packet is fully validated.

 net/netfilter/nft_exthdr.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
index 861bab93f435..7c7fba4365c3 100644
--- a/net/netfilter/nft_exthdr.c
+++ b/net/netfilter/nft_exthdr.c
@@ -52,7 +52,8 @@ static void nft_exthdr_ipv6_eval(const struct nft_expr *expr,
 	unsigned int offset = 0;
 	int err;
 
-	if (pkt->skb->protocol != htons(ETH_P_IPV6))
+	if (pkt->skb->protocol != htons(ETH_P_IPV6) ||
+	    !(pkt->flags & NFT_PKTINFO_L4PROTO))
 		goto err;
 
 	err = ipv6_find_hdr(pkt->skb, &offset, priv->type, NULL, NULL);
@@ -146,7 +147,8 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
 	unsigned int offset;
 	int err;
 
-	if (skb->protocol != htons(ETH_P_IP))
+	if (pkt->skb->protocol != htons(ETH_P_IP) ||
+	    !(pkt->flags & NFT_PKTINFO_L4PROTO))
 		goto err;
 
 	err = ipv4_find_option(nft_net(pkt), skb, &offset, priv->type);
-- 
2.47.3

