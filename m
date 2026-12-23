Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014560;
	b=j1ZnnyYLtogOVjIMT/fLL9JMfrre8MChY266R+6+M6F73M7MYJOlPkI2Ugtp+ICHuh3E
	 rL2+ta9ojSguHX1XEYSZhVO6OD42pGKSYjRKO4Bh7J3X8OwCiMyd1+efc7Nf4uEqJP+NC
	 gocmKRkKljUTKOV2R+tYgTAm//Fnjwievncx1q5qLCYbX/Ve9dfvffP/W0j79rikjdEg5
	 srbvO6wGRh2oM8RksXrCjgSq3dE2opoVu8W1pO4ECzvwc5pQnP8D9GUpVjtKasfW7MmnP
	 /+8n/fAPPkHgPFw0ZHfydNAfY60F/tL/p80GKEAXeEwAEMvd1Uxd7S1xjNnugjyy/YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014560;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pPspJeGXJMI2xUZ/8ICiGahHa6lZPsbdBY6S11q28q8=;
	b=F0wTEDjQWpUgRY5SEHZcY59ezBNHWTjqCvhpi1H9uY+iHsaQ2YfZ96zsg/qatookkwDE
	 9crwVGAVGhZdMG0NT7X5/fnfV0z5THeFpsct5rP+v76ukfeqKQjNnaCOd6Egv9M/VzIG1
	 OHjmvHHzMIk0yXjp1Vob1SgUwS+EavMtDiQXyPXewfiKkmXc33sPxi9aSIJwLwf1iQBk2
	 2Mg0YgPWg1oGg5W/XI0jmLL8qmkLAY4133i9qyZuY4MIOoGV3VCGOMXWXMMtEj6jsU4F7
	 WM1cH1yKoi8Ga7hQhqKr9+KIqGK9BcgaUjGRfLKgDU8XDeVeK6n8ZFqCqHsnO4OPF5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="o2Hd/uln";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65E4606A339;
	Wed, 23 Dec 2026 08:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2Hd/uln
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798014560;
	b=GscS8f6ZQ/iBtLFCvrRCYEsols7Msj9i8/OB9VtmKQTb47gHO2XsyqWFubWc1pJH4W1E
	 I0K171uPeMhmvUuBnTzrX9DRQKvUMohzNaDlLdc2/PEChX6y+BF2MOOoJh0OZkqNmaBWG
	 1IhNiDRk60Cpbqg1vlpkb6wo59ddyehi7BattzYdDhmbXZT9LvR4ccsWRUNxiAmWhal/+
	 +DtD42ZvIWptmm0b1rKuufGpxZppE7rUZzolZgl3WZwCdtQkUvz9bQ+hleh5vOJqi9bTp
	 MxLMf9e8kOHy9NT5M73+POASxiT5mINxLLSgLGiZz/MLjUElIli12q0d/IgAo77ivQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014560;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pPspJeGXJMI2xUZ/8ICiGahHa6lZPsbdBY6S11q28q8=;
	b=zYkk9TxiyWlGUsgbodkS/d9FJ66woylDSEwdYgD3ZxzTPmQRdP57enIFmLFTAP1wdAkE
	 UNC8hbr0JY1RVlJP4uyQi9we0zsW9mE4SwYLCLCUGfYl9mEex5o2FLJ1ZNz7x7tRV0hqb
	 NBbapSk87wpjx9RYHyDHzcsj4jUUg9iq1MFjEoFngNHfPy0PjJR6vfA4lhE01wfAOtpnU
	 Lr+nkKva9CHbZ3XJBVzCjN3NeGgKe27NolFEQSODzOK/HE1nIlt4mMiRmiflLUSjg0F+m
	 061FBLDjSp5EDAWnfQcksRaSM+v6gGARDgAC4UGGTFyXGIhZIUQlhLd7LyFmzwoGobQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCFAB1F000DB;
	Wed, 23 Dec 2026 08:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014560;
	bh=pPspJeGXJMI2xUZ/8ICiGahHa6lZPsbdBY6S11q28q8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=o2Hd/ulnh3M/qbEzKLqXwiR6RUFgFgXyHkvCn2ODDhIUSAbbmeqKXrNmUSH/XsWMc
	 my9TadMRnP18SrSRWy4GYVl9y1JvARBsJ8LaS3hDmjb61woaz719U9jl9cc/62N2vF
	 EOFi5e3izLMSYEt710T9jS+es3hN1vP4qNvTH03/pOqxtjB5IK0WHJotHiK3JUiMpJ
	 0V857dMM33Urxnnq+iPMBbu+1j719IrZh5iJKdXDNhSsd6EWx7Prc2K+eby1vVEhqF
	 jKt41nsNw6HaeMhvqHDU00dWkGI6an2dwQAFD4qbsKFZ5Ae+f9Q/xoLo8YqggV/Lf0
	 7pF63satJhCuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EB3056E92;
	Wed, 23 Dec 2026 08:29:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 08:29:15 +0000
