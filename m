Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364199;
	b=dnuj13FHF0N0VyZCsGAuJy+C/vqfXsrZRJAChGBOuKbDEJOosQeupiQl8JTE1sgQfon2
	 OJlLx8KIYWZMaLdJd8g1MA27VYEsjxPcdchV5SROUic4yqUswBAPjiL5FyD2kEgVItSr6
	 Bnz58pZeEbEnjZj2JbbofSssojfgJM3mFaOAphZq62mjIdI3w/68SavXOLuvgHR+QnU8/
	 K3niuxJ9n9zguzTAo8ub6faepN06wmjNjgb1K5GO+z708jlvOkO0QzpnOC1uUx2eveIeF
	 UHu4QIaNK2ME7OH8dqufJs9L20ty7hbiMUO4tDolw8eoboVDBmaFl0Z6VHMReNeqQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364199;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=PJek0YxNoT3htyYwU0v0Za6N7f/e/HI0d3c5nlZuQaQ=;
	b=vsxBSRvf6Wf1M0sbgUb8S1cUWEc71XjkpxQEEWWCAWeifxBH56dTHtNdYhe4X4P5FYJB
	 aq9FsSkhctE1kKy3C3pakgq+Ipw1FEbglAyGN+GkNYKQ+bSK6SlQufEe0n+n3/cUrCxZ1
	 Smb8VDD0iIDcvWlgpJiSjxs85/Zwtot/Onn9jDNub1yWcS5sVWigmHOUH62DsWp4BitLG
	 5HPexYj4tSYS1bn7eVxvx2bkUgu6MSvpL4yDU9mveU+gXaS2rphor0ihCWw3VwyqZzuIC
	 c85K0Z91Ct808HqQXbTXcSP3Y+FJc9BolD9+G6e9d03gb++N6JasIBxzM3JmFx3AKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=hUo6Cqea;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1196A606A31F
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1196A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=hUo6Cqea
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797364196;
	bh=PJek0YxNoT3htyYwU0v0Za6N7f/e/HI0d3c5nlZuQaQ=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=hUo6Cqea2YCR7mXNVD6WLuBteiuAjtNneP6O5Y/nr2nnUGYiLx3RT3K3+N4abR7zX
	 wBs0QREUhIqsZ+FTTXUIyrstj9cszQBjkLkvT/m/PKydZfFfYMEPP2EB6bmGoZl1A9
	 iCNekJCtRTh4EiNoT9jdmiD+LMvIrDfpG2TYya+kZdq1EYgBcmF/1VQJTp9PA/L81u
	 WZHFWeHVGiy5iCRXCG5XorjcpncGVUCnoTWbZ1RWszTLpyqKAuq1CjwafeDDUMyaj4
	 ubaDtmfaU6JLkZR0vM28YnmKAQrLEHENtVZFttm8HK2TvHfQ74ay5A/WdkWhQrAPYu
	 XPHyCH1GBKrQw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id A127F600A1
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 20:49:56 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v13 3/4] netfilter: flowtable: cache destination hw address for XMIT_NEIGH type
Date: Tue, 15 Dec 2026 20:49:50 +0100
Message-ID: <20261215194951.3116937-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215194951.3116937-1-pablo@netfilter.org>
References: <20261215194951.3116937-1-pablo@netfilter.org>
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

