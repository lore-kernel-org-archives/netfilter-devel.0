Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687599;
	b=J8DKotp5530LQ8lq7J8siIAoxGhu2uYr0LXv5EI+iBUU/mjNvhdnPBD4JKH8ZSiYH7sG
	 AQaw59AOxnZb8maqEc4sZGJLWsX8AmACsokR/bPctr0FWjtxgy4L6JITfjNSLA4Jw7iRX
	 sflhe2c21pynw4WoXyl++Dp8fjdS8sqWy0HU+h1Y6O7pHlEhWiarcthJTcF0soU4JJjrq
	 Ye+kD8qsDp5x+AFj5cU6xVhcsZvyCY1u6cFy2d9WQRZ5umRfUB4dBu1KEZ/GmOQ1WQ3xT
	 6r+Np4ksC2E6RgEoWmTDgSgUn3oZHqEHq5fmiOqGQwaq44nEix9BBFYSXFkMGol1VyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687599;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=LC0tPmljgAgPS0zpC8JwOhkOHi4cfayTtii5j1vceNg=;
	b=QvFBTvUmS3v9boO622HgmZH7A5/d3wxRPJUbfD1tAYEVtgMCxus6z3nqPDfkGf8IVdjg
	 UdYYjM0o7/F9JuVWfniP48UcnYTOLr+3gCwKhrKNaBZZXT8IEb7sltxFHB6otBtxL8E5R
	 aUd3UJUbxbuMxVJ6GosOmJjrPWZopmvOeNQQNUGsqF7FCgAXO1Hk8pOZi2UqmjtP1az7e
	 SfL/IUeH4vSlWoOkiNdojHWaYuTVcKGZo3v/WRGbHqNDsijLuUicjbbrW/QQQvF2SLYat
	 wanmK+FE9Zcwt2RIu9qbMe5i/3sPeNmzUS/GAYRgBz7EFTJIbGXhb/jfVJWF1y6tGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dhxaMUCf;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CD9606A684
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 23:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CD9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dhxaMUCf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796687597;
	bh=LC0tPmljgAgPS0zpC8JwOhkOHi4cfayTtii5j1vceNg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=dhxaMUCfxjHJ5Y4sr+/efQXeNJABLoWgZvz7+k08usCGXveIein+Xy6/GPqniGYNl
	 p+oZCIm63w/DFl+a98vfycx+LAwH0jvRUOL6QS93Po96mq5Fht4wCmBFTqaTJjdUt1
	 T0I3ml9rSbxSEiyOw5cpMI8hYssh7dlbErW8b7RTnLczWpUfrCRUgGgNnH1eRFXpfx
	 BSBxHZwc2RDvdSTsOnhtEI0joOCvfDMbLhx059FSG32RSQgNjtXYO5okDITllBW0RF
	 SEB4/3kWeNs9ZKexD8NV3shXC4YhjOu8itCN3gK0ODo4IKF+wcnVcOzUxfqGAzHiKZ
	 H6foEq7qt3+9A==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 688CE6007D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 00:53:17 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf 2/2] netfilter: nft_exthdr: skip truncated IP headers
Date: Tue,  8 Dec 2026 00:53:12 +0100
Message-ID: <20261207235312.2135875-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207235312.2135875-1-pablo@netfilter.org>
References: <20261207235312.2135875-1-pablo@netfilter.org>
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
 net/netfilter/nft_exthdr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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

