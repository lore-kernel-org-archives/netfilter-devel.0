Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474424;
	b=3Lx/TsowgmEY+PaBwRjaKefbMaQtOgdiVD6thGRAiDYfOJPuOBgksNS5t6Xy6kxq+EIW
	 9tRgzDjTidiw/c44KURYdy9ZA98WJXFFVcsYW3pb64JTkjx43kqriJcgPkkQDQRwfX5vt
	 KsjqnCEYGWq5bR9/yPJlpiEg5dTVE6pmM6PhwVsuU7daYdb8w2tKIG9KlVFSPEWpnWz5v
	 AjwS5mW6QgR1iYXwNpZ2hh4NM27IkJG/qBrQbpMIqiJOzgkdAMOBcfpbiKZn1JS/4LK2+
	 XafOZW/kg/fjB29BPspgJaRB1xX8cxbqYIP5Fx1SHEtbnnQcp/VoGOtWn/s1w7kNW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=tpwbuXXzlG/XfYKDOdV53R3n64POvpNL1o9Zsgbz0V4=;
	b=VmWjjKpH05HsKPyNajOmzGdj5N5pLdv6DshoP+Df5Nk04tgBVMny+qylIw9aLdq4zxM0
	 bHeVLW5lK+1I3FYdEK1CX0G1VMxx33f9As6U/I0pyYWbtaj5UWHLxpPOOeD6g9kLY30jC
	 XSyZyLpq4dHPfC8vDCJE77nKDvunK4mHRk6w8+6Y8YoHCNZzmx9gd3wepqqc7o9k9jfoQ
	 BCXQ5UxBOl4tCGN8pz8PHSJZm1oV2HmqI/qgOlggaY7B34mW3op6AYT2GvGNP1073Zj9D
	 TQCAjgcKwtrprJKSb0QTwIXZuLC3YELZn23JbDr1r3EGvuFquIgqlTnESn7eLdzPB4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Q6NMGQoM;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DC2606A682
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 16:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DC2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Q6NMGQoM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798474420;
	bh=tpwbuXXzlG/XfYKDOdV53R3n64POvpNL1o9Zsgbz0V4=;
	h=From:To:Subject:Date:From;
	b=Q6NMGQoMKHB1wQl5ZVns22SServxZa8RdZTFvYSSCmU780XJ+rCjCHGYvcMXmqe6k
	 xk1irxscdc1J2TMiaXKKYbNafHYxUt2wvDzQ20i3VxRMMggEQY8GuMRdxQeDcv9Sij
	 JBFen5lBfhQcfYNuxxlNg7QE0jGPTQ7GHTGgaYti60K1T4E2/KZPjaxMnlptZ2ue+w
	 5NCaN3rpJlJdqu4IWXtkmFqwPlXY60ZlNhAM8SVllbWwCYuGfyfUT4su5rHbJK3MnG
	 g1EMVRNZwHr4j95CuNs/w9lYB7I1JXW1nLVJojXcTY+TNaQ330W3otvJQynwpZbn0P
	 S6axwqnEMsr8A==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 8FC3860377
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:13:40 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v3] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Mon, 28 Dec 2026 17:13:37 +0100
Message-ID: <20261228161337.818764-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

Flush the existing flows in hardware for a net_device removed before
flow_block unbinding happens, otherwise flows in hardware are not
released. The flow_block lock is held to prevent packet path from adding
new flows into hardware via workers while the forced flush is being
performed.

The flow_block lock critical section is extended to couple the original
and reply direction flow tuples, before this patch it was grabbed and
released on each flow tuple.

This forced flush approach temporarily disables the flowtable GC, then
it collects a batch of flows to be removed from hardware. Finally,
escape the rcu section when walking the flowtable to delete the batch of
flows from hardware in process context.

In-flight FLOW_CLS_RESTORE commands losing race will be ignored because
the flow_block has been already dismantled after the forced flush +
flow_block unbind command.

Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v3: - update nf_flow_table_gc_cleanup() instead of adding a new function:
      this function is also called from netdev event path too.
    - collect only flow that belong to the device going away.
    - hold lock while deleting the two tuples that represent the flow
      to address a possible race.

 net/netfilter/nf_flow_table_core.c    | 66 +++++++++++++++++++++------
 net/netfilter/nf_flow_table_offload.c | 20 ++++++--
 2 files changed, 68 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index a186645ae12c..8bf5ea6b355f 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -852,23 +852,63 @@ int nf_flow_table_init(struct nf_flowtable *flowtable)
 }
 EXPORT_SYMBOL_GPL(nf_flow_table_init);
 
