Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812300;
	b=ooaQYey0Rze7Eiv5YXENztN17dfLAJwtki123df91jYK/soDcwhu+M8QkeIN/jdKmk1D
	 wrbpThtVNfbGzQFVhTA8MGJhwL8v3ASR/5uUAEGk0oDyHjdHHGySjzwSIQ6g4xao70xhY
	 dS5rE4XvdETrz+qXg0cQ1CSkXSvMyOn1o7gFp3FXxOJT/dUKv8D5dQZFvxC+FgDPD8cds
	 2PWQh4R23KsE4d8IltOHztkeg1k48qBYgUSN7RDa323qihu9akXzUZNMV2kjoMzhqhJLo
	 884ZDdEKZrwfhS/0qK7CqaxmJVQEf02h9Avtng9x3q1gho4OBigyAd1RGXW+5uKQg1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812300;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0Vg7oO17hIIMKglRBh/l9vtgWGh1J5DpW7Ui+ry5rLM=;
	b=5Ooj1YgyZUxtOl2WCi3zjzkc7WtaE9kfKb8hzL6AVXww2HjyTARHeB4T4irfgX1BVVql
	 CEwv4b/vyyEIkF0C8vZxXRTN6BndddaT0F9/+2qu4yOm6Mo1oTTOWs2kV93lDAiX3NYfD
	 ZtFXP/B1XTMUttcO/oLhNLGTz2AkDDOTyue7JahYMo40rtKMdDaJ56I6eC6kOggL251qq
	 hIjcNvj6MEgHiHn7fhJ9Aj7Na+dT7Zw3NXiljauD8y3cDJvfb1kIFi3aFDkET+AWSyiAa
	 xUR8qjgcOE6mcJbbhnc0mQ7M41EV5M12iD4AlCgteSdNVuIeJGH71tjGLXhNOlpnohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B270C606A336;
	Wed,  9 Dec 2026 10:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B270C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DFD9C60CC5; Wed, 09 Dec 2026 11:31:37 +0100 (CET)
Date: Wed, 9 Dec 2026 11:31:32 +0100
From: Florian Westphal <fw@strlen.de>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org, netfilter-devel@vger.kernel.org,
	davem@davemloft.net, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, ja@ssi.bg
Subject: Re: [PATCH net-next 3/5] netfilter: ipset: replace internal hash
 table with rhashtable
Message-ID: <axkuBEXBn47O9KpT@strlen.de>
References: <20261208011540.2179355-4-pablo@netfilter.org>
 <179678039274.3148.13075343998646792708@kernel.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179678039274.3148.13075343998646792708@kernel.org>

netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] mtype_list() in net/netfilter/ipset/ip_set_hash_gen.h has no
>   reschedule point.

Yes, because when I added one in last revision AI told me it was shit
because it increases risk of incomplete dumps.

So I decided to ignore AI and reverted to the no-resched version, which
is smaller and likely very much sufficient.

> - [Medium] Hash-set dumps no longer give a consistent view, and userspace
>   is not told when they are interrupted.

Yes.  I cannot fix this; every rhashtable dumper has this problem.

> > +	const struct htype *h = set->data;
> > +
> > +	/* Do GC to collect expired elements now so that the reported
> > +	 * element count doesn't include expired elements.
> > +	 */
> > +	if (SET_WITH_TIMEOUT(set))
> > +		mtype_gc_do(set);
> > +
> > +	*elements = ipset_hash_nelems(h);
> 
> [Severity: Low]
> The kernel-doc says expired elements are not counted. The code, though,
> returns ht.nelems after a best-effort GC. Does the count actually match
> what the kernel-doc promises?

Err, WTF should it say then? I'm sick of constant nitpick on this
comment crap. I wish I could have sashiko and claude fight it out alone,
I don't fucking care.

> mtype_gc_do() has its own comment saying "stop+start can miss entries".
> Suppose mtype_gc_resched() stops and restarts the walk, and the GC has
> already unlinked the remembered iter->p. In that case
> rhashtable_walk_start_check() clears iter->p but keeps the old skip
> count, so one live entry in that slot gets skipped. Entries that expire
> between the GC pass and the nelems read are also counted.

Sure, thats what AI suggested.

