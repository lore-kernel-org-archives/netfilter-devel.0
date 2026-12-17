Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540197;
	b=DSm0TOyUEzg6H8TOXPX3lh4DwG0HlYLUvKX70hWAruob2OF1/Boo9uqNSRA0S6dqSUL6
	 CColCfgjOUCD0JKvmhMmGd461n8rGq8CNJGBPJrMQSCRs9LZloPu80OjcLaE5hoxDJMc2
	 nNorLUXuLHh2ASybuXvDLOtDHQ8ZiTy8rykHuFJsjdYsFl6pabQRWd5SxImNRgQqvVcJz
	 7AU3GY4gu+aULX7Bqr4k33LCgOq6Bmhjioki3RF7FakOBnt9CWrt8/zpumFG73ov6wqkA
	 O/FtUvT0SUYtjB5S5jltlVLEs8hqDtUyrcTK3CA98qGp+nL5HWaPfLYEH+7lC0L4U3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540197;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=2JTwV6Zd3GdjUAMHY3hs0L2OGl6Jo5xN+Bnzs/h05KU=;
	b=elqeiiVexA73qS9F8CtsJwHrEfjVCKtAuA9h0NOlrdxwjOjo6GBH9wbKWNuzI8fy8OFj
	 X9sKS2WlzpKXOlU4Osom7oqnMZ201H6+QSA5kXkpfDTSc0d9CSAzDwNuMJtPrqgdeN3NF
	 bikcEQ9av2uXOEivzUo7pipOnUGSzG2Vr4NFfZpvwBk4FnterwwPWOWSDJrOGj/znuRZt
	 H0reoFWXCnSKsbqiiJNDXv1eI7C1rCjCp0R6a/pi3RYjuq6EQL9mvMNFf2kyLkj5DnPMQ
	 pRUFw7eAxm8tnIrqW4rBF4s9HW+ESNEM+ioqUADemSEeobYv6avliNnr9+0QIsUM0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=iET9rPXX;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 78E6B606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 20:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=iET9rPXX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797540194;
	bh=2JTwV6Zd3GdjUAMHY3hs0L2OGl6Jo5xN+Bnzs/h05KU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iET9rPXXZNFful6FY+txz03daG90C/oRy8hbA3HThqwf3C2yurlXr+lLh4/W5HSEb
	 ie8Olz7yE3Z2U+XrDDaKdzGKSF3YznQ22B9j2xzuWH0f/z/hy7DrPmE0CP6vT5VFe+
	 B1PhiBsTGM4P5YcGeChYxPJ+sE7lrd5SNmpj8j+AwKw3p2ZNeRI2/rR9l3OCMZtNve
	 AHErNw/TZCBoscR40QZp9kfz83UY45ZobZ/Gel/458x8zLNVFcx3UDNcyTGlXDYc/j
	 Joyj3R87Gnfn6MuW7M1mx+IvGYLsdk6tIftGiExMay0M/PE/AZJ6OfPh1doGDSLxmz
	 bS978bV7CI4Jg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 0953960054;
	Thu, 17 Dec 2026 21:43:14 +0100 (CET)
Date: Thu, 17 Dec 2026 21:43:10 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Ran Johnson <johnsonrano@gmail.com>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Lorenzo Bianconi <lorenzo@kernel.org>
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
Message-ID: <ayRJXrXVSai5YqA6@chamomile>
References: <20261217004214.3393410-1-pablo@netfilter.org>
 <20261217004214.3393410-3-pablo@netfilter.org>
 <179751081706.6107.14132563313416466562@gmail.com>
 <ayPZzYq-K0964Bwf@chamomile>
 <CAJobxikNqyuP36uH3BbmY_984JTURwxO6S3255q3j_QQ2he-8w@mail.gmail.com>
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
In-Reply-To: <CAJobxikNqyuP36uH3BbmY_984JTURwxO6S3255q3j_QQ2he-8w@mail.gmail.com>

On Thu, Dec 17, 2026 at 10:30:15PM +0900, Ran Johnson wrote:
> On Thu, Dec 17, 2026 at 01:47:09PM +0100, Pablo Neira Ayuso wrote:
> > The tweak to force FLOW_OFFLOAD_XMIT_DIRECT with NF_FLOWTABLE_HW_OFFLOAD
> > should be removed IMO.
> >
> > With this 3/4 it should be easier to make so XMIT_NEIGH can be used
> > for offloaded flows, it will be just a matter of setting h_source when
> > XMIT_NEIGH and FLOW_OFFLOAD_XMIT_DIRECT. The nf_flow_table_offload.c
> > will need an update too.
> 
> Thanks. Will you fold this into this series?

That's one possibility.
> 
> > The issue you describe happens with the beginning of the IPIP support
> > in combination with hardware offload.
> 
> Removing the tweak depends on 3/4, so it cannot go to nf. Should nf get
> the one-line !info->num_tuns check as a stopgap, or would you rather
> leave nf as is?

See attached patch, untested. Since _XMIT_NEIGH contains the same
information as _XMIT_DIRECT, there is no to force _XMIT_DIRECT.

> One thing about 3/4 together with Lorenzo's IPv4-in-IPv6 series [1]:
> nf_flow_dst_check_neigh() picks the neighbour table from
> other_tuple->l3proto, but for a tunnel flow tuple->dst_cache is the
> outer route. For IPv4 in IPv6 the check then fails on a healthy flow,
> so the GC tears it down every 30 seconds and the next packet offloads
> it again.
>
> I checked this in a KVM guest on a 6.18 backport of Lorenzo's 1/8 to
> 5/8 and this series, without hardware offload: a 70 s UDP stream over
> an ip6tnl tunnel was added to the flowtable 3 times. Taking the family
> from the tunnel brought it down to once:
> 
> if (other_tuple->tun_num && other_tuple->tun.encap_proto)
> family = other_tuple->tun.encap_proto;
> else
> family = other_tuple->l3proto;
> 
> nf-next has no cross-family tunnels yet, so this only matters for
> whichever series goes in second. I expect IPv6 in IPv4 (SIT, Lorenzo's
> 7/8) to hit the same check, but I have not tested it.

Thanks, for the info, this is useful.

> [1] https://patch.msgid.link/20261207-flowtable-sw-accel-ip6ip-sit-v4-1-7c5cfc0eb94d@oss.qualcomm.com
