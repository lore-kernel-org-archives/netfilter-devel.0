Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499024;
	b=xtWNTudxgV+F/osL6acYJM9u0b8pD5GhP+EPbo6JrFZvONY6/xGhyRI6sU7imQR61Uu6
	 6AJdH6T2gkioSr2jQh5WIMVRGgCwwQAw0YmZ+nkDCeDmvmWASsMdcrRvgIkZWkCy3tZp1
	 qfpkNX3B4OWKZfEui2LGkxwQ3WjjvX1QQrdr01n3bm19Fsg1GLRV8tOSoJF7UxYmCSToA
	 VYIplJx4Zez09LJfFgjWFunAt9htR4a8fySfPFcBz9rWmFgV8YzaCLHGgoMTIgdUHzreh
	 Wtxdqjxc9oWjSfeYpstMGgYbGF03vMkDRcEYU9bACHko+d5i2SLJEdVFZbdbfLXu4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499024;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=iE+vIQnn2sCpZgGQOir+coKGxxffWqYSm+VyAH+xuvY=;
	b=idfoaxtcwr74efcWkAl/y0ufuE3Fbo9tg6PKNCq13wf5MMOwfLTcvJsvbwoR6ZdQ4QCS
	 FkXMqaD3ufAgolybqIhrVDG45tbgdwyFZLOUwoe8zzCvH1R1t8AE+4y7Bl8Q3Wx7dy7UX
	 VOgLjVWH1nXjDW3Z1doZR9brkVfXSxzm7/M53BkIS5cklu/erMgRapaNjUxtBB2LswIEf
	 hxN+uChaZQlznj9ZIrMZ4U05kOjy1uFDReGAW4CZ021R53XzbP7Pa0jAr8jt94BYxgoP8
	 2ePaR7S2m+04ph1P0kASRe1m5ds1gGP9XEqZ1z+bN631e7HM0y9gL13U9QkCVBfDcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=CW9iV3vN;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6807606A335
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 23:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6807606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=CW9iV3vN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798499021;
	bh=iE+vIQnn2sCpZgGQOir+coKGxxffWqYSm+VyAH+xuvY=;
	h=From:To:Subject:Date:From;
	b=CW9iV3vNjBwI82ABijmj+C5tz88j4+1z3Z+bJ9Gx0wyWi3wUw4v7CjPCK1GeTQNtu
	 zxlxAx8qFUcIH7DYhsBXafmp133Kb0R3llUMqn9pjHUzsTYrBlu+AQC90Fha0OKFvV
	 Et+4VrB0yKNOZewfUV5r/t/sQJWVNqsmaqz9qRjjaVVEn2ziiPFzvxHqbrcJfZ+3lz
	 1JJq8QHBJZ5ls4JUZkVCA0fhM1OzYpk2MTcL0c8P0W6zDv58gs9ro5OU4Vnj1Ez+g3
	 N9XjtmVQQ/YKmlC5m8d2xs2FE5FZBY3QdW1KW6skdyecFvbo46lamwIT41p6jp1+Tf
	 jiJ3dx2wG3Cnw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id EE585604F4
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 00:03:40 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v4] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Tue, 29 Dec 2026 00:03:37 +0100
Message-ID: <20261228230337.983633-1-pablo@netfilter.org>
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

Skip purge on flowtable release, the flowtable has no flow_block
bindings at that stage.

Add check for already dead flows from offload handler in case of racy
refresh while flow_block is being dismantled in one device while
the device in the other direction is still active.

Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v4: - reset num_flows on EAGAIN when walking the rhashtable.
    - restore nf_flow_table_gc_offload_cleanup(), keep nf_flow_table_gc_cleanup() in place.
    - only visit original direction tuple, but check both iifidx in each direction.
    - skip hardware offload removal on nf_flow_table_do_purge(), flow_block is already
      unbound at that stage.
    - check for NF_FLOW_HW_DEAD in offload handler to deal with racy refresh.

 include/net/netfilter/nf_flow_table.h |  2 +
 net/netfilter/nf_flow_table_core.c    | 66 ++++++++++++++++++++++++---
 net/netfilter/nf_flow_table_offload.c | 25 ++++++++--
 3 files changed, 82 insertions(+), 11 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 40b0558c227e..1a71843f40f4 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -322,6 +322,8 @@ void nf_flow_table_gc_run(struct nf_flowtable *flow_table);
 void nf_flow_table_gc_cleanup(struct nf_flowtable *flowtable,
 			      struct net_device *dev);
 void nf_flow_table_cleanup(struct net_device *dev);
+void nf_flow_table_gc_offload_cleanup(struct nf_flowtable *flow_table,
+				      struct net_device *dev);
 
 int nf_flow_table_init(struct nf_flowtable *flow_table);
 void nf_flow_table_free(struct nf_flowtable *flow_table);
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index a186645ae12c..ee7af7df0f23 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -884,10 +884,69 @@ void nf_flow_table_cleanup(struct net_device *dev)
 }
 EXPORT_SYMBOL_GPL(nf_flow_table_cleanup);
 
