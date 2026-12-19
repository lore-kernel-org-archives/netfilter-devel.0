Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644404;
	b=kIPAab+9m4fnwkQ46r1RxIDLBCbSmduPFCcRLJ5jXIL59j8PZCGvYDPUQnNB2rYkV4Tz
	 twv4swL92x/vpCkeRK8p0YfyAyUvMva2uHd4eodhNL8UGvWGzf56K8rkX2OPpZWH0Sj7A
	 b6+AfC7gu2feOzlA2sQW+18bdL4Xr0tOTz0CQE58YwEJ/1IyYs6q7W02O8h2TBisDibTW
	 LCc165NMFD0HMaVlComa7vOuilpVvD8F0nlVccU25OREKFkhmqhR1leOYwwAtuNB34hST
	 OWltbo6e4gtD6EPWP2UmIHnUG2DPmUIYUtPQ+K7e0fluKXkkRlLnR7dG+GOKfUjYatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644404;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5MMLt9e/0D0CQfXZndfwmElkI9Lf81nfME2lAous0uM=;
	b=YPPWQYNjp+CAHcuMs8DmzN5pRd5Ha72F4dfdlirnxkGT+iboFAiiyFXQBI9mAaxeBIeN
	 HdwDY33a38/dzLoEBzRKMn1dkNNCDzPcTQrWphb4cSwrqJOrVaZVn57HPe5tZRpA53bZq
	 tjrErRadFR49di8mh7C1Piaxr/1SbjIAw8wKj6JNuAQHAQv4FG9YQILPwjSMecQ8BGM/r
	 x9wbz693dVyd0dTlcx96Z8h3ejcbPXAJ8Jk/ZDSDBI+VvvFz8yolDR+em0QvpBtfjBzsd
	 rzbyxVB4YsvH+FZfRs6pnWfgkSGxPh7UHTayoWz7nD/srVrO8YI8Vg3IzbhozmVLoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUwxf+Ob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B5D606A32D;
	Sat, 19 Dec 2026 01:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUwxf+Ob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499111F000D9;
	Sat, 19 Dec 2026 01:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797644403;
	bh=5MMLt9e/0D0CQfXZndfwmElkI9Lf81nfME2lAous0uM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oUwxf+Ob5i/LAD2b+OXjoLvG3w7Zi5D2KmLbxt/IIBsMC/0Oph0l0FdOEPL1Z8GhG
	 +81bMzkrqzGmP5Uasnpp9nrLxoOBO4gpI4ZNp5hicsk1Wz5hT4VzStiWJr5ssjFSCQ
	 iO7W4cKx3F1wK2psqUuabSPE600ti4UKRN8O2evoFJMcfvWBzNrfWbluu+YALr5FU4
	 /VXkUgUP/J5SGWJwmARMbEZ6Xsp5kooxTm9IHIKpCn85IYBfIdPfmQ43bqJxOlxIgx
	 6Oc8+1k8xR1ZBLfDQGY+01Pak5t0j0TGwpbyB576ekHzcrtll06xg6QutPI2BKo46h
	 Wx5cykXRtUATQ==
Subject: Re: [PATCH v2] netfilter: nf_flow_table: fix hw stats timeout update
 on jiffies wrap
From: netdev-bot+sashiko@kernel.org
To: lvjunyu@cmss.chinamobile.com
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org, kuba@kernel.org
Date: Sat, 19 Dec 2026 01:40:02 +0000
Message-ID: <179764440276.3147.15265745351576064161@kernel.org>
In-Reply-To: <20261214114246.107739-1-lvjunyu@cmss.chinamobile.com>
References: <20261214114246.107739-1-lvjunyu@cmss.chinamobile.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix for jiffies wrap in flow_offload_work_stats()
  (net/netfilter/nf_flow_table_offload.c) is incomplete on 32-bit.
