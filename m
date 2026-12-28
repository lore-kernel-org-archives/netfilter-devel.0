Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466967;
	b=crK7+RKhkh7psIg2X1MKWBoUjvntyma2Nh/qzk8ubWHSD7+jAkxw/cG1UuNYe7DDtmij
	 FszqftsgQKo8fxWp4m0RaJ9rYrfEok1znDEe+deT5PrSZbd50rlpPwucME03/Rw6/2pF+
	 cj0zsDhYlU8WeoiyMrrDvBmEFit75BN6TCWBx+6lY66pizBd5hBIbsV4xepshe6mQeWqI
	 xl48YXrHHXi48GIhxK3AyFbUavLVX/tf6yhdnwRjnI77CtFpbdInKaxDHm4foYDRvmCva
	 1ix0bvey7+fOS0mJROnHgwv4pR30nyoV+454n2uQbGxRR7iGDvwQlFVd3n/xO6d/tHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466967;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nz5g453tLmBEFYwmS4+fgS2DXgnvhZf2KSPegmIr4h8=;
	b=SCuxeuR5h5twQWxvGKMlAN7OShLxI7Xt42CCWdurwf6wSA7Zs8P39noa4ih4ZD38Qau+
	 iDxz24oGYxyut2F4q48N+lAn2OnyEYOt2/ApzgXCyRT2M+x7wXTF1hGhEpA2qXkngSSD5
	 p/hqCG8oh8tHWehAifOwfkubNlEXsWvazXm1KMlHnE7AjsAKcsG81bQE8rLMIWQL3onQZ
	 VBBbbTzuPw9nBL3fHke/YHmnnyXWWjN7IJaEfwnV6INVRiIL/7t3fccKNV9baOX0V7isx
	 oDqgOsT+1WHfk4BPWyiXJhlZNLW/uGXdA1DMle8aKFj5WZbbyL9YsiLJrADPgwd1jZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n66e+7Ws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38CD606A31F;
	Mon, 28 Dec 2026 14:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n66e+7Ws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854161F000D9;
	Mon, 28 Dec 2026 14:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466967;
	bh=nz5g453tLmBEFYwmS4+fgS2DXgnvhZf2KSPegmIr4h8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n66e+7Wsvj4Z+5kqLU+9+j8mvA8ZrqB3mNaxJpbUax7fwsyR80DKx1cRiCRy9au0T
	 tHr7PguIINqaB2L+UCcFwdr/Er5ICMlF7R7bgOOHH3qrAJkaMFbJj4CNwJkWyR+jQo
	 tb+kIqZoGoSpwjUu+iH5mcM7Q2La9kIeJvJO/HaJ0q87FFt7Y0slVgBmRjxP1SCoh7
	 wH+LUPddEsxXyHBVGQKVA1k8VuSUBrLBH4qCZgc/40tQcA2D313gTbMmLwAChH/CHY
	 irbqV/jX08iTzF2fZKgvS4GiLMsFrjATAYEXlo4O4q2w35/LrUTjPoFvWvu/YJukKO
	 FkzbY0KJHFPSA==
Subject: Re: [PATCH net] net: bridge: Run prerouting Netfilter hook on
 link-local frames
From: netdev-bot+sashiko@kernel.org
To: karol@lacina.io
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 razor@blackwall.org, idosch@nvidia.com, pablo@netfilter.org, fw@strlen.de,
 phil@nwl.cc, netdev@vger.kernel.org, bridge@lists.linux.dev,
 coreteam@netfilter.org
Date: Mon, 28 Dec 2026 14:09:26 +0000
Message-ID: <179846696604.179043.9312235402430392907@kernel.org>
In-Reply-To: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message says it is "consistently running both
  prerouting and input hooks on all non-forwarded link-local frames",…
- [High] The new is_link_local_ether_addr(h_dest) drops in
  br_nf_pre_routing() (net/bridge/br_netfilter_hooks.c) also hit link-…