Subject: [PATCH RFC nf-next v5 1/2] netfilter: flowtable: expire direct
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
Message-Id: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-1-e66747d525dc@gmail.com>
References: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-0-e66747d525dc@gmail.com>
In-Reply-To: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-0-e66747d525dc@gmail.com>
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
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798014558; l=10534;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=jih3If2dogyd6TtM0KSj4OC2S9EIgDjPnI0jc7K1XeY=;
 b=re4bhLkacKtZxoZfja4NnOImLajyKHmHRUS84ylu3pLOU0WKWOIbDIDc8e/ky21OB7Z4e/jf1
 4T3rzc9x8qGCHFCRAV/R2sF9tHaNvYrgz1laN4G+msEW5AzabBtnwAY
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

Remember which Ethernet device supplied the source address for each
direct direction. Reject paths whose source device is outside the
flowtable's network namespace.

Group Ethernet address changes and unregister events by ifindex in
32 per-net generation counters. Sample the counter before copying the
address. When GC sees a different generation, look up the source under
RCU and tear down the flow if the address is stale or the device has
gone away. Collisions cause extra checks but do not invalidate flows
with matching addresses.

Keep the counters separate from adjacent cache lines. On the common
GC path use a relaxed load. Order the device lookup after a counter
change with smp_acquire__after_ctrl_dep().

Only routed flows with a recorded source need this check. Use their
conntrack namespace, keeping generic table teardown independent of
the lifetime of the namespace. The notifier does not wait for GC.
Frames can still use the old address until GC and hardware teardown
complete.

OpenAI Codex (GPT-6) assisted with the code and tests.

Fixes: 7a27f6ab4135 ("netfilter: flowtable: use dev_fill_forward_path() to obtain egress device")
Link: https://lore.kernel.org/netfilter-devel/6b2253e9.4d0c2b3a.33b95a.0002.GAE@google.com/
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 include/net/netfilter/nf_flow_table.h |  5 +++-
 include/net/netns/flow_table.h        | 14 +++++++++++
 net/netfilter/nf_flow_table_core.c    | 47 ++++++++++++++++++++++++++++++++++-
 net/netfilter/nf_flow_table_path.c    | 36 ++++++++++++++++++---------
 net/netfilter/nf_tables_api.c         | 10 ++++++++
 5 files changed, 98 insertions(+), 14 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 7cdd8f7256ba..2d8848f34e73 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -200,6 +200,8 @@ struct flow_offload {
 	u16					type;
 	u32					timeout;
 	struct rcu_head				rcu_head;
+	u32					src_ifindex[FLOW_OFFLOAD_DIR_MAX];
+	u32					src_genid[FLOW_OFFLOAD_DIR_MAX];
 };
 
 #define NF_FLOW_TIMEOUT (30 * HZ)
