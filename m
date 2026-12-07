Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685839;
	b=mhtt7XuWMF/lbkX+v6sp1CTpgrf2FAxGm8UOqv5mConE2LuO6iZ8t4v1PrcyTSVt/4+A
	 qkfuysBs5mZ4EYFKoRGvbkKukUjHvaPyysTVySBoYlLXad4eE4AQGbpQ0VXG/HBpS13hf
	 I78BDT8w66khannWkniPhF/vgMd62XIg9J9hkDmY+vUcXHMIi5OjqwAbqnDDhhEFdRUl3
	 MuNMLpBlsjAvVbQFvK4z5ZwrAXQ76lCs9yCRJZG+NNSI/L7w80dbtbdmbxTfvpuOUVldC
	 AoN4UjMJylMEXQpAZQGzDSPw73gSauVvtKTf32BE4xV4c0TFtR53ecokR0EYw8hcKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685839;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=4/TD++BGNsZC24/e+gtgL8V77I2PuYPdM/15BWXy7OA=;
	b=DyMZL98ZVfRht0uC5Wnh7LRRrP6dZLjSD8K7TcIexL8xZ8fEsUARMjyDKH74f0nHRPRp
	 DfirOzQJKK4cTYg4WNQ5h/IrQoURsC2qNV35v4JxGSeVE8se3hcd/p+jRRBVo2nzbhsIO
	 +SGAdxr2EnBZ/55FbayH2hVXEU2vJ7tdPQ9zqkItMPH00b0sDXBt+arCIcxHWSRAAz0+l
	 WGJztX29X7GDe8VApljBMdJDSMYv6UL9SNQPRTYMp95G/aov1MnPljtYo6CUV9SgIr4GN
	 cxcQ0zNREL874vOPpFAHb5QwxKfZixs3ute/1biXu0yvSRcPYAPXrEGRzzDOGnKQgBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=C7VlKSOu;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A5DC9606A31D;
	Mon,  7 Dec 2026 23:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=C7VlKSOu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796685830;
	bh=4/TD++BGNsZC24/e+gtgL8V77I2PuYPdM/15BWXy7OA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=C7VlKSOuSz0sCjo0gVIAMgcihVFJDIFGHF8YLkDNa1SOQbx4EUf8yosebji1jUOtu
	 Y22oAGI1D+jYkeXVEdjp5ezZ6F9gZZUB9R2UZA2GV6u813qodfv6F5x0zAAOCGpP0n
	 stBI8wcGZ2mjLDFlJShgRBig7AoqsQrkb0UAJxiQAHTDh7hGHlrzUiZWkhAQt7LeiI
	 Wa0noR3FgbC1T+wxpm5EX1V/ry4EWLSUuf32MJp1yiDOGhdTBV4H3gsFoYvNTJcy1N
	 Z1AT8crt+/FrkXsd2gz92elY5bjPiB3TMjiSNn9SgWaK2LT7dgrF3uxJWCZolso0+5
	 p3FaPxpPKqoxg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 302916005F;
	Tue,  8 Dec 2026 00:23:50 +0100 (CET)
Date: Tue, 8 Dec 2026 00:23:47 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: ryosuke@ikotaslabs.com
Cc: fw@strlen.de, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	stable@vger.kernel.org, n.fellner@logics.de, yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Message-ID: <axdAAx_O3td6Syw6@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile>
 <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile>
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
In-Reply-To: <axcTvj2FjboxVP8A@chamomile>

Hi,

On Mon, Dec 07, 2026 at 09:14:54PM +0100, Pablo Neira Ayuso wrote:
> On Mon, Dec 07, 2026 at 01:33:47PM -0600, ryosuke@ikotaslabs.com wrote:
> > Hi Pablo,
> > 
> > On Mon, 7 Dec 2026 12:47:21 +0100, Pablo Neira Ayuso wrote:
> > > Would it be possible to stop mingling with the transport offset?
> > >
> > > ie. just adjust if it is set, to remove the frag_hdr.
> > 
> > Not touching skb->transport_header would definitely be cleaner, so I
> > tried two local variants along those lines, but both ran into issues.
> > 
> > > if (skb_transport_header_was_set(skb))
> > >         skb->transport_header += sizeof(struct frag_hdr);
> > 
> > Always adding sizeof(struct frag_hdr) when skb_transport_header_was_set()
> > is true left transport_header at 48 instead of 40 for IPv6 -> Fragment ->
> > UDP on OVS, since memmove() only shifts bytes before the Fragment header.
> > OVS re-parses the packet so delivery still works, but the offset is off.
> > 
> >     if (!skb_transport_header_was_set(skb) ||
> >         skb_transport_header(skb) < (u8 *)(ipv6_hdr(skb) + 1))
> >             skb_reset_transport_header(skb);
> >     else if (skb_transport_header(skb) <= (u8 *)fhdr)
> >             skb->transport_header += sizeof(*fhdr);
> > 
> > Limiting the shift to when transport_header is at or before the Fragment
> > header, with a reset fallback, fixed that OVS case, but caused port-match
> > misses on egress tc (act_ct) for IPv6 -> Destination Options -> Fragment
> > -> UDP, where transport_header stayed on Destination Options instead of
> > UDP.

But where is transport header used in act_ct? I can see:

        nexthdr = ip6h->nexthdr;

in tcf_ct_flow_table_fill_tuple_ipv4().

Then, br_netfilter_ipv6 resets the transport header:

        skb->transport_header = skb->network_header + sizeof(struct ipv6hdr);

so where is the port-mismatch issue?

> I also saw port-match misses on a Linux bridge when Destination
> > Options or Hop-by-Hop preceded Fragment.
> 
> I was expecting I could fix this by restricting the adjustment of the
> transport_header:
> 
>        /* Adjust transport_header if it points to the memmove'd area. */
>        if (skb_transport_header_was_set(skb) &&
>            skb_transport_header(skb) < skb->data)
>                skb->transport_header += sizeof(struct frag_hdr);
> 
> > For the same IPv6 -> Destination Options -> Fragment -> UDP packet,
> > native IPv6 input needs transport_header to stay on Destination Options
> > after reassembly, whereas egress tc (act_ct) expects it on UDP.
> 
> I would not trust neither act_ct nor br_netfilter as reliable users (if
> by Linux Bridge you're refering to br_netfilter). If those two can be
> fixed to address what it looks like an inconsistency, the better.
> 
> > Would it make sense to keep the caller distinction from v3 and
> > simplify the offset handling, or do you have another approach in mind?
> 
> That's the best I could go with all this:
> 
> https://sashiko.dev/#/patchset/20261207195101.2101823-1-pablo%40netfilter.org

The comments regarding this patch are addressed by:

https://sashiko.dev/#/patchset/20261206234601.1924578-1-pablo%40netfilter.org

> > In the v4 changelog, I'll also credit Artemii Mashanov for reporting the
> > v2 Destination Options regression, as his name was missing in v3.
> > 
> > Niko, thanks for testing v3. Since v4 will have code changes, I'll drop
> > your Tested-by for now, and I'd be glad to add it back if you get a
> > chance to test v4.
> 
> Feel free to pick up with v4, I'm crossing fingers here it can look
> better than what we have right now.

I'm missing what breaks with my patch here, help me see.