- [Medium] In flow_offload_work_stats(), the new guard truncates the
  hardware expiry with `timeout = (u32)(lastused +…
- [Low] The commit message says that on 32-bit 'the comparison only
  degenerates once jiffies itself wraps past 2^32 (49.7 days with…
- [Low] The new comment in flow_offload_work_stats() says 'A zero
  lastused means no offload device returned stats' and calls a failed…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  flow_offload_work_stats() reads, compares and writes flow->timeout…

--

netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap

This patch changes flow_offload_work_stats() to compare the
hardware-derived expiry against flow->timeout with
nf_flow_timeout_delta(). The hardware value is then only applied when it
extends the flow lifetime. The update is skipped entirely when lastused
is zero, which is treated as a failed stats query.

> On 32-bit both operands are zero-extended u32 jiffies values,
> so the comparison only degenerates once jiffies itself wraps
> past 2^32 (49.7 days with HZ=1000).

[Severity: Low]
Is the 32-bit timing here accurate? INITIAL_JIFFIES in
include/linux/jiffies.h is:

#define INITIAL_JIFFIES ((unsigned long)(unsigned int) (-300*HZ))

So 32-bit jiffies also starts 300*HZ below 2^32. The first u32 wrap
happens about 300 seconds after boot, the same as the 64-bit case
described above. The 49.7 day figure is only the interval between later
wraps.

> diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
> index 4365859220e6a..5fe8bdf4ed4d7 100644
> --- a/net/netfilter/nf_flow_table_offload.c
> +++ b/net/netfilter/nf_flow_table_offload.c

[ ... ]

> @@ -1019,8 +1020,24 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
>  					 &stats[1]);
>  
>  	lastused = max_t(u64, stats[0].lastused, stats[1].lastused);

[Severity: Medium]
Is the 32-bit wrap handling complete while this max_t() is still here?

On 32-bit, drivers fill the u64 flow_stats.lastused from a 32-bit
jiffies value. For example, mtk_flow_offload_stats() does:

	f->stats.lastused = jiffies - idle * HZ;

Take a bidirectional flow (NF_FLOW_HW_BIDIRECTIONAL) after a u32 jiffies
wrap, where one direction has been idle since before the wrap:

- The idle direction reports a value like 0xFFFFxxxx.
- The active direction reports a small post-wrap value.
- max_t(u64, ...) picks the stale pre-wrap timestamp.

The resulting (u32)(lastused + T) is then in the past, so the new check
below refuses it. The hardware activity of the live direction is never
credited.

Once the software timeout runs out, nf_flow_has_expired() tears down the
flow while the hardware is still forwarding it. The flow is then
re-created and re-offloaded.

flow_stats_update() in include/net/flow_offload.h merges lastused across
block callbacks with the same unsigned max:

	flow_stats->lastused	= max_t(u64, flow_stats->lastused, lastused);

Could each direction's derived expiry be compared through
nf_flow_timeout_delta() (or time_after()) instead of an unsigned max?

> -	offload->flow->timeout = max_t(u64, offload->flow->timeout,
> -				       lastused + flow_offload_get_timeout(offload->flow));
> +
> +	/* A zero lastused means no offload device returned stats:
> +	 * nf_flow_offload_tuple() still copies the zero-initialized
> +	 * stats out when every callback fails, and the success count
> +	 * is discarded, so a failed query is indistinguishable from
> +	 * a real report here.  Zero is never a real jiffies timestamp
> +	 * on 64-bit (jiffies_64 starts at INITIAL_JIFFIES); keep the
> +	 * software expiry in that case instead of extending the flow
> +	 * by the plain default timeout.
> +	 */

[Severity: Low]
Does a zero lastused only mean that no offload device returned stats?

nfp_fl_ct_stats() in drivers/net/ethernet/netronome/nfp/flower/conntrack.c
starts with:

	u64 pkts = 0, bytes = 0, used = 0;

It only raises used while walking merged children, then reports through
flow_stats_update() and returns 0. For a CT_TYPE_NFT entry with no
merged hardware rules, the callback succeeds and nf_flow_offload_tuple()
counts it, but lastused is still 0.

Keeping the software expiry seems fine in both cases. Could the comment
also say that zero can mean a successful query with no recorded
hardware use?

> +	if (lastused) {
> +		timeout = (u32)(lastused +
> +				flow_offload_get_timeout(offload->flow));
> +
> +		if (nf_flow_timeout_delta(timeout) >
> +		    nf_flow_timeout_delta(offload->flow->timeout))
> +			offload->flow->timeout = timeout;

[Severity: Medium]
What happens here when lastused is stale by more than about 2^31
jiffies?

nf_flow_timeout_delta() is:

	return (__s32)(timeout - nf_flowtable_time_stamp);

This is only meaningful within +/- 2^31 jiffies of now. Suppose a driver
keeps reporting a non-zero lastused that is older than 2^31 + T. The
truncated (u32)(lastused + T) then aliases to a delta close to +2^31.
The > test treats that as an extension and writes it to flow->timeout.

mlx5 looks like one such driver. update_counter_cache() in
drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c only refreshes
lastuse when the packet count moves:

	if (cache->packets == packets)
		return;

So a counter that the hardware never hits keeps reporting its creation
jiffies through mlx5e_stats_flower() for TC_SETUP_FT.

After the bad store, nf_flow_offload_stats() returns early:

	delta = nf_flow_timeout_delta(flow->timeout);
	if ((delta >= (9 * flow_offload_get_timeout(flow)) / 10))
		return;

No further stats work corrects the value, and nf_flow_has_expired()
stays false.

Once traffic stops, can the idle flow, its hardware rule and its
conntrack entry stay pinned for up to about 2^31 jiffies (about 24.8
days at HZ=1000)?

Before this patch, a stale hardware lastused pulled the expiry back on
every stats run. Such flows were torn down before the staleness could
build up. Now the stale value is ignored, so a flow that the software
fastpath keeps alive for weeks can reach this aliasing range.

This looks like the "pin an idle flow and its conntrack entry for weeks"
outcome that the v2 changelog says it prevents.

[Severity: Low]
This isn't a bug introduced by this patch, but flow->timeout is loaded,
compared and stored here with plain accesses and no lock. Meanwhile
flow_offload_refresh() in nf_flow_table_core.c updates the same field
from the softirq fastpath:

	timeout = nf_flowtable_time_stamp + flow_offload_get_timeout(flow);
	if (force || timeout - READ_ONCE(flow->timeout) > HZ)
		WRITE_ONCE(flow->timeout, timeout);

If a software refresh lands between the load and the store here, can the
older hardware-derived expiry overwrite the newer now + T value? KCSAN
may also report the plain read racing with WRITE_ONCE().

The old max_t() code had the same unsynchronized load and store. Would a
single READ_ONCE() snapshot plus WRITE_ONCE() (or try_cmpxchg()) be
worth using here?

> +	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214114246.107739-1-lvjunyu%40cmss.chinamobile.com
