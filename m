Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780395;
	b=1Mk8DvEuFCz3pmsEdeR7gFnP57903y+BOnlfHZmjzH4+aXXrcfsFmFoJLUOX0XJ3ZIH9
	 oVUeuNpR0PJsv48yGa8ql0N9vBqYvG7XRhaMJ/62/RXhS4awKJPgzx1DIcZB4cgHnVFbx
	 jlB/UkhLuoV2wSJnWY0K9NfOsh4Uy4IT6yAR4y4lUCcNRK2+KT3KACBBoX/AwQV+FR9yk
	 uaHfCAuYC616QIUSC37hj41GF9VTVAB1inS082JRXQFWH8ymsP6tZyabVx9+o1LaWIxgB
	 lGsmdxWKJyKcgyhXBAuWVUf93+F8WSn2xZGVj9OJhVL8tNX4rAZu7lW6ykmIP5CBClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780395;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UFvygZDufITaFc61tPnlIo07C3mDSD+98QpVxcttacA=;
	b=hwAuSH+ZArmudkqjf+q8erQH8QXG/JJbJxrkIjSeyNY42JzRoy4BMytLrsFAJDKy/Duf
	 DzudI568FGP4HYxyMkd31VuuRbbWhj9QzNLQuZtercOqbwArmimTH1tatmNd87YtodHPV
	 7W/t5cWK2Xv23en329Q1fZwfyuHNZbjvYgO1WdcE2KLQAkp7NxV62aIm/k9MXOk49JMn2
	 lhBS1eiIqiWMzy2LCLIGl2nt81L7LxtTKd74L+QG8ZzRaE4dKOwLlqC/H3K5HJj6A8Pj8
	 AN4a9/n7SJFCJ4yAl6f70kBsUQjRKLvi+L+ABx+GNAVoMnn1Bbs6n/GPl9586vC4sUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW2TLMHe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B76A606A33A;
	Wed,  9 Dec 2026 01:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW2TLMHe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6221F0092B;
	Wed,  9 Dec 2026 01:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780395;
	bh=UFvygZDufITaFc61tPnlIo07C3mDSD+98QpVxcttacA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BW2TLMHemAUz13Y3i3YeEeF244d03RVa+Ak3Mt1HjsLbPXxEi1zL0HD8Vq/QqTavv
	 Z9A68biGAGjx4P8K7oelhUf9MwqQDwEQtbkQ6C5SaJ4TOLSvLX0JXlnR8kkvkJnf7J
	 h6+0/LhpRJjfftwfDW4StzvsjvQi+4OQr0bxgrlJqc4bu8d1hx4kGeZSsrKPMbU+W7
	 pwBY6p1XZghWdmMeMm47ZR9Ujj+8t771cniK3P8QzF8PZ3GgqmAmidylD+Ro3ULM7d
	 8u95bw1UdcNibgNf1YiZ6DT0YsIBFU4SuAOV5AUI/N7zaTU+c6dJo1Wj/be+0USXC2
	 uPBQ9pxLd+jgg==
Subject: Re: [PATCH net-next 4/5] netfilter: ipset: re-add
 IP_SET_HASH_WITH_MULTI support
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Wed, 09 Dec 2026 01:39:53 +0000
Message-ID: <179678039398.3148.144256481688638146@kernel.org>
In-Reply-To: <20261208011540.2179355-5-pablo@netfilter.org>
References: <20261208011540.2179355-5-pablo@netfilter.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Packet/byte counter updates can be lost when an element of a
  hash:net,iface set is re-added.

--

netfilter: ipset: re-add IP_SET_HASH_WITH_MULTI support

This patch reimplements hash:net,iface on top of rhashtable. Each
net/cidr/physdev key maps to a struct mtype_group, which owns an
RCU-protected hlist of elements that differ by interface. Lookups prefer
exact elements over wildcards, the element count is tracked in
htype->nelems, and each group is capped at IPSET_GROUP_MAX_ENTRIES.

> diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
> index e08e5d6e0f091..f362ccbafd76c 100644
> --- a/net/netfilter/ipset/ip_set_hash_gen.h
> +++ b/net/netfilter/ipset/ip_set_hash_gen.h

[ ... ]

> @@ -798,6 +1146,59 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
>  	int ret = 0;
>  
>  	rcu_read_lock_bh();
> +#ifdef IP_SET_HASH_WITH_MULTI
> +	{

[ ... ]

> +		e = mtype_new_elem(set, h, d, ext, flags, old, flag_exist);
> +		if (IS_ERR(e)) {
> +			mtype_group_unlock(h, grp);
> +			ret = PTR_ERR(e);
> +			goto out_rcu_unlock;
> +		}
> +
> +		if (old) {
> +			hlist_replace_rcu(&old->node, &e->node);
> +		} else {
> +			/* new entries are added at the tail for compatibility
> +			 * with the old array-based implementation.
> +			 */
> +			hlist_add_tail_rcu(&e->node, &grp->iface_list);
> +			atomic_inc(&h->nelems);
> +		}
> +		spin_unlock_bh(&grp->lock);
> +	}
> +#else
>  	old = rhashtable_lookup(&h->ht, d, mtype_rht_params);

[ ... ]

> @@ -840,6 +1241,7 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
>  		/* error: Undo mtype_add_cidr(). */
>  		mtype_del_cidr_all(set, h, d);
>  	}
> +#endif
>  	if (ret == 0 && old)
>  		mtype_add_replace_old(set, h, d, ext, e, old);

[Severity: Medium]

Can packet and byte counter updates be lost here when an existing
hash:net,iface element is re-added?

In the IP_SET_HASH_WITH_MULTI branch, old is replaced by e with
hlist_replace_rcu() and then grp->lock is released. Only after that does
mtype_add_replace_old() merge the counters, and it does so with a single
snapshot:

net/netfilter/ipset/ip_set_hash_gen.h:mtype_add_replace_old() {
    ...
	if (ext->packets == ULLONG_MAX)
		atomic64_add(atomic64_read(&old_c->packets), &new_c->packets);
	if (ext->bytes == ULLONG_MAX)
		atomic64_add(atomic64_read(&old_c->bytes), &new_c->bytes);
    ...
	kfree_rcu(old, rcu);
    ...
}

The packet path only holds rcu_read_lock_bh() and never takes grp->lock.
A reader that found old before the replace can still update old's
counter:

mtype_test() / mtype_test_cidrs()
  mtype_group_test()
    mtype_data_match(&e->elem, ...)
      ip_set_match_extensions()
        ip_set_update_counter(counter, ext, flags)

Any increment that lands on old after the atomic64_read() snapshot goes
to an element already queued for kfree_rcu(). It is never carried over
to e, so the counter ends up too low.

One way to hit this is a userspace "ipset add -exist" of an existing
<net>,<iface> entry on a set created with counters, without explicit
packets/bytes. IP_SET_INIT_UEXT sets packets/bytes to ULLONG_MAX, which
selects the merge branch above. A periodic timeout refresh while traffic
matches the same element is a typical case. Kernel-side adds use
IP_SET_INIT_KEXT, which resets the counters as before, so they are not
affected.

The array-based hash code updated extensions in place under the bucket
lock. On the overwrite_extensions path, ip_set_init_counter() left the
counters alone when packets/bytes were ULLONG_MAX, so re-adding an
element kept its counters exactly.

The earlier "netfilter: ipset: replace internal hash table with
rhashtable" patch in this series added this copy-on-replace scheme for
the non-multi types, and this patch applies it to hash:net,iface. That
commit message mentions the allocation cost of copy-on-replace but not
lost counter updates.

Is losing counter updates during this replace window intended?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208011540.2179355-2-pablo%40netfilter.org
