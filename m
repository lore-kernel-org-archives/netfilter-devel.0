Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891810;
	b=2Zqupkarkqvfm24mXM2lRXKXM2WFw0v6OTerhbnMbe6pRpbNm2yHJUHbbQYP8aQm4bc3
	 jtPCpxDgHZxXXHxVtRUEgnXMe8ElfR3FdcZHWdI6tl29d6B7egO4Rgjfj0b8VOjOhDOcY
	 dpcnHzL+2qfpnFiJStSR3UUeyXcpIilq1CU0y8WCdM+bzLATgHTK3bDAld4uw1zTS0R9D
	 bHb9ShW7cjfewWAmU0R3TV6o0JT+3tfzfVLLPqd+rPz7eNsy+47Tt1c0H3dPtIW/E49VD
	 FK/4bpPExEMENhNU+YLk7pvm9uqZFgLQV0kCwIg0232aPZlgvw4rJmonAVVb3eD5L6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891810;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aukUU7J9DIi59w7MXQrAEC2vPP6itbEOvVDOQW9tJ/I=;
	b=4CoCkupAHR3r5vvmz2c9h4XXzIG1G6GphADNVYAlfF81T89ycdkS3iSeogELjfScU11d
	 DFC09Uo9F0VzCZbZksIytJSDmG1v0MsycG+oI1/RCAIs4z4U6AmLNxNVflGTVxSTJ6Wnq
	 7WtLYXA1nwGbuAl/j6iEN0owDY3E9YqRy8uWvuN6R4Kg5g8vJx5Q2+JgH6p4r5JtGytKt
	 GagW5SUW9tRbIln6XfUkBz4mYHsTPSHvU6qGkWVL9ZJ/hK4+VIxw8v1hk1PKRVxSdTBYj
	 HkVjZ46z7+Cun9sBwCOy3YSgxIV27Wk10d9RzbvIKh7tNM4ZGtGviYDb7OYGu/fkbYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXPVGl++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65BD606A687;
	Thu, 10 Dec 2026 08:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXPVGl++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B6E1F00AD9;
	Thu, 10 Dec 2026 08:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891810;
	bh=aukUU7J9DIi59w7MXQrAEC2vPP6itbEOvVDOQW9tJ/I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NXPVGl++/0yokmRBOApqVmH4IHI8MuuHno47TfcJGh5kCBSGD1bWAJXPT+Ubb1gkM
	 prML2wXhvhk9rurzOWMhffMnjkKOYwQIEA8BGywAMqoR/IOqwTeGIyL+L0pGZZaoLS
	 RJWhBOCdOp0wdjxjSyJ0TutVp/86oOdnSqhV1FQtlBci9WR4YM5crX1XeUiNZMp8yl
	 vsrwY2/eqW1d+efKMY2ppYaqjOTa1f+pyvlF84srmcrYp46Dx0cSIJNG2lGWFVpwh3
	 EnyZ840AH5Nb+SC1BiZ6YCnwyG/z7TnbdQne5hrSIHFXPpIds+Ttd1sqqSmwlQUgng
	 zmHMsNmuznvmg==
Subject: Re: [PATCH net 1/2] ipv6: Honor throw routes in fib6_lookup()
From: netdev-bot+sashiko@kernel.org
To: mathewkastrama@gmail.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, pablo@netfilter.org, fw@strlen.de,
 phil@nwl.cc, shuah@kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org,
 leonard@lausen.nl
Date: Thu, 10 Dec 2026 08:36:48 +0000
Message-ID: <179689180888.3148.1913743122624832473@kernel.org>
In-Reply-To: <20261207203438.433842-2-mathewkastrama@gmail.com>
References: <20261207203438.433842-2-mathewkastrama@gmail.com>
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

- [Medium] The fix only covers one of the two branches of fib6_lookup()
  (net/ipv6/fib6_rules.c).
- [Low] The commit message lists nft_fib_ipv6 and bpf_fib_lookup() as the
  callers whose behaviour changes.
- [Low] The new check in fib6_rule_action_alt() looks only at
  `res->fib6_type != RTN_THROW`.

--

ipv6: Honor throw routes in fib6_lookup()

With this patch, fib6_rule_action_alt() returns -EAGAIN for RTN_THROW
results. When custom rules are configured, fib6_lookup() then moves on to
the next FIB rule, as ip6_route_output() and IPv4 already do. The aim is
to stop the nftables fib expression from dropping IPv6 packets covered by
throw routes, for example with Tailscale exit nodes.

Link: https://github.com/projectcalico/calico/issues/14122

> bpf_fib_lookup() calls fib6_lookup() too and, by code inspection,
> returns BPF_FIB_LKUP_RET_NOT_FWDED for such destinations; this was
> not tested.

[ ... ]

> Fixes: 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to fib6_lookup")

[Severity: Low]
Should the commit message also mention ip6_route_check_nh() in
net/ipv6/route.c? It is a third in-tree caller of fib6_lookup(). It runs
from ip6_validate_gw() when a route or nexthop with a gateway is added:

