Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780396;
	b=SBXUVVvMK41ju5gB3UDvel+Y3otYtGYfljLYNv+CEw/2fWEVf6PLbP+1ZE60alF2sbU2
	 yfPYVxRsZKpZ5MLmQ7zBrK1xID30vv/Fl3HHXy9j8U52mO304N61ZTLQK9kB04xxhj9LE
	 WPKdOauQ2GFRZtOxPRGZA7w5zzObgV7urDQlpdLzkvqEJny6a87jhxrdQfnqo5vuihFoX
	 n119hCcsHad2PZiQcb1YBGgVWGsPt1NFTUnB/uF3wOzOyzJK0h9RFni/H8kOp/floHBMj
	 bFOlX9F9JcqJf5L8hWDAxb2RUAxPr3sE3K5xV3xsme3TEFGWyntWSIvyfxQnpKIsmvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780396;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uYBDyGtuusGmdR6hBquITFmkdBvZK8pUh16djSYk/JQ=;
	b=uu0ah8H4MsQEY9P2HX6Ku1cDPPsBxMT5LO+pMA1bxddak49e2qPIu5zmr3/hZ36ztu+n
	 f9ajwM6BFilQ/KJnmPajE6bpamo2zE3LOZH6D9SF7caFShnCFtRJuPtEnHKjJUurIP1l3
	 xQWg8uO5IUeU3xVN6F5Y49xImjmzpynrziizboHMdqvyNRVIkXsWDonK6krLhn2b5S79k
	 CDr6JZ/0CuNMlo0cNLM6SUrxxZRVxOs+L9Foq58kbPO9bCFOBiNQ4GouowPiCCj6m5eNJ
	 17tRuNpkYwJLGyNeD0GMi5HKkYQnZ3XXhSkzhZvDFL3aDnHCCy1Zc+kDshYpwjlpo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lUcDD/+M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A279606A335;
	Wed,  9 Dec 2026 01:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUcDD/+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C891F0092B;
	Wed,  9 Dec 2026 01:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780396;
	bh=uYBDyGtuusGmdR6hBquITFmkdBvZK8pUh16djSYk/JQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lUcDD/+M0VSFAi8UtfMmHoqZjvdWrOMZwMOpD8YZvjB5WcQIOjfzrQXMwODib2XTa
	 gC/LXCah/6ZV7SItNoLSNDb39tGd+sIbBAXgx2yusO3oRP72o6ylFjctYHupzWpgDM
	 pTD4pK50gEgGZ6zg34x3bppzLe11Nl48Gip73OGXaA9OvcZI1totlsitbTMoMkC1+G
	 CjkiNu9fheXJM/24D7rqK2cuaBxK5MgBzIJVVVUjX5CpXWARs1MK2BOX22UJ61sWhs
	 rYibxc3q5OwaM5ws8JFvDOF3hIQm28FQOlMaHScP5+JUUh9XK7KqQnCW6jiH3qUrfg
	 Fy/+fLgyDGAzA==
Subject: Re: [PATCH net-next 5/5] netfilter: ipset: re-add forceadd support
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Wed, 09 Dec 2026 01:39:55 +0000
Message-ID: <179678039515.3148.17323713783732588656@kernel.org>
In-Reply-To: <20261208011540.2179355-6-pablo@netfilter.org>
References: <20261208011540.2179355-6-pablo@netfilter.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For hash:net,iface sets (IP_SET_HASH_WITH_MULTI), forceadd can
  never evict from the group that the caller already holds locked.
- [Medium] With FORCEADD, mtype_new_elem() commits an irreversible
  eviction before running steps that can still fail.

--

netfilter: ipset: re-add forceadd support

This patch brings back SET_WITH_FORCEADD eviction for the
rhashtable-based hash types. It adds mtype_remove_random(), which looks up
a random key with an always-match compare function and evicts the matching
element. For IP_SET_HASH_WITH_MULTI types it evicts the first element of
the matching group instead. mtype_new_elem() calls it when the set is full
and forceadd is set.

> diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
> index f362ccbafd76c..193a5e87989f3 100644
> --- a/net/netfilter/ipset/ip_set_hash_gen.h
> +++ b/net/netfilter/ipset/ip_set_hash_gen.h

[ ... ]

> @@ -994,6 +998,93 @@ mtype_rht_size(struct ip_set *set, u32 *elements, size_t *ext_size)

[ ... ]

