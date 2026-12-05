Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458911;
	b=Hc20ZSOOfr6VYlDqJ2LH+e4CDDbPW7j8Pw/BLY7piAW+WNg082mHVZxHXXKAVm6tYqyG
	 a6xNd8QWLQfLMTbNDrCMXbFgSCniW8i2jOPNLveOLpK3H3XIEbWr9f6YeOrvarr+JFkDB
	 aEOegFxnq4X3sIoBECL3PmF2eM+b0AedKKq0byMAqyd0gS4Z1fUxfFC10/SWAaiYrtZBY
	 1HGGy5/nXZRhn1ZkWnBDaavTAPz85is0P6eFXJdbYqLP+wwoUeR5WWydRUTVKieuT3qw9
	 3QH4+OvgTuNaOSllMT/7iDCCmE5zTcySBFrE+ZxW3vwfgTVZu+sZhE6l00vzBhdG6Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458911;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95Dc3JYws997zunHw+tAWsdBT4oecSTdRIB6GQbxz9w=;
	b=QvxtFITTZXAJqpn4rSpNsVsHBSSO4LnSZEZgghA3JuymLaiHgPiIzoI7yRPp9oIJcaql
	 4+CDxTtvrIfovtsq7xMj5HCRHFOH+eu774ZGAV7rQtgB6HZBnTBYzSO5urPn08SAwLujL
	 fmcXMQnBflOmV8yQiviuXDETmnTe1xivvYoxHEAfcyVWGBuXzo1IG5bn2YkQNW4v9QRPF
	 P3/a3Vs8+AYmtavCjdjs/bAbgiF7N/Q1+SyUoERocWlcW8oq/WQ/7a5RY0xkrRp+obLvr
	 M4kFjGXYhDeSmamw1uw8Ek43iLAN5PyggGQsDcXL0QqEBoeIHm+BrBWbgUKkIJ6ks7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6TCqhk1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4D7606A322;
	Sat,  5 Dec 2026 08:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6TCqhk1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBE11F00936;
	Sat,  5 Dec 2026 08:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796458911;
	bh=95Dc3JYws997zunHw+tAWsdBT4oecSTdRIB6GQbxz9w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f6TCqhk1j0ejePotJ0Ng616QachTHpEB45uGY+/+c+Bjk6rqxouU1ABpN2zjSAFHM
	 jDRiAHQ+hDcOl33eLTpgE2FLIZYQwXLU6E96s/vHKwZ/MPSqfM1fd7A2bpa4+RYmhf
	 2MVJ5z+XFIKMIQyjmg7l/7y1evK5iOsdbp7BvxB09N7Luvg/w9w/5Dm6SlXgay3XL/
	 ImtXmcvMWrRLRf44akH/RepePXgIMVuwW2/zrNA9VeZgDwfIH/OSE6koZiVBrBMICn
	 686gt9fLXnWqEKjDccxslounTL+hLo/CxPAk24N9oU808CRvbROphNfEeCkAZYMkUv
	 k9U6l3YEVIhdQ==
Subject:
 Re: [PATCH v4] netfilter: nft_ct: reject shared conntrack extension updates
From: netdev-bot+sashiko@kernel.org
To: alex000young@gmail.com
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org
Date: Sat, 05 Dec 2026 08:21:50 +0000
Message-ID: <179645891020.3146.12369448164107177976@kernel.org>
In-Reply-To: <20261204073358.67941-1-alex000young@gmail.com>
References: <20261204073358.67941-1-alex000young@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the use-after-free it targets can still
  be reached.
- [High] netfilter: nf_ct_is_unconfirmed_shared() fails open on
  concurrent confirm
- [Medium] The new check makes normal same-CPU clone fan-out drop
  packets.
- [Medium] nf_ct_is_unconfirmed_shared() reads ct_general.use, a general
  lifetime refcount, as if it counted skbs that might be using ct->ext…
- [Low] netfilter: nf_ct_is_unconfirmed_shared() duplicates existing
  nf_ct_shared()

--

netfilter: nft_ct: reject shared conntrack extension updates

This patch adds nf_ct_is_unconfirmed_shared(). It reports an unconfirmed
conntrack whose ct_general.use refcount is above one. The nft_ct
eventmask, timeout, helper and expect paths now use it to drop the packet
before calling nf_ct_ext_add(). The goal is to stop two cloned skbs on
different CPUs from racing on the krealloc() of ct->ext.

> diff --git a/include/net/netfilter/nf_conntrack.h b/include/net/netfilter/nf_conntrack.h
> index c39425e54d87d..e6c47178af5bc 100644
> --- a/include/net/netfilter/nf_conntrack.h
> +++ b/include/net/netfilter/nf_conntrack.h
> @@ -271,6 +271,16 @@ static inline int nf_ct_is_confirmed(const struct nf_conn *ct)
>  	return test_bit(IPS_CONFIRMED_BIT, &ct->status);
>  }
>  
> +/*
> + * Unconfirmed conntracks are mutable and assume exclusive skb ownership.
> + * Cloned skbs can otherwise race on extension reallocation.
> + */
> +static inline bool nf_ct_is_unconfirmed_shared(const struct nf_conn *ct)
> +{
> +	return !nf_ct_is_confirmed(ct) &&
> +	       refcount_read(&ct->ct_general.use) > 1;
> +}

