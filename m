Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984773;
	b=juqqjzJhwmjazRMB4NfXrzN88YKvJ/VnGUQyiVKImkpgWW/rB/K8G6rORbxTRsTHIi3o
	 Olo9tjGqkeCER7oAFa21Cz3FCsP7GQTsSHLUy9fCHRajULM0q69wKoY75JavFSzg3VoZv
	 QriZ/8/0tUFv+NG57WfncxW5WxeZtneAQW8XqFfpUmTdZ8JbT4rXn6xS+ip2RB+gqBiYj
	 yXvJmP8Jh1dWnNSNkhOUV75GT/xh3I0rQIJN3tRv35G5ePf7UfLkjcCw+tNYwR1BsrRPr
	 SxowHBF6jMZe4RzLJx7rrlKpjiPwGLpDVCyEJ4uk3403L293for9RXI9yUeERA0zRdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984773;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ltGsjMzAFttY56dOtMak61YC57tUFrCabalFc+HKeJw=;
	b=PADL9B5NmggG4s1GOPL7beEx13vsuWE2wSaDOK+88Utbk81lSJe71bvqNdyMvmvRc22K
	 bYZfIW2Qu9J7Dnm4t99RqoUhSSlq0/XhRlEBasCavXOgg1pvauZL2BQdiUhOBorpqOJ74
	 i/cTBaW7zNVmmf+yBPL+dP7M/A+c+nStnAxBcLZghc2iXa9Jbov2dN5Waw4kFghtwaqaK
	 pvr6KkUWsYikaNIEH6laMD2lFAoTOE+7BeHJQeQ+dio4Dh9X5AhU3AtD6X68tICO42+yt
	 MxecRdKrxAF62SZoud5LDGfB4q9oS5NyW5G4ifY/QgKK/KHQzb1K0CVdvz9c6dfwEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7PkcfRR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19679606A31A;
	Fri, 11 Dec 2026 10:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7PkcfRR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497061F0093B;
	Fri, 11 Dec 2026 10:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984772;
	bh=ltGsjMzAFttY56dOtMak61YC57tUFrCabalFc+HKeJw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O7PkcfRRUZip9P9gDJ7HUk3T/AeAkLofazfdcIYrGdDPLwaWHHqanIo0NxWMGNZjx
	 URs3zdhzF1HNplzIsbv1ElpLjvWYiDXyCjlejhDE1grzy67FM9Y7j0GNDcyS+dyqtE
	 8+ggS50ujCarpnPL6KY3s0lMWYiX12NGaGl857LQAm2thzie378pXuxmH6q3GFlRJW
	 h3HHVLfQLw6WguRt6RdGIZV1ttDSXMO/nQo7MpHnR6kHQh7AmbO1rbMoTKkMmGkxLU
	 YVyCYqkAGs/5gzmg3gFqYeTXZANt50eeL8ZaaFL+Ti2LkAwDHXWFibkiZCbcEIJ/vp
	 PXPc8Kq/tnK3w==
Subject: Re: [PATCH] netfilter: nf_flow_table: fix hw stats timeout update on
 jiffies wrap
From: netdev-bot+sashiko@kernel.org
To: lvjunyu@cmss.chinamobile.com
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org, kuba@kernel.org
Date: Fri, 11 Dec 2026 10:26:11 +0000
Message-ID: <179698477180.3148.13601112062969980557@kernel.org>
In-Reply-To: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
References: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch now accepts a zero `lastused` as a real hardware
  timestamp.
- [Medium] The commit message gets the trigger condition wrong.

--

netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap

This patch changes flow_offload_work_stats() so it no longer picks the new
expiry with max_t(u64, ...). It now compares the hardware-derived expiry
with the current flow->timeout using nf_flow_timeout_delta(). The
hardware-derived expiry is truncated to u32 and is applied only when it
extends the flow's lifetime.

> Once jiffies_64 passes 2^32 (49.7 days at HZ=1000),
> the zero-extended u32 is always smaller than lastused + timeout, so
> max_t() unconditionally picks the hardware-derived expiry.

[Severity: Medium]
Is this trigger condition accurate?  On 64-bit kernels jiffies_64 starts at
INITIAL_JIFFIES:

include/linux/jiffies.h:
#define INITIAL_JIFFIES ((unsigned long)(unsigned int) (-300*HZ))

kernel/time/timer.c:
__visible u64 jiffies_64 __cacheline_aligned_in_smp = INITIAL_JIFFIES;

So jiffies_64 crosses 2^32 about 300 seconds after boot, not after 49.7
days.

Drivers report lastused in jiffies.  mtk and airoha use jiffies - idle * HZ,
and mlx5 uses its cached lastuse.  On 64-bit, lastused + timeout is
therefore larger than any zero-extended u32 within minutes of boot.  If so,
the behavior described has applied on almost every 64-bit system since
c29f74e0df7a.

