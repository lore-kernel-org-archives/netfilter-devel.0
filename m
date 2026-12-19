Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797683377;
	b=tbQ/W+2eKWig0V01LRmjwcEPW+K8Xw4xbS+SbaPcwlBh2qzxIImfE6H+n7KmxmlbZZ2j
	 p5q693T4wu8AZoVEFuzfpfdMawg4riYPb27iehEcP+P36cOh2f4VVul/2XLLolg+etDQS
	 I8mWh1Jhxeh8cBsGitikTW37OfpJuKsy1KeUmK6nYo5nefbcsDO1opM6N40eJ+8YIFu2v
	 vjqDdOKReI6Ivpk4b1CYii7n5BlJnShovhdGIilIi4GU90vI2sNpyuQq70hMSyAO/XqJc
	 XbmsfrXZEHTJhnCIzQ58tUddBwyuXOaqP8vphgL2Z0HSXrPlSSV7qrxhdmP8poFx+zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683377;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H8DnHIhqIMRvMWXmAmU9shhuYQ2G04zdRkLWnxDQ8d0=;
	b=JlCdm2NUFur46LX2jFf9f1G+VVNM/4rpRjVAXHNBRIhxEpgbJqIpupSgt91PMmqg7ucc
	 MRSjSgquE76YZX2w3rG5TTrevbdI6FP+XRB0Cqr5q/kDEQoSwN4bOT1UzSDuBr4d4muEa
	 erhD8YT+N+QGFPGkDK7Y7PZ+oKeygHlU/MWV5pV+e1BQmB6Wdg7X0tgr+s0HI5Tj7BCz7
	 FFaEu6eD4rXY1B/PDe57zcrS2Xsaxq+xE7UBTyby6rnL1+6lgb3tzS9WeyGL1QwGMd72y
	 I+ZaktpFEgEmmIbHAFFurBSphf0iok+gFmQDNNm9kzJRQllt2w1+eGPdqaH8Jk83nmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTF5buh9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E70606A338;
	Sat, 19 Dec 2026 12:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTF5buh9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797683377;
	b=XOzK2C4Sjgl1R/GwqVjXzUJW5nZ5iCqLjszg4MAIYaQzSUziyiJbVa+39MUep8DKoq5P
	 JoL3ijWkr0DMc4ewUlMQ+j4qlG3JCD6Tj2i9citFWJn7P5eStnVGer2NoNg9czp3Tim2d
	 zjMF9RmEElX2LZqvabrknNIoovRWy9iZUaBkYE7osvbREsUKXk2n9EqcGFms64cyxxENT
	 o3RnYzyoY7nkxgtIScKR3e0lQ3kXHnWHlPYtYHFMLtefTeJyS9vo+KVMD2aC2wlsfsuXI
	 8neTeQ41hvmbJwVPNsLKpenBaF37wDuANMcxwfsS5KTzxCfgWmD7otqwSibvec3cyWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797683377;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H8DnHIhqIMRvMWXmAmU9shhuYQ2G04zdRkLWnxDQ8d0=;
	b=RHzW/egF09MYcTwAXhTM4XvR7ke22B9EUIzVnXIjNbBuJa155eAg5X63PqMlf/LrW+aS
	 VfVXyp9BIHy1e5tjXMm4ol25GgqN+zQNG0d1UeaW6oOTb1Pbw+ejoxYnrGbLbXrpXwtR1
	 X2eTc3cXdm1wULOCYgJkRtZCE6U6U4wg0BQBbkrthWstvrJwM6+8AhfI8RLN6HpOeU3XF
	 2qosIdaNS8XaIaQvd43HjDaGv8wjotu0Vf1PwtslOqRuYLJqAanTv9aG8QIFEU3M2MNUL
	 IXIpQyRU8d/t6v8IaAT+PP1zwbv7HQCOhwnkTPDS7aZNB8Bs1iKPGP/cnuaG/w79DeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46DD01F000DA;
	Sat, 19 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797683377;
	bh=H8DnHIhqIMRvMWXmAmU9shhuYQ2G04zdRkLWnxDQ8d0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eTF5buh96POlxoKjoRuzS/6Cd0HLZ3hYkauj9RU1ro8OzzTQQwhFT6PGu3HswvQmR
	 T0ijLYqAFXLNC3w0kJsiiLNMJqLiUHyqyn921epuzyqsL3zkicDvJWv2vUZhE2zWoR
	 b24I6ohLaoL2E6ywLddOdY/tU7N3qjRBDDet/SGSoRtbfQXT8pxV2dH0P4QoPgQGNQ
	 Np3QigbvLi5FdSC6JFmUcMjV93JlflW0XhBUASr3WanemXSQbp7RyKath8Y/o365pQ
	 7DhQxiT9MaHairyshjJP5XvfRlXLbMSXCKPaXhiNfE5mfAGNVW3zljZjWtVtYHE3qD
	 3eIprIz6Ler6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C837655891;
	Sat, 19 Dec 2026 12:29:35 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:29:33 +0000
