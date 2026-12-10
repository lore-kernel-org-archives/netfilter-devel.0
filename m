Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915123;
	b=dOibfNumJm6FjAKJPEhYkcMOvKQpeUOeWPoqG87DVR7il6gsM68OyAukJVp7LyU35eMA
	 3rzBVsS8aU+3WKvnE4ep8ZCtX7nnYeaSUSXTI7Cc/+Bh2G65LmnjzHgT0LIiQEWAbdSzh
	 XY3bB2dgAN8OgO3a2mIfYwYGgtGcWmeWRZU74g9aZtwskPXKezrWijGcWBPt/pVK1Q19j
	 SSH8r2vI2FbYlEo3IIj3JjtdqxYCWnaGQ6UuuB11Mp4Mu78eo2D9ewg3RfNHWiB90ZJpB
	 07843k+WHB+agEk4pjkZxqh9jlp0zNJl/Kjbt3MskGT4BV2olTvj4ijLAXunE6eD9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915123;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7y2yXCiybFSV0IY7Yh4oDSK3vxal0FTdjway4tsOtdc=;
	b=OVjU8ALGMIcoTrGS7r7y+XInt35Kr3Eyg5lQ+smTDann6/ZD3D6cjDpiS4tsrPDext5N
	 Ep7c8x+q2G5cKRyHSAPOZF2fEVKGtjP5dTJMzSoox19N1OLI8y0pM7OMHac7sIifW1Syl
	 RXEQbg+g1KeVgSFZmMyQ4752XfLko8CgLWmGhGR+pPVsoZlrwTvMApo07ArSxLz6LCLX7
	 0KMasz1X+ZkskzceCf5CYD+os1wlOP39EWjYfr3USOaNxsw1H3NAEp0847+07te+0IrE2
	 BCOzqZRGAIuogEfFR3TZ4WGTpIPUZLJVsPY78dZ4eOwRFon665KN+IFgjAa6g0dtbwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BC9606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id E2CBB6042E; Thu, 10 Dec 2026 16:05:20 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>,
	Jozsef Kadlecsik <kadlec@netfilter.org>
Subject: [PATCH nf-next 9/9] netfilter: ipset: improve lockdep coverage
Date: Thu, 10 Dec 2026 16:04:36 +0100
Message-ID: <20261210150436.15105-10-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150436.15105-1-fw@strlen.de>
References: <20261210150436.15105-1-fw@strlen.de>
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

Avoid always-true arguments to rcu_dereference_protected(), they defeat
lockdep.

Replace them with real conditions:
- ip_set_init_comment() uses rcu_dereference_check() with the nfnl
  mutex.  It is called from uadd, which holds the nfnl mutex, and from
  the hash types' packet path (-j SET) when an existing entry is
  replaced.  The latter only holds rcu_read_lock(), but operates on a
  not yet published element, so the check also allows rcu read side
  protection.  Document this with a kernel-doc comment, the old "Called
  from uadd only" claim was not correct.
- the rnets dereferences in the hash types use a new helper that
  requires set->lock.
- ip_set_ref_netlink() uses rcu_dereference() instead of
  rcu_dereference_raw().

Add lockdep assertions to the add and delete paths of the bitmap and
list:set types to have more confidence that set->lock is held.

ip_set_comment_free() is called from different contexts.  Bitmap and
list:set callers hold set->lock, or the set is being destroyed (the new
"dead" flag), so check for exactly that.

The hash types call it from rcu read side critical sections without
set->lock.  This is safe because the element is owned exclusively by the
caller: it is either already unlinked (rhashtable_remove_fast() or
rhashtable_replace_fast() succeeded, removed under the group lock,
detached by flush) or it was never published.  Lockdep cannot verify
that, so add ip_set_ext_destroy_exclusive() for those callers, which
skips the lock check and documents the reason.

Jozsef suggests to add a "dead" flag, make it so.

Suggested-by: Jozsef Kadlecsik <kadlec@netfilter.org>
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/linux/netfilter/ipset/ip_set.h  | 17 ++++++
 net/netfilter/ipset/ip_set_bitmap_gen.h |  8 ++-
 net/netfilter/ipset/ip_set_core.c       | 78 ++++++++++++++++++++-----
 net/netfilter/ipset/ip_set_hash_gen.h   | 14 ++---
 net/netfilter/ipset/ip_set_list_set.c   |  8 ++-
 5 files changed, 99 insertions(+), 26 deletions(-)

