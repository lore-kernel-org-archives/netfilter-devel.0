Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780393;
	b=EDAXCY04E9jWHI19TjFUOGc22JXV36PZVaIT1h+NJp/C1IYdBOc7w7il2FEMJev8wDMe
	 Sf6gEHhQTpzM7LVRkxAX1VQSrBrwYZO5KnGrC1NyklPLf2Hd/6vijrnrG+64jOUGBNIT4
	 66Y3nlSOOkoM7TOLNmsnijlSu3TRbrl+L2K9HTTwbb1//DGkl0JpI9bbMUNciuC/XELdz
	 am0RYu1zaCH6mDzLlN0c3SrRP0dQzJNyF8NsiV+Ucrm1iIw/72LvqIBLd1DbXQa4PDbyO
	 wz42bFJ3oUvTklsx8v0/f8aKbrmkbHbUK0ZTIxTt/gNVK8L0OTgRZrFAilUwadZnfgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780393;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2dMeliX5HkQEmHrkcTzO7SP9IuLW1dIamE+UT6RuoYE=;
	b=DqCo5e7A3wCgLAQ8ji7Ea3lDM2sbsiraYrobgc2M0Lph14eIECb/bLq58BCiWpnze89b
	 x0G4p4f0pnkIXxbTI/AFATwKUCw6J2vPtT6695nkvRXO51yeMXUq1PxKnIFODbaZC3MgK
	 u0BPJ4f2y4ollVokzbendOro9eLUtoy4DntUmBZucZyKaBK5c/kVsx+0Wrmpx93JaYyRr
	 BmHB3MfG7MwMyAm+3Tx/iCe7a8xk21S1fCx/ag9hUAUusEwYJOLhYkxyUpd5kPX7xwewt
	 H2PIXqSCTQmoK+bdpgxQXLaH6ZzPc+aBus8nFP90rapszwkY/EZdAFSzmULGSxt9QSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIPg00hZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097F8606A334;
	Wed,  9 Dec 2026 01:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIPg00hZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB5D1F00936;
	Wed,  9 Dec 2026 01:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780392;
	bh=2dMeliX5HkQEmHrkcTzO7SP9IuLW1dIamE+UT6RuoYE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CIPg00hZWfDNZneEKHdUKUpH39Mwcwa2n7mJRO71wqMPLWT5QoJ2GOrZSxEbUYGSo
	 efq5Ht5lB1m3utunPHpWiKf/3NG4443qpWMALV4huH9V5Z/U/rJnt0EVY0KnTbCVfM
	 3crEtvvxgIi6bDfqOdFchH2wb4Z9kS+PBt8VGSOoE/0uFxoSkP0NrYOUR2vVrF4nif
	 cgYCf4QBNFqUUr+OMT8WEkkBBygJgqwa7XhCNEkhN3wa6eU6G+Zw0pTWoNWG3n2JB2
	 OnZfw374q95zIs2I1wxht3jIVJSw9XQ5cr4uaabpDJKj4AXOJZMW652kc0ZHOPoeWD
	 FbDQDa7fZvBNg==
Subject:
 Re: [PATCH net-next 2/5] netfilter: ipset: add rhashtable boilerplate stubs
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Wed, 09 Dec 2026 01:39:51 +0000
Message-ID: <179678039140.3148.17716738750070738045@kernel.org>
In-Reply-To: <20261208011540.2179355-3-pablo@netfilter.org>
References: <20261208011540.2179355-3-pablo@netfilter.org>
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

- [Medium] The rhashtable added to every ipset hash set allocates its
  bucket tables without memcg accounting.

--

I verified the commit diff, ip_set_alloc() in ip_set_core.c and the bucket_table_alloc() calls in lib/rhashtable.c. One issue is reported below.

netfilter: ipset: add rhashtable boilerplate stubs

This preparation patch adds a struct rhashtable to the generic ipset hash
type. It initialises the table in the create path and destroys it in
mtype_destroy(), but no elements are added to it yet.

> diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
> index 80ca523f304bb..a3f6c0aa47f75 100644
> --- a/net/netfilter/ipset/ip_set_hash_gen.h
> +++ b/net/netfilter/ipset/ip_set_hash_gen.h

[ ... ]

> @@ -1749,15 +1839,27 @@ IPSET_TOKEN(HTYPE, _create)(struct net *net, struct ip_set *set,
>
>  #ifdef IP_SET_PROTO_UNDEF
>  	hsize = sizeof(struct htype);
> +	params = mtype_rht_params;
>  #else

[ ... ]

>  #endif
>  	h = kzalloc(hsize, GFP_KERNEL);
>  	if (!h)
>  		return -ENOMEM;
>
> +	/* maxsize: maximum bucket table size to expand to */
> +	params.max_size = maxelem;
> +
> +	err = rhashtable_init(&h->ht, &params);

[Severity: Medium]
Will the rhashtable bucket tables be charged to the creating memcg? The
commit message mentions "one small, unaccounted initial bucket table per
set". The concern here is how this develops later in the series.

rhashtable_init() ends up in __rhashtable_init_noprof(), which allocates
without __GFP_ACCOUNT:

lib/rhashtable.c:__rhashtable_init_noprof() {
    ...
	tbl = bucket_table_alloc(ht, size, GFP_KERNEL);
	if (unlikely(tbl == NULL)) {
		size = max_t(u16, ht->p.min_size, HASH_MIN_SIZE);
		tbl = bucket_table_alloc(ht, size, GFP_KERNEL | __GFP_NOFAIL);
	}
    ...
}

Growth is not charged either. It runs from the deferred worker:

rht_deferred_worker()->rhashtable_rehash_alloc()
    new_tbl = bucket_table_alloc(ht, size, GFP_KERNEL);

With params.max_size = maxelem, the user-supplied maxelem sets how far this
uncharged table can grow.

Today the ipset hash bucket storage goes through ip_set_alloc(), both at
create time and on resize:

net/netfilter/ipset/ip_set_core.c:ip_set_alloc() {
	return kvzalloc(size, GFP_KERNEL_ACCOUNT);
}

After "netfilter: ipset: replace internal hash table with rhashtable", the
rhashtable is the only hash table. At that point the per-set bucket array
is no longer charged at all.

Can a container get past its memory limit this way? A user can do
unshare(CLONE_NEWUSER | CLONE_NEWNET) and then send IPSET_CMD_CREATE for
hash types. Each set gets an uncharged initial table of about 1 KiB, and
one netns can hold up to about 65534 sets. Each table can then grow toward
rounddown_pow_of_two(maxelem) buckets.

Some per-set memory was already uncharged before this series (struct
ip_set, struct htype and the element allocations). So the extra uncharged
memory is limited to the bucket arrays. The rhashtable API also has no way
to request accounted bucket allocations. Is there a plan to keep the bucket
array charged once the conversion is complete?

> +	if (err)
> +		goto free_h;
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208011540.2179355-2-pablo%40netfilter.org
