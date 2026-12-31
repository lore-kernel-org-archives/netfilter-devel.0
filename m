Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.31.38.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719990;
	b=Q2P7KlkCn50kcm/+TknbXKP51N6WT3O7qXFQ0qsu2U4hWHUI11FB5VaN1S1hNKwlFvG9
	 dJJbCajO+ulZVoPSHLZzyUc8QKuCMygDIKbLLst0Yj7Kyu+Zo06ACfVWLyNIHN1c61ow9
	 Kj7RAkAd0kMHOzcmVAaQ+MDw0ZI6Q2IKNGHIdQ+jAKGd5WNTAt4d7zaifPE6bq/ZIwa84
	 Zs983WmNziK4iHUe+8YJw8wEhHYLjTRtevr0S14mqLLxXdOSQHYuZlRCBvttySu675Idr
	 RxqXeySmKpGWP//dzLLBbLU9C/6wCqxj/f2trrFGdM+wvNNx/MVFoTAS87YBjkp2Ggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719990;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=vU6NH3F4Y0M1NERnGpYQd8zFwtEWJXV8dMZEscoyNcI=;
	b=mCntNRs1lc0rnyTWOC2qQqc+qkqB/cEnPJecWuv6kjVI6u3oQDEELpvXCxswdalqP+a9
	 oSvgJN9LLpR8nTh+AQIWjHBtNxBzE82VHl4Qgh+Oc5ui0zC4xEWhIZ2LynwHO1IOR3Uv0
	 EBaO1GzOzKfxHTPc8Vo0av96o985JWkPTEdsKPxn8pvqXwS5y/HvGhUjAfeQ91oCqzRb9
	 qCmwR+U+t9ZaD/rZGxYyVbFhOeiwzQVmk6o1Wd1KFh/fvhpw4i/VS54Sj5TQYU4ZCvLhV
	 zGjM8Evmldvm6CTCKGI/PTkjcb2SurGRpDJM5n6v84m2kt6aHkFsedzqSMyxZRana+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=G0S2sU9U;
	arc=none smtp.remote-ip=203.31.38.106
