Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570341;
	b=ivcD0gk12sdderpaap91y/c+pqi+DQIaP/5zyfDOP6IGPtE1u1G1tP0px8KgxAHm6GuP
	 26UzyI5OO/B8C62r4cj1vg4a4lyGX8kcWzKq6BR6qKXGIYEpra5m6kCNvpggNlvqHz36S
	 +lwLDoAlspVUnYuqlWEXgHyuOgi52NP7F3KQgkK8do8Uk/VOyUyYAk1jNaOHuW9Urz1Mo
	 jDdacFUEnCnH/yhRQ6fWw2i3dN3wy7+1msX7vomrIXT1cLMLQ5+tDaT9WXz6lcl0YKwbH
	 x0LXPE7FLWOVqLGfXYpFlXOMouN5w3XCRuOTT3dauimU7G/TwlSdgbqbgblQNBnUrEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570341;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8okPbG1aMbn/f2Yc3PZnUfyuVVHKNOVNhpestlE+07o=;
	b=hfrIlLoObUW0gzE7A2Cf6mSxZk95sEpdx93Rhd1bKUSbr9J92bBH9wjkbiY7a9T8mpjB
	 ++jjFoedFWRYGfdNwbKxzAozyNJrVBUFituDUq+FHMb/BrQrEEAxstslkQ+u8rqH8aqyi
	 9qgFwYyUfw25r0r7yTDsxE1qg7NUUpZXdtl+mc80DaL6kHarYveWGUKe5nTESIIibBqnc
	 RaBQmyZ8dOc6FnOz6wqE1JMVeEAFpDGdjnAWWkC+cVedhxGKXcyVJAMikBF7XsaKBXkz0
	 7MrE8JY4iJb7+ukLz4uasiBYAMMa+zN4Fwvhmyz+OfLqe1BmYVUQgDBmewYcAFsFEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObA75CSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060D9606A31D;
	Fri, 18 Dec 2026 05:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObA75CSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B001F000D9;
	Fri, 18 Dec 2026 05:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570340;
	bh=8okPbG1aMbn/f2Yc3PZnUfyuVVHKNOVNhpestlE+07o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ObA75CSLyme8JU6GCeeh8oRXfgRI8JcKKSsc2iNOkK1kkr081xNKHrKtTr5BVVUUC
	 gzsKiuiXoxHgC+AJzE4QlKtED/t5GDgTmwbU9JCggVlk3iJlKOCo372l6OnKSA6ihX
	 +nF5xzbzw1mrr7f1iIWkBh3s6VF9bANZRE/OlKVNSzqUTj8v8RwgFNVDG/P0pAmb8M
	 Kle3JLeSvJ46YNQAVYlUXdbeJwOcuR5zjZXTqjMR+QZvYzAIs+k2zUkx8D9S0OwlbA
	 LV25Rvq1/louw3H31pFogBziHtaXrZ4RO+PZJrVacGeYEkWkH+eBl4749fccseJ/3w
	 HUj8SpZLmtF+A==
