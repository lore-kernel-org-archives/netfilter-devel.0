Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773679;
	b=AU/dGHNhyiM5A6Wh8o1gq5dDWx3G983unOCFoO1K5jrEVgICvsxKBwYqsEz6C9kb+xwM
	 7q1NNGJMULqrd9wUlE+X9SzKEotElaS+msGQPuxeVQ0h6NvlV4bXk1yxvN/fIYEaP9rS9
	 bcleXHG86GgzwmjgVqibLBivf+oOBrab+L39/cbeSe1sXu3YK1CyFHYsdzi23/VbfOb0C
	 VHAIGYgEc3NhDtr/35ukGr4PgOYKv30buWndMj9KojSvHHojqNgMtwsh69EkaJ7R/Ht9H
	 PB0Ctau3B1IM6sAJpwfASmDwBlF8a1HmhRVs6r5ztHwOnOidr6Eyv7pO+vV15ekqhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773679;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=ZQBW/iJXs6xU4yonQl1QO0q1i97L0eomqOB4lMqDmL8=;
	b=Kk28T02G/iaBEbb08h2c5PYrCjmVd+RS4K3ai6L2Euc6IhjWyZVFnvl+E2uHi6c5W30T
	 dyRdZyswfaTz75ia1Dc0UbIF8jGdknzgo0LYp8fcierCvt07Pp82/Rb/EqNlpPrEFtA6U
	 UJAkRCkzEyfQbkdQX9suZrRyz7ZZtSrRcl3B4lhFwGUvf/91++oV3sbZMiOi3+cGe/349
	 So9cT1zulMxZlUlnnd7mSsR3BsqtanmB3u5mEIuIlu1JHRQPB+pLCpueiSMiGHEO5uA3L
	 xYqiNmr7/eqGY+XbYk0BvsgTlW+CU8fP3zG0tGcobIVkPMe4TSWd6IMQ34bzbo4YRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HoFOrM91;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 51599606A33F;
	Tue,  8 Dec 2026 23:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51599606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HoFOrM91
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796773665;
	bh=ZQBW/iJXs6xU4yonQl1QO0q1i97L0eomqOB4lMqDmL8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HoFOrM91g2XD1d09wYqAQHbfPlq8j6H9qpfjK73yHM+yUq3etgJiX2j4BBCCf3EUt
	 PGddQ0/PYydXfu56DQygaiyzNj9UNJwaXyTT2HdjRlHzepSZOhLOOZK+jJDKejX63z
	 Fd5bEiRihFPbM81AcgN7IuGcrpHuvZnEi4j62U4WOgCsEPj/0yICOmhLJ5o/5F4mZo
	 vLCv8GKTsvFnu9emYeQgYCmadTXct/rKvNZXG4tVDrHmvSln+nqc2oSYyq5Os4lHzF
	 58Qwb9o2zqUIZxZHCyBlVusGxvOv1yh6lfVdfj3HrxTCIafan46UTZGge9O2RKLa8U
	 iHkrKI1F/+YoQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3F56C6005A;
	Wed,  9 Dec 2026 00:47:45 +0100 (CET)
Date: Wed, 9 Dec 2026 00:47:42 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: ryosuke@ikotaslabs.com
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de,
	yudai@ikotaslabs.com, satoki@ikotaslabs.com
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Message-ID: <axiXHpAK8oAX9PTA@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile>
 <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile>
 <axdAAx_O3td6Syw6@chamomile>
 <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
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
In-Reply-To: <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>

Hi,

On Tue, Dec 08, 2026 at 02:35:51PM -0800, ryosuke@ikotaslabs.com wrote:
> Hi Pablo,
> 
> > But where is transport header used in act_ct?
> 
> In my test act_ct only does the defrag; a later basic ematch
> (cmp u16 at 2 layer transport) reads the port, in em_cmp_match().
> 
> > I'm missing what breaks with my patch here, help me see.
>
> Plain IPv6 -> Fragment -> UDP on virtio-net clsact ingress
> (CONFIG_DEBUG_NET off). On entry to gather transport_header equals
> network_header; your December transport_header patch keeps them equal,
> so the ematch reads the low 16 bits of the flow label: fragmented dport
> 9204 (flow label 0) misses, 9205 (flow label 9204) matches. Unpatched
> net ends at 40 and gets both right. Your scan-limit fix does not change
> this. Only tc classification differs.

Plain IPv6 -> UDP on virtio-net clsact ingress (act_ct in place). No
fragmentation at all. The transport_header equals network_header; then
ematch reads the low 16 bits of the flow label: No match.

Plain IPv6 -> Fragment -> UDP. In old code, the transport_header
equals network_header now points. The transport header equals the UDP
header: Match.

How consistent is this behaviour?

Such ematch is already broken depending on whether the UDP packet
comes fragmented or not.

How popular is the combination of act_ct + ematch? I'm surveying LLMs,
they claim this is rare.

> With an 8-byte Destination Options header before Fragment, your patch
> ends at 40, the start of that header, instead of 48 (UDP) on routed and
> bridge egress (the br_netfilter reset runs before gather), so the cmp
> at +2 reads the PadN type/length (0x0104). But unfragmented packets
> already miss there on both kernels, and my November v3 also misses when
> a forwarded packet is reassembled at PRE_ROUTING.

I assume this is again an ematch coming after br_netfilter.

Plain IPv6 -> dstopt -> UDP. No fragmentation at all. The ematch
matches on the dstopt header, not the UDP header.

Plain IPv6 -> dstopt -> Fragment -> UDP. The ematch matches on the UDP
header.

Again inconsistent behaviour?

> Would it make sense to keep skb_reset_transport_header() in
> nf_ct_frag6_reasm() and restore the offset only on local delivery? In my
> local candidate, nf_ct_frag6_queue() saves the transport header offset
> of the offset-zero fragment, measured from the IPv6 header, in
> IP6CB(skb)->frag_rx_offset, and ip6_input_finish() restores it before
> ip6_protocol_deliver_rcu().
> 
> 	if (unlikely(opt->flags & IP6SKB_FRAG_RX_OFFSET)) {
> 		unsigned int offset = skb_network_offset(skb) + opt->frag_rx_offset;
> 
> 		opt->flags &= ~IP6SKB_FRAG_RX_OFFSET;
> 		if (offset > skb->len || !skb_set_transport_header_careful(skb, offset)) {
> 			reason = SKB_DROP_REASON_PKT_TOO_SMALL;
> 			goto drop;
> 		}
> 	}
> 
> In my tests, the plain case above got both ports right, and a valid
> local Destination Options -> Fragment -> UDP packet was delivered, while
> one whose option calls for discard was dropped.
> 
> I'm reading the source and RFCs with AI help and don't fully understand
> the kernel networking code, so sorry if I missed a case.

If my reasoning is correct, if the breakage is limited to rare
combination where inconsistent behaviour is shown, we have two
options:

a) Keep pretending this can work, ie. add a workaround to
   nf_conntrack_reasm to workaround the exposed use-case.

b) Break these rare? use-cases and fix the inconsistency behaviour
   in nf_conntrack_reasm, for good.

Let me know if I'm missing anything, thanks!
