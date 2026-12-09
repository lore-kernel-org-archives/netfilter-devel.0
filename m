Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780394;
	b=CEowSkKfPDC4YqUdS/I5kjgs3bTLaC9KcIKQYigEGGS4zvKq+gVUz17sZUQoc+Vzu6OQ
	 Y1Qobco5qQXJLf15LBDtbRwI09EGHEwN6ZEfK6xSojVNwNsBBEzMpEgeeLBBgbnHfrznD
	 1D1wqxR28bpAhLXJDy6bq9AC9aPArCmLbctMDAifjzrrf8R+RPf18KIkm+CAt1/uIcqNu
	 C/umwWyo9j4huPtD2P3pjL5kFPV0IjhbEshF4z1P79Lp3aHAJjizXCpT4HoqOvl4dlQwc
	 tLJec0lEWIsHZ8RRYYGRpI47/bxxEtSXGOqrsbwilV9finWGyk/ld9raDroNOTyQ40Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780394;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+0/+2zWkkJKRVxfz+FOdWn8qyWN/E9aXS0lPg8i1AB0=;
	b=QkniVMhyNCER+U2KX29pkkZNXiwSaNn0yCkiJ6a92om56OFjTgmtmnrcx4kSe/+3ab9F
	 cg9wAmVt1IhJEgK7lQAE7gkk4T0ITcr9dMQYAZwSQe6piJuPXHwL8BCuzoEHAarlgi0se
	 4LIvjNFYgR7jK3obnsoYLtOkhVlq70PER6au33I9PkPXKJApJewBiDss+/FdKRjqxG4pR
	 XIkXtOCGllHtJdFhbt90dNUkghM2saxGqaxanmWg7ayd+hZZw349elFZ1eT5ffz2H3AKh
	 j9+EDaQ24AOfkeum8iKG4fM4NluppFwxdnS8xICPGCx0j2/iQ99B2wAJ89K4VyAwDHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k442Obgh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB399606A32D;
	Wed,  9 Dec 2026 01:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k442Obgh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347C31F0092B;
	Wed,  9 Dec 2026 01:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780393;
	bh=+0/+2zWkkJKRVxfz+FOdWn8qyWN/E9aXS0lPg8i1AB0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k442Obgh6vkG2JXIClq8El1g7b1PEGtLJyXgnUATz36HTK3Rt6rX1TFvChTivY4bK
	 19Hzkd61pba+UvwdlFIKQ9fc0hhiM+aqyzdYjGktYbfsqmNuw4GhDUD/o/DejTsRlo
	 YaBbbwfgjT8Zg0zD6+jWz7qtOZGHQSTRdiTzkm0Zi44572VisKB5P5aA5wgNdvgLEE
	 PJ7tw3o1hcxIyU+qI7zb1mQGL1E0ZgVwpyCVG3D815f5NyFI/f1Xfu1pMZdFrRo6Fw
	 ZhqGuPA2YwIWtc7gZzQD5uij4oRYCEPrDB28Rtc52OxEWN6SXigOTq/vWJ2yaH5ywm
	 fuA5GCMLkTt7A==
Subject: Re: [PATCH net-next 3/5] netfilter: ipset: replace internal hash
 table with rhashtable
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Wed, 09 Dec 2026 01:39:52 +0000
Message-ID: <179678039274.3148.13075343998646792708@kernel.org>
In-Reply-To: <20261208011540.2179355-4-pablo@netfilter.org>
References: <20261208011540.2179355-4-pablo@netfilter.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mtype_list() in net/netfilter/ipset/ip_set_hash_gen.h has no
  reschedule point.
- [Medium] Hash-set dumps no longer give a consistent view, and userspace
  is not told when they are interrupted.
- [Medium] netfilter: ipset: mtype_del() spuriously fails on concurrent
  replace
- [Low] A hashsize accepted at create is reported in a form that create
  then rejects.
- [Low] The element count in the set header can include expired elements,
  despite what the kernel-doc says.
