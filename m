Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797149509;
	b=Fz9FjMkMnDEb+Wa4TPfb2T+xhgSpGyFBXED9klzZTZJPGkrg5S/tJE1UrwvLs/Qve+eS
	 5VyoGyGCjgRQBN69cIkvT5YNbIuZPsTP3arLMwmhApG25T40rZRpY1HFBVxKxPruJdaNe
	 6icN3iTdZTyWYpk1serEUjpLO8IFkyT8awa5IKiIBnfKJ/7N9pkPWsUIlCUeCIIyss3+L
	 31YuGWlsrQYA4Y9eadLC4eF5ruy2cCZmI6263scZggU2kdOvTg7GgvsUKScfQyjym5OZp
	 ZT+GuijGYqtVfugsesq4OYatoJrBOY/g7ZEwAFgtrBCMitWmsbWZbKQU1Sf4uSI3/0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nF9T/qJiSB09POkCb3y3hE1nUr7EyxmmvUySMOz+lOk=;
	b=e/w6zhgdu4zGQmdbBwYbRXnljsAryTyss56Q2ZYyhgrrHXOiiSYwOceivMBN3v3ompOZ
	 IbhMlluBuCZAnmmpKKDFjrgdbdlP4ehve24IlExwoTitWuYaSV0xYgHID2ROZ3e11OIZn
	 qvPuvQv4akcdsqfCBlkRvNg1gk3RQc1Yg+JpnCNVWMB/eBigafZEsjKvNqFPxv1AppLxP
	 dJiJ0do60fOlCMLD+oxirYChY6fE9+CjLiUL9uitOw5UFeWhXexP4H2QLYgM1U/r9Upyg
	 /ZtVaBpdBsQKxFFf7fTQq64xeouVMiEgW4ZrEBDLnR10cS/DP6eiJtrKKvn9L+62xMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQi8qV5L;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154BE606A329
	for <netfilter-devel@vger.kernel.org>; Sun, 13 Dec 2026 08:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154BE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQi8qV5L
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so783204eec.1
        for <netfilter-devel@vger.kernel.org>; Sun, 13 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797149508; x=1797754308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF9T/qJiSB09POkCb3y3hE1nUr7EyxmmvUySMOz+lOk=;
        b=cQi8qV5LWMpqU6d9/9UVbjlKcZwRuwH8IF8mi2cKAiq4W5lo4wkZAkse3e5cKBa0FA
         SNtb+MiBEqi90gLasPtbuMcT0MZDFEvqhW4tPn1agyDKzsdYfMcZw7kEXYyrsJgr/gke
         nIVi2fhm3zV4roVZ7xb5VppC24zQswTZq1ODIIWUcS1QssVd0AqhRRSxkkyqDtQtNdr7
         /eHCjYJM39B9Q+zreGWqlvx367Jqx0qoMDPCkyRnx+nSsPUew7JtfdM7rMnNcr2lGkyo
         cJvMA3gka0FrG/KErZ2Eg86GA/Vks+EhaY8AzXiYNr7Aa7+cT/Q7yZImfgxtNXR9k3rt
         Tx7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149508; x=1797754308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nF9T/qJiSB09POkCb3y3hE1nUr7EyxmmvUySMOz+lOk=;
        b=ML+HszkXlCTlpjC+2qt7vT0V85UfuafxsAP9/rQHbH7rdojexntrleRmjXYnaNwnpR
         UYPLb8cJAwVwuD142QqXH469GnZAhIK05jMTkgzW/eIrg9HM/EbFaf/nLpXBOUuHVFIp
         rKs1jxehZztPF6qxj7zUpMkbMX0m3gT70qPPQAgz/AjyDLuMA0qMIs+lFUYjmxzDeOy4
         xaVKyBCq2zI81cfJhrZuuqCDkEyiHy52DhvKc0ucsaXhM05eb8wqmJGFTCKADS+2fI8u
         Jgx+xXD7nISsOxRYlJ1hmhllXW4ancaqZjffuAjSHMo4V3g+UK+UyMc12naN7UxijTKw
         jsEg==
