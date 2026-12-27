Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407336;
	b=ZpusY3gmMMhGk0YIHlikINakvrjNm604e2wJRrNLQOaPBGL9psD8yJ4IZwUp1pnDrUSa
	 vEwfyIGe6uciu0DrOkYzCm3+wSXHeJk8KeDzIYHIgPWpW4sQWNNel+O2xJbRBoo7aJDGE
	 ILPjURK0HmTtXY9whGN8fWVOJ+HZpXcPxLIoa2WCDW2M7/EnPeMvy3Fl8AVeDzN0yTvl7
	 ALzT/ciuOWy0IQzpIUKgb5HMG7aSBhJ6bJHNCQZdxT4VTDpDA5c9Wx5ZVMKDEdrspymSK
	 GhLGjeqZhFJ3FKetMAuvj18b3zuLoo5MAT5OieSUP5X/ZHJUl66MZ4AcMZNsHEHVYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407336;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PYNkb0073JTIcO83/ZneBGylXfgYuvgz6Fdm1K6FAp8=;
	b=AZTbT+CMnKZxgDKlr7j1cxPinm5flgE+q8sfpc7Wn8za3+QSbu4A7ddq5F32KdaNYcBk
	 Fd++0MHzFe8zjkzcxQNlLc0n6U/TRglJSi9SNUyYhBTsaJ1Fio+yDoq137GrufXRO8Gt0
	 l+1Rv4m2ebqdNFW2Z3GvRFCThcPrpvnZtmHHqkzeFju65KVBo1lB2mBYPHoKGyGEA/rD8
	 Pq/Z4sCjDQfIbUT8+QVymWMDu1RfI2YZkWnc87QA1gQsCpQD9FP4r9ksh9R4rqgyfu4r1
	 bvS6Q9DXIfJjbyBSoZjWrMxFa2I+Vy21emRWvrUySUqPeq0lAuhxG2sNCa6UlB4jpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwfrCNDR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBB6606A31F;
	Sun, 27 Dec 2026 21:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwfrCNDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592851F000D9;
	Sun, 27 Dec 2026 21:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798407336;
	bh=PYNkb0073JTIcO83/ZneBGylXfgYuvgz6Fdm1K6FAp8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AwfrCNDRbgM575zJXrMDE2HNbeQkd5lzop/StSedEGdyi31K43Htho6ZNpWnQoSYc
	 T/tXfehbNT+tXgvFDRRaB5ctmewfuPMP1xEnPaCGSvA+NH01GLgHsQzYP286SG2JBk
	 Cr0K5KALUmylYfW1dPKbWpHkLed+3e70PeUzssF2hdGFpcuM7GQU/L2XmLQP4ui7BC
	 R0Ixz1ljP6VqFejvTZXuVxw7nZacEDg3J0uOJH3wJzs5i1dbtMakuB/hPRQ82B1wlT
	 aDadsfKAgU4q6fc2Eb3cZ+6ztx9tsBljg892Um+S9kd6klCfeMtL4LJMkKptVoLZ06
	 pFO7yJJMsz2kA==
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, pablo@netfilter.org, fw@strlen.de,
 razor@blackwall.org, idosch@nvidia.com, daniel@iogearbox.net, ast@kernel.org,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, aconole@ovn.org,
 echaudron@ovn.org, i.maximets@ovn.org, jhs@mojatatu.com, jiri@resnulli.us,
 horms@kernel.org, phil@nwl.cc, john.fastabend@gmail.com, sdf@fomichev.me,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 netdev@vger.kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, bridge@lists.linux.dev, bpf@vger.kernel.org,
 dev@openvswitch.org, sd@queasysnail.net, andrew+netdev@lunn.ch,
 steffen.klassert@secunet.com, herbert@gondor.apana.org.au
Date: Sun, 27 Dec 2026 21:35:33 +0000
Message-ID: <179840733390.179043.6748724113713380943@kernel.org>
In-Reply-To: <20261223212209.39051-1-juanagusnicco@gmail.com>
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] SRv6 End.DX2 still transmits packets with a wrong-family route.
- [High] SRv6 End.DX4 still runs IPv4 netfilter hooks on an skb that
  carries an IPv6 route.
- [High] skb_dst_drop_wrong_family() can be bypassed with an in-band VLAN
  tag.
- [Medium] The permanent changelog does not say that the fix is partial.
- [Low] The commit message does not describe one concrete failure.
- [Low] The commit message says the receive-side check is done "once for
  every received packet, in __netif_receive_skb_core()".

--

net: drop wrong family routes to fix 43 type confusions in 14 subsystems

This commit adds skb_dst_drop_wrong_family(), which drops a route whose
address family does not match skb->protocol. It calls the helper from
__netif_receive_skb_core() and from a number of other sites that change
skb->protocol.

Link: https://github.com/agusnicco/very-confused [1]

> 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> and ovpn.
>
> I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> kernel BUG [1]. An unprivileged user can reach 36 of them through a
> user namespace. There are both reads and writes.

