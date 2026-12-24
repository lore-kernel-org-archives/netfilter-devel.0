Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125783;
	b=1UpiB4jRRi9AfID0xtJeGWkM7LiOJsxEk1uhJI37gWaXMeElyGAqTEDqbG9VfXJA/PzS
	 eFI2B7r6IzA9hxacEg35UCkIaSzauWLtAYrTAsuJlRWfH9c6XWgomSwEENFfw4ritHUsP
	 fiWSHKp0M0JTzDW2EHnVBeTOaN/fisZEnX8yUhQcByEQWh2X8MvAAjF9OM7VDTCfaXy+T
	 FyY8BOD95fijDfb+LchdCK76EAuLRcp2IPjwnIY0TKNEPSVM6d0Ntoe3a5amsw4dhg51j
	 3CUBU6im8LJxILMkC+s14o6jTdMZajz+7S6m912bNlBBzz0+VHcBoYIKvKX4nnV1xAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125783;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=lxp9V3+OYwRnKhWwDEKfF7XzSH0KCbAK2TFI2JOdIWU=;
	b=TQT/T4YBCZk66R5rfgQ/1EeWifCBpDz0Sry/2LE7ZlFkp4V8zpPYJwZNm4w9bVq0Hqtt
	 AAxM3x10CxgQw0AmkWXDqU9/Ri6Drem3jfgLYiSbndFATZgG65OfK635z0Yr2h1+ElKjg
	 C/vt1Cjqzv3hW8yNH169fwt2n6VmR8yebwChX2BguXKubXyZgtQWyocP1+v8n4gl9liRR
	 ws9I9nPOlev/YI0FbZL+hzbsmOv6WLBfBemqitUUDvGWs95uOtrim+6tnZxjh1FPElxgq
	 AMo2v+KAPYXuxw1a7yqrZl2paz6w5e+By7VayJBs+6NmNsBKLMUdOE7Ra772BNMK3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=P7IMqfVb;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59F5606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 15:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=P7IMqfVb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798125774;
	bh=lxp9V3+OYwRnKhWwDEKfF7XzSH0KCbAK2TFI2JOdIWU=;
	h=From:To:Subject:Date:From;
	b=P7IMqfVbQkXFndGOCBRlhDCRiWHhihSzDmgh/df7SXYZg08BI9BjRuwM3E9g1VwI/
	 TjQ5Kf7+SfLOjp18awdk1sOmDg4NsYmAF5yL5nXIA6f2bgM0LijEYb0OZMM4GOPtYv
	 Q6x+MJLmCahUyh511YLWOQ7PaBUZiztKOP3c8aFE+kz5T/n60FoMvjkS/Vyj7j1+z4
	 yCdv/qQ0PJUYEjsNsQEmoGwLe7iMIaj90iKz6RDVi7dqge0NEFzWSmKyU/nGTD2Fbp
	 TNERJrl+5n1jflJ6I5F1W83GZ5OEWAkxA9XTlhgh3E9xfO+90NZqSDmJBx/mcJsWV0
	 B66Fy5husrETw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id D9038602A0
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 16:22:53 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Thu, 24 Dec 2026 16:22:50 +0100
Message-ID: <20261224152250.349637-1-pablo@netfilter.org>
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
released. The flowtable lock is held to prevent packet path from adding
new flows into hardware via workers while the forced flush is being
performed.

