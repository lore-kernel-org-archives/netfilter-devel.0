Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618696;
	b=2rfOio5tlS5Wi+3ePr3c+xj4HiCi4hm+YUniqmNtBrhfF/71SBvIeuLL1LO2aFJ2kUQF
	 Yispu7gixxWUaj/ZW2T7/rhS/Yo1Xu1UiPqEWysaEriW33bvNlT/7UMO0uusOoMLDPH/r
	 kvrtuqHjFVToHEtHEKXvtzKvzdo3yEaD2b3tXaJ9vlxTT9O2r1H0iXlFSXcg7q/be/01y
	 duYG+elzzkRokN3IJ67Fz4neZbNpm7fzYaGa0O5qOb8zx/kSZmxcea5M+do8Oa7BLA4pk
	 kphmbQyUFdM/9TUwwxILnQ7081bp37Iq5CMsqqaWr3Szot43Q690C7Kfe+2PqAYJHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618696;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P9GVFumdH6ug0khxQgP+WCv9KU50Gk5i3Byhxu65olQ=;
	b=RyhuedIDC3aDZavhI9B1a8ZmU9FM9RYaas+zFqetrG/1zD3gFJJL/U5vvLVbrnlVkab6
	 K2pV272srOoRhpk1n3eK7IGa+9W4J9s7WBjqv4WEU3J+f/FuGyErMw9rbrCQj5sPKu8DA
	 qF0uSppZywjpLLoXYrP3ZnF5uftgJoHD4XIbh4yFKzd41NwPG701pZavig8nnC/Enbz25
	 nRGAa4H6FE4m+ZxbncRqw/ZAusOyPUkn7G7/rQtuvgnBZXKasp8QRoWNRf++v9GT6kCQD
	 3MGW9xjzZgLcONxU5E83v2PLv0RaX55nQPpqiuS/KdfFRJhVbvxW+IDijzXWChaJoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=O6dLD1zu;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BC2606A681
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 18:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BC2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=O6dLD1zu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=P9GVFumdH6ug0khxQgP+WCv9KU50Gk5i3Byhxu65olQ=; b=O6dLD1zuUZ2RuUoKRrSUupBkqb
	ulHPKaesqkho78mp6uSX4w92dlbSZQcUQqd/f977pHffykaLyBw0kRq1nJHedZO9zv59J9RFXBVDg
	skRLzpeuJhzHy2vUEht3Jq3MRZqHi9QO3NI9cH8ClfEHN9ZUqPduaMQ1+KQRBEX3wuw7ANdev7RMZ
	gCgdeXJsyiVjDoNK21/PKs/ipZdoiw8UjJx6PL4b2N7LE9ShaDLu622bLrClvIq7kRroI8MfxiAIT
	rYcTxPGeNuYB+aFmyVyCpbt4fq7zQYuhtUNaa3NIz/JuplBbQ3qxU2qNywUc5Z8+YfR05NiylVZvB
	wPh65t/g==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xecjt-00000002BQm-1eSu;
	Fri, 18 Dec 2026 19:31:33 +0100
From: Phil Sutter <phil@nwl.cc>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org
Subject: [nf-next PATCH v2 1/2] netfilter: br_netfilter: Fix for missing refrag of VLAN packets
Date: Fri, 18 Dec 2026 19:31:26 +0100
Message-ID: <20261218183127.4149612-1-phil@nwl.cc>
X-Mailer: git-send-email 2.56.1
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

It is possible to create a VLAN-aware bridge via IFLA_BR_VLAN_FILTERING
netlink attribute while keeping the global bridge-nf-filter-vlan-tagged
sysctl off.

When combining this constellation with conntrack, incoming traffic is
defragmented but due to the failing is_vlan_* macros, packet
refragmentation does not happen.

In detail, br_nf_forward hook has to set nf_bridge->physoutdev so
br_nf_post_routing hook does not return early and ip_do_fragment gets
called (via br_nf_dev_queue_xmit and br_nf_ip_fragment).

