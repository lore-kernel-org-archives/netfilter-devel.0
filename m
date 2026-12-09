Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780391;
	b=Ep+kXFWkUDv47vaBzV6vQCo5T4g3NKlBejvKJwddA69r/RJ5yttNvVErzBBGX5Y8D9YY
	 RuXEI5r4SzQ5cewu48+jghUsum5mVknQTS3q5Jo6z7qAUfZzb3wRlIroLEsNjw0aVEVLs
	 7brY6qjbT/SIMqG3VroS+cf88+baUjIfRoHGZD8xaDrwk2+uy4InS/1/TkznBrf4My13h
	 kY0fd0QT2eFjrPO7DOYRWybI2eIfeYlOLh+HTC5Q/XA1VdFY4FuBjSNEotvh0vHq/CsTP
	 pINBSoAHW/xpON/BGUhePM1lpZnWqBFGHu5b4uYtdxFEaiQRRc4DImfHOZqeGzBBXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780391;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qbX4DusT5vhs+u+mbQG2v+OL5Wq3nr79hsWmRNYYdgg=;
	b=XYt0uqaZmo/kudbs2bdpXmxZSBjpAm4VycKnj2Ag38MQRk5PP/bv1xW7PDY0CEE5yDNC
	 dL08eZLaUg2Oo5GqHx3InuaN+Ip37oZOMuiXjmxxpyED9OWjCuej9HVxRfhj0oe6SMfCR
	 j1+g5rZZkR+fsTlrJ95edE7+BNLAFQIXe3PrXnCJOf5Kefj8SSi1RcfW4QKXZRIis9kYg
	 3OM0IOm8SBdLP+NPOcACpKq/ebL24RB7W3Wtr3E9IM+HJqNX42z+UornZKzlXDzmu+kcT
	 XqxynuYmm/lCyVMkx6MSSc0o4ykG0KqUc3433cghL6kZXtJa2agIWQd6rFBP979a+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI5lWjqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1D4606A31D;
	Wed,  9 Dec 2026 01:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI5lWjqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51341F0092B;
	Wed,  9 Dec 2026 01:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780391;
	bh=qbX4DusT5vhs+u+mbQG2v+OL5Wq3nr79hsWmRNYYdgg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HI5lWjqJbTOqKTGoyU0ZgmlVVN4jJ9vAEjORkZbwy9aEvmr/fjKj+ZRBKGqXhRScs
	 2GPgs7SO4JQ2z5GiGwDfjB5voBrnQ4JvNVQ5OZvcafEJqW7Zvi13Ck/otijh86a/52
	 7+hWX3bni74t/0eROVCrWAPna7nHS6kIiRFoIOTC1lznRFbsvB+Z4cE1Rn1/cVE1FQ
	 DePQhXvhdxGBADeFTRrNTvisWv+Heee3DuBYurpDr3xlx2u35eL/LWJgje5aHNwPin
	 5RjLmjwMxSDG4vaeoPHEZJHJ8p8RFOzdNimxFJKrnKnBzwFqh8el1UJOgNPuaInVK9
	 DIr0GStZmPKAg==
Subject:
 Re: [PATCH net-next 1/5] rhashtable: Add rhashtable_flush_and_free helper
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Wed, 09 Dec 2026 01:39:50 +0000
Message-ID: <179678039027.3148.5048707017753989446@kernel.org>
In-Reply-To: <20261208011540.2179355-2-pablo@netfilter.org>
References: <20261208011540.2179355-2-pablo@netfilter.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The kernel-doc for the new exported
  rhashtable_flush_and_free() (lib/rhashtable.c:1372-1392) says only…
- [Low] When the body of rhashtable_free_and_destroy() is moved into
  rhashtable_free(), the patch deletes the comment that explained why…
- [Low] rhashtable_flush_and_free() affects iterators in ways that depend
  on timing, are not documented, and do not match the…
- [Low] The rhashtable_flush_and_free() kernel-doc
  (lib/rhashtable.c:1380-1381) says 'The detached table is then walked…

--

rhashtable: Add rhashtable_flush_and_free helper

