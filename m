Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418792;
	b=ej0M8oty/FEyzk02NaISzPl0uG1xD1McjEyChT9g+r5aQp769U8Oh4tF2Wqeao4nam1d
	 R98IFHZNlw/qAcZF+X70DEfp5Er75SaTemXKrPOg0X7ReYI+yGEFlS2I9sioyivBNBhTf
	 VESmncT3ekliel3KrszueFf+rFTGE04xF48rhSAaOupURJVkM2k2I0ME4GY77P1BR8o2d
	 ViBzTyVKN2S/A+jYJ4qoN5CyfhIqRSpGK3UeUHAy4M/PeMpfWvnIZ+MyPqPRKtHEXKrsI
	 jHvd+EBCAFzwLzcSFahdSW6F+DUvJwq9Vmj134hKM0FLwYFf1P7D7baAdMvl0Px2HCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418792;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=q1Su16iVUxpKLkUTOgWGlWUj7HvqAFrW7+zaR4KwnnY=;
	b=EAUIgVl5BiKqU2HG+sddDP8c8wdQyfrZl9si1vwKL1iVlCkZxcCZTu/8GWfXHfZZIEWB
	 hVzEWyTVKIa3lQ9cFUvA2Kq/9GeX4MElzx8jcexSKKpikfEi6yWlWioOGpJg+5VGsvg/q
	 a5pqdzkBc/KE4uuL12sBEV4Lws1Tglnb+zCS05EHmsa4BJUmkfNrWLm55lDEb4haR33/a
	 2ue5NPWY6nJ5hWOSz+WHcJvTvGrfDNLldy+J+GuUFOvrRDfhPH+0d3JOcjDzcAOeTrQl3
	 +7hxoTN1vPiMQoD3l5l8NWPNM0QUKGSfilV+ElZbzAh60jsqvdIQcK/W5gh6jocfe6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=kpE347pU;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1584F606A32E
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1584F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=kpE347pU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797418788;
	bh=q1Su16iVUxpKLkUTOgWGlWUj7HvqAFrW7+zaR4KwnnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kpE347pUYAvgntoiNFBwFkcrGKwc/n5BIS1kyRKuxABLq4M647BuFBRVs50Ca3HYs
	 aLwXRvONutba0U4HRN7yP12uh7IKxCcgbCjAotmhA59LCAv3wnYvlN3TG7YYqc/5L9
	 tPaYR3+Sb4m59kDfbe+k5VgCz4TFRh1BXqSEqpuPo9hWRUaMHRTDBEr+kYNZGYR2Ik
	 n7fvcpUlRFmGOP0icYol2u7LujnhUputzNFJS82KROyJzd0TZb8ic0RH4gpe9FO3uI
	 AIzvdjYtANCvJRYkuOh8pahA52JC7TiKbj+JeypoKCOHlbV4PbWHym5vHlKQwZh3As
	 gObzo2j9WoO2w==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 94C146005C;
	Wed, 16 Dec 2026 11:59:48 +0100 (CET)
Date: Wed, 16 Dec 2026 11:59:46 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Dangel <sid753855@gmail.com>
Cc: fw@strlen.de, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH nf v2] netfilter: nft_immediate: fix chain->use double
 decrement on PREPARE_ERROR
Message-ID: <ayJvIix43vzs7aRa@chamomile>
References: <20261215114051.1219-1-sid753855@gmail.com>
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
In-Reply-To: <20261215114051.1219-1-sid753855@gmail.com>

On Tue, Dec 15, 2026 at 08:40:51PM +0900, Dangel wrote:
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

This patch is plain wrong.

pw-bot: cr