This forced flush approach temporarily disables the flowtable GC, then
it collects a batch of flows to be removed from hardware. Finally,
escape the rcu section when walking the flowtable to delete the batch of
flows from hardware in process context.

Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v1: initial version.

 include/net/netfilter/nf_flow_table.h |  4 ++
 net/netfilter/nf_flow_table_core.c    | 69 +++++++++++++++++++++++++++
 net/netfilter/nf_flow_table_offload.c | 66 ++++++++++++++++++++-----
 3 files changed, 127 insertions(+), 12 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 40b0558c227e..c713bd691489 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -321,6 +321,8 @@ struct flow_offload_tuple_rhash *flow_offload_lookup(struct nf_flowtable *flow_t
 void nf_flow_table_gc_run(struct nf_flowtable *flow_table);
 void nf_flow_table_gc_cleanup(struct nf_flowtable *flowtable,
 			      struct net_device *dev);
+void nf_flow_table_gc_offload_flush(struct nf_flowtable *flowtable,
+				    struct net_device *dev);
 void nf_flow_table_cleanup(struct net_device *dev);
 
 int nf_flow_table_init(struct nf_flowtable *flow_table);
@@ -370,6 +372,8 @@ void nf_flow_offload_del(struct nf_flowtable *flowtable,
 			 struct flow_offload *flow);
 void nf_flow_offload_stats(struct nf_flowtable *flowtable,
 			   struct flow_offload *flow);
+void nf_flow_offload_flush(struct nf_flowtable *flowtable,
+			   struct flow_offload *flow);
 
 void nf_flow_table_offload_flush(struct nf_flowtable *flowtable);
 void nf_flow_table_offload_purge(struct nf_flowtable *flowtable,
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index a186645ae12c..c4b3c29518cb 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -852,6 +852,75 @@ int nf_flow_table_init(struct nf_flowtable *flowtable)
 }
 EXPORT_SYMBOL_GPL(nf_flow_table_init);
 
+static void nf_flow_table_do_offload_flush(struct nf_flowtable *flowtable,
+					   struct flow_offload *flow,
+					   const struct net_device *dev)
+{
+	if (dev &&
+	    flow->tuplehash[0].tuple.iifidx != dev->ifindex &&
+	    flow->tuplehash[1].tuple.iifidx != dev->ifindex)
+		return;
+
+	if (test_bit(NF_FLOW_HW_DEAD, &flow->flags))
+		return;
+
+	flow_offload_teardown(flow);
+
+	nf_flow_offload_flush(flowtable, flow);
+}
+
+#define NF_FLOW_FLUSH_BATCH	64
+
+void nf_flow_table_gc_offload_flush(struct nf_flowtable *flow_table,
+				    struct net_device *dev)
+{
+	struct flow_offload *flows[NF_FLOW_FLUSH_BATCH];
+	struct flow_offload_tuple_rhash *tuplehash;
+	unsigned int num_flows = 0, i;
+	struct rhashtable_iter hti;
+	struct flow_offload *flow;
+	int err = 0;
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
+				err = PTR_ERR(tuplehash);
+				break;
+			}
+			continue;
+		}
+		if (tuplehash->tuple.dir)
+			continue;
+
+		flow = container_of(tuplehash, struct flow_offload, tuplehash[0]);
+
+		if (num_flows < NF_FLOW_FLUSH_BATCH) {
+			flows[num_flows++] = flow;
+		} else {
+			rhashtable_walk_stop(&hti);
+			for (i = 0; i < num_flows; i++)
+				nf_flow_table_do_offload_flush(flow_table, flows[i], dev);
+
+			rhashtable_walk_start(&hti);
+			num_flows = 0;
+		}
+	}
+	rhashtable_walk_stop(&hti);
+	rhashtable_walk_exit(&hti);
+
+	for (i = 0; i < num_flows; i++)
+		nf_flow_table_do_offload_flush(flow_table, flows[i], dev);
+
+	queue_delayed_work(system_power_efficient_wq, &flow_table->gc_work, 0);
+}
+
 static void nf_flow_table_do_cleanup(struct nf_flowtable *flow_table,
 				     struct flow_offload *flow, void *data)
 {
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 41580f87ef69..896c5cd53f0d 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -868,13 +868,13 @@ static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 	cls_flow->cookie = (unsigned long)tuple;
 }
 