[Severity: Low]
include/net/netfilter/nf_conntrack.h already provides nf_ct_shared(),
which returns refcount_read(&ct->ct_general.use) > 1. It is used by
net/openvswitch/conntrack.c and net/sched/act_ct.c. Could the new
helper call nf_ct_shared() instead of open-coding the same refcount
test?

The !nf_ct_is_confirmed() part of the predicate may turn out not to be
needed (see the concurrent confirm question on this helper). If so, the
nft_ct callers could just use nf_ct_shared() directly, and this new
helper could go away.

[Severity: High]
Each caller has already tested nf_ct_is_confirmed(ct) near the top of
the function. So the !nf_ct_is_confirmed() half of this helper only
changes the result when the ct gets confirmed in between. In that case
it makes the guard return false and lets the extension add go ahead.
That seems to be the opposite of what is wanted.

Consider two clones sharing an unconfirmed ct in
nft_ct_helper_obj_eval():

  CPU 0                         CPU 1
  nf_ct_is_confirmed(ct) false
                                __nf_conntrack_confirm()
                                  __nf_conntrack_insert_prepare()
                                    refcount_inc(&ct->ct_general.use)
                                  __nf_conntrack_hash_insert()
                                  set_bit(IPS_CONFIRMED_BIT, ...)
                                  nfct_help(ct)
                                  nf_conntrack_event_cache()
  nf_ct_is_unconfirmed_shared(ct)
    returns false
  nf_ct_helper_ext_add()
    nf_ct_ext_add()
      WARN_ON(nf_ct_is_confirmed(ct))
      krealloc(ct->ext, alloc, gfp)

The WARN_ON() in nf_ct_ext_add() does not return, so the krealloc()
still runs. It frees the old ct->ext while CPU 1 may still be reading
it. So may any lockless lookup that has already found the ct in
nf_conntrack_hash. nf_ct_helper_ext_add() then also does a non-atomic
__set_bit(IPS_HELPER_BIT, &ct->status) on a status word that other
CPUs now update.

The window is wider than it looks. In the helper path it spans the
nf_ct_l3num() switch and the IPS_HELPER_BIT test. The timeout path
has nf_ct_timeout_find() in between, and the expect path has
nfct_help(). Even in nft_ct_set_eval() the two checks are separate
loads of ct->status.

Is the confirmed test needed in this helper at all? Every caller has
already done it. Any sibling skb that could confirm the ct already
holds its own reference, so the refcount would already show it. Would
it be enough to drop on the refcount alone? Or should a confirmed ct
also count as shared, so a concurrent confirm cannot let the check
pass?

[Severity: Medium]

ct_general.use is the general lifetime refcount of the conntrack. It does
not count the skbs that might be touching ct->ext at the same time. Can
this report a ct as shared when only one context owns it?

One case is nf_conntrack_attach(). It is reached through nf_ct_attach()
from nf_send_reset(), nf_send_unreach() and the ICMP error paths:

net/netfilter/nf_conntrack_core.c:nf_conntrack_attach() {
    ...
	/* Attach to new skbuff, and increment count */
	nf_ct_set(nskb, ct, ctinfo);
	nf_conntrack_get(skb_nfct(nskb));
}

Two examples: a new connection hits an nft reject in the input chain
before the LOCAL_IN confirm, or ip_forward() sends a TTL-exceeded error
before the FORWARD hook. In both, the RST or ICMP skb goes through
LOCAL_OUT and POSTROUTING on the same CPU. The original skb still holds
its reference, so the refcount is at least 2.

Would a ct helper set or ct event set rule in an output or postrouting
chain now drop these reject and error replies?

Another case is SLAB_TYPESAFE_BY_RCU reuse. The comment in
init_conntrack() says another CPU holding a stale pointer can succeed
with refcount_inc_not_zero() once the count is set to 1:

	 * released.  Because refcount is 0, refcount_inc_not_zero() will fail.
	 *
	 * After refcount_set(1) it will succeed; ensure that zeroing of
	 ...
	smp_wmb();

	/* Now it is going to be associated with an sk_buff, set refcount to 1. */
	refcount_set(&ct->ct_general.use, 1);

While a lookup, gc or iterate walker briefly holds such a reference, a
ct with a single owner reads as refcount 2. Could the first packet of
that new connection be dropped at random here, with no concurrent
krealloc() involved?

[ ... ]

> diff --git a/net/netfilter/nft_ct.c b/net/netfilter/nft_ct.c
> index 5a8db55920364..5dad764fb5763 100644
> --- a/net/netfilter/nft_ct.c
> +++ b/net/netfilter/nft_ct.c
> @@ -323,8 +323,13 @@ static void nft_ct_set_eval(const struct nft_expr *expr,
>  			break;
>  		}
>  
> -		if (ctmask && !nf_ct_is_confirmed(ct))
> +		if (ctmask && !nf_ct_is_confirmed(ct)) {
> +			if (nf_ct_is_unconfirmed_shared(ct)) {
> +				regs->verdict.code = NF_DROP;
> +				break;
> +			}
>  			nf_ct_ecache_ext_add(ct, ctmask, 0, GFP_ATOMIC);
> +		}
>  		break;
>  	}
>  #endif