X-Forwarded-Encrypted: i=1; AL+hErEx1U+HaQq9jitlKyz4PVnjwx5IA73hV8GwXRWqP3NuVqLvG3qn9OrsepfNSUDxbU0f0l54Iqva34khOQDmqlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwtGltEFo4jwV8X8t490e/Ej693Pkpq0Z9szN09znYYDjjlufe
	p5Xl2P9cQAS2BSQwVIOmmVgScTElelJVz/6PkQ/a18Kmb2htlCi82FLXktajeqkkQ1vItAIV
X-Gm-Gg: AZFdTZfSrTgZnZLHzepn9VsnL/7aUZfAbtmBT7bGW5RIgqbd3FpijZfBI0BT7cqdExO
	yRHzgxIwg21BSEqC0geKcOTUedRMYhfKtuc/tuvnDgRdYk09ySsz0/m5Fcu2WdjkTVG+lvXsRTQ
	qR05gVxmN0VCg6uzRUqCxmv5erdvqBvGPwoPQpN2t2jehQDotA3+rd3W2B3J4b/Jya5g+vO+hT9
	3fDorhAsJA/HnRF90pLE+NYIiQ0PnmnHVm8pgH8S11DMv97ls8BkEvzwMoSDVVNQcesd4QHx7Gw
	3ekghuu7iojxgaeN1jmADtNzAGRcuwcYu8oQ2l0ah2gBKteOc9kTsOuzNU/EAHHqvQ1PNuSK3eO
	Lsn8kkTIvH3Pby/HJJfisLKWo3fH5bMrrqba18R5zKVykzFH1DMVdJTwAgDkWav8ngBzACW9jGp
	vUyy3BOZMUdSd44ryekrCkrkK9InKILxdfnaGEoirllDxiqlTdogiZvH9p0lRMjXku2HITOdXFV
	cQzh3M08J47AxUVXGpNe4JYzCk3uYp+0URqfcWnWd/PLmRi5hV2uaTSw1WFwzQaUDBl3tzXKutP
	8/PaERGr40dMhUitZ+Fx17uNOtG4ucaCyJHNqYSb
X-Received: by 2002:a05:7300:5b89:b0:387:490c:a366 with SMTP id 5a478bee46e88-389fc9b2ffbmr3497716eec.41.1797149507836;
        Sun, 13 Dec 2026 00:11:47 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm15404393eec.22.2026.12.13.00.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:11:47 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Sun, 13 Dec 2026 16:11:38 +0800
Message-ID: <20261213081138.2237272-1-flashhhhha@gmail.com>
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

Fragments are orphaned when they are queued for reassembly, and the
memory of the queues is not charged to any memory cgroup. It is only
bounded by the per netns ipfrag_high_thresh sysctl, or its IPv6 and
conntrack counterparts, which have no upper limit and are writable by
the owner of the user namespace of the netns.

An unprivileged user can thus own a network namespace whose queues hold
much more memory than its memory cgroup allows: in a test with
memory.max=64M, incomplete IPv4 datagrams held 123 MiB of unreclaimable
memory, while memory.current stayed below 1 MiB.

Charge the memory accounted in fqdir->mem to the memory cgroup that
struct net is charged to, i.e. the one of the task which created the
netns. It is looked up from struct net rather than from the current
task, because fqdir_init() also runs for all the existing netns when
nf_defrag_ipv6 or 6lowpan registers its pernet operations. A reference
on its obj_cgroup is kept in the fqdir, as BPF maps do for their
elements.

Fragments can be queued in atomic context, so the charges use
GFP_NOWAIT. A new queue is charged before it is allocated, and is not
created when the charge fails. A fragment is charged right before it is
linked, after the duplicate and overlap checks; when that charge fails,
inet_frag_queue_insert() returns IPFRAG_NOMEM, which its callers handle
like the other insertion errors. The memory added by
inet_frag_reasm_prepare() is force charged, as the reassembly releases
it right away. The limit is not strict: GFP_NOWAIT charges can be
served from the per-cpu stock, including bytes force charged elsewhere
in the cgroup.

