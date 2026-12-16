Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439229;
	b=2FOW9vVO26FLrMvXVKWFqINzThiKRjvPQwH9A6uGfsgbmTmgBRlZ3vDa7/v4Ym74U4Qn
	 4RBNu7D4zZwD6+jJ10gf8vvMdFcskpQ3FXEqzSEk2bI17rgDq1a+a8osPBArsahHFJzH+
	 cHsB/o8c6CSruO14evj0V5iMKJVRQ0xLDJ3MZ9M3rJkbpotnGfu0oAZRmZsnz9I8p08f6
	 lfDFmrsL2p446lX5JU6xuf1l89+FqyBuIs5enXdZPFxJTAPjLckN7y71kx5FjgqD4tyrr
	 nE8L7PPvhley6VIKyhXVRTwxFM7gPxICke9GbhFEZnpTl/E/A16yHyT5VgOqg0H+wqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439229;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8dbE1MOF/iXfKTX4omTo9TXtSKhDnKxNEdJpI4mnW7Q=;
	b=REgRmuh6edRbLCHlqpxdwNt/aDiv7awjLiNvX9MSy3lprPiVPuesnwTlAaJJ+gSFE74e
	 5XFJ10g5dw7hHmZ6tPujplHfuBDpDXf2qVaxEz9n/O0LIQ2CJku8+YYkcMRNxcMsE09Xj
	 dbHqmEe1iJCamtBX/4CV2JwKf8R/5pRMh0+ZHXNV0KwUTFZWv9fzuXPIwnx/eZAGUPBJl
	 nCZcOqcFKgvdr+kijT0N9zuW6F6YdINj24vvAwGlV2mMy3witWLh4GYyqZ283Kj6A3c/n
	 17zqBiJxYX6ck/ZYy3+4jdGG+QKD9G/WBAwhqyhwDmxaSQPwA1TB/9HNtOOfmk7nVLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLzpG7lA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14212606A32F;
	Wed, 16 Dec 2026 16:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLzpG7lA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797439228;
	b=D4wLJaxjKLXUB1dJB4OzyEtj6W2p2rQxy6gkwfOXMvzAOcwTO9N5qo5PoIRuxV32sRxa
	 oBoux3TNf0Li2dhd9Gktz6CxTGYLI3THVcyD5TuPz4T1fE9gsuogu01YMd4o1lADZR5+q
	 ZWAfV0XAlMUuDJwav4bccd+aVg7XfTLlKUwCKTYZDaDS424qeeO0jz+xCIkw84pkILJSf
	 ZTRubGdu3pwzZGATyyhb1X2mS7qoISV6K2Gdhaigkwfe3Nt2llzvLJLYiIXTQ7NSnRCAQ
	 RCGDtTXBdDZkLw6LxqzTIOeDkHW/DPhh3W9DvS4TBhhixHlFwpULZfwdW4KX826efdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797439228;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8dbE1MOF/iXfKTX4omTo9TXtSKhDnKxNEdJpI4mnW7Q=;
	b=uKwsI2wxmtc3TNfZJYpz+gN83oxXNgz163Oqy2BNHi2j7lknzdvo2vMoEJg7V2q4VNLL
	 NE9wU7eS8MBz69UyHWQ+9yjVgBnhnnWih/EfmkBBvmxCWccnGWoueHIQK0vqb1TqYk4+F
	 e9LdRrAPIJCyEF6aVrWcvrEeYqBmP3Da5uB+41sbuqhO0WYBx4mCeEp0slErWWU3K9aih
	 EBN/fN9y5SddM70ZT36tfJHPoEMGKjWz2hNb7qTyuTsJWStqADVdKj8szSHVZto44I404
	 cpbtHh9Vvzrgnv7/mUmMN2JLvxAf0HH/pgL8rxkk6RWT5CgcmO+FYD2Y6zhU3/7PhWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CB111F01566;
	Wed, 16 Dec 2026 16:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439228;
	bh=8dbE1MOF/iXfKTX4omTo9TXtSKhDnKxNEdJpI4mnW7Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BLzpG7lAYHrBHHv9clWsZV6ZQwtBQcXJowr5E0TNnZSmLnfiRcXrFVi7BatfA8gF4
	 hB3eaqUd22yYB5coy3jm9CST10o7U2SmCx1ZgC95+0e5lFj3tgx2lWOpf6sq6dlmRB
	 d0CMznsnavafbhOeZRJJdCis0fRi7bUp4QsXSyDcdXK7Bu3HKtk6PCF1HOPp1cNGBi
	 P67QhBtm2RG2YRLR6jJ3gAz/eFb5o8X44wrxjl1c0Hwb0uWQplqvN7kiXLAxj+cJSC
	 gMnmNEi46SF7ZNm6u1grGoP0wHj+MJvMgC1Ty/7uybzpWbgLdT6fDidlRvygCYxXTc
	 lN4QHsvc4kG2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E4DE5480C;
	Wed, 16 Dec 2026 16:40:27 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:40:25 +0000
