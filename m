Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479498;
	b=Un9EC/m6h2N0/aKkRSyCOJzlEhz5jscWA0vV4h+A/KKr7ciNOH/UPqVb19Ez0v4/unEo
	 FhlIr9Uvv4E/NW4aOkTEfrgS8mAJS3C7hDf4kqlUtsSto64csOzW3qYweJXlq/Yg2uIZb
	 r/3eNYsX0QyskJTxVjblDAePhDZYSXfKpjXgIYvaNY2V89bEystavdjfUkWnezD0znw1Z
	 +erKUeGTbZAnu+FawnN6z8O2jrq9Ryuu/vg5pidRHBUkq0Z/lPVgSshyastOUZJBvqve0
	 mVdWScSnaXpOyJBzjddU0QtJxsC1TqY7NFT2v4ZJSq4oY4YquM3942dFj81XDzJRL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8SgH9VNPHydCLZk0erEQX+pHrji/sTFyJT0ppYRt5lI=;
	b=0ss7DssAZrP4ED25XL0TxhGP82X4yBpE4Tdc8kcJXo6fLj4icXAVLFVXRhFHbQCPBIAT
	 pSXMovCbrKvDpSbAZNE5WgoJe0ltn/OrFlfrHFuV5CumbB1xTY8YCs5ep9tAOO2aIene5
	 QnTeH5JopvsgfEzfEWFooiMkM0OWobno1+rVNtOBWl72GYdIjhskToPOkeFge8RRqG+d8
	 Jmpbthh/+dOs9izC42TfQOj4pQtQzBZTa0jDxuCsFyhfqKI8JKVV05Uj2liXrP+J4//2h
	 tSQqOczbueS7o1VpdZX6YQ/SR4GjaINw/XE9uAhhBczNCPI4a0Yj9kNLEO+wzkGbV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cT0cmuj0;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE7D606A684
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE7D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cT0cmuj0
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso4634015a12.3
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 09:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479496; x=1799084296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8SgH9VNPHydCLZk0erEQX+pHrji/sTFyJT0ppYRt5lI=;
        b=cT0cmuj0WCQIqgEU+jz8hsJxKMVv9kJECi5CFTvh6EYslM6/WLQpYc7gP5iPal5o7Y
         y2Dtzr9vy2Dm1+BVrLrOdKz7fY5E0wXL2LBDM75Z9bOpxGGjudd3mCkR8ET5FIMAnEYP
         zHZYx+lSSqNKFlm7pBciwTfARedFeH48pLYI8vfB6zkFE6to6Mz+JhYgTCkT0M9UV6x1
         ODcgrZaTaKMLR5IfinpoTmcYSQp8zpUNxb+LeZJKJ/yU1xGGXFWYguHMDffsf4T76y1B
         s27jC7/5EQihtnjv+9wPg4nNunFy2fJN7hOXxqEzK81GppUtzypidIDyHBkyzOaQIy3/
         53RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479496; x=1799084296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8SgH9VNPHydCLZk0erEQX+pHrji/sTFyJT0ppYRt5lI=;
        b=rDTT7v56pLgGpNTE+Opfhx5McB0qkxRFQI8P41GR5bL/372MpwdAQKEvTWE+cV+DYc
         TTWU9iOIKiKpFj1W5KqJavF8GUYy+4lGqK4DZnyAQ6V/8N21i+Sex7PgGB8bRsdlL8Em
         bb1A386VEQ8f1Bv/S9nlW4fJSpE+ZuEA3LFKrp+Ce0QGHgmbsbW0dk54i8a/5LEHY/k2
         r5+qm7RJm5EDO7aDE5a36LUC+gsHAWXjdWyI93RVD2QaWNX+ZE7eyXdIt3YYQDFE/H0A
         lDYOr4bMjS6faQHf7HtLF2uRyiQuXjzfUoE9w//LOYqujKLSxOPlYjRbLZON3EJjHfK5
         dVMg==
X-Gm-Message-State: AB4q+uFzTMSsCU2zjvQcqlAsDt3RCw32XfoETjc00//WU0yMADDBOSDQ
	O1fUx6mE4rRu1cE0FoQjWHQ1wyp+Cr7rz8iaDWtSf6oPp9Xnb8rZtZ31RvLRteN/ciJVAvZDrEX
	2uGxT6T6f