Extending the is_vlan_* macros to also take into account the bridge's
BROPT_VLAN_ENABLED flag fixes for all this. Just make sure they only
yield true for packets matching the bridge's vlan_proto.

Signed-off-by: Phil Sutter <phil@nwl.cc>
---
Changes since v1:
- Pretend VLAN is disabled with packets not matching the bridge's
  vlan_proto so the bridge leaves them alone
---
 net/bridge/br_netfilter_hooks.c | 30 +++++++++++++++++++++---------
 net/bridge/br_private.h         |  9 +++++++++
 2 files changed, 30 insertions(+), 9 deletions(-)

diff --git a/net/bridge/br_netfilter_hooks.c b/net/bridge/br_netfilter_hooks.c
index 3b28f81a461a..e0abad1b7d05 100644
--- a/net/bridge/br_netfilter_hooks.c
+++ b/net/bridge/br_netfilter_hooks.c
@@ -90,27 +90,39 @@ static inline __be16 vlan_proto(const struct sk_buff *skb)
 		return 0;
 }
 
-static inline bool is_vlan_ip(const struct sk_buff *skb, const struct net *net)
+static inline bool is_vlan_enabled(const struct sk_buff *skb,
+				   const struct net *net)
 {
 	struct brnf_net *brnet = net_generic(net, brnf_net_id);
+	struct net_bridge_port *port = NULL;
+
+	if (brnet->filter_vlan_tagged)
+		return true;
+
+	if (skb->dev)
+		port = br_port_get_rcu(skb->dev);
+
+	if (port && port->br)
+		return br_opt_get(port->br, BROPT_VLAN_ENABLED) &&
+		       br_vlan_proto(port->br) == skb->vlan_proto;
+
+	return false;
+}
 
-	return vlan_proto(skb) == htons(ETH_P_IP) && brnet->filter_vlan_tagged;
+static inline bool is_vlan_ip(const struct sk_buff *skb, const struct net *net)
+{
+	return vlan_proto(skb) == htons(ETH_P_IP) && is_vlan_enabled(skb, net);
 }
 
 static inline bool is_vlan_ipv6(const struct sk_buff *skb,
 				const struct net *net)
 {
-	struct brnf_net *brnet = net_generic(net, brnf_net_id);
-
-	return vlan_proto(skb) == htons(ETH_P_IPV6) &&
-	       brnet->filter_vlan_tagged;
+	return vlan_proto(skb) == htons(ETH_P_IPV6) && is_vlan_enabled(skb, net);
 }
 
 static inline bool is_vlan_arp(const struct sk_buff *skb, const struct net *net)
 {
-	struct brnf_net *brnet = net_generic(net, brnf_net_id);
-
-	return vlan_proto(skb) == htons(ETH_P_ARP) && brnet->filter_vlan_tagged;
+	return vlan_proto(skb) == htons(ETH_P_ARP) && is_vlan_enabled(skb, net);
 }
 
 static inline __be16 pppoe_proto(const struct sk_buff *skb)
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 7b12ba946d44..59b6155c6fb3 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1846,6 +1846,11 @@ static inline u16 br_vlan_flags(const struct net_bridge_vlan *v, u16 pvid)
 {
 	return v->vid == pvid ? v->flags | BRIDGE_VLAN_INFO_PVID : v->flags;
 }
+
+static inline __be16 br_vlan_proto(const struct net_bridge *br)
+{
+	return br->vlan_proto;
+}
 #else
 static inline bool br_allowed_ingress(const struct net_bridge *br,
 				      struct net_bridge_vlan_group *vg,
@@ -2050,6 +2055,10 @@ static inline u16 br_vlan_flags(const struct net_bridge_vlan *v, u16 pvid)
 	return 0;
 }
 
+static inline __be16 br_vlan_proto(const struct net_bridge *br)
+{
+	return 0;
+}
 #endif
 
 /* br_vlan_options.c */
-- 
2.56.1