Subject: [PATCH RFC nf v2 1/2] netfilter: flowtable: expire direct flows
 with a stale source MAC
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-1-8d22e89fbdce@gmail.com>
References: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-0-8d22e89fbdce@gmail.com>
In-Reply-To: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-0-8d22e89fbdce@gmail.com>
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 syzbot@syzkaller.appspotmail.com, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797439226; l=7070;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=k8YwtookU+RoOCRnKCpSc9EjhYDgaGTqiEkBUdR/9eo=;
 b=SgT+35YjBehy0Rad219xHAInvXBcF/gB1aOa+wPCOhQP7Z2QrAo0sCaOUYs688sdPhDyQHISF
 IgqFENqZ1xtAimYtOIkEWgRUPytAIBF9UD6dU3+oBJ+n3vePLWUIihl
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Direct transmit caches the source MAC when resolving the forwarding
path. Hardware offload also uses that copy to build Ethernet rewrite
actions. An address change leaves a busy flow using the previous MAC
even after the peer updates its neighbour entry.

Remember which device supplied the source address. This can be a
bridge or VLAN device above the port used for transmission. Reuse
the unused hw_ifindex member of the route for the source ifindex.

Check both cached addresses in the existing flowtable GC walk.
Expire a flow if the source device is gone or its address differs.
This also catches a flow inserted after a concurrent address change.
A pending hardware operation can defer the check to a later walk.

This avoids waiting for GC or hardware work from a NETDEV_CHANGEADDR
notifier. Bonding can send that notification from a reclaim-capable
workqueue. The normal NETDEV_DOWN handling remains unchanged.

Fixes: 7a27f6ab4135 ("netfilter: flowtable: use dev_fill_forward_path() to obtain egress device")
Link: https://lore.kernel.org/netfilter-devel/6b2253e9.4d0c2b3a.33b95a.0002.GAE@google.com/
Tested-by: syzbot@syzkaller.appspotmail.com
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 include/net/netfilter/nf_flow_table.h |  3 ++-
 net/netfilter/nf_flow_table_core.c    |  1 +
 net/netfilter/nf_flow_table_inet.c    | 32 ++++++++++++++++++++++++++++++++
 net/netfilter/nf_flow_table_path.c    | 17 +++++++++++++----
 4 files changed, 48 insertions(+), 5 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb140..8dcfb7c27021 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -165,6 +165,7 @@ struct flow_offload_tuple {
 		};
 		struct {
 			u32		ifidx;
+			u32		src_ifidx;
 			u8		h_source[ETH_ALEN];
 			u8		h_dest[ETH_ALEN];
 		} out;
