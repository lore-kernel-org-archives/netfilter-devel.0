Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721845;
	b=ARxW3vuyA5+7duYmq01f90UYoNrdXj99a/eZZ/NtNm2DsoRAU2EBH6cUxQaMIgmx/zs6
	 eR0RMOFszQvR9tbEcYxSgex2ELjYWsuEqEF1jUVLadUNPMhDI5Rogm3HkbVpYV2mCbkpO
	 32fMoE6pzscNDN5j/7xmWRvkPfbYpUxqGEi+OPIiUyTykhLsrPaJUbod+yJH4pA43xWyP
	 2uXxSfNIimj/kyePXRWgD3OXtZ8ZWYBj10kQ8tqWiNDJJ19NzxGaybWfd1TiRRZ77K9Su
	 z03V2/ErwdEAkbDRemDHOamCH8wrMXp5GUlNjLBfdhwjVcagETLscaxrRtV8sZ51Ebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721845;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=5rgfmbtafUIHRFLkWlz1giJe37FxUVQx9zeG+1spohk=;
	b=YXXBeskA0dgw9GeF7uEP43sRBvaQ1bhvvvCGU+/Vkv+lLCFcwGizibIl+Vrd1BXEsD/X
	 KDN3gO1tKVgpWDMCZXY+0d+yXrGGgKrtof4RW+HcDVDePdCFbuoXTVNCTrxaKLs+xYOtd
	 VHhFrdcxduiATe37oMoS7WV9bsZuQhvuxGqE5A2xvccyWebFY6YKJvO/EkjmhvQsdfY1F
	 wRya/GPJPAGJIPz3V6qRg6q744YT99uNGIByws7nj2CbzymyC87j9Ic+2hPiUHBLU+OPZ
	 DRbERKiUNPr4eRSc7M4eKM5eZnoVl85WpDiEdHvfxjY0v3rOQNg9HAvnFyWHczigdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=JA02zxbP;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 256E8606A31D;
	Tue,  8 Dec 2026 09:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 256E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=JA02zxbP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796721841;
	bh=5rgfmbtafUIHRFLkWlz1giJe37FxUVQx9zeG+1spohk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JA02zxbPOQ59lpVz22r8epssf+dgsxe1D51z4ANuHZE5oKuhU/f5MMhGmUwnFqwkh
	 Me9I3JluGSbJ2w08wqA7yjvhLuuBQlHQ/YJiNOGWbLjlDnylHNQan2pj2c8vWs5E0E
	 /fBPzNrrS/mNj9yYlHLCGdHhBs+N85wqJcV4N2fu3/CAWhPkWAvvp1pqG9PT8EerSk
	 udtsf32obFcM0Fz1gKyKWO5+j8j9gtivATx6nz+ZoDTdVJWZEDTekxhmmpn6hgC5y8
	 zrJYyUXgwB3pW+5iz5OAoEppqZOwn7V59IKUd8izBTLWGBNEC8P21hbQvuG9PVCszh
	 u9K1I9VZdIJbw==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 5C64D6033E;
	Tue,  8 Dec 2026 10:24:01 +0100 (CET)
Date: Tue, 8 Dec 2026 10:23:58 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: nft_set_rbtree: do not cross interval
 start during GC
Message-ID: <axfMrrevKq-65Cou@chamomile>
References: <20261208031232.1638568-1-maguicai@kylinos.cn>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208031232.1638568-1-maguicai@kylinos.cn>

Hi,

On Tue, Dec 08, 2026 at 11:12:32AM +0800, Guicai Ma wrote:
> Both nft_rbtree_gc_elem() and nft_rbtree_gc_scan() pair an expired start
> element with its preceding end element, relying on priv->root storing
> nodes from highest to lowest key.
> 
> Neither stops when crossing an unrelated start element in between.
> nft_rbtree_gc_elem() keeps walking backward with rb_prev() past inactive
> end nodes and intervening start nodes until it reaches and deletes the
> active end node of a higher live interval. Likewise, nft_rbtree_gc_scan()
> leaves rbe_end set when skipping an inactive or non-expired start node,
> so a later expired start node without its own active end steals that
> earlier end node. Once the live interval loses its end element,
> nft_rbtree_commit() rebuilds priv->array with an open-ended [start, +inf)
> range or overwrites it with the next higher interval.
> 
> Stop the rb_prev() search in nft_rbtree_gc_elem() when an interval start
> element is encountered, and reset rbe_end in nft_rbtree_gc_scan() on any
> inactive or non-expired start element.

We keep receiving patches like this. We already mentioned this is not
fixing anything real.

Maybe post it for nf-next.

> Fixes: 8d8540c4f5e0 ("netfilter: nft_set_rbtree: add timeout support")
> Fixes: f718863aca46 ("netfilter: nft_set_rbtree: fix overlap expiration walk")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
> ---
>  net/netfilter/nft_set_rbtree.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
> index 9d685899da701..ffa632be94175 100644
> --- a/net/netfilter/nft_set_rbtree.c
> +++ b/net/netfilter/nft_set_rbtree.c
> @@ -223,6 +223,10 @@ nft_rbtree_gc_elem(const struct nft_set *__set, struct nft_rbtree *priv,
>  	 */
>  	while (prev) {
>  		rbe_prev = rb_entry(prev, struct nft_rbtree_elem, node);
> +		if (nft_rbtree_interval_start(rbe_prev)) {
> +			prev = NULL;
> +			break;
> +		}
>  		if (nft_rbtree_interval_end(rbe_prev) &&
>  		    nft_set_elem_active(&rbe_prev->ext, NFT_GENMASK_ANY))
>  			break;
> @@ -900,19 +904,20 @@ static void nft_rbtree_gc_scan(struct nft_set *set)
>  		next = rb_next(node);
>  
>  		rbe = rb_entry(node, struct nft_rbtree_elem, node);
> -		if (!nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY))
> -			continue;
> -
>  		/* elements are reversed in the rbtree for historical reasons,
>  		 * from highest to lowest value, that is why end element is
>  		 * always visited before the start element.
>  		 */
>  		if (nft_rbtree_interval_end(rbe)) {
> -			rbe_end = rbe;
> +			if (nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY))
> +				rbe_end = rbe;
>  			continue;
>  		}
> -		if (!__nft_set_elem_expired(&rbe->ext, tstamp))
> +		if (!nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY) ||
> +		    !__nft_set_elem_expired(&rbe->ext, tstamp)) {
> +			rbe_end = NULL;
>  			continue;
> +		}
>  
>  		/* end element needs to be removed first, it has
>  		 * no timeout extension.
> -- 
> 2.47.3
> 
