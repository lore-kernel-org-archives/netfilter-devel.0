Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674500;
	b=XJ4x9sMD6VgKOHEcq2GeHI+AET7mA9Zqf//N7hksCBrSOvbuiUZxiOlqRjHqVFu0hVSl
	 RoatcgiGHd6R4de4tanhMmk2Bh6voCaERp2MPPVMCtzRow1s/zdHXHl9rUVhnC5WffmVX
	 fyHW2IQpYAbI9pLYoZ8Kmwf3JzoP23hGQ4kNV85aTAWcgrKKFPDxOrROuz8fm4w6g6b4i
	 0lMG9+mAUaikSGftVsfsrs6mrNta+rb5LOV3/40Pg6/f4lDxpTGuA4sL7j4wSn3wYVWNZ
	 BSa2x17bMBddCM2Yv3Ps7S3Q0Og8wpHQqLl2j1W4OkGFL2ps7ddqUHVKAmDqLocYL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674500;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=8K4fULWENIBpmUkj49EDRbzr/HHpnruhxMERfaIqbDs=;
	b=O7QYWP9vTtmyFeIF63DFZNne7WgvX5fT8i+ATKAr71fwgKgIMU35BGXGFLheGCAsKC+d
	 766iIBJIdqDa6DebNBgY88yro5FAtuETik7rvntswrMquJ3zASJ7tq7ImCjcj3bXpJC7A
	 pDH1V2sLK+wqAGUXBGFZFPf0bIzq4omGItZgmt6Rn0N/DDmibPDEnYAcqb0fYqIB7cgzM
	 ogRqAkwHoFUVDvaZ9HMt7jBrULRiFG2+5UhLvSsMojQzkfFelQhrxIDoHu3IZfOffP4au
	 bpys5FLYeOnB2Wj1szUV+4PylCz3bI0+5MDkXpP2F7AeerRTTnOcTDhu78JTs5jhrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Hi0teh0G;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7BA94606A330;
	Mon,  7 Dec 2026 20:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA94606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Hi0teh0G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796674497;
	bh=8K4fULWENIBpmUkj49EDRbzr/HHpnruhxMERfaIqbDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Hi0teh0GNwWMclseuYHxEFJx8V5hu0x0eAh2YFOuewtSeKSHD6tqzV4yq9lHVYEit
	 Vhd/Dov13ZF/JwbK8S008dwqmwU0KoYUuzzcCbkvADrVywECCdygiub5ulo1UWGl8/
	 G/sqcmAxqFmSOB1dhx2zeEDY5Ey1N/+CXIJoPWZTrZkXU9LJhkXaHDv0r2lMzfDFuB
	 CR+jgwEEbHsBbGnZ7dVp/n7EfbsA1hKgliiwQMlmS9jen6LbUpqfrDD9IIMSLDjl7B
	 4v5LHKxiCD6oXOKvaYJTAWV648p9Zv08aHXswBNcSuN4VWPBM63a1vBYpk4Yu+D5V6
	 V6yR+1Lw4jn+g==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id F2FFF60078;
	Mon,  7 Dec 2026 21:14:56 +0100 (CET)
Date: Mon, 7 Dec 2026 21:14:54 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: ryosuke@ikotaslabs.com
Cc: fw@strlen.de, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	stable@vger.kernel.org, n.fellner@logics.de, yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Message-ID: <axcTvj2FjboxVP8A@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile>
 <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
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
In-Reply-To: <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>

On Mon, Dec 07, 2026 at 01:33:47PM -0600, ryosuke@ikotaslabs.com wrote:
> Hi Pablo,
> 
> On Mon, 7 Dec 2026 12:47:21 +0100, Pablo Neira Ayuso wrote:
> > Would it be possible to stop mingling with the transport offset?
> >
> > ie. just adjust if it is set, to remove the frag_hdr.
> 
> Not touching skb->transport_header would definitely be cleaner, so I
> tried two local variants along those lines, but both ran into issues.
> 
> > if (skb_transport_header_was_set(skb))
> >         skb->transport_header += sizeof(struct frag_hdr);
> 
> Always adding sizeof(struct frag_hdr) when skb_transport_header_was_set()
> is true left transport_header at 48 instead of 40 for IPv6 -> Fragment ->
> UDP on OVS, since memmove() only shifts bytes before the Fragment header.
> OVS re-parses the packet so delivery still works, but the offset is off.
> 
>     if (!skb_transport_header_was_set(skb) ||
>         skb_transport_header(skb) < (u8 *)(ipv6_hdr(skb) + 1))
>             skb_reset_transport_header(skb);
>     else if (skb_transport_header(skb) <= (u8 *)fhdr)
>             skb->transport_header += sizeof(*fhdr);
> 
> Limiting the shift to when transport_header is at or before the Fragment
> header, with a reset fallback, fixed that OVS case, but caused port-match
> misses on egress tc (act_ct) for IPv6 -> Destination Options -> Fragment
> -> UDP, where transport_header stayed on Destination Options instead of
> UDP. I also saw port-match misses on a Linux bridge when Destination
> Options or Hop-by-Hop preceded Fragment.

I was expecting I could fix this by restricting the adjustment of the
transport_header:

       /* Adjust transport_header if it points to the memmove'd area. */
       if (skb_transport_header_was_set(skb) &&
           skb_transport_header(skb) < skb->data)
               skb->transport_header += sizeof(struct frag_hdr);

> For the same IPv6 -> Destination Options -> Fragment -> UDP packet,
> native IPv6 input needs transport_header to stay on Destination Options
> after reassembly, whereas egress tc (act_ct) expects it on UDP.

I would not trust neither act_ct nor br_netfilter as reliable users (if
by Linux Bridge you're refering to br_netfilter). If those two can be
fixed to address what it looks like an inconsistency, the better.

> Would it make sense to keep the caller distinction from v3 and
> simplify the offset handling, or do you have another approach in mind?

That's the best I could go with all this:

https://sashiko.dev/#/patchset/20261207195101.2101823-1-pablo%40netfilter.org

> In the v4 changelog, I'll also credit Artemii Mashanov for reporting the
> v2 Destination Options regression, as his name was missing in v3.
> 
> Niko, thanks for testing v3. Since v4 will have code changes, I'll drop
> your Tested-by for now, and I'd be glad to add it back if you get a
> chance to test v4.

Feel free to pick up with v4, I'm crossing fingers here it can look
better than what we have right now.