- [High] The new guards in br_nf_pre_routing()
  (net/bridge/br_netfilter_hooks.c) test the current destination MAC,…
- [Medium] The commit message does not disclose that existing firewall
  rulesets will behave differently.
- [Medium] The new NF_BR_PRE_ROUTING call in br_handle_frame()
  (net/bridge/br_input.c) ignores…
- [Medium] The new NF_BR_PRE_ROUTING nf_hook() call in br_handle_frame()
  (net/bridge/br_input.c) uses br_handle_local_finish() as its okfn, but…
- [Low] The commit message describes a user-visible defect in
  br_handle_frame() and says "This patch fixes the above issue", but it…
- [Low] The commit message says stolen frames are passed to
  br_handle_frame_finish "instead of br_handle_async_local_finish".

--

net: bridge: Run prerouting Netfilter hook on link-local frames

This commit runs the bridge prerouting hook before the input hook for
link-local frames that br_handle_frame() delivers locally. It also makes
br_nf_pre_routing() drop IPv4 and IPv6 frames with a link-local destination
MAC, using a new drop reason, so that br_netfilter does not divert them into
br_handle_frame_finish().

> Before this patch, arbitrary frames arriving through bridge ports with
> a link-local destination address would only be processed by the input hook.
> That contradicts the user documentation for nftables, which unconditionally
> says that the prerouting hook is called before any routing decision is
> made.

[Severity: Medium]
Could the commit message also describe the effect on existing rulesets?

Until now, bridge prerouting chains never saw locally delivered link-local
frames handled by the default case in br_handle_frame() in
net/bridge/br_input.c, such as LACP (01:80:C2:00:00:02) and 802.1X
(01:80:C2:00:00:03).

With this change, any non-accept verdict from NF_BR_PRE_ROUTING makes
br_handle_frame() return RX_HANDLER_CONSUMED. A prerouting chain with a
default-drop policy or an EtherType allowlist would start discarding these
frames after a kernel upgrade, with no change to the ruleset.

A prerouting queue rule would lose them even when userspace accepts, since
br_handle_local_finish() frees the reinjected frame.

> This patch fixes the above issue by consistently running both prerouting
> and input hooks on all non-forwarded link-local frames.

[Severity: Low]
Should this have a Fixes: tag? The message describes a user-visible defect in
br_handle_frame() and says the patch fixes it, but the only trailer is the
Signed-off-by.

Documentation/process/maintainer-netdev.rst says:

    for fixes the Fixes: tag is required, regardless of the tree

The message also doesn't say how long the behaviour has existed or whether a
backport is wanted. If this is intended as a behavioural change instead, could
the message present it that way?

> Running the prerouting hook on link-local frames does introduce a bit of
> complexity though, because when br_netfilter is enabled, the frame may be
> stolen by br_nf_pre_routing, which will later pass it down to
> br_handle_frame_finish instead of br_handle_async_local_finish. But that

[Severity: Low]
This isn't a runtime bug, but is br_handle_async_local_finish the intended
name here? No function with that name exists in the tree.

Both nf_hook() calls in br_handle_frame() pass br_handle_local_finish() from
net/bridge/br_input.c as the okfn.

> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd905e..5706ead376b33 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c

[ ... ]