[Severity: High]

Does this fully close the race described in the commit message? The
free happens in nf_ct_ext_add(), and its only guard is the confirmed
check:

net/netfilter/nf_conntrack_extend.c:nf_ct_ext_add() {
    ...
	/* Conntrack must not be confirmed to avoid races on reallocation. */
	WARN_ON(nf_ct_is_confirmed(ct));
    ...
	new = krealloc(ct->ext, alloc, gfp);
    ...
}

Other callers still reach that krealloc() on a shared unconfirmed ct
without the new check:

  nft_masq_eval()->nf_nat_masquerade_ipv4()->nf_ct_nat_ext_add()
  the OVS NAT path in nf_nat_ovs.c and the PPTP NAT helper in
  nf_nat_pptp.c, both through nf_ct_nat_ext_add()
  nf_nat_setup_info()->nfct_seqadj_ext_add(), which still sits under
  the "Non-atomic: we own this at the moment." comment

Some of the nft_ct paths also read ct->ext before the new check. In this
function, the eventmask case does:

	struct nf_conntrack_ecache *e = nf_ct_ecache_find(ct);
	...
		if (e) {
			if (e->ctmask != ctmask)
				e->ctmask = ctmask;
			break;
		}

Suppose one clone runs masquerade on CPU A and reallocates ct->ext. At
the same time, a sibling clone on CPU B is in this block. Can the
e->ctmask write land in freed memory?

nf_ct_timeout_find() in nft_ct_timeout_obj_eval() and nfct_help() in
nft_ct_expect_obj_eval() have the same ordering. In the timeout case, an
existing extension skips the new check entirely, and its contents are
used afterwards.

Upstream already notes that such clones can run in parallel, in the
nf_ct_drop_unconfirmed() comment in nfnetlink_queue.c:

	 * This can't be solved with serialization here because one clone
	 * could have been queued for local delivery or could be transmitted
	 * in parallel on another CPU.

Would it be more robust to make nf_ct_ext_add() itself refuse to grow
ct->ext for a shared unconfirmed ct, next to the WARN_ON? Every caller
already handles a NULL return there. The other option would be to stop
the sharing itself. Either seems better than per-caller checks in
nft_ct.

[ ... ]

> @@ -1143,6 +1152,11 @@ static void nft_ct_helper_obj_eval(struct nft_object *obj,
>  	if (test_bit(IPS_HELPER_BIT, &ct->status))
>  		return;
>  
> +	if (nf_ct_is_unconfirmed_shared(ct)) {
> +		regs->verdict.code = NF_DROP;
> +		return;
> +	}
> +
>  	help = nf_ct_helper_ext_add(ct, GFP_ATOMIC);
>  	if (help && refcount_inc_not_zero(&to_assign->ct_refcnt)) {
>  		rcu_assign_pointer(help->helper, to_assign);

[Severity: Medium]

Will this drop packets during normal clone fan-out that runs one clone
after another on a single CPU?

With nf_conntrack_bridge, the ct is created in nf_ct_bridge_pre() and is
only confirmed at NF_BR_POST_ROUTING. When flooding, deliver_clone()
clones before the hook runs:

net/bridge/br_forward.c:deliver_clone() {
    ...
	skb = skb_clone(skb, GFP_ATOMIC);
    ...
}

__br_forward() then runs the hook on the clone:

	NF_HOOK(NFPROTO_BRIDGE, br_hook,
		net, NULL, skb, indev, skb->dev,
		br_forward_finish);

So every flooded clone sees refcount >= 2 on the unconfirmed ct. When
local_rcv is set, for example for broadcast, br_flood_finish() also
clones for the last port:

	if (local_rcv)
		deliver_clone(fwd, skb, local_orig);
	else
		__br_forward(fwd, skb, local_orig);

ip_mc_output() does something similar for locally generated multicast
and broadcast. It sends a clone through NF_INET_POST_ROUTING while the
original still holds a ct reference.

Before this patch, the first clone added the helper extension and set
IPS_HELPER_BIT, and later clones returned early at the test_bit() above.

nft_ct_helper_obj_init() accepts NFPROTO_BRIDGE, NFPROTO_NETDEV and
NFPROTO_INET. Would ct helper set, ct timeout set or ct event set rules
in a bridge forward or postrouting chain, or in an inet postrouting
chain, now drop the first packets of flooded, broadcast or multicast
flows such as DHCP, mDNS or SSDP?

This also makes these paths stricter than an allocation failure. Before,
a NULL from nf_ct_helper_ext_add() here just meant no helper, and
nft_ct_set_eval() ignored the result of nf_ct_ecache_ext_add(). Both now
drop the packet when the ct is shared.

The commit message only describes the race fix. Could it mention this
change in behaviour?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204073358.67941-1-alex000young%40gmail.com
