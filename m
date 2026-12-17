Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466480;
	b=XVh+vkVuiHFWvB6SjliC0YnuEhnMsr0dx+gYToZH0cstBqKHfTK6eU+asWxmN0YynJYA
	 9d7eMK98aSiwWA1xWZ8kYC9HrFmrXOoIO3DCjZDaLmkNISTrPBl6qQo867TIN1XqNZn5v
	 7pIJcpfPUcQNKr5oDM7O+NDOuVpkrQHakYtSI6P5crnNzCwWxCDeexWTZLK7ZaYcntYjm
	 gAJLxD4zCGvguEQY12u7hONA94Za65KausomSKA95niFV8Ydro5uqfHSdGubRckxhBX1s
	 Vqxw6SWjH2wd23DRY31uSjW0UUDjfv5vfSx/pMTnZAfNEIEUraYSHIRbIsG05Gu/uUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466480;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ATGVTtDQLaM0xi4lHrx6zAiJnBFmeO3CaOam9yHW144=;
	b=QIFs9RUvI4leE0yyhsrEv4M0V3tq5uEupm1VphNdkv+ygFN/Nd1A4Bdk+MfsT/iMXvav
	 o1rXHtrCuly02GYlJqz9DkN+ADSiGyN68Mx0pmMPO25vMbKaDMpdl2S3mHl3bZ3Yyb0uH
	 1gMO9bN2XnBqwh2WZhHNSxLYNIdJBf1VgG9hG47+dkLZchLl/iK0fA5PpjHzCOAj35f/y
	 6rifQNNKz3mI7lD57ZjshrFIqHGIgXBH930BU6viRAoXHz+xzRbdVLms1Hm3je7rq52Bi
	 Kr6aFTXHHdZf/SuN7p3fl5Rc59ffjZPHtJJd+bxu6DymQgI2zYTQWYn9RlHpUGh83Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcG92QtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DBA606A31D;
	Thu, 17 Dec 2026 00:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcG92QtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A34D1F01564;
	Thu, 17 Dec 2026 00:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466479;
	bh=ATGVTtDQLaM0xi4lHrx6zAiJnBFmeO3CaOam9yHW144=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IcG92QtU77KzSQ2qFu1YotdclDfC+DKnMx/NqjgKNejUJQkOTxDohHuuc5FTfZNtE
	 Tzf6eJdFItR8zEiVQM4AsvTwvLk6TIGjKpf45AcWZhTgoWW82U+LYUn/Z4msUDf7oK
	 dbrA4nVKrVqws1LQNzoMM5jDTs0uk5bdeKkqLh1n/ewz4im99LTW04+tHgHlpFKbaF
	 2D0/9+tSFoSC56Wy134l+bMCo4OVq2Zuq+OC00dEqTrSC27W+MzNP39zj+IachzyaY
	 OszpSL2iAib6DUHEWVTJ+B1iDP+je5qAecMowQ7FlidHvW+tvys+v/QGkT1KuZqWE7
	 UMyfZ38JVLzwA==
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the
 netns memory cgroup
From: netdev-bot+sashiko@kernel.org
To: flashhhhha@gmail.com
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, dsahern@kernel.org, idosch@nvidia.com,
 willemb@google.com, horms@kernel.org, fw@strlen.de, hannes@cmpxchg.org,
 mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 muchun.song@linux.dev, netdev@vger.kernel.org,
 netfilter-devel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 00:14:38 +0000
Message-ID: <179746647810.3147.4254481929577127743@kernel.org>
In-Reply-To: <20261213081138.2237272-1-flashhhhha@gmail.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Legitimate fragmented traffic can be dropped when the netns
  memcg is at memory.max only because of reclaimable page cache.
- [Medium] Any host that can send packets to a netns, including remote
  hosts, can now put unreclaimable memory into a memcg that does not…
- [Low] Drops caused by the new memcg limit are indistinguishable from
  malformed-datagram failures.

--