-static void nf_flow_table_do_cleanup(struct nf_flowtable *flow_table,
-				     struct flow_offload *flow, void *data)
+#define NF_FLOW_FLUSH_BATCH	64
+
+void nf_flow_table_gc_cleanup(struct nf_flowtable *flow_table,
+			      struct net_device *dev)
 {
-	struct net_device *dev = data;
+	struct flow_offload *flows[NF_FLOW_FLUSH_BATCH];
+	struct flow_offload_tuple_rhash *tuplehash;
+	unsigned int num_flows = 0, i;
+	struct rhashtable_iter hti;
+	struct flow_offload *flow;
+
+	lockdep_assert_held(&flow_table->flow_block_lock);
+
+	cancel_delayed_work_sync(&flow_table->gc_work);
+
+	rhashtable_walk_enter(&flow_table->rhashtable, &hti);
+	rhashtable_walk_start(&hti);
+
+	while ((tuplehash = rhashtable_walk_next(&hti))) {
+		if (IS_ERR(tuplehash)) {
+			if (PTR_ERR(tuplehash) != -EAGAIN) {
+				DEBUG_NET_WARN_ON_ONCE(1);
+				break;
+			}
+			continue;
+		}
+		if (tuplehash->tuple.dir)
+			continue;
+
+		flow = container_of(tuplehash, struct flow_offload, tuplehash[0]);
 
-	if (!dev ||
-	    flow->tuplehash[0].tuple.iifidx == dev->ifindex ||
-	    flow->tuplehash[1].tuple.iifidx == dev->ifindex)
 		flow_offload_teardown(flow);
-}
 
-void nf_flow_table_gc_cleanup(struct nf_flowtable *flowtable,
-			      struct net_device *dev)
-{
-	nf_flow_table_iterate(flowtable, nf_flow_table_do_cleanup, dev);
-	flush_delayed_work(&flowtable->gc_work);
-	nf_flow_table_offload_flush(flowtable);
+		if (dev && tuplehash->tuple.iifidx != dev->ifindex)
+			continue;
+
+		if (!test_bit(NF_FLOW_HW, &flow->flags) ||
+		    test_bit(NF_FLOW_HW_DEAD, &flow->flags))
+			continue;
+
+		if (num_flows >= NF_FLOW_FLUSH_BATCH) {
+			rhashtable_walk_stop(&hti);
+			for (i = 0; i < num_flows; i++)
+				nf_flow_table_offload_purge(flow_table, flow);
+
+			rhashtable_walk_start(&hti);
+			num_flows = 0;
+		}
+		flows[num_flows++] = flow;
+	}
+	rhashtable_walk_stop(&hti);
+	rhashtable_walk_exit(&hti);
+
+	for (i = 0; i < num_flows; i++)
+		nf_flow_table_offload_purge(flow_table, flow);
+
+	queue_delayed_work(system_power_efficient_wq, &flow_table->gc_work, HZ);
 }
 
 void nf_flow_table_cleanup(struct net_device *dev)
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 41580f87ef69..f261a51b5123 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -887,7 +887,6 @@ static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
 	if (cmd == FLOW_CLS_REPLACE)
 		cls_flow.rule = flow_rule->rule;
 
-	down_read(&flowtable->flow_block_lock);
 	list_for_each_entry(block_cb, block_cb_list, list) {
 		err = block_cb->cb(TC_SETUP_CLSFLOWER, &cls_flow,
 				   block_cb->cb_priv);
@@ -896,7 +895,6 @@ static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
 
 		i++;
 	}
-	up_read(&flowtable->flow_block_lock);
 
 	if (stats)
 		memcpy(stats, &cls_flow.stats, sizeof(*stats));
@@ -1019,10 +1017,14 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
 static void flow_offload_work_handler(struct work_struct *work)
 {
 	struct flow_offload_work *offload;
+	struct nf_flowtable *flowtable;
 	struct net *net;
 
 	offload = container_of(work, struct flow_offload_work, work);
+	flowtable = offload->flowtable;
 	net = read_pnet(&offload->flowtable->net);
+
+	down_read(&flowtable->flow_block_lock);
 	switch (offload->cmd) {
 		case FLOW_CLS_REPLACE:
 			flow_offload_work_add(offload);
@@ -1039,6 +1041,8 @@ static void flow_offload_work_handler(struct work_struct *work)
 		default:
 			WARN_ON_ONCE(1);
 	}
+	up_read(&flowtable->flow_block_lock);
+
 	smp_mb__before_atomic();
 	clear_bit(NF_FLOW_PENDING, &offload->flow->flags);
 
@@ -1222,8 +1226,8 @@ static void nf_flow_table_indr_cleanup(struct flow_block_cb *block_cb)
 	struct nf_flowtable *flowtable = block_cb->indr.data;
 	struct net_device *dev = block_cb->indr.dev;
 
-	nf_flow_table_gc_cleanup(flowtable, dev);
 	down_write(&flowtable->flow_block_lock);
+	nf_flow_table_gc_cleanup(flowtable, dev);
 	list_del(&block_cb->list);
 	list_del(&block_cb->driver_list);
 	flow_block_cb_free(block_cb);
@@ -1253,9 +1257,7 @@ static int nf_flow_table_offload_cmd(struct flow_block_offload *bo,
 
 	nf_flow_table_block_offload_init(bo, dev_net(dev), cmd, flowtable,
 					 extack);
-	down_write(&flowtable->flow_block_lock);
 	err = dev->netdev_ops->ndo_setup_tc(dev, TC_SETUP_FT, bo);
-	up_write(&flowtable->flow_block_lock);
 	if (err < 0)
 		return err;
 
@@ -1273,12 +1275,20 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 	if (!nf_flowtable_hw_offload(flowtable))
 		return nf_flow_offload_xdp_setup(flowtable, dev, cmd);
 
+	down_write(&flowtable->flow_block_lock);
+
+	if (cmd == FLOW_BLOCK_UNBIND)
+		nf_flow_table_gc_cleanup(flowtable, dev);
+
 	if (dev->netdev_ops->ndo_setup_tc)
 		err = nf_flow_table_offload_cmd(&bo, flowtable, dev, cmd,
 						&extack);
 	else
 		err = nf_flow_table_indr_offload_cmd(&bo, flowtable, dev, cmd,
 						     &extack);
+
+	up_write(&flowtable->flow_block_lock);
+
 	if (err < 0)
 		return err;
 
-- 
2.47.3

