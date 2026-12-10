Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911854;
	b=arJwG/5lqyoMdIGbhzI/I6NEHcEHyW8O3egcJcGsU6fNZGpnRHrZHjIL8uBhnjG1VZSG
	 ddY1iX/iu3LTE5wgWYRUNONDMsaOcLCySRz7LEG/FQAPNC2coIny2xp+G2unD5r/1ihSx
	 +PKA4QQF/UuyExBMwi20Ea5PbQJGTbaLHTwD6mn3hWOhYskWzbAgmTqFrCNecQaE+V4b5
	 01LJ6ryeZ62I1BT4j5OZP1WkY9iJ0Q/d0vClg8Qn0m97+4wYDzV76+JtRZSrh4ZItvdpS
	 ZkqyptaDxBdGixGVJWZKcgugRAq1Ae1qaMW5JPNW3KZNiVuKjHJe6CiRhjJuHhtW9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911854;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AeJFkVBXddn4EHaxOL6Eh2XzrSbojIIfYzL/SGxeU6M=;
	b=GKMrxAde9hsB1yj5gcHm/AnCeSvUChwHu1RVjLhAdkqV+STV4m5nF2wSf3apSuStWLe2
	 BXSWTu4wY7wTbxZTxItF+myJFpMzs9lez/U9cRXR85ZhOfeTrbyqOOnyQ5UIX1Ifz9KVS
	 bkSD6Z8uojwpMo5Vqet7/rkGpTwAmpXj6r643sp8vDSodWnO1uo++vfGZouLONBNPjPXe
	 TY6ZXc/np8ejD0Oj7AubyBVfrJZ19nRpAqv1TiJ76keYGkerhK7QVWOeewWFagbc1irfe
	 Ep5aAbFN5E1MacES/GHTizMWyKPHSlDMhC01VO3EkhvTcwVHYPkqoRpfnEQ897YL24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C8D606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 14:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 8F81B60286; Thu, 10 Dec 2026 15:10:52 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 1/2] netfilter: nf_conntrack_expect: reap expired expectations when table is full
Date: Thu, 10 Dec 2026 15:10:37 +0100
Message-ID: <20261210141038.12702-2-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210141038.12702-1-fw@strlen.de>
References: <20261210141038.12702-1-fw@strlen.de>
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

Expired expectations are no longer unlinked from a timer.  They stay
hashed and accounted in expect_count until the conntrack GC, a lookup in
the same bucket or an eviction on the same master reaps them.

__nf_ct_expect_check() only reaps the bucket of the new tuple before it
compares expect_count against nf_ct_expect_max, so a burst of short-lived
expectations spread over many buckets and masters can make new insertions
fail with -EMFILE ("expectation table full") until the next GC pass, which
can take up to GC_SCAN_INTERVAL_MAX.

Walking the whole table from the packet path is too expensive, so queue a
work item that reaps expired expectations from process context when the
limit is hit.  The kick is rate limited to once per second, as it runs
on every insertion that hits the limit.  The timestamp uses 64-bit jiffies
so that neither the initial value after boot on 32-bit kernels nor a jiffies
wrap suppresses kicks.  The insertion that hit the limit still fails, later
ones benefit.

This was reported by an LLM review (sashiko); no actual bug or reproducer
was reported.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nf_conntrack_expect.c | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/net/netfilter/nf_conntrack_expect.c b/net/netfilter/nf_conntrack_expect.c
index 06242c86e1dc..3b8ed7ada163 100644
--- a/net/netfilter/nf_conntrack_expect.c
+++ b/net/netfilter/nf_conntrack_expect.c
@@ -61,6 +61,48 @@ void nf_ct_expectation_gc(struct nf_conn_help *master_help)
 	spin_unlock_bh(&nf_conntrack_expect_lock);
 }
 
+/* Expired expectations are not unlinked from a timer, they are reaped by
+ * the conntrack gc, hash lookups and insertions.  Those only visit parts
+ * of the table, so expired entries can still count against
+ * nf_ct_expect_max.  When the limit is hit, reap the whole expectation
+ * hash from process context: walking it from the packet path is too
+ * expensive.
+ */
+static void nf_ct_expect_gc_worker(struct work_struct *work)
+{
+	struct nf_conntrack_expect *exp;
+	struct hlist_node *next;
+	unsigned int i;
+
+	for (i = 0; i < nf_ct_expect_hsize; i++) {
+		spin_lock_bh(&nf_conntrack_expect_lock);
+		hlist_for_each_entry_safe(exp, next, &nf_ct_expect_hash[i], hnode) {
+			if (nf_ct_exp_is_expired(exp))
+				nf_ct_unlink_expect(exp);
+		}
+		spin_unlock_bh(&nf_conntrack_expect_lock);
+		cond_resched();
+	}
+}
+
+static DECLARE_WORK(nf_ct_expect_gc_work, nf_ct_expect_gc_worker);
+
+static void nf_ct_expect_gc_kick(void)
+{
+	/* jiffies64: a 32-bit jiffies timestamp can wrap and suppress kicks,
+	 * and a zero initial value is "in the future" after boot there.
+	 */
+	static atomic64_t last_kick = ATOMIC64_INIT(0);
+	u64 now = get_jiffies_64();
+
+	/* called from packet path on every insertion that hits the limit */
+	if (time_before64(now, (u64)atomic64_read(&last_kick) + HZ))
+		return;
+
+	atomic64_set(&last_kick, now);
+	schedule_work(&nf_ct_expect_gc_work);
+}
+
 /* nf_conntrack_expect helper functions */
 void nf_ct_unlink_expect_report(struct nf_conntrack_expect *exp,
 				u32 portid, int report)
@@ -519,6 +561,7 @@ static inline int __nf_ct_expect_check(struct nf_conntrack_expect *expect,
 
 	cnet = nf_ct_pernet(net);
 	if (cnet->expect_count >= nf_ct_expect_max) {
+		nf_ct_expect_gc_kick();
 		net_warn_ratelimited("nf_conntrack: expectation table full\n");
 		ret = -EMFILE;
 	}
@@ -819,6 +862,7 @@ int nf_conntrack_expect_init(void)
 
 void nf_conntrack_expect_fini(void)
 {
+	cancel_work_sync(&nf_ct_expect_gc_work);
 	rcu_barrier(); /* Wait for call_rcu() before destroy */
 	kmem_cache_destroy(nf_ct_expect_cachep);
 	kvfree(nf_ct_expect_hash);
-- 
2.56.1