+#define NF_FLOW_FLUSH_BATCH	64
+
+void nf_flow_table_gc_offload_cleanup(struct nf_flowtable *flowtable,
+				      struct net_device *dev)
+{
+	struct flow_offload *flows[NF_FLOW_FLUSH_BATCH];
+	struct flow_offload_tuple_rhash *tuplehash;
+	unsigned int num_flows = 0, i;
+	struct rhashtable_iter hti;
+	struct flow_offload *flow;
+
+	lockdep_assert_held(&flowtable->flow_block_lock);
+
+	cancel_delayed_work_sync(&flowtable->gc_work);
+
+	rhashtable_walk_enter(&flowtable->rhashtable, &hti);
+	rhashtable_walk_start(&hti);
+
+	while ((tuplehash = rhashtable_walk_next(&hti))) {
+		if (IS_ERR(tuplehash)) {
+			if (PTR_ERR(tuplehash) != -EAGAIN) {
+				DEBUG_NET_WARN_ON_ONCE(1);
+				break;
+			}
+			num_flows = 0;
+			continue;
+		}
+		if (tuplehash->tuple.dir)
+			continue;
+
+		flow = container_of(tuplehash, struct flow_offload, tuplehash[0]);
+
+		if (dev &&
+		    flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple.iifidx != dev->ifindex &&
+		    flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple.iifidx != dev->ifindex)
+			continue;
+
+		if (!test_bit(NF_FLOW_HW, &flow->flags) ||
+		    test_bit(NF_FLOW_HW_DEAD, &flow->flags))
+			continue;
+
+		if (num_flows >= NF_FLOW_FLUSH_BATCH) {
+			rhashtable_walk_stop(&hti);
+			for (i = 0; i < num_flows; i++)
+				nf_flow_table_offload_purge(flowtable, flows[i]);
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
+		nf_flow_table_offload_purge(flowtable, flows[i]);
+
+	queue_delayed_work(system_power_efficient_wq, &flowtable->gc_work, HZ);
+}
+
 static void nf_flow_table_do_purge(void *ptr, void *arg)
 {
 	struct flow_offload_tuple_rhash *tuplehash = ptr;
-	struct nf_flowtable *flow_table = arg;
 	struct flow_offload *flow;
 	int dir;
 
@@ -899,11 +958,6 @@ static void nf_flow_table_do_purge(void *ptr, void *arg)
 		return;
 
 	flow_offload_teardown(flow);
-
-	if (nf_flowtable_hw_offload(flow_table) &&
-	    !test_bit(NF_FLOW_HW_DEAD, &flow->flags))
-		nf_flow_table_offload_purge(flow_table, flow);
-
 	flow_offload_free(flow);
 }
 
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 41580f87ef69..95e0a3ea44a9 100644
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
@@ -1019,10 +1017,18 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
 static void flow_offload_work_handler(struct work_struct *work)
 {
 	struct flow_offload_work *offload;
+	struct nf_flowtable *flowtable;
 	struct net *net;
 
 	offload = container_of(work, struct flow_offload_work, work);
+
+	if (unlikely(test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags)))
+		goto out;
+
+	flowtable = offload->flowtable;
 	net = read_pnet(&offload->flowtable->net);
+
+	down_read(&flowtable->flow_block_lock);
 	switch (offload->cmd) {
 		case FLOW_CLS_REPLACE:
 			flow_offload_work_add(offload);
@@ -1039,6 +1045,8 @@ static void flow_offload_work_handler(struct work_struct *work)
 		default:
 			WARN_ON_ONCE(1);
 	}
+	up_read(&flowtable->flow_block_lock);
+out:
 	smp_mb__before_atomic();
 	clear_bit(NF_FLOW_PENDING, &offload->flow->flags);
 
@@ -1172,6 +1180,7 @@ void nf_flow_table_offload_purge(struct nf_flowtable *flowtable,
 		return;
 
 	flow_offload_work_del(&offload);
+	flow_offload_teardown(flow);
 }
 
 static int nf_flow_table_block_setup(struct nf_flowtable *flowtable,
@@ -1222,8 +1231,8 @@ static void nf_flow_table_indr_cleanup(struct flow_block_cb *block_cb)
 	struct nf_flowtable *flowtable = block_cb->indr.data;
 	struct net_device *dev = block_cb->indr.dev;
 
-	nf_flow_table_gc_cleanup(flowtable, dev);
 	down_write(&flowtable->flow_block_lock);
+	nf_flow_table_gc_offload_cleanup(flowtable, dev);
 	list_del(&block_cb->list);
 	list_del(&block_cb->driver_list);
 	flow_block_cb_free(block_cb);
@@ -1253,9 +1262,7 @@ static int nf_flow_table_offload_cmd(struct flow_block_offload *bo,
 
 	nf_flow_table_block_offload_init(bo, dev_net(dev), cmd, flowtable,
 					 extack);
-	down_write(&flowtable->flow_block_lock);
 	err = dev->netdev_ops->ndo_setup_tc(dev, TC_SETUP_FT, bo);
-	up_write(&flowtable->flow_block_lock);
 	if (err < 0)
 		return err;
 
@@ -1273,12 +1280,20 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 	if (!nf_flowtable_hw_offload(flowtable))
 		return nf_flow_offload_xdp_setup(flowtable, dev, cmd);
 
+	down_write(&flowtable->flow_block_lock);
+
+	if (cmd == FLOW_BLOCK_UNBIND)
+		nf_flow_table_gc_offload_cleanup(flowtable, dev);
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