When a daemon creates the netns on behalf of a container, the queues
are charged to the daemon's cgroup, as struct net already is. Nothing
changes for init_net, for a netns created in the root cgroup, or when
kmem accounting is disabled.

Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Not a regression and no crash, hence net-next and no Fixes tag.

This is the first user of obj_cgroup_charge() and mem_cgroup_from_virt()
outside of mm/, and the objcg is obtained through set_active_memcg().
I can add a helper to memcontrol.c instead if that is preferred.

Tested on net-next d5cf954cebe4 in a QEMU x86_64 guest with cgroup v2:
- The IPv4 test above: the queues now stop when memory.current reaches
  memory.max, and the charge goes away with the netns.
- Duplicate fragments at memory.max: 20 duplicates sent to a queued IPv4
  datagram keep the queue alive with no ReasmFails increase.
- Lazy module load: loading nf_defrag_ipv6 from a non-root cgroup leaves
  init_net queues uncharged and charges queues in a pre-existing netns
  to that netns's cgroup, not to the loader's.
- 8000 and 60000 byte datagrams over a 1500 MTU loopback, IPv4 and IPv6:
  no loss in a cgroup or in the root cgroup. Same for 8000 byte ones
  (4 x 20000 datagrams) in a cgroup kept at memory.max by page cache.
- Removing the cgroup while the netns holds charged fragments moves the
  charge to the parent. Conntrack IPv6 defrag queues are charged too.
- Round trip rate of fragmented datagrams (8000 and 60000 B, IPv4 and
  IPv6, median of 10 runs on a non-debug kernel): -5.5% to -3.2%
  relative to the root cgroup (unpatched: -1.6% to +3.1%); root cgroup
  rate is unchanged within noise.
- No report with lockdep, KASAN, DEBUG_VM and DEBUG_ATOMIC_SLEEP.
- Build tested with W=1 on x86_64 (CONFIG_MEMCG=n and allmodconfig) and
  i386.