- [Low] Several comments no longer describe the code after the rhashtable
  conversion, and they are unchanged at the end of the series.

--

netfilter: ipset: replace internal hash table with rhashtable

This replaces the ipset hash table (array buckets, region locks and
manual resize) with rhashtable. Each element is now allocated as its
own mtype_rht_elem, forced GC on full sets is removed, and dumps use an
rhashtable walker instead of pinning the table for the whole dump.

> diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
> index a3f6c0aa47f75..e08e5d6e0f091 100644
> --- a/net/netfilter/ipset/ip_set_hash_gen.h
> +++ b/net/netfilter/ipset/ip_set_hash_gen.h

[ ... ]

> @@ -825,248 +611,177 @@ mtype_cancel_gc(struct ip_set *set)
>  		disable_delayed_work_sync(&h->gc.dwork);
>  }
>  

[ ... ]

> +/**
> + * mtype_rht_size() - report element count and element memory of the set
> + * @set: Pointer to the ip_set
> + * @elements: Set to the number of (non-expired) elements
> + * @ext_size: Set to the memory used by the elements, including their
> + *	      extensions and cidr bookkeeping
> + *
> + * Expired elements are collected first so they are not counted.
> + *
> + * The memory used by the rhashtable bucket table itself is not included:
> + * rhashtable offers no accessor for it.
>   */
> -static int
> -mtype_resize(struct ip_set *set, bool retried)
> +static void
> +mtype_rht_size(struct ip_set *set, u32 *elements, size_t *ext_size)
>  {

[ ... ]

> +	const struct htype *h = set->data;
> +
> +	/* Do GC to collect expired elements now so that the reported
> +	 * element count doesn't include expired elements.
> +	 */
> +	if (SET_WITH_TIMEOUT(set))
> +		mtype_gc_do(set);
> +
> +	*elements = ipset_hash_nelems(h);

[Severity: Low]
The kernel-doc says expired elements are not counted. The code, though,
returns ht.nelems after a best-effort GC. Does the count actually match
what the kernel-doc promises?

mtype_gc_do() has its own comment saying "stop+start can miss entries".
Suppose mtype_gc_resched() stops and restarts the walk, and the GC has
already unlinked the remembered iter->p. In that case
rhashtable_walk_start_check() clears iter->p but keeps the old skip
count, so one live entry in that slot gets skipped. Entries that expire
between the GC pass and the nelems read are also counted.

mtype_list() filters out SET_ELEM_EXPIRED entries, so IPSET_ATTR_ELEMENTS
in the header can be larger than the number of elements actually listed.
The old mtype_ext_size() counted non-expired entries directly. The
kernel-doc is still the same at the end of the series.

[ ... ]

> @@ -1633,77 +1098,82 @@ static int
>  mtype_list(const struct ip_set *set,
>  	   struct sk_buff *skb, struct netlink_callback *cb)
>  {

[ ... ]

> -	pr_debug("list hash set %s\n", set->name);
> -	t = (const struct htable *)cb->args[IPSET_CB_PRIVATE];
> -	/* Expire may replace a hbucket with another one */
> -	rcu_read_lock();
> -	for (; cb->args[IPSET_CB_ARG0] < jhash_size(t->htable_bits);
> -	     cb->args[IPSET_CB_ARG0]++) {
> -		cond_resched_rcu();

[ ... ]

> +	rhashtable_walk_start(hti);
> +	{
> +		struct mtype_rht_elem *e, *peeked;
> +		struct nlattr *nested;
> +		void *incomplete;
> +
> +		while ((e = rhashtable_walk_peek(hti))) {
> +			if (IS_ERR(e)) {
> +				if (PTR_ERR(e) == -EAGAIN)
> +					continue;
> +				ret = PTR_ERR(e);
> +				break;
> +			}
> +			peeked = e;
> +next_dump:
> +			if (SET_ELEM_EXPIRED(set, &e->elem))
> +				goto next_entry;

[Severity: Medium]
The commit message says:

  mtype_list() calls mtype_gc_resched() so that dumping a large set with
  many expired entries does not hold one RCU read section for too long.

Is that accurate? mtype_gc_resched() is only called from mtype_gc_do().
That is still true later in the series.

The old loop called cond_resched_rcu() once per bucket. The new loop
runs entirely inside one rhashtable_walk_start() / rhashtable_walk_stop()
pair, which is a single RCU read-side section.

Expired entries jump straight to next_entry without writing anything to
the skb. Empty buckets are skipped inside __rhashtable_walk_find_next().
Neither case can reach the paused exit.

Could one ->list() call then walk the whole table without ever
rescheduling? Two cases look possible:

- A large batch of entries expires after mtype_head() ran its GC on the
  first dump call.
- The table grew large and then emptied. automatic_shrinking is off, so
  every empty bucket is still scanned.

On PREEMPT_NONE or PREEMPT_VOLUNTARY kernels with very large sets, this
might produce RCU stall or soft lockup warnings.

[ ... ]

>  			nla_nest_end(skb, nested);
> +			emitted++;
> +next_entry:
> +			e = rhashtable_walk_next(hti);
> +			if (IS_ERR(e)) {
> +				ret = PTR_ERR(e);
> +				if (ret != -EAGAIN)
> +					break;
> +				ret = 0;

[Severity: Medium]
When rhashtable_walk_next() returns -EAGAIN here, the error is dropped
and the walk carries on. Can this send duplicate or missing elements to
userspace with nothing to show the dump was interrupted?

The old mtype_uref() pinned the struct htable for the whole dump. The
new mtype_uref() only calls rhashtable_walk_enter().

The table can grow from packet-path adds (xt_SET, nft) during or between
dump calls. When it does, rhashtable_rehash_table() clears walker->tbl,
and rhashtable_walk_start_check() then restarts from slot 0 of the new
table:

lib/rhashtable.c:rhashtable_walk_start_check() {
    ...
	if (!iter->walker.tbl) {
		iter->walker.tbl = rht_dereference_rcu(ht->tbl, ht);
		iter->slot = 0;
		iter->skip = 0;
    ...
}

__rhashtable_walk_find_next() also returns -EAGAIN when it moves on to
future_tbl.

NLM_F_DUMP_INTR is never set. So an ipset save of a set that is being
filled from the packet path can contain duplicate add lines, and ipset
restore without -exist then fails with "already added". The save can
also silently leave out elements.

The commit message acknowledges this and leaves NLM_F_DUMP_INTR to a
followup series outside this one. That means every state of this series
ships the unflagged inconsistency.

Could NLM_F_DUMP_INTR be set as part of this conversion instead, for
example via a generation counter recorded in cb->seq?

[ ... ]

> @@ -1729,7 +1199,7 @@ static const struct ip_set_type_variant mtype_variant = {
>  	.head	= mtype_head,
>  	.list	= mtype_list,
>  	.uref	= mtype_uref,
> -	.resize	= mtype_resize,
> +	.resize	= NULL,
>  	.same_set = mtype_same_set,
>  	.cancel_gc = mtype_cancel_gc,
>  	.region_lock = true,

[Severity: Low]
This isn't a bug, but several comments no longer match the code after
this conversion. They are still the same at the end of the series.

In struct ip_set_type_variant in include/linux/netfilter/ipset/ip_set.h:

	/* When adding entries and set is full, try to resize the set */
	int (*resize)(struct ip_set *set, bool retried);
	...
	/* Keep listing private when resizing runs parallel */
	void (*uref)(struct ip_set *set, struct netlink_callback *cb,
		     bool start);
	...
	/* Region-locking is used */
	bool region_lock;

After this patch:

- Nothing implements resize any more.
- mtype_uref() now manages the lifetime of an rhashtable walker.
- For hash types, region_lock now only means that the core must not
  take set->lock.

The code now depends on that last meaning. mtype_add_cidr() and
mtype_del_cidr() take set->lock themselves, and rhashtable_flush_and_free()
sleeps. Clearing region_lock would therefore self-deadlock or sleep in
atomic context.

The comment above mtype_flush_elem() also still says "called by
rhashtable_free_and_destroy". mtype_flush() now calls it through
rhashtable_flush_and_free() as well.

The commit message mentions the resize and region_lock leftovers, but
not the uref and mtype_flush_elem() comments.

[ ... ]

> @@ -1829,7 +1297,12 @@ IPSET_TOKEN(HTYPE, _create)(struct net *net, struct ip_set *set,
>  #endif
>  
>  	if (tb[IPSET_ATTR_HASHSIZE]) {
> +		/* Not used anymore, just for backwards compat, old hash
> +		 * implementation used to -ENOMEM on too large hashsize.
> +		 */
>  		hashsize = ip_set_get_h32(tb[IPSET_ATTR_HASHSIZE]);
> +		if (hashsize > INT_MAX)
> +			return -ENOMEM;
>  		if (hashsize < IPSET_MIMINAL_HASHSIZE)
>  			hashsize = IPSET_MIMINAL_HASHSIZE;
>  	}

[ ... ]

> @@ -1912,10 +1366,7 @@ IPSET_TOKEN(HTYPE, _create)(struct net *net, struct ip_set *set,
>  		else if (h->bucketsize % 2)
>  			h->bucketsize += 1;
>  	}
> -	t->htable_bits = hbits;
> -	t->maxelem = h->maxelem / ahash_numof_locks(hbits);
> -	INIT_LIST_HEAD(&t->ad);
> -	RCU_INIT_POINTER(h->table, t);
> +	h->htable_bits = fls(hashsize - 1);
>  	set->data = h;

[Severity: Low]
Can a hashsize that create accepts here be reported back in a form that
create then rejects?

Any hashsize in (2^30, INT_MAX] passes the INT_MAX check above, and
fls(hashsize - 1) gives htable_bits = 31. mtype_head() then reports:

	nla_put_net32(skb, IPSET_ATTR_HASHSIZE, htonl(jhash_size(h->htable_bits)))

That value is 2^31 = 2147483648, which is above INT_MAX. Replaying the
header through ipset save | ipset restore then fails with -ENOMEM.

Before this patch, htable_size() rejected such sizes at create time, so
every reported hashsize could be created again. This code is still the
same at the end of the series.

[ ... ]

> @@ -1076,299 +791,96 @@ static int
>  mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
>  	  struct ip_set_ext *mext, u32 flags)
>  {
> -	struct htype *h = set->data;
> -	struct htable *t;
> -	const struct mtype_elem *d = value;
> -	struct mtype_elem *data;
> -	struct hbucket *n, *old = ERR_PTR(-ENOENT);
> -	int i, j = -1, ret;
>  	bool flag_exist = flags & IPSET_FLAG_EXIST;
> -	bool deleted = false, forceadd = false, reuse = false;
> -	u32 r, key, multi = 0, elements, maxelem;
> -	u8 npos = 0;
> +	const struct mtype_elem *d = value;
> +	struct htype *h = set->data;
> +	struct mtype_rht_elem *e, *old;
> +	int ret = 0;
>  
>  	rcu_read_lock_bh();
> -	t = rcu_dereference_bh(h->table);
> -	key = HKEY(value, h->initval, t->htable_bits);
> -	r = ahash_region(key);
> -	atomic_inc(&t->uref);
> -	rcu_read_unlock_bh();
> -	elements = t->hregion[r].elements;
> -	maxelem = t->maxelem;
> -	if (elements >= maxelem) {
> -		u32 e;
> -		if (SET_WITH_TIMEOUT(set))
> -			mtype_gc_do(set, h, t, r);
> -		maxelem = h->maxelem;
> -		elements = 0;
> -		for (e = 0; e < ahash_numof_locks(t->htable_bits); e++)
> -			elements += t->hregion[e].elements;
> -		if (elements >= maxelem && SET_WITH_FORCEADD(set))
> -			forceadd = true;
> -	}
> -
> -	spin_lock_bh(&t->hregion[r].lock);
> -	n = rcu_dereference_bh(hbucket(t, key));
> -	if (!n) {
> -		if (forceadd || elements >= maxelem)
> -			goto set_full;
> +	old = rhashtable_lookup(&h->ht, d, mtype_rht_params);
> +	if (old && SET_ELEM_EXPIRED(set, &old->elem)) {
> +		/* simple case: element is expired, same as old == NULL. */
> +		if (rhashtable_remove_fast(&h->ht, &old->node,
> +					   mtype_rht_params) == 0)
> +			ipset_hash_elem_destroy_free(set, old);
>  		old = NULL;
> -		n = kzalloc(sizeof(*n) + AHASH_INIT_SIZE * set->dsize,
> -			    GFP_ATOMIC);
> -		if (!n) {
> -			ret = -ENOMEM;
> -			goto unlock;
> -		}
> -		n->size = AHASH_INIT_SIZE;
> -		t->hregion[r].ext_size +=
> -			ext_size(AHASH_INIT_SIZE, set->dsize);
> -		goto copy_elem;
>  	}
> -	npos = smp_load_acquire(&n->pos);
> -	for (i = 0; i < npos; i++) {
> -		if (!test_bit(i, n->used)) {
> -			/* Reuse first deleted entry */
> -			if (j == -1) {
> -				deleted = reuse = true;
> -				j = i;
> -			}
> -			continue;
> -		}
> -		data = ahash_data(n, i, set->dsize);
> -		if (mtype_data_equal(data, d, &multi)) {
> -			if (flag_exist || SET_ELEM_EXPIRED(set, data)) {
> -				/* Just the extensions could be overwritten */
> -				j = i;
> -				goto overwrite_extensions;
> -			}
> -			ret = -IPSET_ERR_EXIST;
> -			goto unlock;
> -		}
> -		/* Reuse first timed out entry */
> -		if (SET_ELEM_EXPIRED(set, data) && j == -1) {
> -			j = i;
> -			reuse = true;
> -		}
> -	}
> -	if (reuse || forceadd) {
> -		if (j == -1)
> -			j = 0;
> -		data = ahash_data(n, j, set->dsize);
> -		if (!deleted) {
> -			mtype_del_cidr_all(set, h, data);
> -			ip_set_ext_destroy(set, data);
> -			t->hregion[r].elements--;
> -		}
> -		goto copy_data;
> -	}
> -	if (elements >= maxelem)
> -		goto set_full;
> -	/* Create a new slot */
> -	if (npos >= n->size) {
> -#ifdef IP_SET_HASH_WITH_MULTI
> -		if (h->bucketsize >= AHASH_MAX_TUNED)
> -			goto set_full;
> -		else if (h->bucketsize <= multi)
> -			h->bucketsize += AHASH_INIT_SIZE;
> -#endif
> -		if (n->size >= AHASH_MAX(h)) {
> -			/* Trigger rehashing */
> -			mtype_data_next(&h->next, d);
> -			ret = -EAGAIN;
> -			goto resize;
> -		}
> -		old = n;
> -		n = kzalloc(sizeof(*n) +
> -			    (old->size + AHASH_INIT_SIZE) * set->dsize,
> -			    GFP_ATOMIC);
> -		if (!n) {
> -			ret = -ENOMEM;
> -			goto unlock;
> -		}
> -		memcpy(n, old, sizeof(struct hbucket) +
> -		       old->size * set->dsize);
> -		n->size = old->size + AHASH_INIT_SIZE;
> -		t->hregion[r].ext_size +=
> -			ext_size(AHASH_INIT_SIZE, set->dsize);
> +
> +	e = mtype_new_elem(set, h, d, ext, flags, old, flag_exist);
> +	if (IS_ERR(e)) {
> +		ret = PTR_ERR(e);
> +		goto out_rcu_unlock;
>  	}
>  
> -copy_elem:
> -	j = npos++;
> -	data = ahash_data(n, j, set->dsize);
> -copy_data:
> -	t->hregion[r].elements++;
> -#ifdef IP_SET_HASH_WITH_NETS
> -	for (i = 0; i < IPSET_NET_COUNT; i++)
> -		mtype_add_cidr(set, h, DCIDR_GET(d->cidr, i), i);
> -#endif
> -	memcpy(data, d, sizeof(struct mtype_elem));
> -overwrite_extensions:
> -#ifdef IP_SET_HASH_WITH_NETS
> -	mtype_data_set_flags(data, flags);
> -#endif
> -	if (SET_WITH_COUNTER(set))
> -		ip_set_init_counter(ext_counter(data, set), ext);
> -	if (SET_WITH_COMMENT(set) && !ext->target)
> -		ip_set_init_comment(set, ext_comment(data, set), ext);
> -	if (SET_WITH_SKBINFO(set))
> -		ip_set_init_skbinfo(ext_skbinfo(data, set), ext);
> -	/* Must come last for the case when timed out entry is reused */
> -	if (SET_WITH_TIMEOUT(set))
> -		ip_set_timeout_set(ext_timeout(data, set), ext->timeout);
> -	smp_mb__before_atomic();
> -	/* Ensure all data writes are visible before updating position */
> -	smp_store_release(&n->pos, npos);
> -	set_bit(j, n->used);
> -	if (old != ERR_PTR(-ENOENT)) {
> -		rcu_assign_pointer(hbucket(t, key), n);
> -		if (old)
> -			kfree_rcu(old, rcu);
> +	if (old)
> +		ret = rhashtable_replace_fast(&h->ht, &old->node, &e->node, mtype_rht_params);
> +	else
> +		ret = rhashtable_lookup_insert_key(&h->ht, d, &e->node, mtype_rht_params);
> +
> +	if (ret == -ENOENT && old) {
> +		/* replace failed: maybe GC or concurrent mtype_del()
> +		 * reaped old element right now.
> +		 *
> +		 * Try once more with plain insert: Just like the initial
> +		 * rhashtable_lookup_insert_key() above the retry can lose
> +		 * to a second concurrent mtype_add() for the same key: ret
> +		 * becomes -EEXIST and is reported as success below when
> +		 * flag_exist is set.  That is fine -- the element the
> +		 * caller asked to add is present either way, we just could
> +		 * not apply our extensions/comment. Not worth serializing
> +		 * the lookup+replace pair to avoid.
> +		 */
> +		old = NULL;
> +		ret = rhashtable_lookup_insert_key(&h->ht, d, &e->node, mtype_rht_params);
>  	}
> -	ret = 0;
> -resize:
> -	spin_unlock_bh(&t->hregion[r].lock);
> -	if (t->resizing && ext && ext->target) {
> -		/* Resize is in process and kernel side add, save values */
> -		struct mtype_resize_ad *x;
> -
> -		x = kzalloc_obj(struct mtype_resize_ad, GFP_ATOMIC);
> -		if (!x)
> -			/* Don't bother */
> -			goto out;
> -		x->ad = IPSET_ADD;
> -		memcpy(&x->d, value, sizeof(struct mtype_elem));
> -		memcpy(&x->ext, ext, sizeof(struct ip_set_ext));
> -		memcpy(&x->mext, mext, sizeof(struct ip_set_ext));
> -		x->flags = flags;
> -		spin_lock_bh(&set->lock);
> -		list_add_tail(&x->list, &t->ad);
> -		spin_unlock_bh(&set->lock);
> +	if (ret) {
> +		ip_set_ext_destroy(set, &e->elem);
> +		kfree_rcu(e, rcu);
> +		/* error: Undo mtype_add_cidr(). */
> +		mtype_del_cidr_all(set, h, d);
>  	}
> -	goto out;
> +	if (ret == 0 && old)
> +		mtype_add_replace_old(set, h, d, ext, e, old);
> +
> +	if (0)  /* to be removed */
> +		mtype_data_next(&h->next, d);
> +out_rcu_unlock:
> +	/* IPSET_ERR values cannot be used with ERR_PTR: IS_ERR_VALUE
> +	 * returns false for them, so translate those here.
> +	 */
> +	if (ret == -EEXIST)
> +		ret = flag_exist ? 0 : -IPSET_ERR_EXIST;
> +	else if (ret == -EMFILE || ret == -E2BIG)
> +		ret = -IPSET_ERR_HASH_FULL;
>  
> -set_full:
> -	if (net_ratelimit())
> -		pr_warn("Set %s is full, maxelem %u reached\n",
> -			set->name, maxelem);
> -	ret = -IPSET_ERR_HASH_FULL;
> -unlock:
> -	spin_unlock_bh(&t->hregion[r].lock);
> -out:
> -	if (atomic_dec_and_test(&t->uref) && t->resizing) {
> -		pr_debug("Table destroy after resize by add: %p\n", t);
> -		mtype_ahash_destroy(set, t, false);
> -	}
> +	rcu_read_unlock_bh();
>  	return ret;
>  }
>  
> -/* Delete an element from the hash and free up space if possible.
> - */
> +/* Delete an element from the hash */
>  static int
>  mtype_del(struct ip_set *set, void *value, const struct ip_set_ext *ext,
>  	  struct ip_set_ext *mext, u32 flags)
>  {
>  	struct htype *h = set->data;
> -	struct htable *t;
>  	const struct mtype_elem *d = value;
> -	struct mtype_elem *data;
> -	struct hbucket *n;
> -	struct mtype_resize_ad *x = NULL;
> -	int i, j, k, r, ret = -IPSET_ERR_EXIST;
> -	u32 key, multi = 0;
> -	size_t dsize = set->dsize;
> -	u8 pos;
> -
> -	/* Userspace add and resize is excluded by the mutex.
> -	 * Kernespace add does not trigger resize.
> -	 */
> +	struct mtype_rht_elem *e;
> +	int ret = -IPSET_ERR_EXIST;
> +
>  	rcu_read_lock_bh();
> -	t = rcu_dereference_bh(h->table);
> -	key = HKEY(value, h->initval, t->htable_bits);
> -	r = ahash_region(key);
> -	atomic_inc(&t->uref);
> +	e = rhashtable_lookup(&h->ht, d, mtype_rht_params);
> +	if (!e || SET_ELEM_EXPIRED(set, &e->elem))
> +		goto out_unlock;
> +	ret = rhashtable_remove_fast(&h->ht, &e->node, mtype_rht_params);
> +	if (ret)
> +		goto out_unlock;
> +	mtype_del_cidr_all(set, h, d);
> +	ip_set_ext_destroy(set, &e->elem);
> +	kfree_rcu(e, rcu);
> +out_unlock:
>  	rcu_read_unlock_bh();
> -
> -	spin_lock_bh(&t->hregion[r].lock);
> -	n = rcu_dereference_bh(hbucket(t, key));
> -	if (!n)
> -		goto out;
> -	pos = smp_load_acquire(&n->pos);
> -	for (i = 0, k = 0; i < pos; i++) {
> -		if (!test_bit(i, n->used)) {
> -			k++;
> -			continue;
> -		}
> -		data = ahash_data(n, i, dsize);
> -		if (!mtype_data_equal(data, d, &multi))
> -			continue;
> -		if (SET_ELEM_EXPIRED(set, data))
> -			goto out;
> -
> -		ret = 0;
> -		clear_bit(i, n->used);
> -		smp_mb__after_atomic();
> -		if (i + 1 == pos)
> -			smp_store_release(&n->pos, --pos);
> -		t->hregion[r].elements--;
> -		mtype_del_cidr_all(set, h, d);
> -		ip_set_ext_destroy(set, data);
> -
> -		if (t->resizing && ext && ext->target) {
> -			/* Resize is in process and kernel side del,
> -			 * save values
> -			 */
> -			x = kzalloc_obj(struct mtype_resize_ad, GFP_ATOMIC);
> -			if (x) {
> -				x->ad = IPSET_DEL;
> -				memcpy(&x->d, value,
> -				       sizeof(struct mtype_elem));
> -				x->flags = flags;
> -			}
> -		}
> -		for (; i < pos; i++) {
> -			if (!test_bit(i, n->used))
> -				k++;
> -		}
> -		if (k == pos) {
> -			t->hregion[r].ext_size -= ext_size(n->size, dsize);
> -			rcu_assign_pointer(hbucket(t, key), NULL);
> -			kfree_rcu(n, rcu);
> -		} else if (k >= AHASH_INIT_SIZE) {
> -			struct hbucket *tmp = kzalloc(sizeof(*tmp) +
> -					(n->size - AHASH_INIT_SIZE) * dsize,
> -					GFP_ATOMIC);
> -			if (!tmp)
> -				goto out;
> -			tmp->size = n->size - AHASH_INIT_SIZE;
> -			for (j = 0, k = 0; j < pos; j++) {
> -				if (!test_bit(j, n->used))
> -					continue;
> -				data = ahash_data(n, j, dsize);
> -				memcpy(tmp->value + k * dsize, data, dsize);
> -				set_bit(k, tmp->used);
> -				k++;
> -			}
> -			tmp->pos = k;
> -			t->hregion[r].ext_size -=
> -				ext_size(AHASH_INIT_SIZE, dsize);
> -			rcu_assign_pointer(hbucket(t, key), tmp);
> -			kfree_rcu(n, rcu);
> -		}
> -		goto out;
> -	}
> -
> -out:
> -	spin_unlock_bh(&t->hregion[r].lock);
> -	if (x) {
> -		spin_lock_bh(&set->lock);
> -		list_add(&x->list, &t->ad);
> -		spin_unlock_bh(&set->lock);
> -	}
> -	if (atomic_dec_and_test(&t->uref) && t->resizing) {
> -		pr_debug("Table destroy after resize by del: %p\n", t);
> -		mtype_ahash_destroy(set, t, false);
> -	}
> -	return ret;
> +	return ret ? -IPSET_ERR_EXIST : 0;
>  }
>  
>  static int

[Severity: Medium]
Can mtype_del() fail to delete an element that stays present the
whole time?

With .region_lock = true the ipset core does not take set->lock. A
packet-path mtype_add() from xt_SET --add-set --exist can therefore
run at the same time as mtype_del(). That delete can come from
userspace ipset del or from xt_SET --del-set on another CPU.

mtype_add() no longer updates an existing element in place. To
refresh one, it allocates a new mtype_rht_elem and swaps it in with
rhashtable_replace_fast().

mtype_del() calls rhashtable_lookup() and then calls
rhashtable_remove_fast() on the object it found.
rhashtable_remove_fast() matches by node pointer, not by key.

So if the replace lands between the lookup and the remove,
rhashtable_remove_fast() returns -ENOENT for the stale pointer.
mtype_del() turns that straight into -IPSET_ERR_EXIST.

The key was never absent, yet the delete is reported as failed and
the new replacement element stays in the set. Userspace gets an
error saying the element is not in the set, while ipset list still
shows it. A packet-path --del-set is silently lost.

The old code could not hit this. mtype_del() searched and cleared
the slot under the same hregion lock that mtype_add() held. The new
mtype_del() is still the same at the end of the series for the
non-MULTI hash types.

Would it make sense to redo the lookup when rhashtable_remove_fast()
returns -ENOENT? mtype_del() would then report -IPSET_ERR_EXIST only
once the lookup no longer finds a live element. Or is there a reason
this race is considered acceptable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208011540.2179355-2-pablo%40netfilter.org
