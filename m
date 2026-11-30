Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039169;
	b=RrJlUB6+12I9IZ/ma/e96bqtDSS0tgbKomeN8dfAyQDHhBt23P/KLf30Ddh0zBmTz5Ww
	 cyKjMSZOI9j4o6UGojyWfDTvZCbE4B+2AmQpC2x33LTrQQ4S/KbSzTyS87TWEsqOfs1Fk
	 7MXW+LSD8bKzS8RQUfRgSwahWPRoqw1ozyVULzpjnFPF+FPtcbKE4QIyNF18oCGzEcx20
	 5f1ywoCotkJvbfeDOa7tOabfXWLJ8/BHA1sjsnY0QxiWlwu7QWG1uf3M1VaJe6doxfwqH
	 Ok51YE53INh5NRMMhrWeIf8yxmUWApePmTSo7FMmxo4wpQGPjmKIRdO48NqE1iXKNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039169;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=kWun4m0NxbcEWU5u+BLUOfyC+uc8kzhLWu+87SB07YM=;
	b=VgzmOZsiSYAh5ZBHXim+XYDRap0N0RsH5upERTEolfhIXJWF4kzQ7g0shGeS0NOPyEea
	 deT5m6Ym/FHx5jkDNnGNzboancQjxYl9qmeKPCAeNAdJtjf+mUIGuRqDHy+X8G+W6LWpR
	 mxMSyUE79iw9FaIvOuFtZ2r0Ek+aWWflqfu9Pa0YhdTqRUYbePhRSJOBJc8QvjnCex+DY
	 Z3uSuUFxWKJFO5K+/0/H77CbSehKFVurn6u5VuuJdn3/yaNEiixovGpvpdas0SKreVz/X
	 lS4zYeZCvodeBkqD4omW6ODc8JNZWgdi/CgQw9sKDNewEJbbc8P281X7fHaIzF3ocUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=d+r0w+Mu;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 160CD606A31C;
	Mon, 30 Nov 2026 11:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 160CD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=d+r0w+Mu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796039159;
	bh=kWun4m0NxbcEWU5u+BLUOfyC+uc8kzhLWu+87SB07YM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=d+r0w+MuaqZki7cPFvfl7/1hi0AhHMlbIPJWIfHChDVzIbASz2QLOI0i5jgtHzGJt
	 sSFwEr8GLt56Y44TRKnKbYcE+OWqvz/UM7eeDquVAiFOcsAg8L+uxg+NPtGVWsR6MR
	 4i/JeMwMIQxaz4vzTNEwOEhGX3pqTjkFHfG/E1TCTYUJ7huddJvG4bJhX1oGBylxCd
	 db4hR+oSOxTvlkf9zUwff+znixr0GX2JRHzXadLzH6/GVLnWM2e+rRYABq4GSnTinh
	 Kqmk+HzJmTIRqZB6Q6BN9DO8ig03jRPg0W6ED+sPpOaK+azovni0d9H+WTcs3SfsYU
	 IZr2rkdtH2ylw==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 063816005E;
	Mon, 30 Nov 2026 12:45:59 +0100 (CET)
Date: Mon, 30 Nov 2026 12:45:55 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] netfilter: nft_set_rbtree: clear stale rbe_end on
 unexpired start element
Message-ID: <aw1h8-QfSQYIifUt@chamomile>
References: <54EEAAE000DA2911+1796007358.199103-1-huxinyao@kylinsec.com.cn>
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
In-Reply-To: <54EEAAE000DA2911+1796007358.199103-1-huxinyao@kylinsec.com.cn>

On Mon, Nov 30, 2026 at 11:55:58AM +0900, Hu Xinyao wrote:
> nft_rbtree_gc_scan() iterates the rbtree from highest to lowest key and
> records each active NFT_SET_ELEM_INTERVAL_END node in rbe_end so it can
> be removed alongside its matching start element.
> 
> When the start element is not expired, the loop skips it without
> clearing rbe_end. If a subsequent lower-valued expired start element is
> not preceded by its own active end node (for instance, after its end
> marker was separately removed via NFT_MSG_DELSETELEM), gc_scan()
> deactivates and erases the stale rbe_end belonging to the live interval.

I guess you are dealing with a random set with intervals with
incremental updates on left,right sides of the interval.

> Reset rbe_end to NULL when skipping an unexpired start element.

We have received patches like this already with scenarios that we
don't consider valid (ie. userspace nft does support).
 
> Fixes: 8d8540c4f5e0 ("netfilter: nft_set_rbtree: add timeout support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
> ---
>  net/netfilter/nft_set_rbtree.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
> index 9d68589..2f7887e 100644
> --- a/net/netfilter/nft_set_rbtree.c
> +++ b/net/netfilter/nft_set_rbtree.c
> @@ -911,8 +911,10 @@ static void nft_rbtree_gc_scan(struct nft_set *set)
>  			rbe_end = rbe;
>  			continue;
>  		}
> -		if (!__nft_set_elem_expired(&rbe->ext, tstamp))
> +		if (!__nft_set_elem_expired(&rbe->ext, tstamp)) {
> +			rbe_end = NULL;
>  			continue;
> +		}
>  
>  		/* end element needs to be removed first, it has
>  		 * no timeout extension.
> -- 
> 2.43.0
> 