The limit is not strict: memory force charged elsewhere in the cgroup
by GFP_ATOMIC allocations made in process context can end up used by
the fragment charges through the per-cpu stock. In one IPv6 test
(5000 x 40 fragments), the queues reached 100 MiB with memory.max=64M
this way, growing with the number of fragments sent. Refusing the
charges while the cgroup is at memory.max prevented it, but also
dropped 5-10% of the datagrams in the page cache case above, so this
patch does not do it.

 include/net/inet_frag.h  |   5 ++
 net/ipv4/inet_fragment.c | 121 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 122 insertions(+), 4 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index ea5a5484c65e..1c24b04a4bcb 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -19,6 +19,10 @@ struct fqdir {
 	struct inet_frags	*f;
 	struct net		*net;
 	bool			dead;
+#ifdef CONFIG_MEMCG
+	/* memory cgroup charged for the queues, NULL if none */
+	struct obj_cgroup	*objcg;
+#endif
 
 	struct rhashtable       rhashtable ____cacheline_aligned_in_smp;
 
@@ -176,6 +180,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OVERLAP	2
 #define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4
+#define IPFRAG_NOMEM	5
 
 /* Max sum of the truesize of fragments in a queue. This keeps the sums
  * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f809ba8b5f7d..cd1a25abcd4f 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -9,7 +9,9 @@
 
 #include <linux/list.h>
 #include <linux/spinlock.h>
+#include <linux/memcontrol.h>
 #include <linux/module.h>
+#include <linux/sched/mm.h>
 #include <linux/timer.h>
 #include <linux/mm.h>
 #include <linux/random.h>
@@ -102,6 +104,84 @@ const u8 ip_frag_ecn_table[16] = {
 };
 EXPORT_SYMBOL(ip_frag_ecn_table);
 
+#ifdef CONFIG_MEMCG
+/* Queued fragments are orphaned, and might have been sent by someone else.
+ * Charge the memory of the queues of a netns to the memory cgroup which
+ * struct net is charged to, i.e. the one of the task which created the
+ * netns, so that raising the per netns limits does not let the netns use
+ * memory outside of this cgroup. Do not use the current task: fqdir_init()
+ * also runs when a module registers its pernet operations, for all the
+ * existing netns, in the context of the task loading the module.
+ */
+static void fqdir_memcg_init(struct fqdir *fqdir)
+{
+	struct obj_cgroup *objcg = NULL;
+	struct mem_cgroup *memcg, *old;
+
+	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
+		return;
+
+	rcu_read_lock();
+	memcg = mem_cgroup_from_virt(fqdir->net);
+	for (; memcg && !mem_cgroup_is_root(memcg);
+	     memcg = parent_mem_cgroup(memcg)) {
+		if (mem_cgroup_tryget_online(memcg)) {
+			old = set_active_memcg(memcg);
+			objcg = get_obj_cgroup_from_current();
+			set_active_memcg(old);
+			mem_cgroup_put(memcg);
+			break;
+		}
+	}
+	rcu_read_unlock();
+
+	/* Nothing to limit for the root cgroup, and no reference to put. */
+	if (objcg && obj_cgroup_is_root(objcg))
+		objcg = NULL;
+	fqdir->objcg = objcg;
+}
+
+static void fqdir_memcg_exit(struct fqdir *fqdir)
+{
+	obj_cgroup_put(fqdir->objcg);
+}
+
+/* Called in atomic context: a GFP_ATOMIC charge is forced and never fails.
+ * A GFP_NOWAIT charge does not reclaim, and fails if it needs pages above
+ * the cgroup limit. It can still be served by the per-cpu stock, so the
+ * limit is not strict: bytes force charged elsewhere can end up here.
+ */
+static bool frag_memcg_charge(struct fqdir *fqdir, unsigned int size,
+			      gfp_t gfp)
+{
+	return !fqdir->objcg || !obj_cgroup_charge(fqdir->objcg, gfp, size);
+}
+
+static void frag_memcg_uncharge(struct fqdir *fqdir, unsigned int size)
+{
+	if (fqdir->objcg)
+		obj_cgroup_uncharge(fqdir->objcg, size);
+}
+#else
+static void fqdir_memcg_init(struct fqdir *fqdir)
+{
+}
+
+static void fqdir_memcg_exit(struct fqdir *fqdir)
+{
+}
+
+static bool frag_memcg_charge(struct fqdir *fqdir, unsigned int size,
+			      gfp_t gfp)
+{
+	return true;
+}
+
+static void frag_memcg_uncharge(struct fqdir *fqdir, unsigned int size)
+{
+}
+#endif
+
 int inet_frags_init(struct inet_frags *f)
 {
 	f->frags_cachep = kmem_cache_create(f->frags_cache_name, f->qsize, 0, 0,
@@ -170,6 +250,7 @@ static void fqdir_free_fn(struct work_struct *work)
 		if (refcount_dec_and_test(&f->refcnt))
 			complete(&f->completion);
 
+		fqdir_memcg_exit(fqdir);
 		kfree(fqdir);
 	}
 }
@@ -200,6 +281,7 @@ int fqdir_init(struct fqdir **fqdirp, struct inet_frags *f, struct net *net)
 		kfree(fqdir);
 		return res;
 	}
+	fqdir_memcg_init(fqdir);
 	refcount_inc(&f->refcnt);
 	*fqdirp = fqdir;
 	return 0;
@@ -334,6 +416,7 @@ void inet_frag_queue_flush(struct inet_frag_queue *q,
 	reason = reason ?: SKB_DROP_REASON_FRAG_REASM_TIMEOUT;
 	sum = inet_frag_rbtree_purge(&q->rb_fragments, reason);
 	sub_frag_mem_limit(q->fqdir, sum);
+	frag_memcg_uncharge(q->fqdir, sum);
 	q->rb_fragments = RB_ROOT;
 	q->fragments_tail = NULL;
 	q->last_run_head = NULL;
@@ -363,6 +446,7 @@ void inet_frag_destroy(struct inet_frag_queue *q)
 	call_rcu(&q->rcu, inet_frag_destroy_rcu);
 
 	sub_frag_mem_limit(fqdir, sum);
+	frag_memcg_uncharge(fqdir, sum);
 }
 EXPORT_SYMBOL(inet_frag_destroy);
 