> > +	rhashtable_walk_start(hti);
> > +	{
> > +		struct mtype_rht_elem *e, *peeked;
> > +		struct nlattr *nested;
> > +		void *incomplete;
> > +
> > +		while ((e = rhashtable_walk_peek(hti))) {
> > +			if (IS_ERR(e)) {
> > +				if (PTR_ERR(e) == -EAGAIN)
> > +					continue;
> > +				ret = PTR_ERR(e);
> > +				break;
> > +			}
> > +			peeked = e;
> > +next_dump:
> > +			if (SET_ELEM_EXPIRED(set, &e->elem))
> > +				goto next_entry;
> 
> [Severity: Medium]
> The commit message says:
> 
>   mtype_list() calls mtype_gc_resched() so that dumping a large set with
>   many expired entries does not hold one RCU read section for too long.
> 
> Is that accurate? mtype_gc_resched() is only called from mtype_gc_do().
> That is still true later in the series.

Leftover.  Earlier version had this after AI told me I have to do it but
next AI review rejeted the reschedule point as making dump too unstable.

> The old loop called cond_resched_rcu() once per bucket. The new loop
> runs entirely inside one rhashtable_walk_start() / rhashtable_walk_stop()
> pair, which is a single RCU read-side section.
>
> Expired entries jump straight to next_entry without writing anything to
> the skb. Empty buckets are skipped inside __rhashtable_walk_find_next().
> Neither case can reach the paused exit.
>
> Could one ->list() call then walk the whole table without ever
> rescheduling? Two cases look possible:
R>
> - A large batch of entries expires after mtype_head() ran its GC on the
>   first dump call.
> - The table grew large and then emptied. automatic_shrinking is off, so
>   every empty bucket is still scanned.
> 
> On PREEMPT_NONE or PREEMPT_VOLUNTARY kernels with very large sets, this
> might produce RCU stall or soft lockup warnings.

I'll handle it when I see it.  At this time, for any reasonable normal
table, the netlink skb has filled up long before we would ever hit any
RCU stalls.

As I said, I made this change before because sashiko claimed it was
required, only to flip-flop back to "could this resched cause dupicated
entries in the dump?"

> [Severity: Medium]
> When rhashtable_walk_next() returns -EAGAIN here, the error is dropped
> and the walk carries on. Can this send duplicate or missing elements to
> userspace with nothing to show the dump was interrupted?

Tell me how to fix this. Or better yet, fix it yourself!

> The old mtype_uref() pinned the struct htable for the whole dump. The
> new mtype_uref() only calls rhashtable_walk_enter().

Yes.  I can't do any better.

> 
> NLM_F_DUMP_INTR is never set. So an ipset save of a set that is being
> filled from the packet path can contain duplicate add lines, and ipset
> restore without -exist then fails with "already added". The save can
> also silently leave out elements.
> 
> The commit message acknowledges this and leaves NLM_F_DUMP_INTR to a
> followup series outside this one. That means every state of this series
> ships the unflagged inconsistency.

Doesn't matter, I don't see DUMP_INTR restart in ipset userspace code.

> [Severity: Low]
> This isn't a bug, but several comments no longer match the code after
> this conversion. They are still the same at the end of the series.
> 
> In struct ip_set_type_variant in include/linux/netfilter/ipset/ip_set.h:
> 
> 	/* When adding entries and set is full, try to resize the set */
> 	int (*resize)(struct ip_set *set, bool retried);
 	...

I have patches that remove this code.
It was part of the series but due to persistent AI rejections I left
them out to reduce the ML traffic of the constant re-sends.

> The commit message mentions the resize and region_lock leftovers, but
> not the uref and mtype_flush_elem() comments.

Shoot me.

> [Severity: Low]
> Can a hashsize that create accepts here be reported back in a form that
> create then rejects?
> 
> Any hashsize in (2^30, INT_MAX] passes the INT_MAX check above, and
> fls(hashsize - 1) gives htable_bits = 31. mtype_head() then reports:
> 
> 	nla_put_net32(skb, IPSET_ATTR_HASHSIZE, htonl(jhash_size(h->htable_bits)))
> 
> That value is 2^31 = 2147483648, which is above INT_MAX. Replaying the
> header through ipset save | ipset restore then fails with -ENOMEM.
> 
> Before this patch, htable_size() rejected such sizes at create time, so
> every reported hashsize could be created again. This code is still the
> same at the end of the series.

I hate my life.  This is unchanged from v1.

I'm going to stop here.  Take it or leave it, I am done with this.
There is no way in hell I can ever send something that passes AI
reviews.