Received: from a3i618.smtp2go.com (a3i618.smtp2go.com [203.31.38.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1735C606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 12:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1735C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=G0S2sU9U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1798719982; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=vU6NH3F4Y0M1NERnGpYQd8zFwtEWJXV8dMZEscoyNcI=;
 b=G0S2sU9U9biDcTuRx9xtV0l39+2En9aj27b2yxiEZ0S/+TIgleBIfKfRhLVk2cNzYOkKo
 doMcmJimIu10mxidnaoHErpYdiN+kP8hKxl7VDQhT+xuhjn2G6web1Os/iNEZ82lSAmNs2q
 muOgeGlzuxeAvh5l85taW9q74/eXPct00u3xGx40fOtkORj44WpOONVI6iZ2807p4rI4TgT
 Z2Njwd9HbvpXWx8NY3rdwkHfFF8EebDP4V/5+xhwXzczWgqfHO8rAu4N5tQqNLgLuI1LTYE
 G3QRI4YBTr6cUooKuls2w7Wj4FDJhVwO5Nb5Pte+ErDcBZHoQHiOvmzDpApw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xjFEY-FnQW0hPvnog-sOhB;
	Thu, 31 Dec 2026 12:26:19 +0000
From: Yongjin Lee <contact@marulee.dev>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH] netfilter: nfnetlink_queue: fix ct->ext race between GSO segments
Date: Thu, 31 Dec 2026 21:26:07 +0900
Message-ID: <20261231122607.5128-1-contact@marulee.dev>
X-Mailer: git-send-email 2.43.0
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sJgjmEW31k
X-smtpcorp-track: dquN87yatDIK.BU9bYHxx2Fvf.3_nTEAZRlky

nfqnl_enqueue_packet() checks for a shared unconfirmed conntrack before
GSO segmentation. Later segments are marked for a second check when they
are reinjected, but the first one is not. Reinjecting the first segment
can move the conntrack extension while another CPU builds NFQA_CT
metadata or parses an NFQA_CT verdict for a later segment. KASAN reports
slab-use-after-free in dump_counters() and nf_connlabels_replace().

If the conntrack is unconfirmed, copy the first segment's serialized
NFQA_CT and NFQA_CT_INFO attributes before it is sent to userspace, and
reuse those bytes for the later segments of the same packet. In this
snapshot path, place the attributes immediately after the fixed
NFQA_PACKET_HDR. No optional attribute can then change their position
between segments, so padding inside the copied CT attributes keeps its
original 64-bit alignment even when NFQA_TIMESTAMP or bridge metadata
changes. This changes top-level attribute order for these GSO messages;
ordinary packet messages retain their original order.

Check marked segments before parsing a verdict with NFQA_CT, including
DROP, before ct_hook->update(), and again before nf_reinject(). Keep the
pre-segmentation ownership check, but acquire extension data only when
the first unconfirmed GSO snapshot builds CT attributes or a marked
segment can reach an extension consumer. Reuse an acquire only after
rechecking the same already confirmed skb conntrack. Acquire again for
an unconfirmed or replaced CT.

The first message still reads the live conntrack. The pre-segmentation
check requires an unconfirmed conntrack to have only one reference, and
the first message is built before any segment is unicast. Its reinjection
through this queue cannot relocate ct->ext during that build. This does
not establish a lifetime rule for other conntrack users.

With NFQA_CFG_F_CONNTRACK, later segments of such a packet now repeat the
first segment's conntrack state, even if the conntrack is confirmed or
changed before their messages are built. Until now this depended on
timing.

Sample the CT export flag once per message so sizing and snapshot replay
agree if the queue configuration changes concurrently. If CT export is
off, or the CT hook is unavailable, for the first segment and becomes
available before later segments, those segments omit NFQA_CT rather than
reading live mutable extensions. This may differ from the former
timing-dependent behavior.

NFQA_CT updates in a verdict are ignored for a later segment that still
shares the unconfirmed conntrack. Such a segment was already dropped at
reinjection, unless by then the conntrack was confirmed or no longer
shared. With a userspace conntrack helper, ct_hook->update() itself
confirmed the conntrack, so such a segment used to pass; it is now
dropped. A segment that becomes safe after the new check can also be
dropped where the old reinjection-time check would have let it pass.

If the new GFP_ATOMIC copy fails, the whole packet is dropped, also with
NFQA_CFG_F_FAIL_OPEN, as when the first netlink message cannot be
allocated.

The enqueue classification no longer adds an acquire barrier. The new
CT export barrier is limited to the first unconfirmed GSO snapshot;
ordinary tracked packets do not gain it. Barriers remain on marked GSO
verdict/reinjection paths; their runtime cost is unmeasured.

Claude Opus 5.6 found the issue during source review. ChatGPT-6 Sol
assisted with analysis and patch drafting; Claude Opus 5.6 contributed
to the design, reviewed the evidence and drafted an earlier changelog. An
unmodified KASAN kernel on x86-64 QEMU reproduced it without fault
injection. The current source compiled as x86-64 and arm64 objects and
as an x86-64 object with CONFIG_NF_CONNTRACK=n and W=1. In a KASAN test
tree with the same changed source blob, labels10 completed 10/10,
dump25 and labels45 exited 0, and none reported KASAN.
The test image used the original kernel config but stripped DWARF during
linking to fit host memory. On the same image, nft_queue.sh passed its
UDP GRO conntrack case with four vCPUs and reported no KASAN or Oops.
On that QEMU image, the full suite did not pass: two UDP NAT failures
followed from this test config lacking NFT_NUMGEN; a stress rule also
failed to load despite
that case printing PASS. The VRF case was skipped.

The same NFQUEUE change was built for an owned Raspberry Pi 4B using
its downstream 7.4 source. An unrelated L2HDR change there predates
this patch. The Pi booted 7.4.0-nf1-rfc3+ via one-shot tryboot with
KASAN disabled. A UID 1000 input in private namespaces completed one
no-label round, ten label rounds and 20 further ten-round label runs;
all 211 requested rounds completed in 22 program runs, each exiting 0.
No Oops or filesystem error was observed. A separate CT-export-request
dump input ran for 5 and 25 seconds, with exit 0 in both runs. Its
printed message count is successful netlink recv() calls,
not parsed NFQA_CT data. On that Pi, nft_queue.sh exited 0 with 18
printed PASS, no FAIL or SKIP, including UDP GRO conntrack. The Pi had
pre-existing taint 1024, so the selftest stress-case taint check was
skipped internally. The watchdog stayed active and the original boot
selection was restored. These finite Pi runs without KASAN do not prove
that the lifetime race is completely fixed.

Fixes: 207b3ebacb61 ("netfilter: nfnetlink_queue: do shared-unconfirmed check before segmentation")
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 net/netfilter/nfnetlink_queue.c | 186 +++++++++++++++++++++++++-------
 1 file changed, 150 insertions(+), 36 deletions(-)

diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index 331c36cb2dbc..c945b5f978b1 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -439,7 +439,9 @@ static bool nf_ct_drop_unconfirmed(const struct nf_queue_entry *entry, bool *is_
 #if IS_ENABLED(CONFIG_NF_CONNTRACK)
 	struct nf_conn *ct = (void *)skb_nfct(entry->skb);
 
-	if (!ct || nf_ct_is_confirmed(ct))
+	if (!ct)
+		return false;
+	if (nf_ct_is_confirmed(ct))
 		return false;
 
 	if (is_unconfirmed)
@@ -454,7 +456,50 @@ static bool nf_ct_drop_unconfirmed(const struct nf_queue_entry *entry, bool *is_
 	 * could have been queued for local delivery or could be transmitted
 	 * in parallel on another CPU.
 	 */
-	return refcount_read(&ct->ct_general.use) > 1;
+	if (refcount_read(&ct->ct_general.use) > 1)
+		return true;
+
+	return false;
+#endif
+	return false;
+}
+
+/*
+ * GSO segments can share an unconfirmed conntrack until the first
+ * segment is reinjected. Do not access its mutable extensions while
+ * the conntrack remains shared.
+ */
+struct nfqnl_ct_ordered {
+	const struct nf_conn *ct;
+	bool confirmed;
+};
+
+static bool nfqnl_gso_ct_access_unsafe(const struct nf_queue_entry *entry,
+				       struct nfqnl_ct_ordered *ordered)
+{
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	bool unconfirmed = false;
+	const struct nf_conn *ct;
+
+	if (!entry->nf_ct_is_unconfirmed)
+		return false;
+	if (nf_ct_drop_unconfirmed(entry, &unconfirmed))
+		return true;
+
+	ct = (void *)skb_nfct(entry->skb);
+	if (!ct) {
+		ordered->ct = NULL;
+		ordered->confirmed = false;
+		return false;
+	}
+	/* An unconfirmed ct may have had another writer between checks.
+	 * Reuse an acquire only for the same already-confirmed ct.
+	 */
+	if (ct != ordered->ct || unconfirmed || !ordered->confirmed) {
+		smp_acquire__after_ctrl_dep();
+		ordered->ct = ct;
+		ordered->confirmed = !unconfirmed;
+	}
 #endif
 	return false;
 }
@@ -493,10 +538,14 @@ static bool nf_bridge_ports_valid(const struct nf_queue_entry *entry)
 	return true;
 }
 
-static void nfqnl_reinject(struct nf_queue_entry *entry, unsigned int verdict)
+static void nfqnl_reinject(struct nf_queue_entry *entry, unsigned int verdict,
+			   struct nfqnl_ct_ordered *ordered)
 {
+	struct nfqnl_ct_ordered new_ordered = {};
 	const struct nf_ct_hook *ct_hook;
 
+	if (!ordered)
+		ordered = &new_ordered;
 	if (!nf_bridge_ports_valid(entry))
 		verdict = NF_DROP;
 
@@ -507,6 +556,14 @@ static void nfqnl_reinject(struct nf_queue_entry *entry, unsigned int verdict)
 
 		rcu_read_lock();
 		ct_hook = rcu_dereference(nf_ct_hook);
+		/* A later segment must not enter ct_hook->update() with a
+		 * shared unconfirmed conntrack.
+		 */
+		if (ct_hook && nfqnl_gso_ct_access_unsafe(entry, ordered)) {
+			rcu_read_unlock();
+			verdict = NF_DROP;
+			goto out;
+		}
 		if (ct_hook)
 			ct_verdict = ct_hook->update(entry->state.net, entry->skb);
 		rcu_read_unlock();
@@ -524,20 +581,12 @@ static void nfqnl_reinject(struct nf_queue_entry *entry, unsigned int verdict)
 		}
 	}
 