Since commit b5964aac51e0 ("netfilter: flowtable: consolidate xmit
path"), a flow offloaded with FLOW_OFFLOAD_XMIT_NEIGH keeps being
forwarded with destination MAC 00:00:00:00:00:00 after the next hop's
neighbour entry has been removed. Nothing resolves the next hop again,
so the flow stays black-holed for as long as it keeps sending.

Cache the destination hw address in the flow entry, just like
XMIT_DIRECT does. Use the flowtable GC to validate that there is a
neighbour entry that is still valid. Otherwise, if the neighbour entry
is stale, trigger a probe.

When setting up the fastpath, do not set xmit.h_dest if device is does
not have a ETH_ALEN hardware address or it is zero. Skip check the stale
neighbour check for devices for IFF_NOARP devices.

Fixes: b5964aac51e0 ("netfilter: flowtable: consolidate xmit path")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v13: use IFF_NOARP to skip neighbour lookup and disable needs_dest flag.

 include/net/netfilter/nf_flow_table.h |   6 +-
 net/ipv4/ipip.c                       |  27 ++++++
 net/ipv6/ip6_tunnel.c                 |  52 +++++++++---
 net/netfilter/nf_flow_table_core.c    | 115 +++++++++++++++++++++++++-
 net/netfilter/nf_flow_table_ip.c      |  45 +++-------
 net/netfilter/nf_flow_table_path.c    |  23 +++++-
 6 files changed, 217 insertions(+), 51 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 61ac43b17dc9..f3ff3d8024c5 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -154,7 +154,8 @@ struct flow_offload_tuple {
 					encap_num:2,
 					needs_gso_segment:1,
 					tun_num:2,
-					in_vlan_ingress:2;
+					in_vlan_ingress:2,
+					needs_dest:1;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -232,7 +233,8 @@ struct nf_flow_route {
 			u32			hw_ifindex;
 			u8			h_source[ETH_ALEN];
 			u8			h_dest[ETH_ALEN];
-			u8			needs_gso_segment:1;
+			u8			needs_gso_segment:1,
+						needs_dest:1;
 		} out;
 		enum flow_offload_xmit_type	xmit_type;
 	} tuple[FLOW_OFFLOAD_DIR_MAX];
diff --git a/net/ipv4/ipip.c b/net/ipv4/ipip.c
index 15189e1fa068..c4ae5796c241 100644
--- a/net/ipv4/ipip.c
+++ b/net/ipv4/ipip.c
@@ -358,6 +358,8 @@ static int ipip_fill_forward_path(struct net_device_path_ctx *ctx,
 {
 	struct ip_tunnel *tunnel = netdev_priv(ctx->dev);
 	const struct iphdr *tiph = &tunnel->parms.iph;
+	struct net_device *dev;
+	struct neighbour *n;
 	struct rtable *rt;
 
 	if (ctx->ether_type != cpu_to_be16(ETH_P_IP))
@@ -375,6 +377,31 @@ static int ipip_fill_forward_path(struct net_device_path_ctx *ctx,
 	if (IS_ERR(rt))
 		return PTR_ERR(rt);
 
+	dev = dst_dev_rcu(&rt->dst);
+	if (READ_ONCE(dev->flags) & IFF_NOARP)
+		goto skip;
+
+	n = __ipv4_neigh_lookup_noref(dev, (__force u32)rt_nexthop(rt, tiph->daddr));
+	if (!n) {
+		ip_rt_put(rt);
+		return -ENOENT;
+	}
+
+	read_lock_bh(&n->lock);
+	if (!(READ_ONCE(n->nud_state) & NUD_VALID)) {
+		read_unlock_bh(&n->lock);
+		ip_rt_put(rt);
+		return -ENOENT;
+	}
+
+	if (n->dev->addr_len != ETH_ALEN) {
+		read_unlock_bh(&n->lock);
+		ip_rt_put(rt);
+		return -ENOENT;
+	}
+	memcpy(ctx->daddr, n->ha, n->dev->addr_len);
+	read_unlock_bh(&n->lock);
+skip:
 	path->type = DEV_PATH_TUN;
 	path->tun.src_v4.s_addr = tiph->saddr;
 	path->tun.dst_v4.s_addr = tiph->daddr;
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 64a184bca467..c227e5f6f529 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1840,7 +1840,10 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 				     struct net_device_path *path)
 {
 	struct ip6_tnl *t = netdev_priv(ctx->dev);
+	const struct rt6_info *rt;
+	struct net_device *dev;
 	struct dst_entry *dst;
+	struct neighbour *n;
 	struct flowi6 fl6;
 	int err;
 
@@ -1863,20 +1866,47 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 	fl6.flowi6_proto = 0;
 
 	dst = ip6_route_output(dev_net(ctx->dev), NULL, &fl6);
-	if (!dst->error) {
-		path->type = DEV_PATH_TUN;
-		path->tun.src_v6 = fl6.saddr;
-		path->tun.dst_v6 = fl6.daddr;
-		path->tun.inner_proto = IPPROTO_IPV6;
-		path->tun.encap_proto = AF_INET6;
-		path->tun.dst = dst;
-		path->dev = ctx->dev;
-		ctx->dev = dst->dev;
+	err = dst->error;
+	if (err) {
+		dst_release(dst);
+		return err;
 	}
 
-	err = dst->error;
-	if (err)
+	rt = container_of(dst, struct rt6_info, dst);
+	dev = dst_dev_rcu(&rt->dst);
+	if (READ_ONCE(dev->flags) & IFF_NOARP)
+		goto skip;
+
+	n = __ipv6_neigh_lookup_noref(dev, rt6_nexthop(rt, &fl6.daddr));
+	if (!n) {
 		dst_release(dst);
+		return -ENOENT;
+	}
+
+	read_lock_bh(&n->lock);
+	if (!(READ_ONCE(n->nud_state) & NUD_VALID)) {
+		read_unlock_bh(&n->lock);
+		dst_release(dst);
+		return -ENOENT;
+	}
+
+	if (n->dev->addr_len != ETH_ALEN) {
+		read_unlock_bh(&n->lock);
+		dst_release(dst);
+		return -ENOENT;
+	}
+	memcpy(ctx->daddr, n->ha, n->dev->addr_len);
+	read_unlock_bh(&n->lock);
+skip:
+	path->type = DEV_PATH_TUN;
+	path->tun.src_v6 = fl6.saddr;
+	path->tun.dst_v6 = fl6.daddr;
+	path->tun.inner_proto = IPPROTO_IPV6;
+	path->tun.encap_proto = AF_INET6;
+	path->tun.dst = dst;
+	path->dev = ctx->dev;
+
+	ctx->dev = dst->dev;
 
 	return err;
 }
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 141ab0a7769c..76c765a32353 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -5,6 +5,7 @@
 #include <linux/netfilter.h>
 #include <linux/rhashtable.h>
 #include <linux/netdevice.h>
+#include <linux/etherdevice.h>
 #include <net/ip.h>
 #include <net/ip6_route.h>
 #include <net/netfilter/nf_tables.h>
@@ -140,8 +141,14 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		       ETH_ALEN);
 		flow_tuple->out.ifidx = route->tuple[dir].out.ifindex;
 		break;
-	case FLOW_OFFLOAD_XMIT_XFRM:
 	case FLOW_OFFLOAD_XMIT_NEIGH:
+		flow_tuple->needs_dest = route->tuple[dir].out.needs_dest;
+		if (route->tuple[dir].out.needs_dest) {
+			memcpy(flow_tuple->out.h_dest,
+			       route->tuple[dir].out.h_dest, ETH_ALEN);
+		}
+		fallthrough;
+	case FLOW_OFFLOAD_XMIT_XFRM:
 		flow_tuple->out.ifidx = route->tuple[dir].out.ifindex;
 		flow_tuple->dst_cache = dst;
 		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
@@ -573,6 +580,108 @@ static void nf_flow_table_extend_ct_timeout(struct nf_conn *ct)
 	nf_ct_put(ct);
 }
 
+static inline bool nf_flow_dst_check_neigh(struct flow_offload *flow, int dir)
+{
+	struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+	struct flow_offload_tuple *other_tuple;
+	unsigned char ha[ETH_ALEN];
+	struct net_device *dev;
+	struct neighbour *n;
+	u8 state;
+	bool ret;
+
+	if (!dst_check(tuple->dst_cache, tuple->dst_cookie))
+		return false;
+
+	/* non-Ethernet device, skip check. */
+	if (!tuple->needs_dest)
+		return true;
+
+	other_tuple = &flow->tuplehash[!dir].tuple;
+
+	switch (other_tuple->l3proto) {
+	case NFPROTO_IPV4: {
+		const struct rtable *rt;
+		__be32 daddr;
+
+		if (other_tuple->tun_num)
+			daddr = other_tuple->tun.src_v4.s_addr;
+		else
+			daddr = other_tuple->src_v4.s_addr;
+
+		rt = container_of(tuple->dst_cache, struct rtable, dst);
+		dev = dst_dev_rcu(&rt->dst);
+		n = __ipv4_neigh_lookup_noref(dev, (__force u32)rt_nexthop(rt, daddr));
+		break;
+	}
+	case NFPROTO_IPV6: {
+		const struct rt6_info *rt6;
+		const void *daddr;
+
+		if (other_tuple->tun_num)
+			daddr = &other_tuple->tun.src_v6;
+		else
+			daddr = &other_tuple->src_v6;
+
+		rt6 = container_of(tuple->dst_cache, struct rt6_info, dst);
+		dev = dst_dev_rcu(&rt6->dst);
+		n = __ipv6_neigh_lookup_noref(dev, rt6_nexthop(rt6, daddr));
+		break;
+	default:
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return false;
+	}
+	}
+
+	if (!n)
+		return false;
+
+	if (n->dev->addr_len != ETH_ALEN)
+		return false;
+
+	neigh_ha_snapshot(ha, n, n->dev);
+
+	state = READ_ONCE(n->nud_state);
+	if (state & NUD_VALID) {
+		if (ether_addr_equal_unaligned(ha, tuple->out.h_dest))
+			ret = true;
+		else
+			ret = false;
+
+		if (state & NUD_STALE)
+			neigh_event_send(n, NULL);
+	} else {
+		ret = false;
+	}
+
+	return ret;
+}
+
+static inline bool nf_flow_dst_check_gc(struct flow_offload *flow, int dir)
+{
+	struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+
+	switch (tuple->xmit_type) {
+	case FLOW_OFFLOAD_XMIT_NEIGH:
+		return nf_flow_dst_check_neigh(flow, dir);
+	case FLOW_OFFLOAD_XMIT_XFRM:
+		if (!dst_check(tuple->dst_cache, tuple->dst_cookie))
+			return false;
+
+		return true;
+	case FLOW_OFFLOAD_XMIT_DIRECT:
+		if (tuple->dst_cache &&
+		    !dst_check(tuple->dst_cache, tuple->dst_cookie))
+			return false;
+
+		return true;
+	default:
+		break;
+	}
+
+	return false;
+}
+
 static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 				    struct flow_offload *flow, void *data)
 {
@@ -585,8 +694,8 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 	if (!teardown) {
 		if (nf_flow_has_expired(flow) ||
 		    nf_ct_is_dying(flow->ct) ||
-		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
-		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
+		    !nf_flow_dst_check_gc(flow, FLOW_OFFLOAD_DIR_ORIGINAL) ||
+		    !nf_flow_dst_check_gc(flow, FLOW_OFFLOAD_DIR_REPLY) ||
 		    nf_flow_custom_gc(flow_table, flow)) {
 			flow_offload_teardown(flow);
 			teardown = true;
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 115c54ad4633..6cbbf58a3b5e 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -590,8 +590,7 @@ static int nf_flow_pppoe_push(struct sk_buff *skb, u16 id,
 
 static int nf_flow_tunnel_ip_push(struct net *net, struct sk_buff *skb,
 				  struct flow_offload_tuple *tuple,
-				  struct dst_entry *dst,
-				  union nf_inet_addr **ip_addr)
+				  struct dst_entry *dst)
 {
 	__be16 frag_off = 0;
 	struct iphdr *iph;
@@ -651,15 +650,12 @@ static int nf_flow_tunnel_ip_push(struct net *net, struct sk_buff *skb,
 	__ip_select_ident(net, iph, skb_shinfo(skb)->gso_segs ?: 1);
 	ip_send_check(iph);
 
-	*ip_addr = (union nf_inet_addr *)&tuple->tun.src_v4;
-
 	return 0;
 }
 
 static int nf_flow_tunnel_ip6_push(struct net *net, struct sk_buff *skb,
 				   struct flow_offload_tuple *tuple,
-				   struct dst_entry *dst,
-				   union nf_inet_addr **ip_addr)
+				   struct dst_entry *dst)
 {
 	struct flowi6 fl6 = {
 		.daddr = tuple->tun.src_v6,
@@ -718,21 +714,18 @@ static int nf_flow_tunnel_ip6_push(struct net *net, struct sk_buff *skb,
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(*ip6h));
 	IP6CB(skb)->nhoff = offsetof(struct ipv6hdr, nexthdr);
 
-	*ip_addr = (union nf_inet_addr *)&tuple->tun.src_v6;
-
 	return 0;
 }
 
 static int nf_flow_tunnel_push(struct net *net, struct sk_buff *skb,
 			       struct flow_offload_tuple *tuple,
-			       struct dst_entry *dst,
-			       union nf_inet_addr **ip_addr)
+			       struct dst_entry *dst)
 {
 	switch (tuple->tun.encap_proto) {
 	case AF_INET:
-		return nf_flow_tunnel_ip_push(net, skb, tuple, dst, ip_addr);
+		return nf_flow_tunnel_ip_push(net, skb, tuple, dst);
 	case AF_INET6:
-		return nf_flow_tunnel_ip6_push(net, skb, tuple, dst, ip_addr);
+		return nf_flow_tunnel_ip6_push(net, skb, tuple, dst);
 	default:
 		return 0;
 	}
@@ -842,9 +835,7 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 	struct flow_offload_tuple *other_tuple;
 	enum flow_offload_tuple_dir dir;
 	struct nf_flow_xmit xmit = {};
-	union nf_inet_addr *ip_addr;
 	struct flow_offload *flow;
-	struct neighbour *neigh;
 	struct rtable *rt;
 
 	if (unlikely(tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_XFRM)) {
@@ -858,10 +849,9 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 	other_tuple = &flow->tuplehash[!dir].tuple;
-	ip_addr = (union nf_inet_addr *)&other_tuple->src_v4;
 
 	if (nf_flow_tunnel_push(state->net, skb, other_tuple,
-				tuplehash->tuple.dst_cache, &ip_addr) < 0)
+				tuplehash->tuple.dst_cache) < 0)
 		return NF_DROP;
 
 	switch (tuplehash->tuple.xmit_type) {
@@ -872,12 +862,9 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
-		neigh = ip_neigh_gw4(rt->dst.dev, rt_nexthop(rt, ip_addr->ip));
-		if (IS_ERR(neigh)) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
-		xmit.dest = neigh->ha;
+		if (tuplehash->tuple.needs_dest)
+			xmit.dest = tuplehash->tuple.out.h_dest;
+
 		skb_dst_drop(skb);
 		skb_dst_set_noref(skb, &rt->dst);
 		break;
@@ -1171,9 +1158,7 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 	struct flow_offload_tuple *other_tuple;
 	enum flow_offload_tuple_dir dir;
 	struct nf_flow_xmit xmit = {};
-	union nf_inet_addr *ip_addr;
 	struct flow_offload *flow;
-	struct neighbour *neigh;
 	struct rt6_info *rt;
 
 	if (unlikely(tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_XFRM)) {
@@ -1187,10 +1172,9 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 	other_tuple = &flow->tuplehash[!dir].tuple;
-	ip_addr = (union nf_inet_addr *)&other_tuple->src_v6;
 
 	if (nf_flow_tunnel_push(state->net, skb, other_tuple,
-				tuplehash->tuple.dst_cache, &ip_addr) < 0)
+				tuplehash->tuple.dst_cache) < 0)
 		return NF_DROP;
 
 	switch (tuplehash->tuple.xmit_type) {
@@ -1201,12 +1185,9 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
-		neigh = ip_neigh_gw6(rt->dst.dev, rt6_nexthop(rt, &ip_addr->in6));
-		if (IS_ERR(neigh)) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
-		xmit.dest = neigh->ha;
+		if (tuplehash->tuple.needs_dest)
+			xmit.dest = tuplehash->tuple.out.h_dest;
+
 		skb_dst_drop(skb);
 		skb_dst_set_noref(skb, &rt->dst);
 		break;
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 841f099434d9..f09d7346d5cc 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -57,6 +57,7 @@ static int nft_dev_fill_forward_path(const struct dst_entry *dst_cache,
 	};
 	struct neighbour *n;
 	u8 nud_state;
+	int ret;
 
 	if (!nft_is_valid_ether_device(dev)) {
 		eth_zero_addr(ha);
@@ -79,7 +80,14 @@ static int nft_dev_fill_forward_path(const struct dst_entry *dst_cache,
 out:
 	ether_addr_copy(ctx.daddr, ha);
 
-	return dev_fill_forward_path(&ctx, stack);
+	ret = dev_fill_forward_path(&ctx, stack);
+	if (ret < 0)
+		return -1;
+
+	if (memcmp(ctx.daddr, ha, ETH_ALEN))
+		ether_addr_copy(ha, ctx.daddr);
+
+	return ret;
 }
 
 struct nft_forward_info {
@@ -95,6 +103,7 @@ struct nft_forward_info {
 	u8 ingress_vlans;
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
+	bool needs_dest;
 	bool needs_gso_segment;
 	enum flow_offload_xmit_type xmit_type;
 };
@@ -198,6 +207,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 	if (!nft_flowtable_find_dev(info->dev, ft))
 		goto err_out;
 
+	if (READ_ONCE(info->dev->flags) & IFF_NOARP)
+		info->needs_dest = false;
+
 	return 0;
 err_out:
 	dev_fill_forward_path_release(stack);
@@ -230,7 +242,9 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 {
 	const struct dst_entry *dst = route->tuple[dir].dst;
 	struct net_device_path_stack stack;
-	struct nft_forward_info info = {};
+	struct nft_forward_info info = {
+		.needs_dest	= true,
+	};
 	unsigned char ha[ETH_ALEN];
 	int i;
 
@@ -259,9 +273,12 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	route->tuple[!dir].in.num_encaps = info.num_encaps;
 	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
+	route->tuple[dir].out.needs_dest = info.needs_dest;
+	if (info.needs_dest)
+		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
+
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
 		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
-		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
 		route->tuple[dir].xmit_type = info.xmit_type;
 	}
 	route->tuple[dir].out.needs_gso_segment = info.needs_gso_segment;
-- 
2.47.3