@@ -228,7 +230,8 @@ struct nf_flow_route {
 		} in;
 		struct {
 			u32			ifindex;
-			u32			hw_ifindex;
+			u32			src_ifindex;
+			u32			src_genid;
 			u8			h_source[ETH_ALEN];
 			u8			h_dest[ETH_ALEN];
 			u8			needs_gso_segment:1;
diff --git a/include/net/netns/flow_table.h b/include/net/netns/flow_table.h
index 1c5fc657e267..a6f1ffb554ed 100644
--- a/include/net/netns/flow_table.h
+++ b/include/net/netns/flow_table.h
@@ -2,6 +2,10 @@
 #ifndef __NETNS_FLOW_TABLE_H
 #define __NETNS_FLOW_TABLE_H
 
+#include <linux/array_size.h>
+#include <linux/cache.h>
+#include <linux/types.h>
+
 struct nf_flow_table_stat {
 	unsigned int count_wq_add;
 	unsigned int count_wq_del;
@@ -10,5 +14,15 @@ struct nf_flow_table_stat {
 
 struct netns_ft {
 	struct nf_flow_table_stat __percpu *stat;
+
+	/* Collisions only cause an extra source address check. */
+	__cacheline_group_begin_aligned(src);
+	atomic_t src_genid[32];
+	__cacheline_group_end_aligned(src);
 };
+
+static inline atomic_t *nf_flow_src_genid(struct netns_ft *ft, unsigned int ifindex)
+{
+	return &ft->src_genid[ifindex % ARRAY_SIZE(ft->src_genid)];
+}
 #endif
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 6fe49199b2c2..6f1007a92e1c 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -1,4 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <linux/atomic.h>
+#include <linux/etherdevice.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/module.h>
@@ -134,6 +136,8 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		} else {
 			dst_release(dst);
 		}
+		flow->src_ifindex[dir] = route->tuple[dir].out.src_ifindex;
+		flow->src_genid[dir] = route->tuple[dir].out.src_genid;
 		memcpy(flow_tuple->out.h_dest, route->tuple[dir].out.h_dest,
 		       ETH_ALEN);
 		memcpy(flow_tuple->out.h_source, route->tuple[dir].out.h_source,
@@ -466,9 +470,50 @@ nf_flow_table_iterate(struct nf_flowtable *flow_table,
 	return err;
 }
 
+static bool nf_flow_src_mac_changed(struct flow_offload *flow)
+{
+	const struct flow_offload_tuple *tuple;
+	const struct net_device *dev;
+	struct net *net;
+	u32 genid;
+	int dir;
+
+	/* A bridge or VLAN can supply the address of a lower port.
+	 * The rhashtable walk keeps the devices alive under RCU.
+	 */
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		u32 ifindex = flow->src_ifindex[dir];
+
+		if (!ifindex)
+			continue;
+
+		net = nf_ct_net(flow->ct);
+		genid = atomic_read(nf_flow_src_genid(&net->ft, ifindex));
+		if (genid == flow->src_genid[dir])
+			continue;
+
+		/* Pair with the notifier's release only on a change. */
+		smp_acquire__after_ctrl_dep();
+		tuple = &flow->tuplehash[dir].tuple;
+		dev = dev_get_by_index_rcu(net, ifindex);
+		if (!dev || !ether_addr_equal(tuple->out.h_source, dev->dev_addr))
+			return true;
+
+		/* Leave any event during the check for the next pass. */
+		flow->src_genid[dir] = genid;
+	}
+
+	return false;
+}
+
 static bool nf_flow_custom_gc(struct nf_flowtable *flow_table,
-			      const struct flow_offload *flow)
+			      struct flow_offload *flow)
 {
+	if (flow->type == NF_FLOW_OFFLOAD_ROUTE &&
+	    !test_bit(NF_FLOW_TEARDOWN, &flow->flags) &&
+	    nf_flow_src_mac_changed(flow))
+		return true;
+
 	return flow_table->type->gc && flow_table->type->gc(flow);
 }
 
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 4ca6e09c7f8e..6b4f764d7f68 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <linux/atomic.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
@@ -84,6 +85,7 @@ static int nft_dev_fill_forward_path(const struct dst_entry *dst_cache,
 
 struct nft_forward_info {
 	const struct net_device *dev;
+	const struct net_device *src_dev;
 	struct id {
 		__u16	id;
 		__be16	proto;
@@ -93,7 +95,6 @@ struct nft_forward_info {
 	struct dst_entry *tun_dst;
 	u8 num_tuns;
 	u8 ingress_vlans;
-	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
 	enum flow_offload_xmit_type xmit_type;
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
@@ -121,13 +128,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 		case DEV_PATH_PPPOE:
 		case DEV_PATH_TUN:
 			info->dev = path->dev;
-			/* A tunnel device has no Ethernet address: its dev_addr
-			 * is the tunnel local IP address. Take h_source from the
-			 * real link-layer device further down the path.
-			 */
-			if (path->type != DEV_PATH_TUN &&
-			    is_zero_ether_addr(info->h_source))
-				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
 			if (path->type == DEV_PATH_ETHERNET ||
 			    path->type == DEV_PATH_IEEE80211 ||
@@ -162,9 +162,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			}
 			break;
 		case DEV_PATH_BRIDGE:
-			if (is_zero_ether_addr(info->h_source))
-				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
-
 			switch (path->bridge.vlan_mode) {
 			case DEV_PATH_BR_VLAN_UNTAG_HW:
 				if (info->num_encaps == 0)
@@ -203,6 +200,12 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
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
@@ -265,7 +268,16 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
-		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
+		struct net *net = nf_ct_net(ct);
+		int ifindex = info.src_dev->ifindex;
+
+		/* Sample before copying the address so GC sees a concurrent
+		 * change even if the flow is published after the event.
+		 */
+		route->tuple[dir].out.src_ifindex = ifindex;
+		route->tuple[dir].out.src_genid =
+			atomic_read_acquire(nf_flow_src_genid(&net->ft, ifindex));
+		ether_addr_copy(route->tuple[dir].out.h_source, info.src_dev->dev_addr);
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
 		route->tuple[dir].xmit_type = info.xmit_type;
 	}
diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index bdf9d494e4e5..c795ba3e14a2 100644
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
+	    dev->type == ARPHRD_ETHER)
+		atomic_inc_return_release(nf_flow_src_genid(&dev_net(dev)->ft, dev->ifindex));
+#endif
 	if (event != NETDEV_REGISTER &&
 	    event != NETDEV_UNREGISTER &&
 	    event != NETDEV_CHANGENAME)

-- 
2.53.0