> @@ -432,7 +432,10 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
>  		 * On 1 the frame is passed on here. The okfn() only runs if a
>  		 * queued frame is reinjected later, and must consume it then.
>  		 */
> -		if (nf_hook(NFPROTO_BRIDGE, NF_BR_LOCAL_IN,
> +		if (nf_hook(NFPROTO_BRIDGE, NF_BR_PRE_ROUTING,

[Severity: High]
Do all non-forwarded link-local frames reach this call? The commit message
says both hooks now run consistently on all of them, but two addresses still
return from inside the switch in br_handle_frame(), before either hook:

	case 0x00:	/* Bridge Group Address */
		...
		*pskb = skb;
		__br_handle_local_finish(skb);
		return RX_HANDLER_PASS;
	...
	case 0x0E:	/* 802.1AB LLDP */
		...
		*pskb = skb;
		__br_handle_local_finish(skb);
		return RX_HANDLER_PASS;

This applies to 01:80:C2:00:00:00 when STP is enabled and bit 0 is not in the
forward mask, and to 01:80:C2:00:00:0E when bit 14 is not in the forward mask.

Neither branch checks the EtherType. Can an adjacent sender put any payload,
including IPv4 or IPv6, behind these addresses and avoid every bridge
prerouting and input rule? The source MAC can still be learned into the FDB,
and the frame is still delivered on the port.

The early returns predate this patch and were deliberate. Commit 56fae404fb2c
says no LOCAL_IN hook will be called for the Bridge Group Address, and commit
baedbe55884c says netfilter will never receive LLDP packets coming through a
bridge port.

If that exemption is meant to stay, could the commit message say so?
Otherwise, should these two cases also go through the hooks?

> +			    dev_net(skb->dev), NULL, skb, skb->dev, NULL,
> +			    br_handle_local_finish) == 1 &&

[Severity: Medium]
Is br_handle_local_finish() the right okfn for the prerouting hook? It is
terminal, so an accepted frame never continues to NF_BR_LOCAL_IN:

net/bridge/br_input.c:br_handle_local_finish() {
	__br_handle_local_finish(skb);
	kfree_skb(skb);

	return 0;
}

If a bridge prerouting rule queues a non-forwarded link-local frame to
userspace and userspace returns NF_ACCEPT, the sequence looks like this:

nf_reinject()
  remaining NF_BR_PRE_ROUTING hooks
  entry->state.okfn() -> br_handle_local_finish()
    __br_handle_local_finish()    source MAC may be learned
    kfree_skb()                   accepted frame is freed

The frame is lost without reaching the port's protocol handlers, and its
source MAC can be learned although the input rules never evaluated it.

Frames queued at NF_BR_LOCAL_IN were already lost this way, as commit
98382d41f92f notes. This patch extends the loss to prerouting queue rules,
which did not affect frames such as LACP and 802.1X before.

[Severity: Medium]
What happens here when a prerouting hook sets br_netfilter_broute? Both
ebt_broute() and the nft "meta broute set 1" statement ask for the frame to be
routed instead of bridged by setting this flag while the hook returns
NF_ACCEPT.

The existing dispatcher for this hook, nf_hook_bridge_pre(), checks the flag
after every accept:

	case NF_ACCEPT:
		if (BR_INPUT_SKB_CB(skb)->br_netfilter_broute) {
			*pskb = skb;
			return RX_HANDLER_PASS;
		}
		break;

The plain nf_hook() call cannot see the flag, and br_handle_frame() does not
check it afterwards. A brouted link-local frame would still run the remaining
prerouting hooks and NF_BR_LOCAL_IN, any of which may drop it, and its source
MAC can be learned into the bridge FDB.

If it is an IP frame and br_netfilter is active, wouldn't the new check in
br_nf_pre_routing() drop the frame that the broute rule asked to route?

> +		    nf_hook(NFPROTO_BRIDGE, NF_BR_LOCAL_IN,
>  			    dev_net(skb->dev), NULL, skb, skb->dev, NULL,
>  			    br_handle_local_finish) == 1) {
>  			*pskb = skb;
> diff --git a/net/bridge/br_netfilter_hooks.c b/net/bridge/br_netfilter_hooks.c
> index e15355ff215a7..9b44b821bc4a5 100644
> --- a/net/bridge/br_netfilter_hooks.c
> +++ b/net/bridge/br_netfilter_hooks.c
> @@ -510,6 +510,9 @@ static unsigned int br_nf_pre_routing(void *priv,
>  			return NF_DROP_REASON(skb, SKB_DROP_REASON_IPV6DISABLED, 0);
>  		}
>  
> +		if (is_link_local_ether_addr(eth_hdr(skb)->h_dest))
> +			return NF_DROP_REASON(skb, SKB_DROP_REASON_LINK_LOCAL_MAC, 0);
> +

[Severity: High]
Can this check in br_nf_pre_routing(), and the matching IPv4 one below, also
drop link-local frames that the bridge is configured to forward?

In br_handle_frame(), a matching bit in the bridge or per-port group_fwd_mask
takes the forward path, as does 01:80:C2:00:00:00 with STP disabled:

	fwd_mask |= p->br->group_fwd_mask;
	if (fwd_mask & (1u << dest[5]))
		goto forward;

That path runs the same hook list:

br_handle_frame()
  goto forward
  nf_hook_bridge_pre()
    br_nf_pre_routing()
      NF_DROP_REASON(skb, SKB_DROP_REASON_LINK_LOCAL_MAC, 0)

With br_netfilter loaded and call_iptables or call_ip6tables enabled (both
default to 1), an IPv4 or IPv6 frame on this path is now freed. Before this
patch it continued to br_handle_frame_finish() and was forwarded.

This seems to contradict the documented meaning of IFLA_BR_GROUP_FWD_MASK,
IFLA_BRPORT_GROUP_FWD_MASK and the sysfs group_fwd_mask attribute, none of
which mention an exception for IP payloads.

The drop is only needed for frames on the non-forwarded local path. Should
the check test the path chosen by br_handle_frame() instead of the
destination MAC?

>  		nf_bridge_pull_encap_header_rcsum(skb);
>  		return br_nf_pre_routing_ipv6(priv, skb, state);
>  	}
> @@ -521,6 +524,9 @@ static unsigned int br_nf_pre_routing(void *priv,
>  	    !is_pppoe_ip(skb, state->net))
>  		return NF_ACCEPT;
>  
> +	if (is_link_local_ether_addr(eth_hdr(skb)->h_dest))
> +		return NF_DROP_REASON(skb, SKB_DROP_REASON_LINK_LOCAL_MAC, 0);
> +

[Severity: High]
Can an earlier prerouting hook that rewrites h_dest defeat this check and the
IPv6 one above? They read the current destination MAC, not the path that
br_handle_frame() already chose.

The ebtables nat PREROUTING hook runs at priority -300, before
br_nf_pre_routing() at 0, and both ebt_dnat_tg() and ebt_redirect_tg()
overwrite h_dest.

For an IP frame to 01:80:C2:00:00:03 with call_iptables or call_ip6tables
enabled and a matching dnat or redirect rule, this appears possible (IPv4
shown):

br_handle_frame()                 link-local branch, p->state not checked
  nf_hook(NF_BR_PRE_ROUTING)
    ebt_dnat_tg()                 rewrites h_dest
    br_nf_pre_routing()           check no longer matches, frame stolen
      br_nf_pre_routing_finish()
        br_handle_frame_finish()

In the non-MST case, br_handle_frame_finish() itself rejects only
BR_STATE_DISABLED and BR_STATE_LEARNING. The other states are normally
filtered under the forward label in br_handle_frame(), which this branch never
reaches.

With VLAN filtering off, could a frame received on a port in
BR_STATE_BLOCKING or BR_STATE_LISTENING then be forwarded, flooded or passed
up?

There is a second effect for frames that br_netfilter does not steal, such as
non-IP frames. br_handle_frame() never re-reads h_dest after the hook, so the
rewrite has no effect on the forwarding decision and the frame is still
delivered locally on the port.

Before this patch these frames never entered NF_BR_PRE_ROUTING, so both
outcomes are new. Could the check follow the path decision instead, for
example through a flag in br_input_skb_cb? The handling of rewritten
destinations on the local path would also need to be defined.

>  	nf_bridge_pull_encap_header_rcsum(skb);
>  
>  	if (br_validate_ipv4(state->net, skb))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/d19f5b56-6545-4b7f-a74c-01493598287c%40lacina.io
