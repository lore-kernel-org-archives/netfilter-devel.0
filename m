Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334083;
	b=A6/9/tBidiEQZ65Gl07col/iy0l0fmj5RkbBRij+HVPsdxBjVWrLTvm1AVkNCsz2qMqN
	 BJrMvgGHh+qJg+7MZtPI8ECUFC04H8TBWb/EL+Ayh+WK3IVURN9XbELmPgrQTDmkBZnZJ
	 pt0RL40VnZODpihaWYWzOQXDImCMzSQ/ra7qXikSYDD5iSaoOocbuVOq/zCDzrrUi7BAl
	 DnVqT611//BeYGuEKwcTwNTWQ/hC74b7qHP7F51PQ6tEe/SlV9SNjD0hiYQu5Qq/VG6Sn
	 X9YPI4j70uwhC88+tPhv4cNrKnao9Rw1ODXApOiXQ9eT1hAQEWIbrAn+orxubOSu51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334083;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=lHTgxEikH0Gw1bBNamvdw1oicY6YVl+qpFZZh5wyK0I=;
	b=0VnDVu6A+yTDLPtHtxHvPoxYewMzppXPPT+mdqGAS9IGCv8v/ey7aunQr8PRUmec5J6N
	 B0p0CQSQwEkVgmbLAsVeefQLJox+5We7qHXfnL4URTDUK7oR0RtqETVR79lX5zv3tEx03
	 Ko7yGXdgf5iSS0/4z0kRdVmeiGQMWVAG56Xl87c4ghJDkWkCFApTUfAqusH/guxkbBqgu
	 tvk9QWvJICk6nOShRMp+/WlVtx+Dp6dz+nsMjQxFKIbu0iUwU3boDRReWs94kDSB+NNYN
	 rLJ0ShFwIzYs0GSjDR3cNgYYs2CncBOYwQBfn4WGkZE4Wu585636TWhohNfJbKmKX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=SufZUDaa;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AFA54606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 11:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=SufZUDaa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797334080;
	bh=lHTgxEikH0Gw1bBNamvdw1oicY6YVl+qpFZZh5wyK0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SufZUDaa8Pn3qdxirYEdazmLQt1KpxDw0UCfC61bS8zkAQJCU6HQLg5O2MfIhlc/9
	 /HEmQaxP3I0Lt0tp5bR3BUVBou2Sko7AUdpncsyZHvt4Ub8FhTZIGNCe9k/bVLi8df
	 p+SW/CgRmq144Dj7jqe3/E0cDAuiLrur6MzztwnhhoWAq3yZc9osvPWMUWksh24sMe
	 7hf7QvC7PdwFJowrtDMq2r6EzTSXglzWJumjjNSyhMWUJ53VeZXA+UuNtJEQ2mgk4Y
	 37QO3Eom6B2vTPyhCtNZAIygtpKvbXNHhdf3UFHUiPeXrlhiOKs1NK7plw4OavFWgp
	 uAxHg1HAmU0ig==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 419B36007E;
	Tue, 15 Dec 2026 12:28:00 +0100 (CET)
Date: Tue, 15 Dec 2026 12:27:57 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Dangel <sid753855@gmail.com>
Cc: fw@strlen.de, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH nf] netfilter: nft_immediate: fix chain->use double
 decrement on PREPARE_ERROR
Message-ID: <ayEkPZ26NuvDS81Y@chamomile>
References: <20261215084506.1325-1-sid753855@gmail.com>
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
In-Reply-To: <20261215084506.1325-1-sid753855@gmail.com>

On Tue, Dec 15, 2026 at 05:45:06PM +0900, Dangel wrote:
> nft_immediate_deactivate() for NFT_TRANS_PREPARE_ERROR unbinds the chain
> and marks it inactive, but then falls through to nft_data_release() which
> calls nft_verdict_uninit() and decrements chain->use.  Later,
> nft_immediate_destroy() also decrements chain->use because chain->bound
> is still set (nf_tables_unbind_chain() only clears the transaction's bound
> flags, not chain->bound itself).
> 
> This results in chain->use being decremented twice for a single
> nf_tables_bind_chain() increment, causing an underflow that triggers
> WARN_ON_ONCE in nft_use_dec().
> 
> Fix this by returning early from nft_immediate_deactivate() for
> NFT_TRANS_PREPARE_ERROR, so that nft_data_release() is not called.
> nft_immediate_destroy() will handle the single chain->use decrement
> via the chain->bound check.
> 
> Fixes: 0a771f7b266b ("netfilter: nf_tables: skip immediate deactivate in _PREPARE_ERROR")
> Signed-off-by: Dangel <sid753855@gmail.com>

We need real names in Signed-off-by tags.

> ---
>  net/netfilter/nft_immediate.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/netfilter/nft_immediate.c b/net/netfilter/nft_immediate.c
> index XXXXXXX..YYYYYYY 100644
> --- a/net/netfilter/nft_immediate.c
> +++ b/net/netfilter/nft_immediate.c
> @@ -177,7 +177,8 @@ static void nft_immediate_deactivate(const struct nft_ctx *ctx,
>  		}
>  	}
> 
> -	if (phase == NFT_TRANS_COMMIT)
> +	if (phase == NFT_TRANS_COMMIT ||
> +	    phase == NFT_TRANS_PREPARE_ERROR)
>  		return;
> 
>  	return nft_data_release(&priv->data, nft_dreg_to_type(priv->dreg));
> --
> 2.43.0
