Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.117.36.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119760;
	b=CmnCvBL23Hs1kLAqIxADJXAMGMLzkJv0C6HxW+qa4gHirVIPM1DTqfYHl9yZTAMOAlhR
	 oE+/JKLjdo8bPcerxbnuSLvYLuZOdgO6G4sPQPPBEW1TgCK4eMPVxyxuj78dbLxFIWLqw
	 Z1idY3XXBUgfiCT7/xhh6upPQ6knHHkzauKU4Vg0pMvUVe5YvSaLbnbw1ZBKxwnDbCbd0
	 pR6RbIqXFllYNk9lsSSwk5Lhg27jkVdBe11kSaZv9RNCUZS8HrRp/4xg4IuS0ppXYm8Tm
	 Xj8uNflfPOn9JgkUe3V1Luw7LpgH3rlGs5oBpKB4xGeuXQbmP6nxHc1Zh0A64cZcROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119760;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:From:
	 Subject:Cc:Content-Language:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/fEy8k35Uoqwx7XB2U+EselNxqiE1rV/ClK33C7lhis=;
	b=SKs5lUeKXGPtC831Q17PWCBCtQT3IP2BvfJWrwnIwmMvyZTQfFNSnEJC2Pg+Z2gDWbxH
	 y71s6uiKEPvWT0vJyn9ivw921oEwYITc0cy7ZNRaGKkiKbBvLjujF7IrmTcSvQ0NRw0Xh
	 wXUrVqtCPUC1bGiX7q/m8e1H6RvvO+dw6c+3SbveGeSitgdKlZwZLUi5KfzNGsuCK+rZP
	 BVl2t7ygP9+OOnbsAmDeQJFQFVctVat6k3g8a82eq38r6Wy3CZ2/Gmnepmz+aPPtQabHF
	 b1TTvZ1obPDwpLrFIvLGOtOt+eSf5vAPY9l+++DFKbfpqub/qkt1Tu4a+7Lx6c4WDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lacina.io;
	spf=pass smtp.mailfrom=lacina.io;
	dkim=pass header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=JmByakOz;
	arc=none smtp.remote-ip=195.117.36.56