Subject: [PATCH RFC nf-next v4 1/2] netfilter: flowtable: expire direct
 flows with a stale source MAC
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
Message-Id: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-1-2a13a3149ca8@gmail.com>
References: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-0-2a13a3149ca8@gmail.com>
In-Reply-To: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-0-2a13a3149ca8@gmail.com>
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 syzbot@syzkaller.appspotmail.com, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797683374; l=12191;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=bNh09tAqBcdXLb6Z5IPfOcpjhmb52dRX8A8BpdlMJ3M=;
 b=Hh7pYu0jrI9vvrk7v6vjXYiPgnQDTr9mwo43CNevdmKVyYGLrfsxzsOVMirRBVzO0s71zAXEw
 mF9RDXBfnCPBjPFIBerISjygErvZjiCwMHl7CVa5S5YQRAIqSkg5ePy
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Direct transmit caches the source address when resolving the forwarding
path. Hardware offload uses the same address for its rewrite actions. A
busy flow can keep using a bridge's old address after the peer updates
its neighbour entry.

Record the first Ethernet device in the forwarding path and its ifindex
for each direct transmit direction. Reject paths whose source device is
outside the flowtable's network namespace. A per-net generation advances
when an Ethernet device changes address or unregisters while flowtables
are active. Place the generation beside fields already changed by netdev
events. Sample it before resolving the route and once per GC pass. When
it differs, check both direct sources under RCU and tear down a stale
flow. Skip device lookups for unchanged generations and non-direct flows.

The notifier only updates the generation. The flow may continue using
its old source address until GC and hardware teardown complete.

The accompanying selftest reproduces the stale source on the base tree.
With this change, the test and the WE826-T2 IPv4 and IPv6 forwarding
checks pass. OpenAI Codex (GPT-6) assisted with the code and tests.

Fixes: 7a27f6ab4135 ("netfilter: flowtable: use dev_fill_forward_path() to obtain egress device")
Link: https://lore.kernel.org/netfilter-devel/6b2253e9.4d0c2b3a.33b95a.0002.GAE@google.com/
Tested-by: syzbot@syzkaller.appspotmail.com
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 include/net/net_namespace.h           |  3 +++
 include/net/netfilter/nf_flow_table.h |  4 ++-
 include/net/netns/flow_table.h        |  3 +++
 net/netfilter/nf_flow_table_core.c    | 48 ++++++++++++++++++++++++++++++++---
 net/netfilter/nf_flow_table_path.c    | 20 +++++++++++----
 net/netfilter/nf_tables_api.c         | 10 ++++++++
 net/netfilter/nft_flow_offload.c      |  7 +++++
 7 files changed, 86 insertions(+), 9 deletions(-)

