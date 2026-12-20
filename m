Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731465;
	b=vUbwGuDoMcO5Yw4coY+5JJRBCI+3YNgNi0s67eVwegmNNEc7HgKduYoKXfVtOcFZC/TP
	 MUjomg6sLsXUj5I9buCw06MhYVPN0qdlOz3GvJSH6KTQUrITqLIqiD1BbEzkxOk+0OqGc
	 CABzCCArLEeKVdzPaGHcULgiNyhteRidpnr1BhwjjIRCaedCy9YMVcrqnMzagHurrOXvR
	 YZxzKBCWtbIMPq2YXQUschk93FQsOgkMPEcby3F6fhUlBxadc4786HHCcGE6pkIp1CIMq
	 eirjNNN9u9hVIaho76a5R4yYyh/cVlN5faq9elRaTeIs9mxx73DJwlblQh+HB2xaF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=in1+22bY2JVzOhuISddqtx/wffNwZM03T4yjdOD/ltg=;
	b=jvAhGuNHrEHRbVJWNW7TbRykvm2AknUUXKSOpooo58UhDk2TryZZYddaYwHS4fMMN07B
	 B05XKQiw4L4zmYJLreiPrfbCi7o9l15LnxA24dJ33GHC6LJxsVZe2tNWYP8dao2akuwE3
	 GI6avSEgPHLnSHmZ6ca7lvcnKBaiZ8lcYtNc+ifyucm5fK5wqXKpL/hpLlfOkRigtuMhk
	 b0i8dGfpsyX1Xx497W82Bzeeyq+JhU4PLBJUOlj7znehjga4C9KGEDOPLKRDkd0+hVcn4
	 G502yOGwXY7xu6rPsxqZhi4g48EUrNY35RaYxWOJrO9Q2Y/ng/LcUAZaFMchaqeqlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mYsg/diz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64BC606A33E;
	Sun, 20 Dec 2026 01:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYsg/diz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2537D1F000D9;
	Sun, 20 Dec 2026 01:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731465;
	bh=in1+22bY2JVzOhuISddqtx/wffNwZM03T4yjdOD/ltg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mYsg/diztprpK5gf9BggX490YDezMG7meGkj7bwcAtppZ2HlNVAlVNGh/PT9ehVtz
	 6RR6AeEADF45Jh3VfmS0O+2hMJS5nD7fyn9j0KS+h5+GYr3Z5tmYrnOWOO3WfFlKO8
	 U29uPrX0dJAKnhJcYsepCFEJmem81xViBd8iGSJPR+cBGDEZBnYmfkvbu7DM3SAYZ/
	 f7Xjk7AJn9yIPPRTe0n8V/53cbZtB1aqNHZd6igA0BB/6S0nk4opKrg9fepr2wuHiR
	 12OwDtwJ8tsVep+2EYs0ceLclsTRTwm+m9lFfGizsOAOZHC7ujjMMESgu+D1OX4Z3l
	 cqfy1qsvRnuxg==
Subject: Re: [PATCH net-next 10/14] netfilter: nf_tables: take chain priority
 into account for validation cache
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Sun, 20 Dec 2026 01:51:04 +0000
Message-ID: <179773146472.3147.747618246475263879@kernel.org>
In-Reply-To: <20261219010440.3670534-11-pablo@netfilter.org>
References: <20261219010440.3670534-11-pablo@netfilter.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] netfilter: nf_tables: nft_chain and nft_base_chain cross kmalloc
  slab buckets

--

> diff --git a/include/net/netfilter/nf_tables.h b/include/net/netfilter/nf_tables.h
> --- a/include/net/netfilter/nf_tables.h
> +++ b/include/net/netfilter/nf_tables.h
> @@ -1106,10 +1106,14 @@ enum nft_chain_types {
>   *
>   *	@hook_mask: the hook numbers and locations the chain is linked to
>   *	@depth: the deepest call chain level the chain is linked to
> + *	@prio_min: lowest priority the chain was validated with
> + *	@prio_max: highest priority the chain was validated with
>   */
>  struct nft_chain_validate_state {
>  	u8			hook_mask[NFT_CHAIN_T_MAX];
>  	u8			depth;
> +	s32			prio_min;
> +	s32			prio_max;
>  };
>  
>  /**

[Severity: Low]
Adding the two s32 members grows struct nft_chain_validate_state from
4 to 12 bytes. Since vstate is the last member of struct nft_chain and
starts at offset 120 on 64-bit, sizeof(struct nft_chain) goes from 128
to 136. Non-base chains now come from kmalloc-192 instead of
kmalloc-128.

struct nft_base_chain embeds struct nft_chain by value at offset 112,
followed by flow_block, so it goes from 256 to 264 bytes and every base
chain allocated in nf_tables_addchain() now lands in kmalloc-512 rather
than kmalloc-256. That doubles the per-base-chain footprint. These
are GFP_KERNEL_ACCOUNT allocations, so the cost is charged to the memcg
of whoever creates the ruleset, and iptables-nft and kube-proxy can
create a lot of chains.

Nothing breaks functionally and the packet path is unaffected, but this
looks easy to avoid. struct nft_chain already has a 3 byte hole after
the flags/bound/genmask bitfield and a 6 byte hole after udlen. Moving
u16 udlen up next to the bitfield should bring struct nft_chain back to
128 bytes and struct nft_base_chain back to 256, with the new prio
fields included.

Could you check this with pahole and either reorder the fields or say
why the growth is acceptable? Since this carries a Fixes: tag and will
likely end up in stable, not changing the allocation sizes there seems
preferable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219010440.3670534-2-pablo%40netfilter.org