Subject: Re: [PATCH v5 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on
 VXLAN encapsulated packets
From: netdev-bot+sashiko@kernel.org
To: lvjunyu@cmss.chinamobile.com
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org, stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 05:05:39 +0000
Message-ID: <179757033957.3147.17747094036299160776@kernel.org>
In-Reply-To: <20261214110255.103097-2-lvjunyu@cmss.chinamobile.com>
References: <20261214110255.103097-2-lvjunyu@cmss.chinamobile.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netfilter: nf_nat: !skb_is_gso() in __udp_manip_pkt() misses
  fraglist LCO
- [Low] The new comment in __udp_manip_pkt()
  (net/netfilter/nf_nat_proto.c) is wrong or misleading in two places.

--

netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets

This patch changes __udp_manip_pkt() so that it detects CHECKSUM_PARTIAL
skbs where the UDP check field is not the offload target. That happens
with the LCO case from udp_set_csum(), and with UDP headers embedded in
ICMP errors. For non-GSO skbs it temporarily switches ip_summed to
CHECKSUM_NONE, so the address and port deltas are applied to a complete
checksum.

> diff --git a/net/netfilter/nf_nat_proto.c b/net/netfilter/nf_nat_proto.c
> index 64b9bac228eae..7a766e9ecc675 100644
> --- a/net/netfilter/nf_nat_proto.c
> +++ b/net/netfilter/nf_nat_proto.c
> @@ -54,9 +54,39 @@ __udp_manip_pkt(struct sk_buff *skb,
>  		portptr = &hdr->dest;
>  	}
>  	if (do_csum) {
> +		/*
> +		 * If this check field is not the CHECKSUM_PARTIAL offload
> +		 * target, it holds a complete checksum.  Locally generated
> +		 * encapsulated packets (non-GSO) reach this state through
> +		 * the LCO branch of udp_set_csum(): uh->check carries the
> +		 * complete outer UDP checksum while csum_start points at
> +		 * the inner transport header.  A UDP header embedded in an
> +		 * ICMP error sees it too when ip_summed refers to the
> +		 * outer (ICMP) header.  In this state:
> +		 *   - nf_csum_update() -> inet_proto_csum_replace4(pseudohdr=true)
> +		 *     takes the pseudo-header branch and applies the address
> +		 *     delta with the wrong sign (to an uncomplemented seed).
> +		 *   - inet_proto_csum_replace2(pseudohdr=false) is a no-op:
> +		 *     neither branch is taken for CHECKSUM_PARTIAL when
> +		 *     pseudohdr is false.
> +		 * Temporarily flip ip_summed so both use the csum_replace*()
> +		 * path that correctly updates the complete checksum.
> +		 */

[Severity: Low]
Is the first rule in this comment accurate for GSO skbs?

    If this check field is not the CHECKSUM_PARTIAL offload
    target, it holds a complete checksum.

For GSO skbs, udp_set_csum() writes a pseudo-header seed while csum_start
still points at the inner transport header:

net/ipv4/udp.c:udp_set_csum() {
    ...
	} else if (skb_is_gso(skb)) {
		uh->check = ~udp_v4_check(len, saddr, daddr, 0);
    ...
}

So for a GSO tunnel skb, the check field is not the offload target but
still holds an uncomplemented seed. The !skb_is_gso(skb) test below
handles this correctly, but the comment does not mention the exception.

The follow-up patch "netfilter: nf_flow_table: Fix stale outer UDP
checksum in the fastpath" copies the same rule, without the exception,
into the kernel-doc of nf_flow_skb_lco() in
include/net/netfilter/nf_flow_table.h.

The commit message says other UDP rewriters need separate fixes. Could the
comment mention the GSO exception, so those fixes do not copy the rule as
written?

Also, the comment only describes the IPv4 path through nf_csum_update().
For NFPROTO_IPV6 tuples, nf_nat_ipv6_csum_update() calls:

	inet_proto_csum_replace16(check, skb, oldip->s6_addr32,
				  newip->s6_addr32, true);

The non-PARTIAL branch of inet_proto_csum_replace16() is an open-coded
csum_fold(csum_partial(...)), not a csum_replace*() helper. The fix
works the same way for IPv6. Should the comment also cover
inet_proto_csum_replace16()?

> +		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
> +			   !skb_is_gso(skb) &&
> +			   skb_checksum_start(skb) + skb->csum_offset !=
> +			   (unsigned char *)&hdr->check;

[Severity: Medium]
Does the !skb_is_gso(skb) test exclude too much?

Fraglist GRO can produce a GSO skb whose outer uh->check still holds
the complete LCO checksum. Take a guest that sends non-GSO VXLAN frames
with outer UDP checksums and an inner CHECKSUM_PARTIAL header through
virtio-net/tap (VIRTIO_NET_HDR_F_NEEDS_CSUM, VIRTIO_NET_HDR_GSO_NONE).
Those frames go through virtio_net_hdr_tnl_to_skb() ->
virtio_net_hdr_to_skb() -> skb_partial_csum_set(). That leaves
ip_summed == CHECKSUM_PARTIAL, csum_start at the inner transport
header, and skb->encapsulation == 0.

On a forwarding host with rx-gro-list (NETIF_F_GRO_FRAGLIST) enabled
and no local tunnel socket, udp_gro_receive() sees encapsulation == 0
and sets NAPI_GRO_CB(skb)->is_flist. The frames are then aggregated
with skb_gro_receive_list(). udp4_gro_complete() and
udp6_gro_complete() take the is_flist && !encap_mark path. They set
SKB_GSO_FRAGLIST | SKB_GSO_UDP_L4 in gso_type and return without
rewriting uh->check into a pseudo-header seed.

When that skb reaches __udp_manip_pkt(), skb_is_gso() is true and lco
is false. That is the original bug again: nf_csum_update() applies
the address delta with the wrong sign, and inet_proto_csum_replace2()
drops the port delta.

On egress, __udp_gso_segment() explicitly allows SKB_GSO_FRAGLIST skbs
whose csum_start is not the transport header.
__udp_gso_segment_list() -> __udpv4_gso_segment_list_csum() /
__udpv6_gso_segment_list_csum() only adjust the following segments
relative to the head. The head segment goes out with the corrupted
outer checksum, and the peer drops it with UdpInCsumErrors.

This needs rx-gro-list, which is off by default, but the result is
the same stalled tunnel flow the patch is trying to fix. The
follow-up patch copies the same !skb_is_gso(skb) test into
nf_flow_skb_lco(), so the flowtable path has the same gap.

Would it be better to exclude only the GSO types that carry a
pseudo-header seed in the outer UDP header? For example, test
skb_shinfo(skb)->gso_type for SKB_GSO_UDP_TUNNEL_CSUM instead of
excluding all GSO skbs. Or is there a reason fraglist skbs need to be
excluded here as well?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214110255.103097-1-lvjunyu%40cmss.chinamobile.com