diff --git a/include/net/net_namespace.h b/include/net/net_namespace.h
index 4a4d72080acd..5279e5ab6f1e 100644
--- a/include/net/net_namespace.h
+++ b/include/net/net_namespace.h
@@ -72,6 +72,9 @@ struct net {
 
 	unsigned int		dev_base_seq;	/* protected by rtnl_mutex */
 	atomic_t		dev_mc_genid;	/* dev->mc membership changes */
+#if IS_ENABLED(CONFIG_NF_FLOW_TABLE)
+	atomic_t		flow_src_genid;
+#endif
 	atomic_t		dev_unreg_pending; /* devices in netdev_run_todo() */
 	u32			ifindex;
 
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 7cdd8f7256ba..1a54697a349c 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -200,6 +200,8 @@ struct flow_offload {
 	u16					type;
 	u32					timeout;
 	struct rcu_head				rcu_head;
+	u32					src_ifindex[FLOW_OFFLOAD_DIR_MAX];
+	u32					src_genid;
 };
 
 #define NF_FLOW_TIMEOUT (30 * HZ)
@@ -228,7 +230,7 @@ struct nf_flow_route {
 		} in;
 		struct {
 			u32			ifindex;
-			u32			hw_ifindex;
+			u32			src_ifindex;
 			u8			h_source[ETH_ALEN];
 			u8			h_dest[ETH_ALEN];
 			u8			needs_gso_segment:1;
diff --git a/include/net/netns/flow_table.h b/include/net/netns/flow_table.h
index 1c5fc657e267..7740cf92dc3b 100644
--- a/include/net/netns/flow_table.h
+++ b/include/net/netns/flow_table.h
@@ -2,6 +2,8 @@
 #ifndef __NETNS_FLOW_TABLE_H
 #define __NETNS_FLOW_TABLE_H
 
+#include <linux/types.h>
+
 struct nf_flow_table_stat {
 	unsigned int count_wq_add;
 	unsigned int count_wq_del;
@@ -10,5 +12,6 @@ struct nf_flow_table_stat {
 
 struct netns_ft {
 	struct nf_flow_table_stat __percpu *stat;
+	atomic_t users;
 };
 #endif
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 6fe49199b2c2..f982ba9f8f3a 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -1,4 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <linux/atomic.h>
+#include <linux/etherdevice.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/module.h>
@@ -134,6 +136,7 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		} else {
 			dst_release(dst);
 		}
+		flow->src_ifindex[dir] = route->tuple[dir].out.src_ifindex;
 		memcpy(flow_tuple->out.h_dest, route->tuple[dir].out.h_dest,
 		       ETH_ALEN);
 		memcpy(flow_tuple->out.h_source, route->tuple[dir].out.h_source,
@@ -466,9 +469,43 @@ nf_flow_table_iterate(struct nf_flowtable *flow_table,
 	return err;
 }
 
+static bool nf_flow_src_mac_changed(struct flow_offload *flow, u32 genid)
+{
+	struct net *net = nf_ct_net(flow->ct);
+	const struct flow_offload_tuple *tuple;
+	const struct net_device *dev;
+	int dir;
+
+	if (flow->src_genid == genid ||
+	    (!flow->src_ifindex[0] && !flow->src_ifindex[1]))
+		return false;
+
+	/* A bridge or VLAN can supply the address of a lower port.
+	 * The rhashtable walk keeps the devices alive under RCU.
+	 */
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		tuple = &flow->tuplehash[dir].tuple;
+		if (tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+
+		dev = dev_get_by_index_rcu(net, flow->src_ifindex[dir]);
+		if (!dev || !ether_addr_equal(tuple->out.h_source, dev->dev_addr))
+			return true;
+	}
+
+	/* An event during the check must trigger another pass. */
+	flow->src_genid = genid;
+	return false;
+}
+
 static bool nf_flow_custom_gc(struct nf_flowtable *flow_table,
-			      const struct flow_offload *flow)
+			      struct flow_offload *flow, u32 genid)
 {
+	if (flow->type == NF_FLOW_OFFLOAD_ROUTE &&
+	    !test_bit(NF_FLOW_TEARDOWN, &flow->flags) &&
+	    nf_flow_src_mac_changed(flow, genid))
+		return true;
+
 	return flow_table->type->gc && flow_table->type->gc(flow);
 }
 
@@ -589,7 +626,7 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 		    nf_ct_is_dying(flow->ct) ||
 		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
 		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
-		    nf_flow_custom_gc(flow_table, flow)) {
+		    nf_flow_custom_gc(flow_table, flow, *(u32 *)data)) {
 			flow_offload_teardown(flow);
 			teardown = true;
 		} else {
@@ -617,7 +654,10 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 
 void nf_flow_table_gc_run(struct nf_flowtable *flow_table)
 {
-	nf_flow_table_iterate(flow_table, nf_flow_offload_gc_step, NULL);
+	struct net *net = read_pnet(&flow_table->net);
+	u32 genid = atomic_read_acquire(&net->flow_src_genid);
+
+	nf_flow_table_iterate(flow_table, nf_flow_offload_gc_step, &genid);
 }
 
 static void nf_flow_offload_work_gc(struct work_struct *work)
@@ -734,6 +774,7 @@ int nf_flow_table_init(struct nf_flowtable *flowtable)
 			   &flowtable->gc_work, HZ);
 
 	mutex_lock(&flowtable_lock);
+	atomic_inc(&read_pnet(&flowtable->net)->ft.users);
 	list_add(&flowtable->list, &flowtables);
 	mutex_unlock(&flowtable_lock);
 
@@ -800,6 +841,7 @@ void nf_flow_table_free(struct nf_flowtable *flow_table)
 {
 	mutex_lock(&flowtable_lock);
 	list_del(&flow_table->list);
+	atomic_dec(&read_pnet(&flow_table->net)->ft.users);
 	mutex_unlock(&flowtable_lock);
 
 	cancel_delayed_work_sync(&flow_table->gc_work);
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 4ca6e09c7f8e..27f0c7ce43f9 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -84,6 +84,7 @@ static int nft_dev_fill_forward_path(const struct dst_entry *dst_cache,
 
 struct nft_forward_info {
 	const struct net_device *dev;
+	const struct net_device *src_dev;
 	struct id {
 		__u16	id;
 		__be16	proto;
@@ -113,6 +114,12 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 
 	for (i = 0; i < stack->num_paths; i++) {
 		path = &stack->path[i];
+		/* The first Ethernet device supplies the source MAC. A tunnel
+		 * stores its local IP address in dev_addr instead.
+		 */
+		if (!info->src_dev && path->dev->type == ARPHRD_ETHER)
+			info->src_dev = path->dev;
+
 		switch (path->type) {
 		case DEV_PATH_ETHERNET:
 		case DEV_PATH_IEEE80211:
@@ -121,10 +128,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 		case DEV_PATH_PPPOE:
 		case DEV_PATH_TUN:
 			info->dev = path->dev;
-			/* A tunnel device has no Ethernet address: its dev_addr
-			 * is the tunnel local IP address. Take h_source from the
-			 * real link-layer device further down the path.
-			 */
 			if (path->type != DEV_PATH_TUN &&
 			    is_zero_ether_addr(info->h_source))
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
@@ -203,6 +206,12 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 	if (!nft_flowtable_find_dev(info->dev, ft))
 		goto err_out;
 
+	/* GC resolves the source ifindex in the flow's namespace. */
+	if (info->xmit_type == FLOW_OFFLOAD_XMIT_DIRECT &&
+	    (!nft_is_valid_ether_device(info->src_dev) ||
+	     !net_eq(dev_net_rcu(info->src_dev), read_pnet(&ft->data.net))))
+		goto err_out;
+
 	return 0;
 err_out:
 	dev_fill_forward_path_release(stack);
@@ -265,7 +274,8 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
-		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
+		route->tuple[dir].out.src_ifindex = info.src_dev->ifindex;
+		ether_addr_copy(route->tuple[dir].out.h_source, info.src_dev->dev_addr);
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
 		route->tuple[dir].xmit_type = info.xmit_type;
 	}
diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index bdf9d494e4e5..996255c98511 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -13,6 +13,8 @@
 #include <linux/vmalloc.h>
 #include <linux/rhashtable.h>
 #include <linux/audit.h>
+#include <linux/atomic.h>
+#include <linux/if_arp.h>
 #include <linux/netfilter.h>
 #include <linux/netfilter_ipv4.h>
 #include <linux/netfilter/nfnetlink.h>
@@ -9937,6 +9939,14 @@ static int nf_tables_flowtable_event(struct notifier_block *this,
 	int ret = NOTIFY_DONE;
 	struct net *net;
 
+#if IS_ENABLED(CONFIG_NF_FLOW_TABLE)
+	/* Publish the address change without waiting for GC from a
+	 * potentially reclaim-capable workqueue.
+	 */
+	if ((event == NETDEV_CHANGEADDR || event == NETDEV_UNREGISTER) &&
+	    dev->type == ARPHRD_ETHER && atomic_read(&dev_net(dev)->ft.users))
+		atomic_inc_return_release(&dev_net(dev)->flow_src_genid);
+#endif
 	if (event != NETDEV_REGISTER &&
 	    event != NETDEV_UNREGISTER &&
 	    event != NETDEV_CHANGENAME)
diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index 530e20c7fd45..6724866874c8 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <linux/atomic.h>
 #include <linux/etherdevice.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -64,6 +65,7 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	struct flow_offload *flow;
 	enum ip_conntrack_dir dir;
 	struct nf_conn *ct;
+	u32 src_genid;
 	int ret;
 
 	if (nft_flow_offload_skip(pkt->skb, nft_pf(pkt)))
@@ -110,6 +112,10 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (test_and_set_bit(IPS_OFFLOAD_BIT, &ct->status))
 		goto out;
 
+	/* Sample before resolving either path. A concurrent change must
+	 * be visible to GC even if the flow is inserted after the event.
+	 */
+	src_genid = atomic_read_acquire(&nf_ct_net(ct)->flow_src_genid);
 	dir = CTINFO2DIR(ctinfo);
 	if (nft_flow_route(pkt, ct, &route, dir, priv->flowtable) < 0)
 		goto err_flow_route;
@@ -118,6 +124,7 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (!flow)
 		goto err_flow_alloc;
 
+	flow->src_genid = src_genid;
 	flow_offload_route_init(flow, &route);
 	if (tcph)
 		flow_offload_ct_tcp(ct);

-- 
2.53.0