+out:
 	if (verdict != NF_DROP && entry->nf_ct_is_unconfirmed) {
-		/* If first queued segment was already reinjected then
-		 * there is a good chance the ct entry is now confirmed.
-		 *
-		 * Handle the rare cases:
-		 *  - out-of-order verdict
-		 *  - threaded userspace reinjecting in parallel
-		 *  - first segment was dropped
-		 *
-		 * In all of those cases we can't handle this packet
-		 * because we can't be sure that another CPU won't modify
-		 * nf_conn->ext in parallel which isn't allowed.
+		/* The update may have attached a different conntrack. Recheck
+		 * ownership; the helper also orders unconfirmed CT reads again.
 		 */
-		if (nf_ct_drop_unconfirmed(entry, NULL))
+		if (nfqnl_gso_ct_access_unsafe(entry, ordered))
 			verdict = NF_DROP;
 	}
 
@@ -553,7 +602,7 @@ nfqnl_flush(struct nfqnl_instance *queue, nfqnl_cmpfn cmpfn, unsigned long data)
 	list_for_each_entry_safe(entry, next, &queue->queue_list, list) {
 		if (!cmpfn || cmpfn(entry, data)) {
 			__dequeue_entry(queue, entry);
-			nfqnl_reinject(entry, NF_DROP);
+			nfqnl_reinject(entry, NF_DROP, NULL);
 		}
 	}
 	spin_unlock_bh(&queue->lock);
