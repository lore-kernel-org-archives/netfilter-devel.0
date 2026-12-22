Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907206;
	b=iYOw4c5kAd9mSkM8aBsshPbkfQYF/2+aR5H36H18rxEOU5lt2YAv1ZdMGDRWwcIsmCvC
	 XZ9LvpgM3ftbr3EL1eqwz+LFc/a3IJtmZIZ2bGBpGcH4jEVq4a2gWW/A04CMZWjQOdTK8
	 Y6yJhdyjDtykfdNbFRxOkn3uNADvqczuL/VjRlmkcHPpyJCSREnZIkkWkA0yF8QuVsTUI
	 CqnBIe2iELDqmo3qC7dvofufeDUQ4Cn4DVJ+xszLSmJ8g7lEpU8d9UjCm3zzm2AtozNUK
	 vSLwRHtr1ByLB2aE0VtHi4qeuKAmrI4eXLEUiD6FxWfDllS12f9N3udkS/F0Q3qcdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907206;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G8NPKg/GzP2ZoEUg6mbJAKRznIpu2kx8vPDnw0Uhjzk=;
	b=t/akkXlu3fjKQV4KVs7vwH3DttA4uwb6FxTCED1ZlyHzfkYqnN4eFJKVERkIU3h0maP1
	 9DS3zo7JOc4yyLdKca+JfshHOWRDEsYLYUsU2UmabT/Jikr2+EovxkICjrHI4qx1sxVcT
	 yAtF4EntrLMmBIXg8CTfONU/kgMSO6eeoHwdJOO7DHS7Gzx+clEGuiiBoYNc7rEoqkhpO
	 e+rfBaZG+mWtVJMHkW6PQIL6SoK8tSc24QjQw5C42DndW+kZwHJCHaKi9BWHOa52yAebX
	 v2eiQs/L9jQvJy8GncO7yiSNpjZIla5dpSZLpgUg3W+90NMmnNtXN84EmxNnMB+kdbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX9tsEaz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6717606A33D;
	Tue, 22 Dec 2026 02:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX9tsEaz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281971F000D9;
	Tue, 22 Dec 2026 02:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907206;
	bh=G8NPKg/GzP2ZoEUg6mbJAKRznIpu2kx8vPDnw0Uhjzk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FX9tsEazMhfYof6qihP2l+QM4bZd8vZSrm3XjyqwJ+bpoS9vMWcEbBg/067vfCaYL
	 wBusiuMud0lkY0H3Mw2FVoSGHgspiZySgDJgLW7Px2/yMj4xhIXfwnoSsjbunoI2v4
	 GjyIuw3CTMJtNwma5/sZr5MYj4OySiiayhhBU/zAiVHNOlsQAnN8fb7OCoAvdYPCVr
	 Gs66rxKGufx/RH66Jdfpsvt5lCqLa2E623Cgb1+DpSqfXVtKuPXnjYUZgDViwyo9Ql
	 Y7Yfhi3PX4G+bo7Dsbuj+ewAR9Tsrc8z9mcTq7oVV75L/CvBa5ruQTYEKG5fX1S/2d
	 lWC+2obeI4R4g==