net/ipv6/route.c:ip6_route_check_nh() {
    ...
		err = fib6_lookup(net, cfg->fc_ifindex, &fl6, &res, flags);
		if (err || res.fib6_flags & RTF_REJECT ||
		    res.nh->fib_nh_gw_family)
			err = -EHOSTUNREACH;
    ...
}

Take a gateway covered by a throw route in a table that an earlier custom
rule consults. Before this patch the lookup got an RTF_REJECT result, so
the route add failed with -EHOSTUNREACH. With this patch the rule walk
continues, and the same "ip -6 route add ... via GW" can now succeed.

That arguably matches ip6_route_output(), but users can see the change in
the control plane.

Is the Fixes: tag also too narrow? The condition changed in
fib6_rule_action_alt() comes from 138118ec96cb ("net/ipv6: Add
fib6_lookup") and effda4dd97e878. So bpf_fib_lookup() and gateway
validation have behaved this way since those commits. With only
1c32b24c234b listed, stable maintainers may not see that older trees are
affected.

> diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
> index 7efb0515b5c8b..8055a95356e2f 100644
> --- a/net/ipv6/fib6_rules.c
> +++ b/net/ipv6/fib6_rules.c
> @@ -191,7 +191,8 @@ static int fib6_rule_action_alt(struct fib_rule *rule, struct flowi *flp,
>  
>  	oif = (int *)arg->lookup_data;
>  	err = fib6_table_lookup(net, table, *oif, flp6, res, flags);
> -	if (!err && res->f6i != net->ipv6.fib6_null_entry)
> +	if (!err && res->f6i != net->ipv6.fib6_null_entry &&
> +	    res->fib6_type != RTN_THROW)

[Severity: Medium]
This covers only the custom rules branch of fib6_lookup(), because
fib6_rule_action_alt() runs only when net->ipv6.fib6_has_custom_rules is
set. What happens on the default branch?

net/ipv6/fib6_rules.c:fib6_lookup() {
    ...
	} else {
		err = fib6_table_lookup(net, net->ipv6.fib6_local_tbl, oif,
					fl6, res, flags);
		if (err || res->f6i == net->ipv6.fib6_null_entry)
			err = fib6_table_lookup(net, net->ipv6.fib6_main_tbl,
						oif, fl6, res, flags);
	}
    ...
}

Suppose there is a throw route in the local table, for example "ip -6
route add throw P table local", and no ip -6 rule changes. Then f6i is
the throw entry, main is never consulted, and fib6_lookup() returns 0
with RTF_REJECT and RTN_THROW.

In the same case, the output path in fib6_rule_lookup() does fall through
to main:

		if (rt != net->ipv6.ip6_null_entry && rt->dst.error != -EAGAIN)
			return &rt->dst;

So "ip -6 route get P" resolves through main. Meanwhile nft_fib6_eval()
with "fib saddr . iif oif exists" sees RTF_REJECT and drops the packet,
and bpf_ipv6_fib_lookup() returns BPF_FIB_LKUP_RET_NOT_FWDED.

Isn't that the same failure the subject line says this patch fixes?

The two branches now also disagree. When a throw exhausts the rule walk,
the custom rules path returns -ESRCH, and __nft_fib6_eval_type() maps that
to RTN_UNREACHABLE. A throw in main on the default branch still reaches
this code in __nft_fib6_eval_type():

	if (res.fib6_flags & RTF_REJECT)
		return res.fib6_type;

and returns RTN_THROW. Before 1c32b24c234b, both cases gave
RTN_UNREACHABLE.

Could "fib daddr type" now give different answers for the same
destination, depending on whether custom rules exist?

On the default branch, could an RTF_REJECT plus RTN_THROW result also be
treated as "try the next table", with a null/unreachable result when main
also throws? That would match fib6_rule_lookup() and IPv4's fib_lookup().

[Severity: Low]
Should this check also require RTF_REJECT? The output path applies throw
semantics only when RTF_REJECT is set, in ip6_rt_init_dst():

	if (res->fib6_flags & RTF_REJECT) {
		ip6_rt_init_dst_reject(rt, res->fib6_type);
		return;
	}

The two fields can get out of step through the legacy SIOCADDRT ioctl:

- rtmsg_to_fib6_config() copies rtmsg_type into fc_type and rtmsg_flags
  into fc_flags independently.
- fib6_config_validate() only rejects fc_type > RTN_MAX.
- ip6_route_info_create() stores rt->fib6_type = cfg->fc_type without
  forcing RTF_REJECT.

For a route with fib6_type == RTN_THROW and no RTF_REJECT,
ip6_route_output() forwards normally. The patched fib6_rule_action_alt()
treats the same route as a throw and moves to the next rule.

Would testing (res->fib6_flags & RTF_REJECT) && res->fib6_type ==
RTN_THROW keep nft fib results in line with the output path?

>  		err = fib6_rule_saddr(net, rule, flags, flp6,
>  				      res->nh->fib_nh_dev);
>  	else

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203438.433842-1-mathewkastrama%40gmail.com