[Severity: Low]
This isn't a bug, but could the commit message describe at least one
concrete failure?

It gives totals and a list of subsystems, but it does not name a function
that misreads the route, a call path or a sanitizer splat. The supporting
evidence is behind an external link, with the reproducers in a password
protected zip.

MACsec, batman-adv, rmnet, IPsec and ovpn are listed but have no hunk of
their own. Is the check in __netif_receive_skb_core() in net/core/dev.c what
covers them?

Would it be possible to add one trimmed representative splat with its call
path, plus a short reason for each call site outside
__netif_receive_skb_core()?

> Fix this by dropping a route whose family does not match the packet's
> type. Do it once for every received packet, in __netif_receive_skb_core(),
> and wherever the type changes on a path that can send the packet without
> going through there.

[Severity: Medium]
Should the changelog say that this fix is partial? The text above reads as if
every such path is covered, but the notes below the --- separator say:

    There are more bugs of this class that need special logic to
    fix and this does not address. [...] I know of
    8 more that need about 6 patches.

git am discards those notes, so the permanent commit message will not mention
the known remaining cases.

Could the message state that known instances remain, narrow the "wherever the
type changes" wording, and name the remaining cases at least by subsystem?
Alternatively, could the remaining fixes be posted in the same series?

> diff --git a/include/net/dst_metadata.h b/include/net/dst_metadata.h
> index 02fffbb850998..8c223b1f7eb68 100644
> --- a/include/net/dst_metadata.h
> +++ b/include/net/dst_metadata.h
> @@ -97,6 +97,29 @@ static inline bool skb_valid_dst(const struct sk_buff *skb)
>  	return dst && !(dst->flags & DST_METADATA);
>  }
>  
> +/* Drops a route of the other IP family, which the packet got before its type
> + * changed. Call this after setting skb->protocol.
> + */

[Severity: High]
Does SRv6 End.DX2 also need to drop its route? input_action_end_dx2() in
net/ipv6/seg6_local.c sets skb->protocol from the inner Ethernet header and
transmits directly:

	skb->dev = odev;
	skb->protocol = eth->h_proto;

	return dev_queue_xmit(skb);

decap_and_validate() does not drop the outer IPv6 seg6local route, so it is
still attached here. This path does not go back through
__netif_receive_skb_core() and does not call the new helper.

If the inner frame is IPv4 and odev keeps the dst, as gretap does through
netif_keep_dst(), can the tunnel transmit code then use the rt6_info with an
IPv4 packet?

