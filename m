Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731467;
	b=lmFH4HnrMiCE34a7dASd/wHWvnYtrSTv3HVNbb/gH5H0tz/JmrwW2C3jQI2VmSKpbskT
	 No6CUCuA5aF4dH606Sz+9OHpeIRI8gGn01sCDpPS1CZSsF5rIDedeC9ztqX7fss+zA+dr
	 688BKrSD5Xyz9Eu4GsXo02vQO0AI09pv8qQ14GtuJfTyElmxaNxxcWnhnefUMd3lTd+9q
	 2b2gctAeEd5B1cFuIolZYhlnsFB7WEv1NKPKWAH4vYU4x3/NKB0z20hSuwySFvGy75ub8
	 x5gb0bsPPX1ePJyIXPgrlykVMMD4fKK1Ronwqesut4P4awet7SRDkegc6vns7m/uAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731467;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kJZ1OXCvuWMrdsyMqlqXD8INTkFL7CS+9hFjzx4vi20=;
	b=0OpoCST9XdcTyGBXZ3m1yUeAV2N0Jwzlblp0hbdrZVn9/IgPC7rcWdcXe2nCOu//gfX2
	 JzIY8gXBR2iRohGtThXgTbvlj7fRwfoPSjG4B8TC05/Q0UCY7xL5RepbbDeWOYmpZqt1u
	 HZj5spPDu3bj35nE+0LF3pRcKIuQ1p5e7rCurskz6NRigqEhfXPNulEmIutGpSwfyqirV
	 qNUMNmpTQdUX0AM8PAtAKrmM8EK6guLe/spBIzUMMAgoGvumENH9buA567bFpty+LZ6Jl
	 qGn6HqNFr8onWjV2DQaA3/M2e4ULIxh8+1giEa8ZPZGL3d69noFwTspjjSM9coLC8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjt08tFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30437606A33C;
	Sun, 20 Dec 2026 01:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjt08tFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCD71F000DB;
	Sun, 20 Dec 2026 01:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731466;
	bh=kJZ1OXCvuWMrdsyMqlqXD8INTkFL7CS+9hFjzx4vi20=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mjt08tFtwGZ60lfFzRpeQpLx5KBDihcvshkZd95T2LxgtIYkAH8kNcxkQPE4+Vat0
	 B9ouosCn+OXPYtKsCuq6SLbdkuUzBGEZ7WknQ+pa62tg5dG83MmoSSrL+h39tpUgaf
	 BbzQ3fwgdyU9j+ngee8jmDLGrRQ11GIGc5C8Zcj1/+giTcaX/mEUBNAJ/GOmaofZMJ
	 xgT3czGem2LuNKeJiEOZTCYFvuTaEXxDJdI0yuskq9j4rdZ9oQuprC/E/Nq88vuH3d
	 yl3WBRJ24gYkzySF2QKojCO6c6Kh8qNhlcUahltJewiJzEWNkOUEVDjnI3trUdi8f1
	 H+QVJ3yYJ54VA==
Subject: Re: [PATCH net-next 11/14] netfilter: nft_ct: validate hook and
 priority for ct zone set
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Sun, 20 Dec 2026 01:51:05 +0000
Message-ID: <179773146580.3147.12397989241403769720@kernel.org>
In-Reply-To: <20261219010440.3670534-12-pablo@netfilter.org>
References: <20261219010440.3670534-12-pablo@netfilter.org>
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

- [Medium] The new nft_ct_set_zone_validate() in net/netfilter/nft_ct.c
  makes the kernel reject 'ct zone set' rulesets that load today.

--

netfilter: nft_ct: validate hook and priority for ct zone set

