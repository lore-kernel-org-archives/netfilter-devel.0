Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073953;
	b=N04xVjAAPu3XGw2U/cspXZFS/oS22khfu8SSspl9rTYl1vYKQc/pu8JRyq/dvy83NSJO
	 uBxhz+hNPq1ZEg6pInval3MyVRNay34sHVy3pgmgFsX1CFy4ha307q2nK/4cWXSg4RsKz
	 nOENIjXpn9Xu0XKwqWeo4C1Krw/bpywPcykadKUCZjGXTs3URGt625VXC1nmPeu+e/zz4
	 406iRceX89oS6Qd84tVGdAd6Nd+UVjSjYbG9WUkC8nYKL9yGDOTqKl9/to5hxLtBoM2B8
	 OGNI61fjo8ZRdeaUTthiRDT1c8EAOILtoEgKvQGKdPiqBAtXbEC90fsLMTyI2AZlIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073953;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=S5pjpKisdcP74r7xiRVTINdDHzvU1QTwgpFBUQtaYJI=;
	b=RVHJqIh3pPKxBTFGj6mHJOKWhVJ2ofAnGsMzOG0iTOxViklROz7+3D4xxZy+d4ona7cT
	 xs6/3U6DSa3XiRpUf7vjijLHmCCvj+AygQ+fgwXYPHJ10lWoxXGdMEOtPfQF6Bpw2uzmr
	 Z9597yx/lJzdf6zmWfRL6L1J+8LeT4QEz+dfAr6UdmRcv9TjwqwsKdFGX15LrqexHLL8P
	 lxFZiBMBYAqXa9Gi1wyCfMHI1BYUO2ngaVh8q0yuPCnalaZMxMvIxnFC/O2qsZfucXVce
	 RxpRU78uO9CMBKlgGYvqT7EPO/6fVeKeVwQ2gQFtdRS+Jai4WDUMMq9WubtmznRtgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=BpEnX9ou;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4165606A325
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 21:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4165606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=BpEnX9ou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796073951;
	bh=S5pjpKisdcP74r7xiRVTINdDHzvU1QTwgpFBUQtaYJI=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=BpEnX9ouok+iOfBT1/NNM7scjRPVE3Hk7C9JmoqpdBgnxWXkwnIiwV/KeHFrHgiAZ
	 LXeaHnXqed2Rj38fk+hbWHAPje4gFJXiUFZJc9vpg6coWyUGZ/y/rAcG2xsWyRK5+d
	 +OIfe3ODXb2xAOnHIwW3KJ8Tpe44KRrqVRxkQJsh9Zymznam8gGB3fGrg1k0Udj1dD
	 wjAw2M9px+x1f0FHB/7t4wwPeuwHvH7H5BVNYpvAZEduLAPWYGrckrsemQRZHlOUQf
	 WAgIpF0YL10SIJclplXAnAcex2Bo7pxH2V62yEvUUeHbbl7JJ7dGC1Yw8ujlILJtTQ
	 ckqXQXiKfD4Uw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 1DE926008C
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 22:25:51 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 08/10] netfilter: bridge: detach conntrack template on invalid IP frames
Date: Mon, 30 Nov 2026 22:25:37 +0100
Message-ID: <20261130212539.992130-9-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130212539.992130-1-pablo@netfilter.org>
References: <20261130212539.992130-1-pablo@netfilter.org>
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

From: Luxiao Xu <rakukuip@gmail.com>

A bridge rule such as nftables `ct zone set` can attach a conntrack
template with IP_CT_NEW to an skb before nf_ct_bridge_pre() runs. When
a frame has an ETH_P_IP or ETH_P_IPV6 protocol, nf_ct_bridge_pre()
performs header pull, length trimming, and nf_ct_br_ip_check() /
nf_ct_br_ipv6_check() validation before invoking defragmentation and
nf_conntrack_in().

If any of those six checks fails, nf_ct_bridge_pre() returns NF_ACCEPT
immediately without passing the skb to nf_conntrack_in(), which would
normally clear skb->_nfct and drop the template reference on parse
failure. Because nft_ct_get_eval() evaluates NFT_CT_STATE from ct and
ctinfo before rejecting template objects, the retained template causes
malformed, truncated, or wrong-version IP frames to match `ct state new`
instead of `ct state invalid`.

Jump to a shared error path that calls nf_reset_ct(skb) before returning
NF_ACCEPT on all IPv4 and IPv6 header/length rejection paths so the
template reference is released and the frame is treated as invalid,
even on kernels without downstream template filtering in ct readers.

[ While at it, drop packet if pskb_trim_rcsum() fails, when memory is
  exhausted. --pablo ]

Fixes: 3c171f496ef5 ("netfilter: bridge: add connection tracking system")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/3cf187b612fd78f8835fa9dad870326ce380f82f.1785479514.git.zhilinz@nebusec.ai
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Acked-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/bridge/netfilter/nf_conntrack_bridge.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/bridge/netfilter/nf_conntrack_bridge.c b/net/bridge/netfilter/nf_conntrack_bridge.c
index 8c83dc05114b..aa1e01213e84 100644
--- a/net/bridge/netfilter/nf_conntrack_bridge.c
+++ b/net/bridge/netfilter/nf_conntrack_bridge.c
@@ -257,28 +257,28 @@ static unsigned int nf_ct_bridge_pre(void *priv, struct sk_buff *skb,
 	switch (skb->protocol) {
 	case htons(ETH_P_IP):
 		if (!pskb_may_pull(skb, sizeof(struct iphdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = skb_ip_totlen(skb);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ip_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV4;
 		ret = nf_ct_br_defrag4(skb, &bridge_state);
 		break;
 	case htons(ETH_P_IPV6):
 		if (!pskb_may_pull(skb, sizeof(struct ipv6hdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = sizeof(struct ipv6hdr) + skb_ipv6_payload_len(skb);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ipv6_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV6;
 		ret = nf_ct_br_defrag6(skb, &bridge_state);
@@ -293,6 +293,10 @@ static unsigned int nf_ct_bridge_pre(void *priv, struct sk_buff *skb,
 		return ret;
 
 	return nf_conntrack_in(skb, &bridge_state);
+
+invalid:
+	nf_reset_ct(skb);
+	return NF_ACCEPT;
 }
 
 static unsigned int nf_ct_bridge_in(void *priv, struct sk_buff *skb,
-- 
2.47.3