> +static bool
> +mtype_remove_random(struct ip_set *set, const void *locked)
> +{
> +	u32 k[HKEY_DATALEN / sizeof(u32)];
> +	struct htype *h = set->data;

[ ... ]

> +	get_random_bytes(k, sizeof(k));
> +
> +#ifdef IP_SET_HASH_WITH_MULTI
> +	{
> +		static const struct rhashtable_params ip_set_hash_grp_rnd_params = {
> +			.head_offset	= offsetof(struct mtype_group, node),
> +			.key_offset	= offsetof(struct mtype_group, key),
> +			.hashfn		= mtype_rht_hashfn,
> +			.obj_hashfn	= mtype_group_obj_hashfn,
> +			.obj_cmpfn	= mtype_remove_cmpfn,
> +			.key_len	= HKEY_DATALEN,
> +		};
> +		struct mtype_group *grp;
> +		struct mtype_rht_elem *e;
> +
> +		grp = rhashtable_lookup(&h->ht, k, ip_set_hash_grp_rnd_params);
> +		if (!grp || grp == locked)
> +			return false;

[Severity: Medium]
For hash:net,iface sets, can forceadd evict anything when all entries
share a single net/cidr/physdev key?

Groups are keyed on HKEY_DATALEN, which does not include the iface. So a
set built like this ends up with exactly one group G in h->ht:

  ipset create s hash:net,iface maxelem 4 forceadd
  ipset add s 10.0.0.0/8,eth0
  ...
  ipset add s 10.0.0.0/8,eth3

The next add of 10.0.0.0/8,eth4 then goes through:

mtype_add()
  mtype_group_get_or_create()   <- returns G with G->lock held
  mtype_new_elem(..., grp)      <- locked == G
    mtype_remove_random(set, G)

Because obj_cmpfn always matches, rhashtable_lookup() can only return NULL
or G here. Both cases take the early return above. mtype_new_elem() then
returns -EMFILE, and every attempt fails with IPSET_ERR_HASH_FULL.

Before the rhashtable conversion, the new element hashed to the same
occupied bucket, and the forceadd path always evicted:

    if (reuse || forceadd) {
        if (j == -1)
            j = 0;
        ...
        goto copy_data;
    }

The same failure happens with a few groups whenever the random draw lands
on the caller's own group. That is the group the old code evicted from.

The caller already holds G->lock and has finished walking G->iface_list.
Could the first element of the locked group be evicted directly here
instead of returning false? Calling spin_trylock_bh() on the held lock
would fail, so this case would need its own branch.

The commit message says the add is allowed "just like before the
rhashtable conversion". For this layout the add used to always succeed and
now never does.

[ ... ]

> @@ -1037,7 +1130,7 @@ mtype_new_elem(struct ip_set *set, struct htype *h, const struct mtype_elem *d,
>  		 * its pretty much pointless, userspace can just retry once
>  		 * gc has fired, resp. decrease the gc interval.
>  		 */
> -		if (1) {
> +		if (!SET_WITH_FORCEADD(set) || !mtype_remove_random(set, locked)) {
>  			mtype_warn_full(set, h);
>  			return ERR_PTR(-EMFILE);
>  		}

[Severity: Medium]
With forceadd, the eviction is committed here, before the rest of
mtype_new_elem() and mtype_add() has run. What happens to the evicted
entry if a later step fails?

mtype_remove_random() unlinks the random element and passes it to
kfree_rcu() via ipset_hash_elem_destroy_free(). For multi types it uses
mtype_group_remove_elem() plus mtype_group_unlock(), which may also free
the group.

After that, mtype_new_elem() can still fail:

	e = kzalloc(offsetof(struct mtype_rht_elem, elem) + set->dsize,
		    GFP_ATOMIC);
	if (!e)
		return ERR_PTR(-ENOMEM);

For IP_SET_HASH_WITH_NETS types, mtype_add_cidr() can also return -ENOMEM
or -EOVERFLOW at this point.

In the non-multi mtype_add() path, rhashtable_lookup_insert_key() can fail
afterwards too. One example is -EEXIST when two CPUs add the same new key
to a full set at the same time: both evict a random element, and only one
inserts. The error branch only cleans up the new element:

	if (ret) {
		ip_set_ext_destroy(set, &e->elem);
		kfree_rcu(e, rcu);
		/* error: Undo mtype_add_cidr(). */
		mtype_del_cidr_all(set, h, d);
	}

In each of these cases the set loses an entry and the add still fails.

The old array-based forceadd path overwrote the evicted slot in place via
goto copy_data, with no allocation after the eviction. An eviction there
always resulted in a successful add.

Could the eviction be moved after the allocation and the cidr accounting,
or otherwise be done only once the add is known to succeed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208011540.2179355-2-pablo%40netfilter.org