Subject: Re: [PATCH v6 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on
 VXLAN encapsulated packets
From: netdev-bot+sashiko@kernel.org
To: lvjunyu@cmss.chinamobile.com
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org, stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 22 Dec 2026 02:40:05 +0000
Message-ID: <179790720566.3133.16978575382806044617@kernel.org>
In-Reply-To: <20261217112931.303806-2-lvjunyu@cmss.chinamobile.com>
References: <20261217112931.303806-2-lvjunyu@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netfilter: nf_nat: toggle ip_summed in __udp_manip_pkt()
  instead of net/core
- [Low] The commit as applied has no Signed-off-by trailer.
- [Low] The new comment in __udp_manip_pkt()
  (net/netfilter/nf_nat_proto.c) says that 'LCO skbs carry a complete…

--

netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets

This patch changes __udp_manip_pkt() so that it detects when the UDP check
field is not the CHECKSUM_PARTIAL offload target. This covers LCO
VXLAN-encapsulated packets and UDP headers embedded in ICMP errors. In that
case ip_summed is temporarily set to CHECKSUM_NONE, so that the address and
port deltas are applied to a complete checksum and not to a seed.

> Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
> Cc: stable@vger.kernel.org

[Severity: Low]
The applied commit seems to have no Signed-off-by: tag, since the message
ends at the Cc: stable line above.

In the posted patch the Signed-off-by: line comes after the first "---"
separator, below the v2 to v6 changelog and the lore links. git am treats
everything after the first "---" as notes, so it dropped the sign-off along
with the changelog.

The follow-up commit "netfilter: nf_flow_table: Fix stale outer UDP
checksum in the fastpath" also has no Signed-off-by: in the tree.

Could the Signed-off-by: be moved above the first "---" and the series
resent?

> diff --git a/net/netfilter/nf_nat_proto.c b/net/netfilter/nf_nat_proto.c
> index 64b9bac228eae..eefa4ed8fbdf9 100644
> --- a/net/netfilter/nf_nat_proto.c
> +++ b/net/netfilter/nf_nat_proto.c
> @@ -54,9 +54,26 @@ __udp_manip_pkt(struct sk_buff *skb,
>  		portptr = &hdr->dest;
>  	}
>  	if (do_csum) {
> +		/* LCO skbs carry a complete checksum despite
> +		 * CHECKSUM_PARTIAL, as does any check field that is not
> +		 * the offload target; temporarily flip it to CHECKSUM_NONE
> +		 * so the helpers update the complete checksum.
> +		 */
> +		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
> +			   !skb_is_gso(skb) &&
> +			   skb_checksum_start(skb) + skb->csum_offset !=
> +			   (unsigned char *)&hdr->check;

[Severity: Low]
This isn't a bug, but is the comment accurate for GSO UDP tunnel skbs?

The comment says that any check field that is not the offload target holds
a complete checksum. For GSO skbs, udp_set_csum() in net/ipv4/udp.c writes
a pseudo-header seed into the outer header instead:

net/ipv4/udp.c:udp_set_csum() {
    ...
	} else if (skb_is_gso(skb)) {
		uh->check = ~udp_v4_check(len, saddr, daddr, 0);
    ...
}

udp6_set_csum() does the same. In both cases csum_start still points at the
inner transport header. So the outer check field is not the offload target,
but it holds a seed rather than a complete checksum.

The predicate handles this with !skb_is_gso(skb), but the comment does not
mention the exclusion. Only the commit message does.

Could the comment be narrowed to non-GSO skbs, or say why GSO skbs are
excluded? Otherwise a later edit that follows the comment might drop the
!skb_is_gso() term and corrupt the seed that the UDP tunnel GSO
segmentation path relies on.

> +
> +		if (lco)
> +			skb->ip_summed = CHECKSUM_NONE;
> +
>  		nf_csum_update(skb, iphdroff, &hdr->check, tuple, maniptype);

[Severity: Medium]
The commit message already names the root cause. In net/core/utils.c,
inet_proto_csum_replace4(), inet_proto_csum_replace16() and
inet_proto_csum_replace_by_diff() look only at skb->ip_summed to decide
how to treat *sum. Under CHECKSUM_PARTIAL they assume *sum is an
uncomplemented pseudo-header seed. They do this even when sum is not
the field at skb_checksum_start(skb) + skb->csum_offset.

Flipping skb->ip_summed to CHECKSUM_NONE around the helper calls in
__udp_manip_pkt() fixes only this caller. The follow-up flowtable patch
repeats the same toggle in nf_flow_nat_port_udp(),
nf_flow_nat_ip_udp() and nf_flow_nat_ipv6_udp().

The other users of these helpers still corrupt the outer checksum of a
locally generated LCO VXLAN or Geneve packet:

  - tcf_nat_act() in net/sched/act_nat.c
  - update_ip_l4_checksum() and update_ipv6_checksum() in
    net/openvswitch/actions.c
  - bpf_l4_csum_replace() in net/core/filter.c
  - ila_csum_adjust_transport() in net/ipv6/ila/ila_common.c

nft_payload and the IPVS UDP SNAT/DNAT handlers open-code the same
ip_summed test.

This file has the same gap. tcp_manip_pkt(), icmp_manip_pkt() and
icmpv6_manip_pkt() make the same nf_csum_update() and
inet_proto_csum_replace2() calls without this check. A TCP or ICMP
header embedded in a CHECKSUM_PARTIAL ICMP error is the case the commit
message cites for UDP. Isn't its check field also not the offload
target?

The effect is a bad L4 checksum and drops at the peer, not a crash.
But the patch is tagged for stable, so the per-caller toggles would
spread through stable trees and become redundant once the helpers are
fixed.

Could the helpers in net/core/utils.c be fixed directly instead? They
could check whether sum is the offload target before taking the
CHECKSUM_PARTIAL branch.

If the caller-local approach stays, could the target pointer comparison
come before !skb_is_gso(skb)? As written, every CHECKSUM_PARTIAL skb
reads skb_shinfo(), which is on a separate cacheline. That read happens
even in the common case where hdr->check is the offload target and the
comparison alone would short-circuit.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217112931.303806-1-lvjunyu%40cmss.chinamobile.com