On 32-bit, lastused is a 32-bit jiffies value, so "jiffies_64 passes 2^32"
does not apply as written.  The failure there is the plain u32 wrap of both
operands.

This carries a Fixes: tag and will probably go to stable.  Could the commit
message describe the actual conditions?  The current wording also sits
oddly with "no runtime trigger has been observed yet", given a condition
that would be active on all 64-bit hosts.

> diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
> index 4365859220e6a..a203d540cdeb0 100644
> --- a/net/netfilter/nf_flow_table_offload.c
> +++ b/net/netfilter/nf_flow_table_offload.c

[ ... ]

> @@ -1019,8 +1020,11 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
>  					 &stats[1]);
>  
>  	lastused = max_t(u64, stats[0].lastused, stats[1].lastused);
> -	offload->flow->timeout = max_t(u64, offload->flow->timeout,
> -				       lastused + flow_offload_get_timeout(offload->flow));
> +	timeout = (u32)(lastused + flow_offload_get_timeout(offload->flow));
> +
> +	if (nf_flow_timeout_delta(timeout) >
> +	    nf_flow_timeout_delta(offload->flow->timeout))
> +		offload->flow->timeout = timeout;

[Severity: High]
What happens here when no offload device returned stats for the flow and
lastused is 0?

nf_flow_offload_tuple() zero-initializes cls_flow and skips every callback
that returns an error.  It still copies the stats out:

net/netfilter/nf_flow_table_offload.c:nf_flow_offload_tuple() {
    ...
	list_for_each_entry(block_cb, block_cb_list, list) {
		err = block_cb->cb(TC_SETUP_CLSFLOWER, &cls_flow,
				   block_cb->cb_priv);
		if (err < 0)
			continue;

		i++;
	}
    ...
	if (cmd == FLOW_CLS_STATS)
		memcpy(stats, &cls_flow.stats, sizeof(*stats));

	return i;
}

flow_offload_tuple_stats() discards the return value i.  As a result,
flow_offload_work_stats() cannot tell a failed query from real hardware
stats.

Several drivers return before touching f->stats when they don't hold the
entry:

- mtk_flow_offload_stats() returns -ENOENT.
- airoha_ppe_flow_offload_stats() returns -ENOENT.
- mlx5_tc_ct_block_flow_offload_stats() returns -ENOENT, or -EINVAL for an
  invalid entry.

This looks common for flows whose hardware install failed.
nf_flow_offload_add() sets NF_FLOW_HW before the install, and
flow_offload_work_add() does not clear it on failure.  So
nf_flow_offload_gc_step()->nf_flow_offload_stats() keeps queueing stats
requests for those flows.

With lastused == 0, timeout is just T, the value of
flow_offload_get_timeout() (30*HZ by default for TCP and UDP).
nf_flow_timeout_delta(T) is (s32)(T - (u32)jiffies).  It is positive and
between T and about 2^31 whenever (u32)jiffies is in (2^31 + T, 2^32).  That
covers half of every 32-bit jiffies cycle, plus the first 300 seconds after
boot.

Stats work is only queued when the current delta is below 0.9*T:

net/netfilter/nf_flow_table_offload.c:nf_flow_offload_stats() {
    ...
	delta = nf_flow_timeout_delta(flow->timeout);
	if ((delta >= (9 * flow_offload_get_timeout(flow)) / 10))
		return;
    ...
}

So inside that window the new comparison always passes.  flow->timeout is
then set up to about 2^31 jiffies ahead: roughly 24.8 days at HZ=1000, 99
days at HZ=250 and 248 days at HZ=100.

After that, nf_flow_offload_stats() returns early on every GC pass, so no
later stats query can correct the value.  nf_flow_has_expired() stays
false.  nf_flow_offload_gc_step() keeps calling
nf_flow_table_extend_ct_timeout() instead of tearing the flow down.  Only a
software-path packet through flow_offload_refresh() resets the timeout, and
an idle flow never sends one.

Can this keep idle flows and their conntrack entries alive for weeks or
months, until the conntrack table fills up?

Before this patch, max_t(u64, flow->timeout, 0 + T) kept the zero-extended
flow->timeout, which is about jiffies32 plus a small amount.  In this window
that value is larger than T, so this looks like new behavior.

Would it make sense to apply the hardware-derived expiry only when at least
one device actually returned stats?  Possible ways to check this:

- propagate the return value of nf_flow_offload_tuple()
- check stats.used_hw_stats_valid
- skip the update when lastused is 0

Capping the new expiry at nf_flowtable_time_stamp + timeout might also work.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207101558.342980-1-lvjunyu%40cmss.chinamobile.com
