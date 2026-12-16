Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444151;
	b=CfJJomsipSge3E0/Fm3faXrBn2DZ3T+jhd0h43z3C7cOrWgxvhAfkDjgY0AYlu/mf825
	 fFCDicsF9z8SflRBdujAA8fUlVpcb4ADay8v35/cp1RfxbtkDZKQDx/r5zmV0Mh7p2Q7f
	 QSbSiYKtWEfsJrAGLwIJEWzAOtJ8wZPj8TIxoCndHG6bWYgj9g6TDTklXS5HcEEwaFd3K
	 yJJV2/7ZPeisKW7b2VhykNx7bdyavjg24egpthSLrlF/EvzgEAacF3SoL0AnbpFXclepY
	 wjEEmgZWqPbGWSrfBRfIbGjZibv0IZSzh6N6CWT123vvIoUPr8pnQDwmdSZxUSZCy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444151;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=l29NRayuKZebn92XHgD3SnfG3m03tiKhKbSQ3njNG3E=;
	b=hx81vKGP883xl+8FLzSJlhHvWUt+C0yhx7oxc2j53DTqToB20E2K5l98bhWKMANn86yX
	 yMZ+EmpZzvVdgwvwp5qIFMYIqxY8xdV1uYXf7ougnqmhOkx9t+0BgMH8P33dr9yej6lYV
	 xz0Lsd+Mv/9VisB1ONApi8Wr/Q4tsYQzWnI4TauFjKps6DD5WMo/x4VGLg0QpX1IuBpRs
	 LSgWeBtWGUoCzCnOICnNQVjFBsWlPqu6mspU4kQwBCkVqhXOuWOagDcRFgzHICAG6mEqP
	 lBMvVc2snvI7koxvE+SUVQ7V5jfYNifb6Ad4KWodcLJM2HV2Jjq75F85nLUJWYBw/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=upKti0OE;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9D8606A31D;
	Wed, 16 Dec 2026 18:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=upKti0OE
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jqMFZ6FbczNkN3;
	Wed, 16 Dec 2026 19:02:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797444146;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l29NRayuKZebn92XHgD3SnfG3m03tiKhKbSQ3njNG3E=;
	b=upKti0OETEy+C7Zif8jKgN0J0RKGXZsZJ5u4x9HMeyA4Rd2+1/rei6GUCJZhTpTdtKRSHo
	ROVUdZdetebOIIRu8x8JVxP/lSGh8zzbL4L5Q08BgtN6or/eneYLmwdLaSOlSBp7LhHEYp
	ZYfkrJLwobbBxekhJKGN3WP/+8KcPhkzNkrcK606AdV+Vd3l6euqyKMIXvnjL9a03hPTFf
	2/r5RWF374I1ANvsWza2+6CzFELk5PPgjiNSHo16MpRZeVwCaxMynQ1voxBLzM1Rq0Udib
	syhpp3XoIeU9TL4z9PPI836N41H85vInIPP3ZNmz0e50kTVSRbyYVIAubrZqoA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 2/2] netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath
Date: Wed, 16 Dec 2026 19:02:16 +0100
Message-ID: <20261216180216.937044-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214110255.103097-3-lvjunyu@cmss.chinamobile.com>
References: <20261214110255.103097-1-lvjunyu@cmss.chinamobile.com> <20261214110255.103097-3-lvjunyu@cmss.chinamobile.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jqMFZ6FbczNkN3

On Mon, 14 Dec 2026 19:02:55 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
> index 19cafae748ab..6468bfcd4fe3 100644
> --- a/net/netfilter/nf_flow_table_ip.c
> +++ b/net/netfilter/nf_flow_table_ip.c
> @@ -59,8 +59,31 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
>  
>  	udph = (void *)(skb_network_header(skb) + thoff);
>  	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
> +		/* Same LCO state as __udp_manip_pkt() in the conntrack
> +		 * NAT path: for encapsulated CHECKSUM_PARTIAL,
> +		 * non-GSO packets, udp_set_csum() writes a complete
> +		 * checksum into uh->check while csum_start points at
> +		 * the inner transport header.  inet_proto_csum_replace4()
> +		 * would take the pseudohdr seed branch and apply the
> +		 * address delta with the wrong sign.  Temporarily flip
> +		 * ip_summed so the complete-checksum path is used.
> +		 */
> +		bool lco = nf_flow_skb_lco(skb, &udph->check);
> +
> +		/* nocheck tunnels keep a zero outer checksum, mirror
> +		 * the !!hdr->check gate in udp_manip_pkt().
> +		 */
> +		if (lco && !udph->check)
> +			return;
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

If the LCO handling is moved into inet_proto_csum_replace* (see 1/2),
nf_flow_skb_lco and the temporary ip_summed flips in all three
nf_flow_nat_*_udp helpers can be dropped.

That said, this patch fixes the non-GSO lco case but gating the
zero-checksum check on lco only still leaves GSO nocheck packets broken
(which is a pre-existing issue in nf_flow_table): for a GSO packet over
a nocheck tunnel (e.g. default IPv4 VXLAN with noudpcsum, or Geneve
carrying inner TCP TSO), udp_set_csum sets uh->check = 0 while
skb->ip_summed stays CHECKSUM_PARTIAL and skb_is_gso(skb) is true.
inet_proto_csum_replace4 then ends up overwriting udph->check from 0
with the IP address delta and, and the receiver drops them.

Rather than checking if (lco && !udph->check), couldn't we simply
change if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) to just
if (udph->check) in nf_flow_nat_{ip,ipv6,port}_udp, mirroring the
!!hdr->check gate in udp_manip_pkt? For a valid CHECKSUM_PARTIAL UDP
packet, the uncomplemented pseudo-header seed can never be 0 anyway
(proto=17 and len >= 8 guarantee a non-zero 1's-complement sum), so
if (udph->check) should fix both non-GSO and GSO nocheck tunnels
cleanly.

Regards,

-- 
Ralf Lici
Mandelbit Srl