diff --git a/include/linux/netfilter/ipset/ip_set.h b/include/linux/netfilter/ipset/ip_set.h
index 47255eb75213..34ac1044d3e7 100644
--- a/include/linux/netfilter/ipset/ip_set.h
+++ b/include/linux/netfilter/ipset/ip_set.h
@@ -258,6 +258,8 @@ struct ip_set {
 	u8 extensions;
 	/* Create flags */
 	u8 flags;
+	/* set is being destroyed */
+	bool dead;
 	/* Default timeout value, if enabled */
 	u32 timeout;
 	/* Number of elements (vs timeout) */
@@ -272,6 +274,9 @@ struct ip_set {
 	void *data;
 };
 
+#define ipset_dereference_locked(p, set)		\
+	rcu_dereference_protected(p, lockdep_is_held(&(set)->lock))
+
 static inline void
 ip_set_ext_destroy(struct ip_set *set, void *data)
 {
@@ -285,6 +290,18 @@ ip_set_ext_destroy(struct ip_set *set, void *data)
 	}
 }
 
+void ip_set_comment_free_exclusive(struct ip_set *set, void *ptr);
+
+/* Like ip_set_ext_destroy(), for callers that own the element exclusively
+ * (hash types: unlinked from the rhashtable or not yet published).
+ */
+static inline void
+ip_set_ext_destroy_exclusive(struct ip_set *set, void *data)
+{
+	if (SET_WITH_COMMENT(set))
+		ip_set_comment_free_exclusive(set, ext_comment(data, set));
+}
+
 int ip_set_put_flags(struct sk_buff *skb, struct ip_set *set);
 
 /* Netlink CB args */
diff --git a/net/netfilter/ipset/ip_set_bitmap_gen.h b/net/netfilter/ipset/ip_set_bitmap_gen.h
index cf6a7ba2b169..f84ba703166d 100644
--- a/net/netfilter/ipset/ip_set_bitmap_gen.h
+++ b/net/netfilter/ipset/ip_set_bitmap_gen.h
@@ -135,7 +135,11 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	struct mtype *map = set->data;
 	const struct mtype_adt_elem *e = value;
 	void *x = get_ext(set, map, e->id);
