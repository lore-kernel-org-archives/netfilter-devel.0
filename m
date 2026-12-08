Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728221;
	b=zokw8l3wmK+0WxS5loBSDB4u2TEX69nnW+XgWxlWIuQjILScC+4fR6SEzAJf82ykKbba
	 i6MIqCN6SNONyodoc5B2R+Oq2p7nQUNSSLsZa9rNdXxBFbN5UFVWEyQXCco4auxXs27ca
	 zbTZE06czIiLWpNkRPjV3cPNPl091F/+oTW06HGSJayrF8Dt2cD1ZCrrZWAZ0QOKqBij9
	 JZa7fVIDL989jrKEKciYBLTEqwXY8OO6T+qEwQYguq6OD2QrTV5tN9w//sOCf46y4EJQw
	 31mWpfuHoLaN2LlIvGH6wf/jvQyZy5JWxa95vy1n6rWsHreIiIyonScqw53ywdXnErg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728221;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P+4hdQ5fP0KTSHQKdWYEquHyAtBqJW1EAc6+1oEKwt0=;
	b=YcLzV89OoTGIasthKhZPccsfSD0xgCFMjxOe1JF0WDX+9vQ317Hh3eyklAA36lWxMkxx
	 SgZ7txRF1Qw9u8LnsKY9EXuGI0dD+tmlVY1sQatgmQ5cS8rhkoWKyYdhKwp8EZurTulXX
	 EjrDowdMqAQ9CWIdjTPWSE8g7kBLHj5DFoIuSubYgtUHeC71F006FXzjOptEAcxj+R67x
	 Aus2gVCOUaSAJ/XetrnSs4KjVX88XO7hmWvX7yxSZGW235otRxAkho+nIw2BI6AVh15Wy
	 qRO+P3w++Awuef1HPg6TqsORQhJwUFkn/RgVog/oqTR2Ddi4ESqN/1g6aFJ5UltgPkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C44606A338
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 11:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C44606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 27FAF6070C; Tue, 08 Dec 2026 12:10:18 +0100 (CET)
Date: Tue, 8 Dec 2026 12:10:17 +0100
From: Florian Westphal <fw@strlen.de>
To: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf-next 1/2] netfilter: nf_tables: take chain priority
 into account for validation cache
Message-ID: <axflmatEr_iYJBhf@strlen.de>
References: <20261208103731.15259-1-fw@strlen.de>
 <20261208103731.15259-2-fw@strlen.de>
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
In-Reply-To: <20261208103731.15259-2-fw@strlen.de>

Florian Westphal <fw@strlen.de> wrote:
> Since 8e1a1bc4f5a4, a chain already validated for a hook and call depth
> is not validated again when reached from another base chain on that hook.
> That is wrong for validators that depend on the base chain priority, such
> as the NF_IP_PRI_RAW check in nft_compat: the check is bypassed when the
> chain is reached from a base chain at a different priority.
> 
> Track the min/max priority a chain was validated for and skip validation
> only if the calling base chain's priority is within that range.  This
> assumes a validator's accepted priorities form one contiguous range.
> 
> Fixes: ac364eb4d6d7 ("netfilter: nft_compat: restrict raw table targets/matches")
> Signed-off-by: Florian Westphal <fw@strlen.de>
> ---
>  include/net/netfilter/nf_tables.h |  4 +++
>  net/netfilter/nf_tables_api.c     | 51 ++++++++++++++++++++++++++++---
>  2 files changed, 51 insertions(+), 4 deletions(-)
> 
> diff --git a/include/net/netfilter/nf_tables.h b/include/net/netfilter/nf_tables.h
> index 9d597482363d..a1ab2701bc4a 100644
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

sashik says:
----------------------
Does growing struct nft_chain_validate_state by 8 bytes push struct
nft_chain and struct nft_base_chain across slab size boundaries on 64-bit
kernels?
----------------------

Yes, but I don't see a reason to try to rearrange/compress here.

Let me know if you disagree.