@@ -372,9 +456,14 @@ static struct inet_frag_queue *inet_frag_alloc(struct fqdir *fqdir,
 {
 	struct inet_frag_queue *q;
 
+	if (!frag_memcg_charge(fqdir, f->qsize, GFP_NOWAIT))
+		return NULL;
+
 	q = kmem_cache_zalloc(f->frags_cachep, GFP_ATOMIC);
-	if (!q)
+	if (!q) {
+		frag_memcg_uncharge(fqdir, f->qsize);
 		return NULL;
+	}
 
 	q->fqdir = fqdir;
 	f->constructor(q, arg);
@@ -443,6 +532,16 @@ struct inet_frag_queue *inet_frag_find(struct fqdir *fqdir, void *key,
 }
 EXPORT_SYMBOL(inet_frag_find);
 
+/* Charged right before the fragment is linked, so that a duplicate is
+ * still dropped alone. Uncharged when the fragment leaves the queue, with
+ * fqdir->mem that the caller increases after a successful insertion.
+ */
+static bool frag_memcg_charge_skb(struct inet_frag_queue *q,
+				  struct sk_buff *skb)
+{
+	return frag_memcg_charge(q->fqdir, skb->truesize, GFP_NOWAIT);
+}
+
 int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 			   int offset, int end)
 {
@@ -471,13 +570,17 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 	 * Duplicates, however, should be ignored (i.e. skb dropped, but the
 	 * queue/fragments kept for later reassembly).
 	 */
-	if (!last)
+	if (!last) {
+		if (!frag_memcg_charge_skb(q, skb))
+			return IPFRAG_NOMEM;
 		fragrun_create(q, skb);  /* First fragment. */
-	else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
+	} else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
 		/* This is the common case: skb goes to the end. */
 		/* Detect and discard overlaps. */
 		if (offset < FRAG_CB(last)->ip_defrag_offset + last->len)
 			return IPFRAG_OVERLAP;
+		if (!frag_memcg_charge_skb(q, skb))
+			return IPFRAG_NOMEM;
 		if (offset == FRAG_CB(last)->ip_defrag_offset + last->len)
 			fragrun_append_to_last(q, skb);
 		else
@@ -510,6 +613,8 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 		/* Here we have parent properly set, and rbn pointing to
 		 * one of its NULL left/right children. Insert skb.
 		 */
+		if (!frag_memcg_charge_skb(q, skb))
+			return IPFRAG_NOMEM;
 		fragcb_clear(skb);
 		rb_link_node(&skb->rbnode, parent, rbn);
 		rb_insert_color(&skb->rbnode, &q->rb_fragments);
@@ -620,8 +725,13 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		goto out_restore_sk;
 
 	delta += head->truesize;
-	if (delta)
+	if (delta) {
 		add_frag_mem_limit(q->fqdir, delta);
+		/* skb_unclone() does not shrink truesize. The reassembly
+		 * is about to release all this memory, force the charge.
+		 */
+		frag_memcg_charge(q->fqdir, delta, GFP_ATOMIC);
+	}
 
 	/* If the first fragment is fragmented itself, we split
 	 * it to two chunks: the first with data and paged part
@@ -644,6 +754,7 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
 		add_frag_mem_limit(q->fqdir, clone->truesize);
+		frag_memcg_charge(q->fqdir, clone->truesize, GFP_ATOMIC);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
 	} else {
@@ -731,6 +842,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
 		}
 	}
 	sub_frag_mem_limit(q->fqdir, sum_truesize);
+	frag_memcg_uncharge(q->fqdir, sum_truesize);
 
 	*nextp = NULL;
 	skb_mark_not_on_list(head);
@@ -767,6 +879,7 @@ struct sk_buff *inet_frag_pull_head(struct inet_frag_queue *q)
 		q->fragments_tail = NULL;
 
 	sub_frag_mem_limit(q->fqdir, head->truesize);
+	frag_memcg_uncharge(q->fqdir, head->truesize);
 
 	return head;
 }

base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.43.0

