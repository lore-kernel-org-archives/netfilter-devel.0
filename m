Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570342;
	b=Am0odJksHGZHkpVfb9yutjNKXP7QGqcPiQ6PpM0OMYW7hWEFgYylFZ3Lgz9rD84ZtJJh
	 X5N7DmiCe4GHu21NdMEQBogQX5fq8x20faKcxEGYfgcEo4lwQX3quBlOEpr4GuQQ8NGM0
	 9K211fIc/puyF/rJnU1J8aVIa5y19aCeMXnp3TgVUFF0FhgwAHnAfa545MKZta1P5HDeN
	 yuQH4qrC8YTebDGZ3mIkCQKWtLDe/WG0ru6Db35Sk4I9gdLZsFX+dHyO1vZJjLMdwMFEU
	 5P35UQgCqAFoD8XGmfM+KAZmgmIuE7xV9SfxZWwYk72Qdsp3hghNbnBrRmupTlMQHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570342;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=amPC8MsrsyDfsuQc4XPSeiVlUnA2251YrTUSKTqpsV0=;
	b=bW+GxI6EOZk/0IPonqjb/lzKURnUs/WIYL596QREoXxXmkEFpY/B2OEI2Cxb9tF7pQPm
	 soTYcDFKkpc1izZgwVo3DzGGD6a/Z7ms/wiVPMtCN9ylfQCvwno+5FMC1xXs0J6c29Sqi
	 nJPM6cmgUmHPtEL/L7H2r/yN12rjFMJCj+UiK1FTHN3sToSsDICGcSvhTPdOFENCr3XbC
	 rxkighStB6cYMDngKiOyUFKS8skVYz1OrvZk/dFWQUcX/CfGulTvkvtVii8XXlPuwCLfa
	 Cnt7ZZF/QmxF06cfNslieKmZOpiid+siHiDkfGy4F/lbrdiqsi4AK9T73rbxKFAbfVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbsBsOPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F4F606A33A;
	Fri, 18 Dec 2026 05:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbsBsOPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216641F000DA;
	Fri, 18 Dec 2026 05:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570341;
	bh=amPC8MsrsyDfsuQc4XPSeiVlUnA2251YrTUSKTqpsV0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jbsBsOPuFdI4pTFvN3B7pGYqQfn717RkvcugJ9ULw0zSmO9ysYa6TZoXvBv4wRrW1
	 /WGtCDqRa/314khHib3anqTcR+icSL5JKCRgka2EnZwD/iC5nYErlh25lFBbUb/JJq
	 TM0ze21i9whakaF/FyV77FRj58mkKOJstjW4yAEeLI3K88oOVIVAmi6fflRWmxx0Q9
	 7LuBYq9AnucBCgKFT97YY5IElUJDWQe3IylFi8d15ovV4D3r1MC8Znhupxb6QXpwEf
	 n9Nj0i+dewyj8/pQe0tNB2uqNVrBUqGaw/XcQHjP+1wRqTMS+OiABVCU6mw1dVnzbA
	 zCcphCrUsajQg==
Subject: Re: [PATCH v5 2/2] netfilter: nf_flow_table: Fix stale outer UDP
 checksum in the fastpath
From: netdev-bot+sashiko@kernel.org
To: lvjunyu@cmss.chinamobile.com
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org, stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 05:05:40 +0000
Message-ID: <179757034064.3147.5478584024926876386@kernel.org>
In-Reply-To: <20261214110255.103097-3-lvjunyu@cmss.chinamobile.com>
References: <20261214110255.103097-3-lvjunyu@cmss.chinamobile.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix for nocheck tunnels does not cover GSO skbs.
- [Low] The comment on nf_flow_skb_lco() in
  include/net/netfilter/nf_flow_table.h does not match what the…

--

netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath

This patch adds an nf_flow_skb_lco() helper. It is used in
nf_flow_nat_ip_udp(), nf_flow_nat_ipv6_udp() and nf_flow_nat_port_udp()
to detect locally generated encapsulated CHECKSUM_PARTIAL packets whose
outer UDP checksum is complete. For those packets ip_summed is set to
CHECKSUM_NONE while the NAT delta is applied, and the update is skipped
when the outer checksum is zero. GSO skbs keep their current behaviour.

> diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
> index 5b22d31cb1407..2c326cbb48f1b 100644
> --- a/include/net/netfilter/nf_flow_table.h
> +++ b/include/net/netfilter/nf_flow_table.h
> @@ -216,6 +216,19 @@ static inline __s32 nf_flow_timeout_delta(unsigned int timeout)
>  	return (__s32)(timeout - nf_flowtable_time_stamp);
>  }
>  
> +/* A UDP checksum field that is not the CHECKSUM_PARTIAL offload
> + * target holds a complete checksum, as left by the LCO branch of
> + * udp_set_csum() on locally generated encapsulated packets.
> + */