Received: from lacina.io (lacina.io [195.117.36.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC9A606A334;
	Thu, 24 Dec 2026 13:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC9A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lacina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lacina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=JmByakOz
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=lacina.io; s=mail;
	t=1798119750; bh=EEaOKVXJuoFK4V0dpBEKOfogXKF2TWHC3D4SNFoDETQ=;
	h=Date:From:Subject:Cc:To;
	b=JmByakOzL3k1JjLQs9GrOUJ/+a8Ej1UnZeNdUnreyqfHf3xnrG+2co24h8wofkuV4
	 f/fP/hCeeRgAe2sN9wliPvcVgeBrXeH/nb6BeCy7jje7AzHCOuV2Qfyw8jELKD9NpY
	 pROfrfF0/qGFXFP9uwStYx1xRoxFlGTa6HVDtMbVurxrchY3p4cpG1mwafxxJz8yLK
	 dOts1x3boigopzKswfpe9axKP2GdeYIhKo5OARSoNYsC/Q8scCAtvhQnnOUivey8/V
	 lGJJvLYlg8G45/Sk+jtbZlZoiWo74ZRllGPVijwaHFLdmzEUwWj8aFmFXPs6iy7zM7
	 tCSwHrfEA6dbQ==
Message-ID: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
Date: Thu, 24 Dec 2026 14:42:29 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Karol_=C5=81acina?= <karol@lacina.io>
Subject: [PATCH net] net: bridge: Run prerouting Netfilter hook on link-local
 frames
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 netdev@vger.kernel.org, bridge@lists.linux.dev, coreteam@netfilter.org
Content-Language: en-US
To: netfilter-devel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch, arbitrary frames arriving through bridge ports with
a link-local destination address would only be processed by the input hook.
That contradicts the user documentation for nftables, which unconditionally
says that the prerouting hook is called before any routing decision is
made.

This patch fixes the above issue by consistently running both prerouting
and input hooks on all non-forwarded link-local frames.

Running the prerouting hook on link-local frames does introduce a bit of
complexity though, because when br_netfilter is enabled, the frame may be
stolen by br_nf_pre_routing, which will later pass it down to
br_handle_frame_finish instead of br_handle_async_local_finish. But that
only happens when the frame is an IPv4 or IPv6 packet, and the link-local
addresses are reserved and should carry only special link-layer protocols,
not IP. We could accept such weird packets but bypassing user-defined
firewall rules is worse for security than unconditional dropping.

Signed-off-by: Karol Łacina <karol@lacina.io>
---
 include/net/dropreason-core.h   | 6 ++++++
 net/bridge/br_input.c           | 7 +++++--
 net/bridge/br_netfilter_hooks.c | 6 ++++++
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/net/dropreason-core.h b/include/net/dropreason-core.h
index 903d6a3a0ff1..386626bfd96e 100644
--- a/include/net/dropreason-core.h
+++ b/include/net/dropreason-core.h
@@ -129,6 +129,7 @@
 	FN(PSP_OUTPUT)			\
 	FN(RECURSION_LIMIT)		\
 	FN(SKB_RX_HEADROOM)		\
+	FN(LINK_LOCAL_MAC)		\
 	FNe(MAX)

 /**
@@ -618,6 +619,11 @@ enum skb_drop_reason {
 	 * exceeds the header-offset budget.
 	 */
 	SKB_DROP_REASON_SKB_RX_HEADROOM,
+	/**
+	 * @SKB_DROP_REASON_LINK_LOCAL_MAC: the destination MAC address is
+	 * link-local.
+	 */
+	SKB_DROP_REASON_LINK_LOCAL_MAC,
 	/**
 	 * @SKB_DROP_REASON_MAX: the maximum of core drop reasons, which
 	 * shouldn't be used as a real 'reason' - only for tracing code gen
diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index b5bd9d6808fd..fa5c74539b7d 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -257,7 +257,7 @@ static void __br_handle_local_finish(struct sk_buff *skb)
 		br_fdb_update(p->br, p, vlan, eth_hdr(skb)->h_source, 0);
 }

-/* okfn of the link-local NF_BR_LOCAL_IN hook in br_handle_frame(). It is
+/* okfn of the link-local Netfilter hooks in br_handle_frame(). It is
  * only called when a queued frame is reinjected, after br_handle_frame()
  * returned RX_HANDLER_CONSUMED for it, so the frame can no longer be
  * passed up on the port and has to be freed here.
@@ -432,7 +432,10 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
 		 * On 1 the frame is passed on here. The okfn() only runs if a
 		 * queued frame is reinjected later, and must consume it then.
 		 */
-		if (nf_hook(NFPROTO_BRIDGE, NF_BR_LOCAL_IN,
+		if (nf_hook(NFPROTO_BRIDGE, NF_BR_PRE_ROUTING,
+			    dev_net(skb->dev), NULL, skb, skb->dev, NULL,
+			    br_handle_local_finish) == 1 &&
+		    nf_hook(NFPROTO_BRIDGE, NF_BR_LOCAL_IN,
 			    dev_net(skb->dev), NULL, skb, skb->dev, NULL,
 			    br_handle_local_finish) == 1) {
 			*pskb = skb;
diff --git a/net/bridge/br_netfilter_hooks.c b/net/bridge/br_netfilter_hooks.c
index e15355ff215a..9b44b821bc4a 100644
--- a/net/bridge/br_netfilter_hooks.c
+++ b/net/bridge/br_netfilter_hooks.c
@@ -510,6 +510,9 @@ static unsigned int br_nf_pre_routing(void *priv,
 			return NF_DROP_REASON(skb, SKB_DROP_REASON_IPV6DISABLED, 0);
 		}

+		if (is_link_local_ether_addr(eth_hdr(skb)->h_dest))
+			return NF_DROP_REASON(skb, SKB_DROP_REASON_LINK_LOCAL_MAC, 0);
+
 		nf_bridge_pull_encap_header_rcsum(skb);
 		return br_nf_pre_routing_ipv6(priv, skb, state);
 	}
@@ -521,6 +524,9 @@ static unsigned int br_nf_pre_routing(void *priv,
 	    !is_pppoe_ip(skb, state->net))
 		return NF_ACCEPT;

+	if (is_link_local_ether_addr(eth_hdr(skb)->h_dest))
+		return NF_DROP_REASON(skb, SKB_DROP_REASON_LINK_LOCAL_MAC, 0);
+
 	nf_bridge_pull_encap_header_rcsum(skb);

 	if (br_validate_ipv4(state->net, skb))
--
2.47.3