X-Gm-Gg: AZFdTZcGXUEJ2ClWJ6hpzlwe0kTBqcFDK68T/DXPaJHdRGxahz/shFBC3/WJfxsPOyf
	LuVxHa2sB9zvbWnFCiISggIqSjIvk6riK35zvZYNVDdjsH0IUG/oKNMpfDCtGExNnmV6noP6SeL
	WyJ83Nhid5qyVpApCajDaSRNwQ9Am9QaWszibg6GeCL4i9Q54v4NSNuSiDgFi+XXIt+r080K9zf
	zqCSspdxhYcu3VJeivTcJCAzpJarZc8tTOWD9iJpVPH+dKf5b0j0/5zgdg8fNezbkhWs3qIQEDt
	O6Gl8YuaMdeG6oSfjzQCr/PojSHHeTw7ipT2d5uDyONIUvLc9C0VaVZukyt8rUGnb8pVAoWJjH5
	0ywy/gJZCMRWFoHdnribGdbAXsu1OUhMXezfTwY9TJvMIZD7hvIZEMbj6QtZq8Tn2F7tEo5+4sX
	5sp7bw8nbafdXUsVVYl23D4f6T7q3thPV7Qjf5NPSbGy5tEgCS+u0kHextwJgEZ/H/0dDMQyuln
	svTxy31LGHsywH2XEQg09XpS1ijw8u19u7VDiQTODF76BjwUayAaVG5zAO3zqBvbX9tjS1+0d+D
	MAGctCMXs+OFfyjdhIX/d01vPpJapRCBOMlOnZ604RDOhdZJMT3/OXHccLDladxgHb1+96KELb7
	fJLgErTHh7S89Mb1VCatKketZMv+WNZJZUcYyykjKV1Qf3fAKhcNnNEE+qOlGSfE3YmSOjPaGzM
	Z+7vuXNUzrQZZrS+gOSt+cnGa3k4H8GH7CNDDP93ejqyCTC/dzi9yoX2ETrJdfOmPuCgBcgVB2E
	F8dECcH7TyiAumixrG6h9IJ3I7aznawO/CZfJIa4ylNQYWGlqZBetMiKniHOh1jGfouVqwOBOxE
	9vLZ+ZFMw6siIJpm6GodB7yNUZp2MygEYpqODD6u3/AYAIrOMfdeeAOr25LnaPtq0N/GBlfBZVF
	+QGXoHyU=
X-Received: by 2002:a05:6402:28cd:b0:6dc:14be:dad2 with SMTP id 4fb4d7f45d1cf-6dc14bede55mr2395967a12.23.1798479495897;
        Mon, 28 Dec 2026 09:38:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:14 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH nf v4 1/2] netfilter: flowtable: leave the untagged pvid of a bridge port out of the flow
Date: Mon, 28 Dec 2026 18:38:10 +0100
Message-ID: <20261228173811.3078484-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228173811.3078484-1-julius@bairaktaris.de>
References: <20261228173811.3078484-1-julius@bairaktaris.de>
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

On a router with its LAN address on a VLAN device of a VLAN-filtering
bridge, over switch ports that send this VLAN untagged, TCP connections
stall once the software flowtable takes them: the replies leave the port
with a VLAN tag.

For a VLAN that the switch handles, the bridge reports
DEV_PATH_BR_VLAN_UNTAG_HW. The flow keeps the VLAN then, to match the
frames of a switch that adds the tag towards the CPU, and the transmit
path pushes every VLAN of the flow. If the switch does not add the tag,
the frames from the LAN do not match the flow either.

Leave the VLAN out of the flow, as for DEV_PATH_BR_VLAN_UNTAG. In the
lookup, ignore the tag if it is the untagged PVID of the bridge port: the
bridge puts a frame with that tag and one without it into the same VLAN.
untag_vlan_aware_bridge_pvid does not tell which switches add the tag:
mv88e6xxx does not set it, and dsa_rcv_ll() adds a tag only to frames
that came in tagged.

Any other VLAN that the port sends untagged is not offloaded, because an
untagged frame from the port is not in it. The same goes for a flow with
an inner VLAN tag, if a frame with only that tag belongs to another VLAN
of the bridge or to a VLAN device on the port. Both apply to software
ports as well, and to an address on the bridge itself
(DEV_PATH_BR_VLAN_KEEP), where the VLAN is the PVID of the bridge. The
lookup keeps the tag of the PVID if another tag follows or if the port
has a VLAN device for it.

