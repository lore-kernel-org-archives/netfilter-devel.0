Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812517;
	b=J4u4Mo+TYalQiHs2Svyd4fXknkkIxry94BlkMWBGO5z8Tw5HJZ4JbsvWPh3e3qjdaZIn
	 QTvBhwEUO0H4VWoFZuWqkzcFbQtAvJaEW2nMY+61VM/2Xfn7JwdkPVxIwvT12+f20HuG4
	 BUyI4GQsrKkiZIMQbRSZh/XXdhnvqV4GOkImuM7l9bAMUi6ugylLvaGwVGPc0wZB66jUq
	 ioLqu5ZxulbjbbP/6iQkd/shON733jjp8tKOMCI2IgvrFxy3Z+R+wRUrwtXWu5ieHaArD
	 NLsxqBW+/98ITz7iDO02C+1/HiBEYU9B1A0x4J2kxHHPOpdrRMYqQ1Vv7kVAMmv2PQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812517;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J7Aor8t36M5S1VIO9IvHt/AqqlneStnQkQLLiCxAycc=;
	b=htZ9TLw9RFUA6ozy1EABJqGtV5ijdawKAIdjGrx4aAplXCYPgOtzHA1j9RpLrtbsqeN9
	 fFaK6oYuUIqGMSM8RZnqWGotI2T6NTi298OPwShpUf7OGvSV/lDi+SllEzxleiY3w8Oby
	 ajuq3kxkHNVBwSMG4IpBaDPZhg4BTSZ/aiMUm6ODrEA8pWMCPvhkjRfbwBJW7JGNt8FWN
	 9FTMoNmb9rwHLtExO3n4tb+vY2bov8zleMVtIs0TKCgGqwka/8T2E/Z9lp3MXuQrH+cU9
	 rslhv+2lZHDzXR5BjzXwO5l9oiSqG3arV7DCKi6EWk+0xpl4AYuMtTt50KgxBlRypxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD474606A31D;
	Wed,  9 Dec 2026 10:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD474606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id CF88E60CC5; Wed, 09 Dec 2026 11:35:14 +0100 (CET)
Date: Wed, 9 Dec 2026 11:35:14 +0100
From: Florian Westphal <fw@strlen.de>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org, netfilter-devel@vger.kernel.org,
	davem@davemloft.net, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, ja@ssi.bg
Subject: Re: [PATCH net-next 5/5] netfilter: ipset: re-add forceadd support
Message-ID: <axku4leieBg6uz0J@strlen.de>
References: <20261208011540.2179355-6-pablo@netfilter.org>
 <179678039515.3148.17323713783732588656@kernel.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179678039515.3148.17323713783732588656@kernel.org>

netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.

TL;DR: I don't see sufficient reason to send another revision.

> [Severity: Medium]
> For hash:net,iface sets, can forceadd evict anything when all entries
> share a single net/cidr/physdev key?
> 
> Groups are keyed on HKEY_DATALEN, which does not include the iface. So a
> set built like this ends up with exactly one group G in h->ht:
> 
>   ipset create s hash:net,iface maxelem 4 forceadd
>   ipset add s 10.0.0.0/8,eth0
>   ...
>   ipset add s 10.0.0.0/8,eth3
> 
> The next add of 10.0.0.0/8,eth4 then goes through:
> 
> mtype_add()
>   mtype_group_get_or_create()   <- returns G with G->lock held
>   mtype_new_elem(..., grp)      <- locked == G
>     mtype_remove_random(set, G)
> 
> Because obj_cmpfn always matches, rhashtable_lookup() can only return NULL
> or G here. Both cases take the early return above. mtype_new_elem() then
> returns -EMFILE, and every attempt fails with IPSET_ERR_HASH_FULL.
> 
> Before the rhashtable conversion, the new element hashed to the same
> occupied bucket, and the forceadd path always evicted:

That old eviction code has other problems, it is not "correct" either
because there is no definition of what "correct" means in that context.

If set is full, we try to make ONE
attempt to make space.  If we can't, too bad, insert will fail.

Users can always add timeouts to the set or do manual flushes.

> The commit message says the add is allowed "just like before the
> rhashtable conversion". For this layout the add used to always succeed and
> now never does.

I don't see single group as a relevant use case.

And I certainly won't make this code even more unreadable without a very
good use case/ explanation.

> [Severity: Medium]
> With forceadd, the eviction is committed here, before the rest of
> mtype_new_elem() and mtype_add() has run. What happens to the evicted
> entry if a later step fails?

Its gone.

> mtype_remove_random() unlinks the random element and passes it to
> kfree_rcu() via ipset_hash_elem_destroy_free(). For multi types it uses
> mtype_group_remove_elem() plus mtype_group_unlock(), which may also free
> the group.
> 
> After that, mtype_new_elem() can still fail:
> 
> 	e = kzalloc(offsetof(struct mtype_rht_elem, elem) + set->dsize,
> 		    GFP_ATOMIC);
> 	if (!e)
> 		return ERR_PTR(-ENOMEM);
> 
> For IP_SET_HASH_WITH_NETS types, mtype_add_cidr() can also return -ENOMEM
> or -EOVERFLOW at this point.
> 
> In the non-multi mtype_add() path, rhashtable_lookup_insert_key() can fail
> afterwards too. One example is -EEXIST when two CPUs add the same new key
> to a full set at the same time: both evict a random element, and only one
> inserts. The error branch only cleans up the new element:
> 
> 	if (ret) {
> 		ip_set_ext_destroy(set, &e->elem);
> 		kfree_rcu(e, rcu);
> 		/* error: Undo mtype_add_cidr(). */
> 		mtype_del_cidr_all(set, h, d);
> 	}
> 
> In each of these cases the set loses an entry and the add still fails.

.... and?

> The old array-based forceadd path overwrote the evicted slot in place via
> goto copy_data, with no allocation after the eviction. An eviction there
> always resulted in a successful add.

And?

> Could the eviction be moved after the allocation and the cidr accounting,
> or otherwise be done only once the add is known to succeed?

No, I won't touch this again.  Take it or leave it.

I can already see the AI rejection text of the reverse order approach
before me.