-	int ret = mtype_do_add(e, map, flags, set->dsize);
+	int ret;
+
+	lockdep_assert_held(&set->lock);
+
+	ret = mtype_do_add(e, map, flags, set->dsize);
 
 	if (ret == IPSET_ADD_FAILED) {
 		if (SET_WITH_TIMEOUT(set) &&
@@ -182,6 +186,8 @@ mtype_del(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	const struct mtype_adt_elem *e = value;
 	void *x = get_ext(set, map, e->id);
 
+	lockdep_assert_held(&set->lock);
+
 	if (mtype_do_del(e, map))
 		return -IPSET_ERR_EXIST;
 
diff --git a/net/netfilter/ipset/ip_set_core.c b/net/netfilter/ipset/ip_set_core.c
index a145d793e320..a586b8320d36 100644
--- a/net/netfilter/ipset/ip_set_core.c
+++ b/net/netfilter/ipset/ip_set_core.c
@@ -62,7 +62,7 @@ MODULE_ALIAS_NFNL_SUBSYS(NFNL_SUBSYS_IPSET);
 #define ip_set(inst, id)		\
 	ip_set_dereference(inst)[id]
 #define ip_set_ref_netlink(inst,id)	\
-	rcu_dereference_raw((inst)->ip_set_list)[id]
+	rcu_dereference((inst)->ip_set_list)[id]
 #define ip_set_dereference_nfnl(p)	\
 	rcu_dereference_check(p, lockdep_nfnl_is_held(NFNL_SUBSYS_IPSET))
 
@@ -323,14 +323,34 @@ ip_set_comment_uget(struct nlattr *tb)
 	return nla_data(tb);
 }
 
-/* Called from uadd only, protected by the set spinlock.
- * The kadt functions don't use the comment extensions in any way.
+/**
+ * ip_set_init_comment - set the comment extension of an element
+ * @set: the set the element belongs to
+ * @comment: comment extension of the element
+ * @ext: parsed extensions (never NULL); @ext->comment may be NULL
+ *
+ * Replaces any existing comment with a copy of @ext->comment, truncated to
+ * IPSET_MAX_COMMENT_SIZE.  A previous comment is released via kfree_rcu().
+ * If @ext->comment is empty, or the allocation fails, the element is left
+ * without a comment.
+ *
+ * Context: Atomic (GFP_ATOMIC allocation).  Callers must have exclusive
+ * write access to @comment:
+ *
+ * - bitmap and list:set uadd: serialized by set->lock;
+ * - hash uadd and the packet path (-j SET) of the hash types: only
+ *   rcu_read_lock() is held.  @comment MUST belong to a newly allocated
+ *   element that is not yet published, so no other writer can reach it.
+ *
+ * The lockdep check on the old pointer is also satisfied by any
+ * rcu_read_lock(), so for the hash types it cannot detect a missing
+ * serialization.
  */
 void
 ip_set_init_comment(struct ip_set *set, struct ip_set_comment *comment,
 		    const struct ip_set_ext *ext)
 {
-	struct ip_set_comment_rcu *c = rcu_dereference_protected(comment->c, 1);
+	struct ip_set_comment_rcu *c = ip_set_dereference_nfnl(comment->c);
 	size_t len = ext->comment ? strlen(ext->comment) : 0;
 
 	if (unlikely(c)) {
@@ -362,8 +382,19 @@ ip_set_put_comment(struct sk_buff *skb, const struct ip_set_comment *comment)
 	return nla_put_string(skb, IPSET_ATTR_COMMENT, c->str);
 }
 
+static void
+__ip_set_comment_free(struct ip_set *set, struct ip_set_comment *comment,
+		      struct ip_set_comment_rcu *c)
+{
+	if (unlikely(!c))
+		return;
+	atomic64_sub(sizeof(*c) + strlen(c->str) + 1, &set->ext_size);
+	rcu_assign_pointer(comment->c, NULL);
+	kfree_rcu(c, rcu);
+}
+
 /* Called from uadd/udel, flush or the garbage collectors protected
- * by the set spinlock.
+ * by the set spinlock (bitmap, list:set).
  * Called when the set is destroyed and when there can't be any user
  * of the set data anymore.
  */
@@ -371,16 +402,27 @@ static void
 ip_set_comment_free(struct ip_set *set, void *ptr)
 {
 	struct ip_set_comment *comment = ptr;
-	struct ip_set_comment_rcu *c;
 
-	c = rcu_dereference_protected(comment->c, 1);
-	if (unlikely(!c))
-		return;
-	atomic64_sub(sizeof(*c) + strlen(c->str) + 1, &set->ext_size);
-	rcu_assign_pointer(comment->c, NULL);
-	kfree_rcu(c, rcu);
+	__ip_set_comment_free(set, comment,
+			      rcu_dereference_protected(comment->c,
+					lockdep_is_held(&set->lock) ||
+					set->dead));
 }
 
+/* Hash types: the element is owned exclusively by the caller (already
+ * unlinked from the rhashtable, or not yet published), so no lock is
+ * needed to serialize against other writers.  Readers are protected by
+ * kfree_rcu().
+ */
+void ip_set_comment_free_exclusive(struct ip_set *set, void *ptr)
+{
+	struct ip_set_comment *comment = ptr;
+
+	__ip_set_comment_free(set, comment,
+			      rcu_dereference_protected(comment->c, 1));
+}
+EXPORT_SYMBOL_GPL(ip_set_comment_free_exclusive);
+
 typedef void (*destroyer)(struct ip_set *, void *);
 /* ipset data extension types, in size order */
 
@@ -1014,6 +1056,12 @@ static int ip_set_none(struct sk_buff *skb, const struct nfnl_info *info,
 	return -EOPNOTSUPP;
 }
 
+static void ip_set_destroy_set(struct ip_set *set)
+{
+	set->dead = true;
+	set->variant->destroy(set);
+}
+
 static int ip_set_create(struct sk_buff *skb, const struct nfnl_info *info,
 			 const struct nlattr * const attr[])
 {
@@ -1129,7 +1177,7 @@ static int ip_set_create(struct sk_buff *skb, const struct nfnl_info *info,
 
 cleanup:
 	set->variant->cancel_gc(set);
-	set->variant->destroy(set);
+	ip_set_destroy_set(set);
 put_out:
 	module_put(set->type->me);
 out:
@@ -1149,7 +1197,7 @@ ip_set_setname_policy[IPSET_ATTR_CMD_MAX + 1] = {
 static void
 destroy_and_free_set(struct ip_set *set)
 {
-	set->variant->destroy(set);
+	ip_set_destroy_set(set);
 	module_put(set->type->me);
 	kfree(set);
 }
@@ -1182,7 +1230,7 @@ _destroy_all_sets(struct ip_set_net *inst)
 		set = ip_set(inst, i);
 		if (set) {
 			ip_set(inst, i) = NULL;
-			set->variant->destroy(set);
+			ip_set_destroy_set(set);
 			module_put(set->type->me);
 			kfree(set);
 		}
diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 373c20709e8f..5a3bb7d58e0a 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -12,8 +12,6 @@
 #include <linux/netfilter/nfnetlink.h>
 #include <linux/netfilter/ipset/ip_set.h>
 
-#define __ipset_dereference(p)		\
-	rcu_dereference_protected(p, 1)
 #define ipset_dereference_nfnl(p)	\
 	rcu_dereference_protected(p,	\
 		lockdep_nfnl_is_held(NFNL_SUBSYS_IPSET))
@@ -416,7 +414,7 @@ struct htype {
 	typeof(set) __set = (set);						\
 	typeof(e) __e = (e);							\
 	mtype_del_cidr_all(__set, __set->data, &__e->elem);			\
-	ip_set_ext_destroy(__set, &__e->elem);					\
+	ip_set_ext_destroy_exclusive(__set, &__e->elem);			\
 	kfree_rcu(__e, rcu);							\
 } while (0)
 
@@ -447,7 +445,7 @@ mtype_add_cidr(struct ip_set *set, struct htype *h, u8 cidr, u8 n)
 	struct net_prefix np;
 
 	spin_lock_bh(&set->lock);
-	nets = __ipset_dereference(h->rnets[n]);
+	nets = ipset_dereference_locked(h->rnets[n], set);
 	/* Add in increasing prefix order, so larger cidr first */
 	for (i = 0, found = -1; i < nets->len; i++) {
 		np = READ_ONCE(nets->nets[i]);
@@ -520,7 +518,7 @@ mtype_del_cidr(struct ip_set *set, struct htype *h, u8 cidr, u8 n)
 	BUILD_BUG_ON(sizeof(struct net_prefix) != sizeof(u32));
 
 	spin_lock_bh(&set->lock);
-	nets = __ipset_dereference(h->rnets[n]);
+	nets = ipset_dereference_locked(h->rnets[n], set);
 	for (i = 0, found = -1; i < nets->len; i++) {
 		np = READ_ONCE(nets->nets[i]);
 		if (np.count && np.cidr == cidr) {
@@ -1215,7 +1213,7 @@ mtype_add_replace_old(struct ip_set *set, struct htype *h,
 			atomic64_add(atomic64_read(&old_c->bytes), &new_c->bytes);
 	}
 
-	ip_set_ext_destroy(set, &old->elem);
+	ip_set_ext_destroy_exclusive(set, &old->elem);
 	kfree_rcu(old, rcu);
 	mtype_del_cidr_all(set, h, d);
 }
@@ -1324,7 +1322,7 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 		ret = rhashtable_lookup_insert_key(&h->ht, d, &e->node, mtype_rht_params);
 	}
 	if (ret) {
-		ip_set_ext_destroy(set, &e->elem);
+		ip_set_ext_destroy_exclusive(set, &e->elem);
 		kfree_rcu(e, rcu);
 		/* error: Undo mtype_add_cidr(). */
 		mtype_del_cidr_all(set, h, d);
@@ -1387,7 +1385,7 @@ mtype_del(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	if (ret)
 		goto out_unlock;
 	mtype_del_cidr_all(set, h, d);
-	ip_set_ext_destroy(set, &e->elem);
+	ip_set_ext_destroy_exclusive(set, &e->elem);
 	kfree_rcu(e, rcu);
 #endif
 out_unlock:
diff --git a/net/netfilter/ipset/ip_set_list_set.c b/net/netfilter/ipset/ip_set_list_set.c
index d43af739ee21..4f925dd73e6e 100644
--- a/net/netfilter/ipset/ip_set_list_set.c
+++ b/net/netfilter/ipset/ip_set_list_set.c
@@ -136,8 +136,6 @@ list_set_kadt(struct ip_set *set, const struct sk_buff *skb,
 	return ret;
 }
 
-/* Userspace interfaces: we are protected by the nfnl mutex */
-
 static void
 list_set_del(struct ip_set *set, struct set_elem *e)
 {
@@ -212,6 +210,8 @@ static void
 list_set_init_extensions(struct ip_set *set, const struct ip_set_ext *ext,
 			 struct set_elem *e)
 {
+	lockdep_assert_held(&set->lock);
+
 	if (SET_WITH_COUNTER(set))
 		ip_set_init_counter(ext_counter(e, set), ext);
 	if (SET_WITH_COMMENT(set))
@@ -232,6 +232,8 @@ list_set_uadd(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	struct set_elem *e, *n, *prev, *next;
 	bool flag_exist = flags & IPSET_FLAG_EXIST;
 
+	lockdep_assert_held(&set->lock);
+
 	/* Find where to add the new entry */
 	n = prev = next = NULL;
 	list_for_each_entry_rcu(e, &map->members, list) {
@@ -315,6 +317,8 @@ list_set_udel(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	struct set_adt_elem *d = value;
 	struct set_elem *e, *n, *next, *prev = NULL;
 
+	lockdep_assert_held(&set->lock);
+
 	list_for_each_entry_safe(e, n, &map->members, list) {
 		if (SET_WITH_TIMEOUT(set) &&
 		    ip_set_timeout_expired(ext_timeout(e, set)))
-- 
2.56.1