-static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
-				 struct flow_offload *flow,
-				 struct nf_flow_rule *flow_rule,
-				 enum flow_offload_tuple_dir dir,
-				 int priority, int cmd,
-				 struct flow_stats *stats,
-				 struct list_head *block_cb_list)
+static int __nf_flow_offload_tuple(struct nf_flowtable *flowtable,
+				   struct flow_offload *flow,
+				   struct nf_flow_rule *flow_rule,
+				   enum flow_offload_tuple_dir dir,
+				   int priority, int cmd,
+				   struct flow_stats *stats,
+				   struct list_head *block_cb_list)
 {
 	struct flow_cls_offload cls_flow = {};
 	struct netlink_ext_ack extack = {};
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
@@ -904,6 +902,27 @@ static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
 	return i;
 }
 
+static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
+				 struct flow_offload *flow,
+				 struct nf_flow_rule *flow_rule,
+				 enum flow_offload_tuple_dir dir,
+				 int priority, int cmd,
+				 struct flow_stats *stats,
+				 struct list_head *block_cb_list)
+{
+	int ret;
+
+	down_read(&flowtable->flow_block_lock);
+	ret = __nf_flow_offload_tuple(flowtable, flow,
+				      flow_rule, dir,
+				      priority,
+				      cmd, stats,
+				      &flowtable->flow_block.cb_list);
+	up_read(&flowtable->flow_block_lock);
+
+	return ret;
+}
+
 static void flow_offload_update_stats(struct flow_offload_work *offload,
 				      struct flow_stats *stats)
 {
@@ -1150,6 +1169,23 @@ void nf_flow_offload_stats(struct nf_flowtable *flowtable,
 	flow_offload_queue_work(offload);
 }
 
+/* Like flow_offload_work_del(), but mutex is already held. */
+void nf_flow_offload_flush(struct nf_flowtable *flowtable,
+			   struct flow_offload *flow)
+{
+	clear_bit(IPS_HW_OFFLOAD_BIT, &flow->ct->status);
+	__nf_flow_offload_tuple(flowtable, flow, NULL, FLOW_OFFLOAD_DIR_ORIGINAL,
+				flowtable->priority,
+				FLOW_CLS_DESTROY, NULL,
+				&flowtable->flow_block.cb_list);
+	if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &flow->flags))
+		__nf_flow_offload_tuple(flowtable, flow, NULL, FLOW_OFFLOAD_DIR_REPLY,
+					flowtable->priority,
+					FLOW_CLS_DESTROY, NULL,
+					&flowtable->flow_block.cb_list);
+	set_bit(NF_FLOW_HW_DEAD, &flow->flags);
+}
+
 void nf_flow_table_offload_flush(struct nf_flowtable *flowtable)
 {
 	if (nf_flowtable_hw_offload(flowtable)) {
@@ -1222,8 +1258,8 @@ static void nf_flow_table_indr_cleanup(struct flow_block_cb *block_cb)
 	struct nf_flowtable *flowtable = block_cb->indr.data;
 	struct net_device *dev = block_cb->indr.dev;
 
-	nf_flow_table_gc_cleanup(flowtable, dev);
 	down_write(&flowtable->flow_block_lock);
+	nf_flow_table_gc_offload_flush(flowtable, dev);
 	list_del(&block_cb->list);
 	list_del(&block_cb->driver_list);
 	flow_block_cb_free(block_cb);
@@ -1253,9 +1289,7 @@ static int nf_flow_table_offload_cmd(struct flow_block_offload *bo,
 
 	nf_flow_table_block_offload_init(bo, dev_net(dev), cmd, flowtable,
 					 extack);
-	down_write(&flowtable->flow_block_lock);
 	err = dev->netdev_ops->ndo_setup_tc(dev, TC_SETUP_FT, bo);
-	up_write(&flowtable->flow_block_lock);
 	if (err < 0)
 		return err;
 
@@ -1273,12 +1307,20 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 	if (!nf_flowtable_hw_offload(flowtable))
 		return nf_flow_offload_xdp_setup(flowtable, dev, cmd);
 
+	down_write(&flowtable->flow_block_lock);
+
+	if (cmd == FLOW_BLOCK_UNBIND)
+		nf_flow_table_gc_offload_flush(flowtable, dev);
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