For a gretap device without a remote, ip_tunnel_xmit() in
net/ipv4/ip_tunnel.c does:

	} else if (payload_protocol == htons(ETH_P_IP)) {
		rt = skb_rtable(skb);
		dst = rt_nexthop(rt, inner_iph->daddr);

With a fixed remote, the stale route is used for the PMTU update instead:

tnl_update_pmtu()
  skb_dst_update_pmtu_no_confirm()
    ip6_rt_update_pmtu()
      __ip6_rt_update_pmtu()

Can __ip6_rt_update_pmtu() then parse the non-IPv6 frame as an ipv6hdr, and
insert a route exception for addresses made of sender-chosen bytes?

The outer route has no meaning after End.DX2 decapsulation. Would an
unconditional skb_dst_drop(skb) before dev_queue_xmit() work here? That would
also cover VLAN-tagged and non-IP inner frames.

This comes from reading the code and was not reproduced.

> +static inline void skb_dst_drop_wrong_family(struct sk_buff *skb)
> +{
> +	const struct dst_entry *dst = skb_dst(skb);
> +	unsigned short family;
> +
> +	/* The bridge gives IPv6 packets a fake IPv4 route on purpose */
> +	if (!dst || dst->flags & (DST_METADATA | DST_FAKE_RTABLE))
> +		return;
> +
> +	if (skb->protocol == htons(ETH_P_IP))
> +		family = AF_INET;
> +	else if (skb->protocol == htons(ETH_P_IPV6))
> +		family = AF_INET6;
> +	else
> +		return;

[Severity: High]
Can an in-band VLAN tag bypass this check? skb_dst_drop_wrong_family() looks
at raw skb->protocol and keeps the route for ETH_P_8021Q and ETH_P_8021AD.

ip_tunnel_xmit() in net/ipv4/ip_tunnel.c and ip6_tnl_xmit() in
net/ipv6/ip6_tunnel.c choose how to interpret the route with a helper that
skips VLAN tags:

	payload_protocol = skb_protocol(skb, true);

Several of the patched sites can leave a VLAN type in skb->protocol. For
double-tagged frames, key_extract() in net/openvswitch/flow.c does this right
before the new call, which then does nothing:

	if (key->eth.cvlan.tci & htons(VLAN_CFI_MASK))
		skb->protocol = key->eth.cvlan.tpid;

In create_stripped_skb_hsr() and prp_fill_rct() in net/hsr/hsr_forward.c,
h_proto is the VLAN type when frame->is_vlan is set. skb_vlan_untag() and
__skb_vlan_pop() remove one tag, so a QinQ frame still has a VLAN type
afterwards.

If such a frame reaches a tunnel device without a remote that keeps the dst,
is the wrong family route still misread?

For inner IPv4 with an IPv6 route, ip_tunnel_xmit() applies skb_rtable() to an
rt6_info.

For inner IPv6 with an IPv4 route, ip6_tnl_xmit() can get an ARP neighbour
with a 4-byte key and copy 16 bytes from it:

	addr6 = (struct in6_addr *)&neigh->primary_key;
	...
	memcpy(&fl6->daddr, addr6, sizeof(fl6->daddr));

Could the helper determine the protocol in the same VLAN-aware way as these
consumers, or drop non-metadata routes when the type is a VLAN type?

The mismatch is visible in the code, but an end-to-end trigger was not run.

> +
> +	if (unlikely(dst->ops->family != family))
> +		skb_dst_drop(skb);
> +}

[ ... ]

> diff --git a/net/bridge/br_netfilter_hooks.c b/net/bridge/br_netfilter_hooks.c
> index e15355ff215a7..30fa7b5c3e639 100644
> --- a/net/bridge/br_netfilter_hooks.c
> +++ b/net/bridge/br_netfilter_hooks.c
> @@ -535,6 +535,7 @@ static unsigned int br_nf_pre_routing(void *priv,
>  	nf_bridge->ipv4_daddr = ip_hdr(skb)->daddr;
>  
>  	skb->protocol = htons(ETH_P_IP);
> +	skb_dst_drop_wrong_family(skb);
>  	skb->transport_header = skb->network_header + ip_hdr(skb)->ihl * 4;
>  
>  	NF_HOOK(NFPROTO_IPV4, NF_INET_PRE_ROUTING, state->net, state->sk, skb,

[Severity: High]
br_nf_pre_routing() now drops the wrong family route before entering this
hook. Does SRv6 End.DX4 have the same problem on its way into the same hook?

When nf_hooks_lwtunnel_enabled is set, input_action_end_dx4() in
net/ipv6/seg6_local.c does this with the outer seg6local rt6_info still
attached:

	skb->protocol = htons(ETH_P_IP);
	skb_set_transport_header(skb, hdrlen);
	nf_reset_ct(skb);

	if (static_branch_unlikely(&nf_hooks_lwtunnel_enabled))
		return NF_HOOK(NFPROTO_IPV4, NF_INET_PRE_ROUTING,

The route is dropped only later, in input_action_end_dx4_finish().

With an nft "rt ip nexthop" expression in that hook, nft_rt_get_eval() in
net/netfilter/nft_rt.c checks the hook family but not dst->ops->family. Can
it then read the rt6_info as a struct rtable?

	*dest = (__force u32)rt_nexthop(dst_rtable(dst),
					ip_hdr(skb)->daddr);

With an nft reject rule, nf_send_reset() in
net/ipv4/netfilter/nf_reject_ipv4.c accepts any valid non-metadata dst and
then tests:

	if (skb_rtable(oldskb)->rt_flags & (RTCF_BROADCAST | RTCF_MULTICAST))
		return;

On 64-bit little-endian, rt_flags overlays the upper half of the rt6_info from
pointer. Can the reset be silently skipped because of that? The path
nf_send_unreach()->icmp_send() looks similar.

Calling the new helper before the hook would not work here, because
input_action_end_dx4_finish_nf() frees the packet if the seg6local dst is
gone:

	if (unlikely(!seg6_local_skb_has_lwtstate(skb))) {
		kfree_skb(skb);
		return -EINVAL;
	}

Could the seg6local state be carried another way, or the route replaced before
the hook runs?

This comes from reading the code and was not reproduced.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..1da38baaa92b5 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -6299,6 +6300,9 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
>  
>  	__this_cpu_inc(softnet_data.processed);
>  
> +	/* A device may have changed the type of a packet that has a route */
> +	skb_dst_drop_wrong_family(skb);
> +

[Severity: Low]
This isn't a bug, but the commit message says:

    Do it once for every received packet, in __netif_receive_skb_core()

The call is below the another_round label in __netif_receive_skb_core(), so
isn't it run once per receive round instead?

The same packet jumps back to that label when sch_handle_ingress() sets
another, when vlan_do_receive() succeeds, and when an rx_handler returns
RX_HANDLER_ANOTHER.

The quoted costs of 4 and 17 extra instructions would then be per execution
and not an upper bound per packet, for example with VLAN devices or
rx_handler-based upper devices.

The placement looks reasonable, since the protocol can change between rounds.
Could the wording and the performance note say "once per receive round"?

>  	if (static_branch_unlikely(&generic_xdp_needed_key)) {
>  		int ret2;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223212209.39051-1-juanagusnicco%40gmail.com