@@ -232,7 +233,7 @@ struct nf_flow_route {
 		} in;
 		struct {
 			u32			ifindex;
-			u32			hw_ifindex;
+			u32			src_ifindex;
 			u8			h_source[ETH_ALEN];
 			u8			h_dest[ETH_ALEN];
 			u8			needs_gso_segment:1;
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..6dd89d6d7c02 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -139,6 +139,7 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		memcpy(flow_tuple->out.h_source, route->tuple[dir].out.h_source,
 		       ETH_ALEN);
 		flow_tuple->out.ifidx = route->tuple[dir].out.ifindex;
+		flow_tuple->out.src_ifidx = route->tuple[dir].out.src_ifindex;
 		break;
 	case FLOW_OFFLOAD_XMIT_XFRM:
 	case FLOW_OFFLOAD_XMIT_NEIGH:
diff --git a/net/netfilter/nf_flow_table_inet.c b/net/netfilter/nf_flow_table_inet.c
index b0f199171932..5f279ee204f9 100644
--- a/net/netfilter/nf_flow_table_inet.c
+++ b/net/netfilter/nf_flow_table_inet.c
@@ -7,6 +7,8 @@
 #include <net/netfilter/nf_flow_table.h>
 #include <net/netfilter/nf_tables.h>
 #include <linux/if_vlan.h>
+#include <linux/etherdevice.h>
+#include <net/netfilter/nf_conntrack.h>
 
 static unsigned int
 nf_flow_offload_inet_hook(void *priv, struct sk_buff *skb,
@@ -65,9 +67,37 @@ static int nf_flow_rule_route_inet(struct net *net,
 	return err;
 }
 
+/* Direct transmit can take its source address from an upper device.
+ * Check both directions during the regular RCU-protected GC walk.
+ */
+static bool nf_flow_src_mac_changed(const struct flow_offload *flow)
+{
+	const struct flow_offload_tuple *tuple;
+	const struct net_device *dev;
+	int dir;
+
+	if (test_bit(NF_FLOW_TEARDOWN, &flow->flags))
+		return false;
+
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		tuple = &flow->tuplehash[dir].tuple;
+		if (tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+
+		dev = dev_get_by_index_rcu(nf_ct_net(flow->ct),
+					   tuple->out.src_ifidx);
+		if (!dev ||
+		    !ether_addr_equal(tuple->out.h_source, dev->dev_addr))
+			return true;
+	}
+
+	return false;
+}
+
 static struct nf_flowtable_type flowtable_inet = {
 	.family		= NFPROTO_INET,
 	.init		= nf_flow_table_init,
+	.gc		= nf_flow_src_mac_changed,
 	.setup		= nf_flow_table_offload_setup,
 	.action		= nf_flow_rule_route_inet,
 	.free		= nf_flow_table_free,
@@ -78,6 +108,7 @@ static struct nf_flowtable_type flowtable_inet = {
 static struct nf_flowtable_type flowtable_ipv4 = {
 	.family		= NFPROTO_IPV4,
 	.init		= nf_flow_table_init,
+	.gc		= nf_flow_src_mac_changed,
 	.setup		= nf_flow_table_offload_setup,
 	.action		= nf_flow_rule_route_ipv4,
 	.free		= nf_flow_table_free,
@@ -88,6 +119,7 @@ static struct nf_flowtable_type flowtable_ipv4 = {
 static struct nf_flowtable_type flowtable_ipv6 = {
 	.family		= NFPROTO_IPV6,
 	.init		= nf_flow_table_init,
+	.gc		= nf_flow_src_mac_changed,
 	.setup		= nf_flow_table_offload_setup,
 	.action		= nf_flow_rule_route_ipv6,
 	.free		= nf_flow_table_free,
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 841f099434d9..bc1191e166fd 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -93,12 +93,22 @@ struct nft_forward_info {
 	struct dst_entry *tun_dst;
 	u8 num_tuns;
 	u8 ingress_vlans;
+	int src_ifindex;
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
 	enum flow_offload_xmit_type xmit_type;
 };
 
+static void nft_flow_set_src_dev(struct nft_forward_info *info,
+				 const struct net_device *dev)
+{
+	if (is_zero_ether_addr(info->h_source)) {
+		memcpy(info->h_source, dev->dev_addr, ETH_ALEN);
+		info->src_ifindex = dev->ifindex;
+	}
+}
+
 static bool nft_flowtable_find_dev(const struct net_device *dev,
 				   struct nft_flowtable *ft);
 
@@ -121,8 +131,7 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 		case DEV_PATH_PPPOE:
 		case DEV_PATH_TUN:
 			info->dev = path->dev;
-			if (is_zero_ether_addr(info->h_source))
-				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
+			nft_flow_set_src_dev(info, path->dev);
 
 			if (path->type == DEV_PATH_ETHERNET ||
 			    path->type == DEV_PATH_IEEE80211 ||
@@ -157,8 +166,7 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			}
 			break;
 		case DEV_PATH_BRIDGE:
-			if (is_zero_ether_addr(info->h_source))
-				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
+			nft_flow_set_src_dev(info, path->dev);
 
 			switch (path->bridge.vlan_mode) {
 			case DEV_PATH_BR_VLAN_UNTAG_HW:
@@ -260,6 +268,7 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
+		route->tuple[dir].out.src_ifindex = info.src_ifindex;
 		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
 		route->tuple[dir].xmit_type = info.xmit_type;

-- 
2.53.0


