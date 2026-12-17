Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511642;
	b=fahpfa1lyrJqkgXT+6Hd9lN1nXevONMSntZmtKluPYc/zMtXvvjr+90kmubAD1IWgqWp
	 SQ3/oijGtYkwpJlGAb+gq47q4EQ7TOm1KZGaayel7yHT3uzSgL68MIBcX1ouj9bekKv7f
	 VCYzIuh6e0MNzAqjE+5NaLg2oUqbq4aO+eX7/3Yzfq6K+I+6K77ai2hNbwM2//UgT7DV+
	 mz9SWDWHbWEIPkXq4BUmenuhBCIt6X1KA82pGcizoL9wi1Xwj75DyvDsn2FfKn+H+88bl
	 dXKQrEDuQgBR6h1oxps1Kz9k2U6lnPDZEg8EoWdP7D9++NUUeiCHYKj92hlC0E+pPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511642;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=UUPet+RkOxk/85fV22TRMdTd7rNMLfKMIY4ZMCEJ6BM=;
	b=GMgwDdEqMFSEac8TWR36QScw7aldm9Y0PGGEsaBnrMmK3gDDXaSpyWP0V+Ka8ULjGFsZ
	 S2WJQ3VAoZayFKKE2l+GKWcUl6d1HQNWWwsjPWti76pNkrFn5+LMtM8M39sT5/XbUEYJj
	 bAvTYGeo5jtZ9Gc5g2qauKjpppq2qzF2mk2ctySy4FMpwJTTh3rbMoIGTumSqRUBDOE4l
	 H0X6vt+xm9m8YzY1Lg5Zkjn1oRYtgHlUpfc3R/vcPgLtxGI0Ds+83G3c81a0kj+I8f3mK
	 RSuyIX4Z8oi6bv+gyeUjjxXvCxYgW/+vWimHZvWb2Su0iTgxLFJYp4cM7sgCPFQosow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dy1WXOEi;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 933BF606A323
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 12:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933BF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dy1WXOEi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797511633;
	bh=UUPet+RkOxk/85fV22TRMdTd7rNMLfKMIY4ZMCEJ6BM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dy1WXOEiwdGVwFD9D5y7kSj1cRuIUjDgSwe4k2TWFsTe0aHwPbuB5biQDhxpmBSVD
	 gW/YPnQ4fXQL9ClrBjJILHSk3bLjZcPkAM8CvOzvpXZHUfVdVjmCKIxtbTzPUCe1B+
	 PODEojPFUyaNTZ1yRMn6ubuefqLgqYgDco9HuO6Dzv+/L4qKwtQ/O9bOQ9wjbUjWIz
	 gON0u/EVTC+qLH2iEUBaT76fKx7ZjA5o0LzEl4WjKF8Z+4Pm1cT/N0uAsu+t8UeNtv
	 d7r3F/oG5VwlbFDO2R3hZjNAmvPg4t2urDC66i72qWzK1WHiFLdFsaLcDp5RGmFrk4
	 n3wywdTV792Aw==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id DB6486005A;
	Thu, 17 Dec 2026 13:47:12 +0100 (CET)
Date: Thu, 17 Dec 2026 13:47:09 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: JohnsonRan <johnsonrano@gmail.com>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Lorenzo Bianconi <lorenzo@kernel.org>
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
Message-ID: <ayPZzYq-K0964Bwf@chamomile>
References: <20261217004214.3393410-1-pablo@netfilter.org>
 <20261217004214.3393410-3-pablo@netfilter.org>
 <179751081706.6107.14132563313416466562@gmail.com>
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
In-Reply-To: <179751081706.6107.14132563313416466562@gmail.com>

On Thu, Dec 17, 2026 at 09:33:37PM +0900, JohnsonRan wrote:
> Hi Pablo,
> 
> On Thu, Dec 17, 2026 at 01:42:13AM +0100, Pablo Neira Ayuso wrote:
> > @@ -195,6 +204,11 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
> >  	    nft_is_valid_ether_device(info->dev))
> >  		info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
> 
> A related problem in the line just above this hunk, which is in nf and
> nf-next today.
> 
> With NF_FLOWTABLE_HW_OFFLOAD set, a flow routed through an IPIP or
> IP6IP6 tunnel is switched to FLOW_OFFLOAD_XMIT_DIRECT, because after the
> DEV_PATH_TUN step info->dev is the Ethernet underlay. In the current
> trees nothing fills info->h_dest for that path: the route device is the
> tunnel, so nft_dev_fill_forward_path() zeroes ha. The fast path then
> sends the encapsulated packets with destination MAC 00:00:00:00:00:00.

The tweak to force FLOW_OFFLOAD_XMIT_DIRECT with NF_FLOWTABLE_HW_OFFLOAD
should be removed IMO.

With this 3/4 it should be easier to make so XMIT_NEIGH can be used
for offloaded flows, it will be just a matter of setting h_source when
XMIT_NEIGH and FLOW_OFFLOAD_XMIT_DIRECT. The nf_flow_table_offload.c
will need an update too.

The issue you describe happens with the beginning of the IPIP support
in combination with hardware offload.

> I hit this on an MT7981 router (OpenWrt, mtk_eth PPE, flowtable with
> "flags offload") with a MAP-E (ip6tnl, IPv4-in-IPv6) uplink, on a 6.18
> backport of the tunnel offload plus Lorenzo's 4in6 series: TCP over the
> tunnel stalled right after the handshake, and a capture on the uplink
> showed the zero destination MAC. Tunnel flows are not offloaded to
> hardware, so what I run is:
> 
> -	if (nf_flowtable_hw_offload(&ft->data) &&
> +	if (nf_flowtable_hw_offload(&ft->data) && !info->num_tuns &&
>  	    nft_is_valid_ether_device(info->dev))
>  		info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
> 
> which keeps tunnel flows on XMIT_NEIGH, as they are without the offload
> flag.
> 
> With this patch, ipip_fill_forward_path() and ip6_tnl_fill_forward_path()
> put the outer next hop's address in ctx->daddr, so I expect the zero MAC
> to go away. But the same tunnel flow then gets XMIT_DIRECT or XMIT_NEIGH
> depending only on the offload flag, and nf_flow_dst_check_gc() returns
> true for XMIT_DIRECT, so with the flag set the cached outer MAC is never
> checked against the neighbour table again. Would you rather keep tunnel
> flows on XMIT_NEIGH here, so that they get the new stale check either
> way? And for nf and stable, which do not have this series, should I send
> the hunk above as a separate [PATCH nf]?
> 
> What I have not done: I tested the change above only on the 6.18
> backport, on the router. I have not run nf or nf-next on hardware with
> flowtable offload, and I have not tested this series.
> 
> I found this, and wrote the change and this mail, with the help of an
> AI coding assistant (Claude Code, using Claude Opus 5.5), working
> from packet captures and counters on the router and from the kernel
> sources.

These tools are useful, no doubt.

But the mailing list are starting to look like watching TV... it is
full of commercials these days.