@@ -726,13 +775,22 @@ static unsigned int nfqnl_get_data_len(const struct sk_buff *entskb,
 	return min(data_len, copy_range);
 }
 
+/* Keep one CT attribute image while an unconfirmed GSO skb is segmented. */
+struct nfqnl_ct_snapshot {
+	u8 *data;
+	unsigned int len;
+	bool ready;
+};
+
 static struct sk_buff *
 nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 			   struct nf_queue_entry *entry,
-			   __be32 **packet_id_ptr)
+			   __be32 **packet_id_ptr,
+			   struct nfqnl_ct_snapshot *snapshot)
 {
 	size_t size;
 	size_t data_len = 0, cap_len = 0;
+	unsigned int ct_start;
 	unsigned int hlen = 0;
 	struct sk_buff *skb;
 	struct nlattr *nla;
@@ -745,6 +803,7 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	enum ip_conntrack_info ctinfo = 0;
 	const struct nfnl_ct_hook *nfnl_ct;
 	bool csum_verify;
+	bool ct_export = false;
 	struct lsm_context ctx = { NULL, 0, 0 };
 	int seclen = 0;
 	ktime_t tstamp;
@@ -802,11 +861,20 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	nfnl_ct = rcu_dereference(nfnl_ct_hook);
 
 #if IS_ENABLED(CONFIG_NF_CONNTRACK)
-	if (queue->flags & NFQA_CFG_F_CONNTRACK) {
-		if (nfnl_ct != NULL) {
+	if (READ_ONCE(queue->flags) & NFQA_CFG_F_CONNTRACK) {
+		ct_export = true;
+		if (snapshot && snapshot->ready) {
+			size += snapshot->len;
+		} else if (nfnl_ct) {
 			ct = nf_ct_get(entskb, &ctinfo);
-			if (ct != NULL)
+			if (ct) {
+				/* Order the first GSO snapshot's extension reads
+				 * after the pre-segmentation ownership check.
+				 */
+				if (snapshot)
+					smp_acquire__after_ctrl_dep();
 				size += nfnl_ct->build_size(ct);
+			}
 		}
 	}
 #endif
@@ -846,6 +914,39 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	pmsg->hook		= entry->state.hook;
 	*packet_id_ptr		= &pmsg->packet_id;
 
+	if (snapshot) {
+		/* CT must start at the same offset in every GSO segment. */
+		ct_start = skb->len;
+		if (snapshot->ready) {
+			if (ct_export && snapshot->len) {
+				if (skb_tailroom(skb) < snapshot->len)
+					goto nla_put_failure;
+				skb_put_data(skb, snapshot->data, snapshot->len);
+			}
+		} else {
+			unsigned int ct_len;
+
+			if (ct) {
+				int ret;
+
+				ret = nfnl_ct->build(skb, ct, ctinfo, NFQA_CT, NFQA_CT_INFO);
+				if (ret < 0)
+					goto nla_put_failure;
+			}
+
+			ct_len = skb->len - ct_start;
+			if (ct_len) {
+				const u8 *ct_data = skb->data + ct_start;
+
+				snapshot->data = kmemdup(ct_data, ct_len, GFP_ATOMIC);
+				if (!snapshot->data)
+					goto nla_put_failure;
+			}
+			snapshot->len = ct_len;
+			snapshot->ready = true;
+		}
+	}
+
 	indev = entry->state.in;
 	if (indev) {
 #if !IS_ENABLED(CONFIG_BRIDGE_NETFILTER)
@@ -956,7 +1057,8 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	if (seclen > 0 && nla_put(skb, NFQA_SECCTX, ctx.len, ctx.context))
 		goto nla_put_failure;
 
-	if (ct && nfnl_ct->build(skb, ct, ctinfo, NFQA_CT, NFQA_CT_INFO) < 0)
+	if (!snapshot && ct &&
+	    nfnl_ct->build(skb, ct, ctinfo, NFQA_CT, NFQA_CT_INFO) < 0)
 		goto nla_put_failure;
 
 	if (cap_len > data_len &&
@@ -997,14 +1099,16 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 
 static int
 __nfqnl_enqueue_packet(struct net *net, struct nfqnl_instance *queue,
-			struct nf_queue_entry *entry)
+			struct nf_queue_entry *entry,
+			struct nfqnl_ct_snapshot *snapshot)
 {
 	struct sk_buff *nskb;
 	int err = -ENOBUFS;
 	__be32 *packet_id_ptr;
 	int failopen = 0;
 
-	nskb = nfqnl_build_packet_message(net, queue, entry, &packet_id_ptr);
+	nskb = nfqnl_build_packet_message(net, queue, entry, &packet_id_ptr,
+					  snapshot);
 	if (nskb == NULL) {
 		err = -ENOMEM;
 		goto err_out;
@@ -1057,7 +1161,7 @@ __nfqnl_enqueue_packet(struct net *net, struct nfqnl_instance *queue,
 err_out_unlock:
 	spin_unlock_bh(&queue->lock);
 	if (failopen)
-		nfqnl_reinject(entry, NF_ACCEPT);
+		nfqnl_reinject(entry, NF_ACCEPT, NULL);
 err_out:
 	return err;
 }
@@ -1100,7 +1204,8 @@ static void nf_bridge_adjust_segmented_data(struct sk_buff *skb)
 
 static int
 __nfqnl_enqueue_packet_gso(struct net *net, struct nfqnl_instance *queue,
-			   struct sk_buff *skb, struct nf_queue_entry *entry)
+			   struct sk_buff *skb, struct nf_queue_entry *entry,
+			   struct nfqnl_ct_snapshot *snapshot)
 {
 	int ret = -ENOMEM;
 	struct nf_queue_entry *entry_seg;
@@ -1110,7 +1215,7 @@ __nfqnl_enqueue_packet_gso(struct net *net, struct nfqnl_instance *queue,
 	if (skb->next == NULL) { /* last packet, no need to copy entry */
 		struct sk_buff *gso_skb = entry->skb;
 		entry->skb = skb;
-		ret = __nfqnl_enqueue_packet(net, queue, entry);
+		ret = __nfqnl_enqueue_packet(net, queue, entry, snapshot);
 		if (ret)
 			entry->skb = gso_skb;
 		return ret;
@@ -1121,7 +1226,7 @@ __nfqnl_enqueue_packet_gso(struct net *net, struct nfqnl_instance *queue,
 	entry_seg = nf_queue_entry_dup(entry);
 	if (entry_seg) {
 		entry_seg->skb = skb;
-		ret = __nfqnl_enqueue_packet(net, queue, entry_seg);
+		ret = __nfqnl_enqueue_packet(net, queue, entry_seg, snapshot);
 		if (ret)
 			nf_queue_entry_free(entry_seg);
 	}
@@ -1132,6 +1237,7 @@ static int
 nfqnl_enqueue_packet(struct nf_queue_entry *entry, unsigned int queuenum)
 {
 	struct sk_buff *skb, *segs, *nskb;
+	struct nfqnl_ct_snapshot snapshot = {};
 	bool ct_is_unconfirmed = false;
 	struct nfqnl_instance *queue;
 	unsigned int queued;
@@ -1168,7 +1274,7 @@ nfqnl_enqueue_packet(struct nf_queue_entry *entry, unsigned int queuenum)
 		return -EINVAL;
 
 	if (!skb_is_gso(skb) || ((queue->flags & NFQA_CFG_F_GSO) && !skb_is_gso_sctp(skb)))
-		return __nfqnl_enqueue_packet(net, queue, entry);
+		return __nfqnl_enqueue_packet(net, queue, entry, NULL);
 
 	nf_bridge_adjust_skb_data(skb);
 	segs = skb_gso_segment(skb, 0);
@@ -1199,7 +1305,8 @@ nfqnl_enqueue_packet(struct nf_queue_entry *entry, unsigned int queuenum)
 
 		if (err == 0)
 			err = __nfqnl_enqueue_packet_gso(net, queue,
-							segs, entry);
+							segs, entry,
+							ct_is_unconfirmed ? &snapshot : NULL);
 		if (err == 0)
 			queued++;
 		else
@@ -1210,9 +1317,11 @@ nfqnl_enqueue_packet(struct nf_queue_entry *entry, unsigned int queuenum)
 		if (err) /* some segments are already queued */
 			nf_queue_entry_free(entry);
 		kfree_skb(skb);
+		kfree(snapshot.data);
 		return 0;
 	}
  out_err:
+	kfree(snapshot.data);
 	nf_bridge_adjust_segmented_data(skb);
 	return err;
 }
@@ -1773,7 +1882,7 @@ static int nfqnl_recv_verdict_batch(struct sk_buff *skb,
 		if (nfqa[NFQA_PRIORITY])
 			entry->skb->priority = ntohl(nla_get_be32(nfqa[NFQA_PRIORITY]));
 
-		nfqnl_reinject(entry, verdict);
+		nfqnl_reinject(entry, verdict, NULL);
 	}
 	return 0;
 }
@@ -1855,6 +1964,7 @@ static int nfqnl_recv_verdict(struct sk_buff *skb, const struct nfnl_info *info,
 	struct nfqnl_instance *queue;
 	struct nf_queue_entry *entry;
 	struct nf_conn *ct = NULL;
+	struct nfqnl_ct_ordered ordered = {};
 	unsigned int verdict;
 	int err;
 
@@ -1876,16 +1986,20 @@ static int nfqnl_recv_verdict(struct sk_buff *skb, const struct nfnl_info *info,
 	/* rcu lock already held from nfnl->call_rcu. */
 	nfnl_ct = rcu_dereference(nfnl_ct_hook);
 
-	if (nfqa[NFQA_CT]) {
-		if (nfnl_ct != NULL)
-			ct = nfqnl_ct_parse(nfnl_ct, info->nlh, nfqa, entry,
-					    &ctinfo);
+	/* A DROP verdict can still carry NFQA_CT, which is parsed here. */
+	if (nfqa[NFQA_CT] && nfnl_ct) {
+		if (nfqnl_gso_ct_access_unsafe(entry, &ordered)) {
+			nfqnl_reinject(entry, NF_DROP, NULL);
+			return 0;
+		}
+		ct = nfqnl_ct_parse(nfnl_ct, info->nlh, nfqa, entry,
+				    &ctinfo);
 	}
 
 	if (entry->state.pf == PF_BRIDGE) {
 		err = nfqa_parse_bridge(entry, nfqa);
 		if (err < 0) {
-			nfqnl_reinject(entry, NF_DROP);
+			nfqnl_reinject(entry, NF_DROP, NULL);
 			return err;
 		}
 	}
@@ -1907,7 +2021,7 @@ static int nfqnl_recv_verdict(struct sk_buff *skb, const struct nfnl_info *info,
 	if (nfqa[NFQA_PRIORITY])
 		entry->skb->priority = ntohl(nla_get_be32(nfqa[NFQA_PRIORITY]));
 
-	nfqnl_reinject(entry, verdict);
+	nfqnl_reinject(entry, verdict, &ordered);
 	return 0;
 }
 
-- 
2.43.0