This adds a .validate callback for the "ct zone set" expression. The
callback limits the expression to prerouting/output base chains
(prerouting only for bridge) with a priority before conntrack, and
rejects NAT chains and families other than ip, ip6, inet and bridge. The
patch carries Fixes: edee4f1e9245 ("netfilter: nft_ct: add zone id set
support").

> diff --git a/net/netfilter/nft_ct.c b/net/netfilter/nft_ct.c
> index 5a8db55920364..7a1661a2189c6 100644
> --- a/net/netfilter/nft_ct.c
> +++ b/net/netfilter/nft_ct.c

[ ... ]

> @@ -755,6 +756,46 @@ static const struct nft_expr_ops nft_ct_set_ops = {
>  };
>  
>  #ifdef CONFIG_NF_CONNTRACK_ZONES
> +static int nft_ct_set_zone_validate(const struct nft_ctx *ctx,
> +				    const struct nft_expr *expr)
> +{
> +	unsigned int hooks;
> +	int err;
> +

[ ... ]

> +	switch (ctx->family) {
> +	case NFPROTO_IPV4:
> +	case NFPROTO_IPV6:
> +	case NFPROTO_INET:
> +		hooks = (1 << NF_INET_PRE_ROUTING) | (1 << NF_INET_LOCAL_OUT);
> +		break;
> +	case NFPROTO_BRIDGE:
> +		hooks = (1 << NF_INET_PRE_ROUTING);
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	err = nft_chain_validate_hooks(ctx->chain, hooks);
> +	if (err)
> +		return err;
> +
> +	if (nft_is_base_chain(ctx->chain)) {
> +		const struct nft_base_chain *basechain = nft_base_chain(ctx->chain);
> +
> +		if (basechain->type->type == NFT_CHAIN_T_NAT ||
> +		    basechain->ops.priority >= NF_IP_PRI_CONNTRACK)
> +			return -EOPNOTSUPP;
> +	}

[Severity: Medium]

Will nft_ct_set_zone_validate() reject rulesets that work reliably today?
The patch has a Fixes: tag, so it will likely be backported to stable.
Two cases look affected.

The first case is inet ingress. For NFPROTO_INET the hook mask does not
include NF_INET_INGRESS. A chain like this one:

  table inet t {
    chain c {
      type filter hook ingress device X priority P;
      ct zone set 1;
    }
  }

now fails in nft_chain_validate_hooks() with -EOPNOTSUPP. Before this
patch, nft_ct_set_init()->nf_ct_netns_get(net, NFPROTO_INET) succeeded
and the rule loaded.

The commit message says:

  "Such rulesets were accepted before, but only worked as a side effect
   of hook ordering."

Is that accurate? Inet ingress runs from the netdev ingress path. That
path always comes before ip_rcv() and the PRE_ROUTING hooks.

So the template that nft_ct_set_zone_eval() attaches always reaches the
defrag hook at -400. There, nf_ct_defrag_user() reads the zone from it:

  zone_id = nf_ct_zone_id(nf_ct_zone(ct), CTINFO2DIR(ctinfo));

The template then also reaches nf_conntrack_in(). This order is fixed by
the packet path, so these setups seem to work every time.

The second case is a priority of exactly NF_IP_PRI_CONNTRACK (-200). For
the bridge family, -200 is NF_BR_PRI_FILTER_BRIDGED, i.e. "priority
filter". Bridge conntrack prerouting is registered at the same priority
in nf_ct_bridge_hook_ops:

  .priority	= NF_IP_PRI_CONNTRACK,

nf_hook_entries_grow() places a newly registered hook in front of
existing hooks with the same priority:

  if (inserted || reg->priority > orig_ops[i]->priority) {

On a first load, nf_tables_addchain() registers the chain hook before
the rule's init registers the bridge conntrack hooks. Conntrack then runs
first and the rule has no effect.

Bridge conntrack may already be registered, for example on a ruleset
reload while the old rules still hold the netns reference. In that case
the new chain goes first and the rule takes effect. The new check rejects
these configurations too, and the commit message does not mention them.

An nft batch is atomic, so one rejected "ct zone set" rule stops the
whole ruleset from loading. After a stable update, could a host come up
without its firewall, where before the worst case was a rule that
silently did nothing?

Separately, ingress is not the only placement where defrag sees the
zone. Prerouting/output chains below -400 (like iptable_raw's
raw_before_defrag) are still accepted, and they also run before defrag.

Could NF_INET_INGRESS stay allowed for inet? If not, could the commit
message mention the rejected cases, given the stable backport?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219010440.3670534-2-pablo%40netfilter.org