The lookup asks the bridge once per tagged frame from a bridge port,
through the new br_vlan_is_untagged_pvid_rcu(). One netlink request can
change both the PVID and the untagged flag, so __vlan_flags_update() now
orders the two writes.

Nothing sets ingress_vlans any more: remove it and in_vlan_ingress. The
hardware rules do not change, they skipped these VLANs. With VLAN
filtering, the flowtable now needs the bridge: it cannot be built in when
the bridge is a module, and loading it loads the bridge.

Seen on a D-Link DGS-1210-10P with OpenWrt and kernel 7.3.7, whose switch
driver is not in mainline: connections stop after 10 to 25 packets, and a
capture on the port shows the replies with an 802.1Q header. With the
first version of this patch, the connections run there and the captured
replies are untagged. Confirmed without that driver in QEMU, with
dsa_loop changed to use the mtk tag and a model of the switch behind it.
This version was tested in QEMU, with that setup and nft_flowtable.sh.

Fixes: 26267bf9bb57 ("netfilter: flowtable: bridge vlan hardware offload and switchdev")
Fixes: c653d5a78f34 ("netfilter: flowtable: inline vlan encapsulation in xmit path")
Link: https://github.com/openwrt/openwrt/issues/27001
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
nf_br_utils_hook from Pablo's roaming patch would avoid the dependency on
the bridge module, but it is not in nf:
https://lore.kernel.org/netfilter-devel/20261014210256.1573072-1-pablo@netfilter.org/

 include/linux/if_bridge.h             |  8 +++++
 include/net/netfilter/nf_flow_table.h | 17 +++++++---
 net/bridge/br_vlan.c                  | 49 +++++++++++++++++++++++----
 net/netfilter/Kconfig                 |  1 +
 net/netfilter/nf_flow_table_core.c    |  2 --
 net/netfilter/nf_flow_table_ip.c      | 28 +++++++++++++--
 net/netfilter/nf_flow_table_offload.c | 10 ++----
 net/netfilter/nf_flow_table_path.c    | 46 ++++++++++++++++++++-----
 8 files changed, 130 insertions(+), 31 deletions(-)

diff --git a/include/linux/if_bridge.h b/include/linux/if_bridge.h
index 75673b8bffcb8..5c5fc35bbf9be 100644
--- a/include/linux/if_bridge.h
+++ b/include/linux/if_bridge.h
@@ -148,6 +148,8 @@ int br_vlan_get_info(const struct net_device *dev, u16 vid,
 		     struct bridge_vlan_info *p_vinfo);
 int br_vlan_get_info_rcu(const struct net_device *dev, u16 vid,
 			 struct bridge_vlan_info *p_vinfo);
+bool br_vlan_is_untagged_pvid_rcu(const struct net_device *dev, __be16 proto,
+				  u16 vid);
 bool br_mst_enabled(const struct net_device *dev);
 int br_mst_get_info(const struct net_device *dev, u16 msti, unsigned long *vids);
 int br_mst_get_state(const struct net_device *dev, u16 msti, u8 *state);
@@ -184,6 +186,12 @@ static inline int br_vlan_get_info_rcu(const struct net_device *dev, u16 vid,
 	return -EINVAL;
 }
 