inet: frags: charge reassembly queues to the netns memory cgroup

This patch charges the memory held by IP fragment reassembly queues
(fqdir->mem) to the memory cgroup of struct net, and keeps an obj_cgroup
reference in the fqdir. New queues and queued fragments are charged with
GFP_NOWAIT and dropped when the charge fails. Memory added during
reassembly is force charged with GFP_ATOMIC.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f809ba8b5f7d2..cd1a25abcd4fc 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c

[ ... ]

> @@ -102,6 +104,84 @@ const u8 ip_frag_ecn_table[16] = {
>  };
>  EXPORT_SYMBOL(ip_frag_ecn_table);
>  
> +#ifdef CONFIG_MEMCG
> +/* Queued fragments are orphaned, and might have been sent by someone else.
> + * Charge the memory of the queues of a netns to the memory cgroup which
> + * struct net is charged to, i.e. the one of the task which created the
> + * netns, so that raising the per netns limits does not let the netns use
> + * memory outside of this cgroup. Do not use the current task: fqdir_init()
> + * also runs when a module registers its pernet operations, for all the
> + * existing netns, in the context of the task loading the module.
> + */
> +static void fqdir_memcg_init(struct fqdir *fqdir)
> +{
> +	struct obj_cgroup *objcg = NULL;
> +	struct mem_cgroup *memcg, *old;
> +
> +	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
> +		return;
> +
> +	rcu_read_lock();
> +	memcg = mem_cgroup_from_virt(fqdir->net);

[Severity: Medium]
Can remote senders now put unreclaimable memory into a cgroup that has
nothing to do with them?

struct net comes from net_cachep, which net_ns_init() creates with
SLAB_ACCOUNT. That means this lookup returns the cgroup of whichever task
created the netns:

net/core/net_namespace.c:net_ns_init() {
    ...
	net_cachep = kmem_cache_create("net_namespace", sizeof(struct net),
					SMP_CACHE_BYTES,
					SLAB_PANIC|SLAB_ACCOUNT, NULL);
    ...
}

Every queue created in inet_frag_alloc() and every fragment linked in
inet_frag_queue_insert() is then charged to that objcg. Both happen only
because packets were received. The only bounds are fqdir->high_thresh
(4 MiB per fqdir by default, unbounded if the userns owner raises it) and
a reassembly timeout that the sender can keep refreshing.

In the usual case, a flood of incomplete fragments can hold up to the sum
of high_thresh over ipv4, ipv6 and nf_conntrack ipv6 inside the
container's budget. This memory has no shrinker. The container's own
GFP_KERNEL allocations then have to reclaim other memory or hit memcg OOM.

Some runtime daemons create the pod netns from their own process (for
example a CRI runtime). In that case the queues of every tenant are
charged to the daemon's cgroup, e.g. containerd.service. Before this patch
that memory was not charged to any memcg.

If that cgroup or one of its ancestors is limited (for example by an
enforced system-reserved), could traffic to many pods push the daemon
into reclaim or memcg OOM?

The commit message says:

    When a daemon creates the netns on behalf of a container, the queues
    are charged to the daemon's cgroup, as struct net already is.

struct net and the other per-netns objects are bounded and cannot be
grown remotely, but fragment memory can. Should the commit message
mention this difference?

> +	for (; memcg && !mem_cgroup_is_root(memcg);
> +	     memcg = parent_mem_cgroup(memcg)) {

[ ... ]

> @@ -372,9 +456,14 @@ static struct inet_frag_queue *inet_frag_alloc(struct fqdir *fqdir,
>  {
>  	struct inet_frag_queue *q;
>  
> +	if (!frag_memcg_charge(fqdir, f->qsize, GFP_NOWAIT))
> +		return NULL;
> +

[Severity: Medium]
Can this drop legitimate fragmented traffic when the cgroup is at
memory.max only because of reclaimable page cache?

GFP_NOWAIT has neither __GFP_DIRECT_RECLAIM nor __GFP_HIGH. Once
page_counter_try_charge() fails, try_charge_memcg() goes straight to
nomem and returns -ENOMEM. It does no reclaim and queues no async
reclaim:

mm/memcontrol.c:try_charge_memcg() {
    ...
	if (!gfpflags_allow_blocking(gfp_mask))
		goto nomem;
    ...
nomem:
	...
	if (!(gfp_mask & (__GFP_NOFAIL | __GFP_HIGH))) {
		ret = -ENOMEM;
		goto out;
	}
    ...
}

A container doing file IO usually sits at memory.max, full of reclaimable
page cache. For such a container, the queue charge here and the
per-fragment charges in inet_frag_queue_insert() only succeed when
consume_obj_stock() or consume_stock() find bytes or pages already in the
receiving CPU's per-cpu stock. Otherwise the queue is not created, or the
fragment gets IPFRAG_NOMEM, and the datagram is lost.

Whether that happens depends on which CPU last charged the memcg, on
RSS/RPS spreading, and on other memcgs evicting the stock.

The notes below the --- say that refusing the charges at memory.max
dropped 5-10% of the datagrams in this same page cache case. The "no
loss" result reported for that case seems to depend on the per-cpu stock
leakage, which the commit message only describes as weaker enforcement.

The existing socket code behaves differently. mem_cgroup_sk_charge() uses
gfp_memcg_charge():

include/net/sock.h:gfp_memcg_charge() {
	return in_softirq() ? GFP_ATOMIC : GFP_KERNEL;
}

In softirq, socket RX memory is force charged and pressure is applied
afterwards. The packet is not refused.

Should the commit message at least say that containers at memory.max can
lose fragmented UDP, DNS or tunnel traffic this way?

>  	q = kmem_cache_zalloc(f->frags_cachep, GFP_ATOMIC);
> -	if (!q)
> +	if (!q) {

[ ... ]

> @@ -471,13 +570,17 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
>  	 * Duplicates, however, should be ignored (i.e. skb dropped, but the
>  	 * queue/fragments kept for later reassembly).
>  	 */
> -	if (!last)
> +	if (!last) {
> +		if (!frag_memcg_charge_skb(q, skb))
> +			return IPFRAG_NOMEM;

[Severity: Low]
Can drops caused by the new memcg limit be told apart from drops of
malformed datagrams?

ip_frag_queue() only special-cases IPFRAG_DUP. IPFRAG_NOMEM therefore
falls through to discard_qp, and the skb is freed with the default
SKB_DROP_REASON_NOT_SPECIFIED. Overlap, too-big and mixed-secpath errors
get the same reason:

net/ipv4/ip_fragment.c:ip_frag_queue() {
    ...
insert_error:
	if (err == IPFRAG_DUP) {
		SKB_DR_SET(reason, DUP_FRAG);
		err = -EINVAL;
		goto err;
	}
	...
discard_qp:
	inet_frag_kill(&qp->q, refs);
	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
err:
	kfree_skb_reason(skb, reason);
    ...
}

ip6_frag_queue() in net/ipv6/reassembly.c follows the same pattern.

The new-queue path has the same gap. When frag_memcg_charge() fails in
inet_frag_alloc(), inet_frag_create() returns NULL without setting
*reason, and ip_defrag() frees the skb as NOT_SPECIFIED.

Killing the queue on IPFRAG_NOMEM is described in the commit message, and
nf_ct_frag6_queue() does the same. lowpan_frag_queue() only frees the skb
for all insertion errors, and that predates this patch. What remains is
the drop reason.

The existing per-netns limit in inet_frag_find() reports
SKB_DROP_REASON_FRAG_MEM_LIMIT. Could the memcg failures use that reason,
or a new one?

>  		fragrun_create(q, skb);  /* First fragment. */
> -	else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {
> +	} else if (FRAG_CB(last)->ip_defrag_offset + last->len < end) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213081138.2237272-1-flashhhhha%40gmail.com