[Severity: Low]
This isn't a bug, but does this comment match what the predicate checks?
nf_flow_skb_lco() never looks at the checksum value. It also returns true
for non-GSO nocheck tunnel skbs, where udp_set_csum() set uh->check to
zero instead of writing a complete checksum.

That is why all three callers need their own "lco && !udph->check"
special case. The comment also leaves out that GSO skbs are excluded. For
those skbs, a check field that is not the offload target holds a
pseudo-header seed.

Could the comment mention the zero checksum case and the GSO exclusion?
Otherwise a future caller that trusts it and switches to the complete
checksum path could turn a zero outer checksum into a non-zero one.

> +static inline bool nf_flow_skb_lco(struct sk_buff *skb,
> +				     const __sum16 *check)
> +{
> +	return skb->ip_summed == CHECKSUM_PARTIAL &&
> +	       !skb_is_gso(skb) &&
> +	       skb_checksum_start(skb) + skb->csum_offset !=
> +		(unsigned char *)check;
> +}

[ ... ]

> diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
> index 19cafae748abe..6468bfcd4fe36 100644
> --- a/net/netfilter/nf_flow_table_ip.c
> +++ b/net/netfilter/nf_flow_table_ip.c
> @@ -59,8 +59,31 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
>  
>  	udph = (void *)(skb_network_header(skb) + thoff);
>  	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {

[ ... ]

> +		bool lco = nf_flow_skb_lco(skb, &udph->check);
> +
> +		/* nocheck tunnels keep a zero outer checksum, mirror
> +		 * the !!hdr->check gate in udp_manip_pkt().
> +		 */
> +		if (lco && !udph->check)
> +			return;

[Severity: High]
Does this skip cover GSO nocheck tunnel skbs? The !skb_is_gso() term makes
nf_flow_skb_lco() return false for every GSO skb, so this early return is
never taken for them.

Some GSO tunnels have the outer checksum disabled, for example Geneve over
IPv4 by default, VXLAN with noudpcsum, or udp6zerocsumtx. Their gso_type
is SKB_GSO_UDP_TUNNEL without _CSUM, and udp_set_csum() clears the
checksum before it looks at GSO:

net/ipv4/udp.c:udp_set_csum() {
	...
	if (nocheck) {
		uh->check = 0;
	} else if (skb_is_gso(skb)) {
	...
}

ip_summed stays CHECKSUM_PARTIAL and csum_start points at the inner
transport header. After offload, such an skb still enters this block with
lco == false. inet_proto_csum_replace4(pseudohdr=true) then takes the
CHECKSUM_PARTIAL seed branch:

	} else if (pseudohdr)
		*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
		...

That writes a non-zero value into the zero checksum.
inet_proto_csum_replace16() in nf_flow_nat_ipv6_udp() does the same.

In nf_flow_nat_port_udp() the inet_proto_csum_replace2(pseudohdr=false)
call is a no-op. The CSUM_MANGLED_0 fixup after it still turns 0 into
0xffff.

Segmentation does not repair the value. __skb_udp_tunnel_segment() only
recomputes the outer checksum when SKB_GSO_UDP_TUNNEL_CSUM is set:

	need_csum = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP_TUNNEL_CSUM);
	...
		if (!need_csum)
			continue;

So every segment would carry a bogus non-zero outer checksum, and the peer
would drop it. Hardware tunnel TSO for SKB_GSO_UDP_TUNNEL also leaves the
outer check alone.

The classic path does not have this problem, because udp_manip_pkt() gates
on the checksum value regardless of GSO state:

	__udp_manip_pkt(skb, iphdroff, hdr, tuple, maniptype, !!hdr->check);

For TSO traffic over a nocheck tunnel, this looks like the same pattern of
working before offload and breaking after it. That seems to contradict
the new comments ("mirror the !!hdr->check gate in udp_manip_pkt()") and
this part of the commit message:

    The classic path never rewrites a zero checksum (the
    !!hdr->check gate in udp_manip_pkt()), so the LCO update is skipped
    in that case too and the zero checksum is kept after offload.

The stated reason for excluding GSO ("the checksum handling of the UDP
tunnel GSO segmentation path needs its own validation") seems to apply
only to tunnels with the checksum enabled. In the nocheck case,
segmentation never touches uh->check.

A pseudo-header seed is never zero, because it includes protocol 17. So
under CHECKSUM_PARTIAL, a zero uh->check that is not the offload target
always means a nocheck tunnel.

Could the zero checksum skip apply whenever ip_summed is CHECKSUM_PARTIAL
and the offload target is not this check field, regardless of GSO?

> +
> +		if (lco)
> +			skb->ip_summed = CHECKSUM_NONE;
> +
>  		inet_proto_csum_replace4(&udph->check, skb, addr,
>  					 new_addr, true);
> +
> +		if (lco)
> +			skb->ip_summed = CHECKSUM_PARTIAL;
>  		if (!udph->check)
>  			udph->check = CSUM_MANGLED_0;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214110255.103097-1-lvjunyu%40cmss.chinamobile.com