+static inline bool br_vlan_is_untagged_pvid_rcu(const struct net_device *dev,
+						__be16 proto, u16 vid)
+{
+	return false;
+}
+
 static inline bool br_mst_enabled(const struct net_device *dev)
 {
 	return false;
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 7cdd8f7256ba3..0c3d38f52cfeb 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -3,6 +3,7 @@
 
 #include <linux/in.h>
 #include <linux/in6.h>
+#include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 #include <linux/rhashtable-types.h>
 #include <linux/rcupdate.h>
@@ -153,8 +154,7 @@ struct flow_offload_tuple {
 					xmit_type:3,
 					encap_num:2,
 					needs_gso_segment:1,
-					tun_num:2,
-					in_vlan_ingress:2;
+					tun_num:2;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -223,8 +223,7 @@ struct nf_flow_route {
 			} encap[NF_FLOW_TABLE_ENCAP_MAX];
 			struct flow_offload_tunnel tun;
 			u8			num_encaps:2,
-						num_tuns:2,
-						ingress_vlans:2;
+						num_tuns:2;
 		} in;
 		struct {
 			u32			ifindex;
@@ -413,6 +412,16 @@ static inline bool nf_flow_pppoe_proto(struct sk_buff *skb, __be16 *inner_proto)
 	return true;
 }
 
+/* A vlan device on a bridge port takes its frames before the bridge does. */
+static inline bool nf_flow_vlan_dev_on_port(struct net_device *port,
+					    __be16 proto, u16 vid)
+{
+	struct net_device *vdev = __vlan_find_dev_deep_rcu(port, proto, vid);
+
+	/* __vlan_find_dev_deep_rcu() also looks at the bridge */
+	return vdev && dev_get_iflink(vdev) == port->ifindex;
+}
+
 #define NF_FLOW_TABLE_STAT_INC(net, count) __this_cpu_inc((net)->ft.stat->count)
 #define NF_FLOW_TABLE_STAT_DEC(net, count) __this_cpu_dec((net)->ft.stat->count)
 #define NF_FLOW_TABLE_STAT_INC_ATOMIC(net, count)	\
diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index f88b8c0d4da01..b4215e87cc368 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -60,18 +60,21 @@ static bool __vlan_flags_update(struct net_bridge_vlan *v, u16 flags,
 	if (!commit)
 		goto out;
 
-	if (flags & BRIDGE_VLAN_INFO_PVID) {
-		if (pvid != v)
-			RCU_INIT_POINTER(vg->pvid, v);
-	} else if (pvid == v) {
+	if (pvid == v && !(flags & BRIDGE_VLAN_INFO_PVID))
 		RCU_INIT_POINTER(vg->pvid, NULL);
-	}
 
 	if (flags & BRIDGE_VLAN_INFO_UNTAGGED)
 		vlan_flags |= BRIDGE_VLAN_INFO_UNTAGGED;
 	else
 		vlan_flags &= ~BRIDGE_VLAN_INFO_UNTAGGED;
-	WRITE_ONCE(v->flags, vlan_flags);
+
+	/* v leaves the pvid before its flags change and becomes the pvid after
+	 * that, for br_vlan_is_untagged_pvid_rcu().
+	 */
+	smp_store_release(&v->flags, vlan_flags);
+
+	if (pvid != v && (flags & BRIDGE_VLAN_INFO_PVID))
+		rcu_assign_pointer(vg->pvid, v);
 
 out:
 	return change;
@@ -1593,6 +1596,40 @@ int br_vlan_get_info_rcu(const struct net_device *dev, u16 vid,
 }
 EXPORT_SYMBOL_GPL(br_vlan_get_info_rcu);
 
+/**
+ * br_vlan_is_untagged_pvid_rcu - check for the untagged pvid of a bridge port
+ * @dev: bridge port
+ * @proto: vlan protocol
+ * @vid: vlan id
+ *
+ * Return: true if @dev is a port of a vlan filtering bridge with vlan protocol
+ * @proto, @vid is the pvid of the port and the port sends it untagged.
+ */
+bool br_vlan_is_untagged_pvid_rcu(const struct net_device *dev, __be16 proto,
+				  u16 vid)
+{
+	const struct net_bridge_vlan_group *vg;
+	const struct net_bridge_vlan *v;
+	const struct net_bridge_port *p;
+
+	p = br_port_get_check_rcu(dev);
+	if (!p || !br_opt_get(p->br, BROPT_VLAN_ENABLED) ||
+	    p->br->vlan_proto != proto)
+		return false;
+
+	vg = nbp_vlan_group_rcu(p);
+	v = vg ? rcu_dereference(vg->pvid) : NULL;
+	if (!v || v->vid != vid)
+		return false;
+
+	/* pairs with __vlan_flags_update() */
+	if (!(smp_load_acquire(&v->flags) & BRIDGE_VLAN_INFO_UNTAGGED))
+		return false;
+
+	return v == rcu_access_pointer(vg->pvid);
+}
+EXPORT_SYMBOL_GPL(br_vlan_is_untagged_pvid_rcu);
+
 static int br_vlan_is_bind_vlan_dev(const struct net_device *dev)
 {
 	return is_vlan_dev(dev) &&
diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd135..950facb870774 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -710,6 +710,7 @@ config NF_FLOW_TABLE_INET
 
 config NF_FLOW_TABLE
 	tristate "Netfilter flow table module"
+	depends on BRIDGE || !BRIDGE_VLAN_FILTERING
 	depends on NETFILTER_INGRESS
 	depends on NF_CONNTRACK
 	depends on NF_TABLES
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 6fe49199b2c22..13463f7cd27f3 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -115,8 +115,6 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 	for (i = route->tuple[dir].in.num_encaps - 1; i >= 0; i--) {
 		flow_tuple->encap[j].id = route->tuple[dir].in.encap[i].id;
 		flow_tuple->encap[j].proto = route->tuple[dir].in.encap[i].proto;
-		if (route->tuple[dir].in.ingress_vlans & BIT(i))
-			flow_tuple->in_vlan_ingress |= BIT(j);
 		j++;
 	}
 
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e6f5b..b1e33083a7e46 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -8,6 +8,7 @@
 #include <linux/ipv6.h>
 #include <linux/netdevice.h>
 #include <linux/if_ether.h>
+#include <linux/if_bridge.h>
 #include <linux/if_vlan.h>
 #include <net/gre.h>
 #include <net/gso.h>
@@ -156,8 +157,22 @@ struct nf_flowtable_ctx {
 		/* IP tunnel protocol */
 		u8 inner_proto;
 	} tun;
+	bool			br_pvid;
 };
 
+/* The flow does not carry the untagged pvid of a bridge port, but a switch may
+ * add it to the frames it hands to the cpu.
+ */
+static bool nf_flow_br_pvid_untagged(const struct sk_buff *skb)
+{
+	u16 vid = skb_vlan_tag_get_id(skb);
+
+	return netif_is_bridge_port(skb->dev) &&
+	       skb->protocol != htons(ETH_P_8021Q) &&
+	       br_vlan_is_untagged_pvid_rcu(skb->dev, skb->vlan_proto, vid) &&
+	       !nf_flow_vlan_dev_on_port(skb->dev, skb->vlan_proto, vid);
+}
+
 static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 				struct sk_buff *skb,
 				struct flow_offload_tuple *tuple)
@@ -170,9 +185,13 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 	int i = 0;
 
 	if (skb_vlan_tag_present(skb)) {
-		tuple->encap[i].id = skb_vlan_tag_get_id(skb);
-		tuple->encap[i].proto = skb->vlan_proto;
-		i++;
+		if (nf_flow_br_pvid_untagged(skb)) {
+			ctx->br_pvid = true;
+		} else {
+			tuple->encap[i].id = skb_vlan_tag_get_id(skb);
+			tuple->encap[i].proto = skb->vlan_proto;
+			i++;
+		}
 	}
 	switch (skb->protocol) {
 	case htons(ETH_P_8021Q):
@@ -435,6 +454,9 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 	struct vlan_hdr *vlan_hdr;
 	int i;
 
+	if (ctx->br_pvid)
+		__vlan_hwaccel_clear_tag(skb);
+
 	for (i = 0; i < tuplehash->tuple.encap_num; i++) {
 		if (skb_vlan_tag_present(skb)) {
 			__vlan_hwaccel_clear_tag(skb);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4279511c897bc..c146971dc8676 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -120,7 +120,7 @@ static int nf_flow_rule_match(struct nf_flow_match *match,
 
 	mask->meta.ingress_ifindex = 0xffffffff;
 
-	if (tuple->encap_num > 0 && !(tuple->in_vlan_ingress & BIT(0)) &&
+	if (tuple->encap_num > 0 &&
 	    tuple->encap[0].proto == htons(ETH_P_8021Q)) {
 		NF_FLOW_DISSECTOR(match, FLOW_DISSECTOR_KEY_VLAN, vlan);
 		nf_flow_rule_vlan_match(&key->vlan, &mask->vlan,
@@ -129,7 +129,7 @@ static int nf_flow_rule_match(struct nf_flow_match *match,
 		vlan_encap = true;
 	}
 
-	if (tuple->encap_num > 1 && !(tuple->in_vlan_ingress & BIT(1)) &&
+	if (tuple->encap_num > 1 &&
 	    tuple->encap[1].proto == htons(ETH_P_8021Q)) {
 		if (vlan_encap) {
 			NF_FLOW_DISSECTOR(match, FLOW_DISSECTOR_KEY_CVLAN,
@@ -701,9 +701,6 @@ nf_flow_rule_route_common(struct net *net, const struct flow_offload *flow,
 	for (i = 0; i < tuple->encap_num; i++) {
 		struct flow_action_entry *entry;
 
-		if (tuple->in_vlan_ingress & BIT(i))
-			continue;
-
 		if (tuple->encap[i].proto == htons(ETH_P_8021Q)) {
 			entry = flow_action_entry_next(flow_rule);
 			if (!entry)
@@ -717,9 +714,6 @@ nf_flow_rule_route_common(struct net *net, const struct flow_offload *flow,
 	for (i = 0; i < other_tuple->encap_num; i++) {
 		struct flow_action_entry *entry;
 
-		if (other_tuple->in_vlan_ingress & BIT(i))
-			continue;
-
 		entry = flow_action_entry_next(flow_rule);
 		if (!entry)
 			return -1;
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 4ca6e09c7f8e8..567b7a682bd46 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -3,6 +3,8 @@
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/etherdevice.h>
+#include <linux/if_bridge.h>
+#include <linux/if_vlan.h>
 #include <linux/netlink.h>
 #include <linux/netfilter.h>
 #include <linux/spinlock.h>
@@ -92,7 +94,6 @@ struct nft_forward_info {
 	struct flow_offload_tunnel tun;
 	struct dst_entry *tun_dst;
 	u8 num_tuns;
-	u8 ingress_vlans;
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
@@ -102,6 +103,28 @@ struct nft_forward_info {
 static bool nft_flowtable_find_dev(const struct net_device *dev,
 				   struct nft_flowtable *ft);
 
+/* The flow does not carry this vlan: the bridge has to put a frame that comes
+ * from the port without it, or with only the inner tag, into the same vlan.
+ */
+static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
+				     const struct nft_forward_info *info, int i)
+{
+	struct net_device *port = (struct net_device *)stack->path[i + 1].dev;
+	const struct net_device_path *path = &stack->path[i];
+	const struct id *inner;
+
+	if (info->num_encaps > 0) {
+		inner = &info->encap[info->num_encaps - 1];
+		if (inner->proto == path->bridge.vlan_proto ||
+		    (eth_type_vlan(inner->proto) &&
+		     nf_flow_vlan_dev_on_port(port, inner->proto, inner->id)))
+			return false;
+	}
+
+	return br_vlan_is_untagged_pvid_rcu(port, path->bridge.vlan_proto,
+					    path->bridge.vlan_id);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -166,12 +189,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
 			switch (path->bridge.vlan_mode) {
-			case DEV_PATH_BR_VLAN_UNTAG_HW:
-				if (info->num_encaps == 0)
-					goto err_out;
-
-				info->ingress_vlans |= BIT(info->num_encaps - 1);
-				break;
 			case DEV_PATH_BR_VLAN_TAG:
 				if (info->num_encaps >= NF_FLOW_TABLE_ENCAP_MAX)
 					goto err_out;
@@ -180,13 +197,27 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->encap[info->num_encaps].proto = path->bridge.vlan_proto;
 				info->num_encaps++;
 				break;
+			case DEV_PATH_BR_VLAN_UNTAG_HW:
 			case DEV_PATH_BR_VLAN_UNTAG:
 				if (info->num_encaps == 0)
 					goto err_out;
 
 				info->num_encaps--;
+				if (!nft_dev_br_pvid_untagged(stack, info, i))
+					goto err_out;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				/* No vlan filtering, or the port sends the vlan
+				 * tagged and the flow carries it.
+				 */
+				if (!path->bridge.vlan_proto ||
+				    (info->num_encaps > 0 &&
+				     info->encap[info->num_encaps - 1].proto ==
+				     path->bridge.vlan_proto))
+					break;
+
+				if (!nft_dev_br_pvid_untagged(stack, info, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
@@ -262,7 +293,6 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	}
 
 	route->tuple[!dir].in.num_encaps = info.num_encaps;
-	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
 		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
-- 
2.53.0