This patch adds rhashtable_flush_and_free() and rhltable_flush_and_free().
They swap the bucket table for an empty one and free the elements of the
old table, and the hash table stays usable afterwards. ht->tbl is briefly
NULL during the flush, so the rest of rhashtable is updated to handle
that, and rhashtable_free_and_destroy() now uses disable_work_sync().

> diff --git a/lib/rhashtable.c b/lib/rhashtable.c
> index 500c45cd13048..7b33dd046f677 100644
> --- a/lib/rhashtable.c
> +++ b/lib/rhashtable.c

[ ... ]

> @@ -1223,45 +1232,12 @@ static void rhashtable_free_one(struct rhashtable *ht, struct rhash_head *obj,

[ ... ]

> -void rhashtable_free_and_destroy(struct rhashtable *ht,
> -				 void (*free_fn)(void *ptr, void *arg),
> -				 void *arg)
> +static void rhashtable_free(struct rhashtable *ht, struct bucket_table *tbl,
> +			    void (*free_fn)(void *ptr, void *arg), void *arg)
>  {
> -	struct bucket_table *tbl, *next_tbl;
> +	struct bucket_table *next_tbl;
>  	unsigned int i;
>  
> -	irq_work_sync(&ht->run_irq_work);
> -	cancel_work_sync(&ht->run_work);
> -
> -	/*
> -	 * Do NOT take ht->mutex here. The rehash worker establishes
> -	 * ht->mutex -> fs_reclaim via GFP_KERNEL bucket allocation under
> -	 * the mutex; callers on the reclaim path (e.g. simple_xattr_ht_free()
> -	 * from evict() under the dcache shrinker for shmem/kernfs/pidfs
> -	 * inodes) would otherwise close a circular dependency
> -	 * fs_reclaim -> ht->mutex.
> -	 */

[Severity: Low]
This comment explained why rhashtable_free_and_destroy() must not take
ht->mutex. The rehash worker creates ht->mutex -> fs_reclaim through its
GFP_KERNEL allocation. Callers such as simple_xattr_ht_free() from evict()
under the dcache shrinker create fs_reclaim -> ht->mutex.

rhashtable_free_and_destroy() still avoids the mutex, but the reason is
gone. The commit message does not mention removing it. The new
rhashtable_flush_and_free() takes ht->mutex, and its kernel-doc says
nothing about reclaim context.

Was dropping this comment intended? Could it stay in
rhashtable_free_and_destroy()?

Separately, rhashtable_walk_stop() now checks tbl->dying instead of
calling rcu_head_after_call_rcu(), so nothing in lib/rhashtable.c uses
rcu_head_after_call_rcu() any more. Is this call still needed?

lib/rhashtable.c:bucket_table_alloc() {
    ...
	rcu_head_init(&tbl->rcu);
    ...
}

rcu_head_init() is documented as existing only for
rcu_head_after_call_rcu().

[ ... ]

> @@ -1362,3 +1368,79 @@ struct rhash_lock_head __rcu **rht_bucket_nested_insert(
>  
>  }
>  EXPORT_SYMBOL_GPL(rht_bucket_nested_insert);
> +
> +/**
> + * rhashtable_flush_and_free - detach and discard all current elements
> + * @ht:		the hash table to flush
> + * @free_fn:	callback to release resources of an element, may be %NULL
> + * @arg:	pointer passed to free_fn
> + *
> + * Swaps the bucket table backing @ht for a new, empty table.
> + *
> + * The detached table is then walked and every element found is
> + * unlinked, and, if @free_fn is given, handed to it for release.

[Severity: Low]
Does this match what rhashtable_free() does? The whole bucket walk is
guarded by free_fn:

lib/rhashtable.c:rhashtable_free() {
    ...
restart:
	if (free_fn) {
		for (i = 0; i < tbl->size; i++) {
    ...
}

With a NULL free_fn, no elements are visited and only the bucket tables
are freed. Even with a free_fn, elements are never unlinked. Their next
pointers still point into the old chains. They just can no longer be
reached from ht.

Also, the rhltable_flush_and_free() kernel-doc in
include/linux/rhashtable.h looks copied from rhltable_free_and_destroy():

 * @hlt:	the hash list table to destroy

Should this say flush, since the table stays usable afterwards?

> + *
> + * Unlike rhashtable_destroy(), @ht is left fully initialized and may
> + * continue to be used for lookups, insertions, and removals.

[Severity: Medium]
Could this kernel-doc describe what concurrent callers see during the
flush? Between RCU_INIT_POINTER(ht->tbl, NULL) and
rcu_assign_pointer(ht->tbl, new_tbl), with a synchronize_rcu() in between:

  - Inserts fail with ERR_PTR(-ESTALE). No insert API returned this
    before. Both __rhashtable_insert_fast() and rhashtable_try_insert()
    return it:

	void *data = ERR_PTR(-ESTALE);
	...
	tbl = rht_dereference_rcu(ht->tbl, ht);
	if (!tbl)
		goto out;

  - Lookups return NULL.

  - __rhashtable_remove_fast() and rhashtable_replace_fast() return
    -ENOENT without looking at the old table.

After new_tbl is published, removing an object that is still in old_tbl
also returns -ENOENT, because the object is not in new_tbl.

In each of these cases the object is still linked in old_tbl. It is later
passed to free_fn by:

	rhashtable_free(ht, old_tbl, free_fn, arg);

Meanwhile, the rhashtable_remove_fast() kernel-doc still says:

 * Returns zero on success, -ENOENT if the entry could not be found.

None of the insert kernel-docs mention -ESTALE.

Consider a caller that runs rhashtable_remove_fast() and then
kfree_rcu(obj) regardless of the return value, or one that re-inserts
the object after -ENOENT. Wouldn't that be a double free or
use-after-free against free_fn? Likewise, an insert that lands on the old
table just before the NULL store returns success, and the object is then
freed by free_fn.

The ipset user in this series frees an object only when remove returns 0.
After a replace returns -ENOENT it falls back to insert. So it handles
ownership correctly. However, mtype_add() passes -ESTALE from
rhashtable_lookup_insert_key() back to ipset callers.

Should the kernel-doc document the transient -ESTALE and -ENOENT results?
It could also state that free_fn owns any object whose remove fails
during a flush.

[ ... ]

> +	/* Detach walkers from the old hash table. */
> +	tbl = old_tbl;
> +	spin_lock(&ht->lock);
> +	do {
> +		tbl->dying = true;
> +		list_for_each_entry(walker, &tbl->walkers, list) {
> +			struct rhashtable_iter *iter = container_of(
> +				walker, struct rhashtable_iter, walker);
> +
> +			walker->tbl = NULL;
> +			iter->end_of_table = true;
> +			iter->p = NULL;
> +		}

[Severity: Low]
Is this walker behaviour intended? Depending on timing, a walk that
overlaps a flush either ends silently or restarts on the new table.

A walker parked between rhashtable_walk_stop() and the next start is on
old_tbl->walkers, so this loop sets end_of_table on it. The next
rhashtable_walk_start_check() then returns 0:

	if (iter->end_of_table)
		return 0;

rhashtable_walk_next() then returns NULL. The walk ends and the caller
gets no signal.

A walker that is active during the flush is not on the list. Its
rhashtable_walk_stop() sees tbl->dying and clears walker.tbl. The next
rhashtable_walk_start_check() reloads ht->tbl and returns -EAGAIN. That
looks like a resize, and the walk rewinds onto new_tbl.

A walker that enters while ht->tbl is NULL gets end_of_table set in
rhashtable_walk_enter(). It never sees the new table.

The rhashtable_walk_start_check() kernel-doc ties -EAGAIN only to resize
events, and the flush kernel-doc says nothing about walkers. The ipset
user in this series parks walkers across netlink dump callbacks
(mtype_list()) and gc reschedules (mtype_gc_do()), so both paths look
reachable.

Could the walker behaviour be documented, or made consistent?

> +
> +		tbl = rcu_dereference_raw(tbl->future_tbl);
> +	} while (tbl);
> +	spin_unlock(&ht->lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208011540.2179355-2-pablo%40netfilter.org
