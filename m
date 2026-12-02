Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204035;
	b=P2TKRAB8Q4I1Wf915m2Je2Jtye3GOjLvLebQ+n2/+sv3rf8Q8NAKf6VlpjJGRM1l2VGI
	 EFd8avOdNKDGTbNyyFUjZs5U7mJ2b8b0lUzpRkk+mo6Z955gMs7o7ogDb3y+5q3unKoee
	 yIKFsPlpDpfdFL1y8gb97Nb9dYEQzZ/sQRq1MF95XJqlGJ/VeiNcMVhiTi1pj6rrqAXrm
	 w+D/MpflVOw6uZqNievtF+3oMjjWP99GElLPy1CwgXgpytL/p0ER76b1uISRotiZNSObi
	 gAswgE7yPZKeIb4GI/O+zjRSEQXKmfOlyWfJ0SEPRyDXfWQmlf782E0ICA4fQWhccdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=v9UJkOHuWVJImWYhWuhrTNX9bu088L3TKOMzqRnZ23g=;
	b=FSM2ilrn8IgzgZB1d+rbRhR7j0uBecIdQQeTNFfFC9CqlBFu99OpWI3d7LkSTdjGjny0
	 iDCFq/vEAfHP78prVqfAohoLzD/BSe6156OGN1y/5AX8RCwW7lUUCGyReTP4r5ge+JZz4
	 Eb4+Ks2IUbmhjlqgJNbMIdq4jPNkzo1ho78ATVkJ28pZrF6niCjMg/wr8ql2rs30tZTZt
	 zeLUdAckn5TVlTvTgweg1kbYv2KJJihwHNwsTaS5ElwoHq4/FhD1ENxiUZIy1sQlTwZde
	 jBpgw2FDgn7Jf17ZkskrAiBHqPET+C4nzcpEdxCN8sO+Fkf0t4C6MOCigjl2dSkyK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OPYv9WQI;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8229606A695
	for <netfilter-devel@vger.kernel.org>; Wed,  2 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8229606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OPYv9WQI
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so99215045e9.2
        for <netfilter-devel@vger.kernel.org>; Wed, 02 Dec 2026 01:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796204032; x=1796808832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9UJkOHuWVJImWYhWuhrTNX9bu088L3TKOMzqRnZ23g=;
        b=OPYv9WQIPGoVYn+wU5D2hI3L+RZURMG4usdQ5YvII5Njg9kBtN/l/0aiNBlZZ5BeRZ
         ds6lB5eatUJkddWF7JiKlji+vlgm2J+lQxnX6X4O3H5DfWsbdugr/JIaoUX9s9WRQC0o
         232WWytCbOQYzxsHxFuvuEQqWzW55s1nQ46gXq4qDZPtr/r6MM2SIL/y7wymZUPlVFCJ
         WzoNKriRIjFln5DCFG08Q184T3Nn66z7+r7gJZq1AqC6A+cOxRGdbMY6WJ+wA3/xTRV4
         yRd5aZAgu/FcoCPfPzbmvUHri4rCRFhmvAS1TSrH/iajc+UhHxWEbNY3/tcE1cm2pitE
         oLYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204032; x=1796808832;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9UJkOHuWVJImWYhWuhrTNX9bu088L3TKOMzqRnZ23g=;
        b=C1ZjfM123DaqnjzwjABj0nfA7ase91+NzV32r6bq0Pmk5voLgugNXNttPXP9pW6KZi
         2ZCHgc+Fwj8VcZBtBrUbr7axHPku5e7ECLw54KaKaiD1rYsReLdVHLQ4rjspRoqOzzjh
         Rkokttst1dbYCjPHQr49h5hBrQ27VF8UEXZT0PTpK3bMCifepgaSq2nTaaLo37Cr4IKI
         R+DeH6wpjyvvAzi+CaiI9R8RN2G/+Q19ZfAIxPTGUNlPviNEBHtv7JdI/EM3FQtT0j/K
         97i+W0ObQRRhLRaeh0wwX6TazTcxrXpYXzQ+KO6GwHOQgN+81EzC3SlYa3snvVTCs0qW
         nE2A==
X-Forwarded-Encrypted: i=1; AL+hErF3d9j8W4bNdX6/3ggD45kwGlbkGsqhJw8Y2PuS3SUYEnz7jPfXFnrK5VwDDKBt5KFTaORMJj1nJ3/LE8NIkdE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nrEIf+WxGlgYKfu7sQQ2lXWBTDzqm0q9uz6yVebS7tCxVfoo2
	w5Jo43wHyz/X5h81owRouvVi6QjQlfbfIdZ5Y0YGEuyMvbfb6GOtW372eycIPepcKzM=
X-Gm-Gg: AZFdTZfIoHjnDJBteqemq/y/P5FLE9hW44t9eP7ikC5hwWZbARcQ2yFTcwGP5Rbgfsp
	buVx61ThS1r3Lf7ornhs9V7ZErc9OZZY4BwcUqXpRZcn/yqR6g7JcxazTKK9U+KHmbmVwprpryv
	XAvPcp08Tj1AS/UZK0Hfk2d5GkyPEAHURXAbILu/8jVlIQFq1hW8vAOfZtJYtpFHM8D9Gy7lUis
	5d07jXWOiaPZic6tD87+Eiq4KStQYR+sHG4NLOcxVEmLEirF6x7vNMQeWnA0oeiE7uC7JgwHUL7
	9/OB4nWCUuvthYnao8j5qS9rhQZ5Tqa+1JYP/xrQq6+B7XGJX8Bpt/I8ESwgsTcs3JRMEysq7Pi
	Zm/JWbf1OzrJhTRbtMDNyhFN6qpwmUIlxGwXEDuNdJBxgHEvSGjmji7D5XOADTzLLn8iDXQYn7h
	0YqYfz0xlN3JrX7QkhdeeQjb44GGwZtNEKzTRwT4EntJxmaauvgDSG1dj2PwpEu+Sqz9+ofDeFD
	s32j7MQfXrvfMcZRpsG8eHiZKgDLi54fM1hpziFjC+jQXXjgRvxQr6MRxEzBtZjdTyD5C+yDman
	HK+KK0wElm8OqrhqlGgmDVqUXUPRz9c7hYSIppQf1juXQKYcSnvHCoNvBw==
X-Received: by 2002:a05:600c:840d:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bb88820cedmr824688675e9.22.1796204031948;
        Wed, 02 Dec 2026 01:33:51 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm2001386595e9.4.2026.12.02.01.33.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:33:51 -0800 (PST)
Message-ID: <5419219c-f8f0-47b6-86ef-403691400eec@blackwall.org>
Date: Wed, 2 Dec 2026 11:33:50 +0200
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 3/6] net: flow_offload: allow drivers to
 validate and invalidate cached paths
Content-Language: en-US, bg
To: Florian Fainelli <florian.fainelli@broadcom.com>, netdev@vger.kernel.org
Cc: bridge@lists.linux.dev, coreteam@netfilter.org, davem@davemloft.net,
 edumazet@kernel.org, fw@strlen.de, horms@kernel.org, idosch@nvidia.com,
 kuba@kernel.org, netfilter-devel@vger.kernel.org, pabeni@redhat.com,
 pablo@netfilter.org, phil@nwl.cc, willemb@google.com
References: <20261201182227.3990791-1-florian.fainelli@broadcom.com>
 <20261201182227.3990791-4-florian.fainelli@broadcom.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261201182227.3990791-4-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 20:22, Florian Fainelli wrote:
> A classifier can lack the mark, DSCP and output-interface context used
> to select its forwarding path. Provide optional owner validation and
> invalidation callbacks so an accelerator can validate the actual cached
> routes and Ethernet peers instead of treating a partial FIB lookup as
> proof that a software path is stale.
> 
> Retain direct-path dst references for validating hardware consumers.
> Mark references held only for that purpose so packet lookup and GC keep
> their existing route-validation policy. Validate without creating a
> neighbour, and report missing or unsupported context as unavailable. For
> untagged bridge paths, resolve the bridge neighbour through the FDB and
> compare the physical transmit port. Return the reverse cached peer MAC
> when requested, so ingress guards use the owner's authoritative peer.
> Allow the bridge STP accessor under either RTNL or RCU for flow workers.
> 
> Notify forwarding caches before FDB movement or deletion and after
> publication, including administrative dynamic entries hidden from
> switchdev. Track a generation per network namespace for flows traversing
> a bridge, sampled before path construction. Reject stale construction,
> packet lookup, GC and hardware admission. This also retires software-
> only and hardware-capacity fallback owners after a client moves, without
> walking flowtables while bridge learning holds its locks. Non-bridge
> flows keep their existing semantics.
> 
> Invalidation marks the owning connection for teardown. Owners retain the
> cookie through an RCU grace period after DESTROY; drivers stop calling
> back when their rules are destroyed. Conntrack ownership remains held
> until asynchronous deletion has completed.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
> Changes in v2:
>    - Validate the owner's cached route and neighbour without allocating
>      entries; missing context is unavailable validation rather than proof of
>      a stale software path.
>    - Resolve untagged bridge neighbours through the FDB and return the
>      authoritative reverse peer MAC for ingress guards. Permit the bridge
>      STP accessor under RCU as well as RTNL.
>    - Notify forwarding caches around FDB mutation and publication. Track a
>      per-network-namespace generation for bridge paths so software-only and
>      capacity-fallback owners also retire on moves, deletion and aging.
>      Preserve non-bridge cache semantics.
> 
>   include/net/flow_offload.h            |  14 +++
>   include/net/netevent.h                |   1 +
>   include/net/netfilter/nf_flow_table.h |  13 ++-
>   include/net/netns/flow_table.h        |   3 +
>   net/bridge/br_fdb.c                   |  26 ++++-
>   net/bridge/br_stp.c                   |   7 +-
>   net/netfilter/nf_flow_table_core.c    |  57 ++++++++++-
>   net/netfilter/nf_flow_table_offload.c | 139 ++++++++++++++++++++++++++
>   net/netfilter/nf_flow_table_path.c    |   8 ++
>   net/netfilter/nft_flow_offload.c      |   6 +-
>   10 files changed, 257 insertions(+), 17 deletions(-)
> 


In general I'm not a fan of sprinkling a new notification around the bridge,
I've left a few comments and a potential alternative that is more contained, but
at the very least if a new notification mechanism is at all needed (which I'm yet
not convinced of) I think the scope should be per-bridge instead of netns-global.
As it stands any FDB change in the netns (learning, aging) invalidates
all bridged flows, including software only flowtables.

More below.

> diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
> index 70a02ee143080..ab5c0677debb4 100644
> --- a/include/net/flow_offload.h
> +++ b/include/net/flow_offload.h
> @@ -697,6 +697,20 @@ struct flow_cls_offload {
>   	bool use_act_stats;
>   	unsigned long cookie;
>   	struct flow_rule *rule;
> +	/* Optional owner notification when a rule no longer represents the path.
> +	 * Call under RCU; the owner retains the cookie and callback until a
> +	 * grace period after DESTROY. Drivers must stop new calls at DESTROY.
> +	 * The callback must not sleep or call back into the offload driver.
> +	 */
> +	void (*invalidate)(unsigned long cookie);
> +	/* Optional cached-path validation, called under RCU during REPLACE.
> +	 * Return 0 for a valid path, -ESTALE for a demonstrably stale path,
> +	 * or -EOPNOTSUPP when validation is unavailable. Do not sleep or
> +	 * call back into the driver. The callback does not invalidate its owner.
> +	 * If ingress_mac is non-NULL, also return the peer MAC from the cached
> +	 * reverse Ethernet path, or -EOPNOTSUPP if it is unavailable.
> +	 */
> +	int (*validate)(unsigned long cookie, u8 *ingress_mac);
>   	struct flow_stats stats;
>   	u32 classid;
>   };
> diff --git a/include/net/netevent.h b/include/net/netevent.h
> index 1be3757a8b7f0..68258accc9eab 100644
> --- a/include/net/netevent.h
> +++ b/include/net/netevent.h
> @@ -30,6 +30,7 @@ enum netevent_notif_type {
>   	NETEVENT_IPV4_MPATH_HASH_UPDATE, /* arg is struct net ptr */
>   	NETEVENT_IPV6_MPATH_HASH_UPDATE, /* arg is struct net ptr */
>   	NETEVENT_IPV4_FWD_UPDATE_PRIORITY_UPDATE, /* arg is struct net ptr */
> +	NETEVENT_BRIDGE_FDB_UPDATE, /* arg is the bridge net_device ptr */
>   };

The netevent chain is global and shared by all event types so each fdb
change now walks every registered netevent listener (mlx5 representors,
mlxsw, cxgb4, rdma cm and so on) from the learning path in softirq and
under br->hash_lock. The event carries no information about the entry,
so it is only usable as a gen bump for this one consumer.

Could the bridge keep the generation itself or could the flowtable
revalidate the bridge hop per flow instead of adding a global event?

nf_flow_offload_bridge_path added later in this patch already resolves
the current FDB port through dev_fill_forward_path under RCU and
compares it with tuple->out.ifidx. Could that same per flow check be run
from nf_flow_offload_gc_step for NF_FLOW_BRIDGE flows? That would only
retire the flows whose entry actually moved or disappeared, needs no
bridge changes and the staleness window would be the GC interval which
hardware flows already have with this patch.


In case the event stays could it at least be gated by a static key that the
flowtable enables only while a flowtable exists so systems without
flowtables do not pay for it?

>   
>   int register_netevent_notifier(struct notifier_block *nb);
> diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
> index 5b22d31cb1407..c9dcd9bc8d3d3 100644
> --- a/include/net/netfilter/nf_flow_table.h
> +++ b/include/net/netfilter/nf_flow_table.h
> @@ -154,7 +154,8 @@ struct flow_offload_tuple {
>   					encap_num:2,
>   					needs_gso_segment:1,
>   					tun_num:2,
> -					in_vlan_ingress:2;
> +					in_vlan_ingress:2,
> +					dst_validation_only:1;
>   	u16				mtu;
>   	u32				dst_cookie;
>   	struct dst_entry		*dst_cache;
> @@ -190,6 +191,7 @@ enum nf_flow_flags {
>   	NF_FLOW_HW_DEAD,
>   	NF_FLOW_HW_BIDIRECTIONAL,
>   	NF_FLOW_HW_ESTABLISHED,
> +	NF_FLOW_BRIDGE,
>   };
>   
>   enum flow_offload_type {
> @@ -203,6 +205,7 @@ struct flow_offload {
>   	unsigned long				flags;
>   	u16					type;
>   	u32					timeout;
> +	u32					bridge_genid;
>   	struct rcu_head				rcu_head;
>   };
>   
> @@ -210,6 +213,7 @@ struct flow_offload {
>   #define nf_flowtable_time_stamp	(u32)jiffies
>   
>   unsigned long flow_offload_get_timeout(struct flow_offload *flow);
> +bool nf_flow_bridge_stale(const struct flow_offload *flow);
>   
>   static inline __s32 nf_flow_timeout_delta(unsigned int timeout)
>   {
> @@ -217,6 +221,8 @@ static inline __s32 nf_flow_timeout_delta(unsigned int timeout)
>   }
>   
>   struct nf_flow_route {
> +	u32 bridge_genid;
> +	bool uses_bridge;
>   	struct {
>   		struct dst_entry		*dst;
>   		struct {
> @@ -305,7 +311,7 @@ nf_flow_table_offload_del_cb(struct nf_flowtable *flow_table,
>   }
>   
>   void flow_offload_route_init(struct flow_offload *flow,
> -			     struct nf_flow_route *route);
> +			     struct nf_flow_route *route, bool keep_dst);
>   
>   int flow_offload_add(struct nf_flowtable *flow_table, struct flow_offload *flow);
>   void flow_offload_refresh(struct nf_flowtable *flow_table,
> @@ -313,7 +319,8 @@ void flow_offload_refresh(struct nf_flowtable *flow_table,
>   
>   static inline bool nf_flow_dst_check(struct flow_offload_tuple *tuple)
>   {
> -	if (!tuple->dst_cache)
> +	/* A driver-only reference must not change direct-path/GC semantics. */
> +	if (!tuple->dst_cache || tuple->dst_validation_only)
>   		return true;
>   
>   	return dst_check(tuple->dst_cache, tuple->dst_cookie);
> diff --git a/include/net/netns/flow_table.h b/include/net/netns/flow_table.h
> index 1c5fc657e2675..b286b23116ac1 100644
> --- a/include/net/netns/flow_table.h
> +++ b/include/net/netns/flow_table.h
> @@ -2,6 +2,8 @@
>   #ifndef __NETNS_FLOW_TABLE_H
>   #define __NETNS_FLOW_TABLE_H
>   
> +#include <linux/atomic.h>
> +
>   struct nf_flow_table_stat {
>   	unsigned int count_wq_add;
>   	unsigned int count_wq_del;
> @@ -10,5 +12,6 @@ struct nf_flow_table_stat {
>   
>   struct netns_ft {
>   	struct nf_flow_table_stat __percpu *stat;
> +	atomic_t bridge_genid;
>   };
>   #endif
> diff --git a/net/bridge/br_fdb.c b/net/bridge/br_fdb.c
> index b601245ad9239..922c34fdfecd4 100644
> --- a/net/bridge/br_fdb.c
> +++ b/net/bridge/br_fdb.c
> @@ -20,6 +20,7 @@
>   #include <linux/atomic.h>
>   #include <linux/unaligned.h>
>   #include <linux/if_vlan.h>
> +#include <net/netevent.h>
>   #include <net/switchdev.h>
>   #include <trace/events/bridge.h>
>   #include "br_private.h"
> @@ -174,6 +175,15 @@ static inline size_t fdb_nlmsg_size(void)
>   		+ nla_total_size(sizeof(u8)); /* NFEA_ACTIVITY_NOTIFY */
>   }
>   
> +/* Forwarding caches must also observe FDB changes which are intentionally
> + * hidden from switchdev, such as software-only administrative entries.
> + * Notify before changing an existing destination and after publication.
> + */
> +static void fdb_notify_cache(struct net_bridge *br)
> +{
> +	call_netevent_notifiers(NETEVENT_BRIDGE_FDB_UPDATE, br->dev);
> +}
> +
>   static void fdb_notify(struct net_bridge *br,
>   		       const struct net_bridge_fdb_entry *fdb, int type,
>   		       bool swdev_notify)
> @@ -182,6 +192,7 @@ static void fdb_notify(struct net_bridge *br,
>   	struct sk_buff *skb;
>   	int err = -ENOBUFS;
>   
> +	fdb_notify_cache(br);
>   	if (swdev_notify)
>   		br_switchdev_fdb_notify(br, fdb, type);
>   
> @@ -315,6 +326,7 @@ static void fdb_del_hw_addr(struct net_bridge *br, const unsigned char *addr)
>   static void fdb_delete(struct net_bridge *br, struct net_bridge_fdb_entry *f,
>   		       bool swdev_notify)
>   {
> +	fdb_notify_cache(br);
>   	trace_fdb_delete(br, f, br_fdb_dst_port(f));

fdb_delete already ends with fdb_notify(br, f, RTM_DELNEIGH),
which now also calls fdb_notify_cache so each deletion bumps the
generation twice.

>   
>   	if (test_bit(BR_FDB_STATIC, &f->flags))
> @@ -350,8 +362,10 @@ static void fdb_delete_local(struct net_bridge *br,
>   		vg = nbp_vlan_group(op);
>   		if (op != p && ether_addr_equal(op->dev->dev_addr, addr) &&
>   		    (!vid || br_vlan_find(vg, vid))) {
> +			fdb_notify_cache(br);
>   			br_fdb_dst_write(f, br_port_to_dst(op));
>   			clear_bit(BR_FDB_ADDED_BY_USER, &f->flags);
> +			fdb_notify_cache(br);
>   			return;
>   		}
>   	}
> @@ -361,8 +375,10 @@ static void fdb_delete_local(struct net_bridge *br,
>   	/* Maybe bridge device has same hw addr? */
>   	if (p && ether_addr_equal(br->dev->dev_addr, addr) &&
>   	    (!vid || (v && br_vlan_should_use(v)))) {
> +		fdb_notify_cache(br);
>   		br_fdb_dst_write(f, br_port_to_dst(NULL));
>   		clear_bit(BR_FDB_ADDED_BY_USER, &f->flags);
> +		fdb_notify_cache(br);
>   		return;
>   	}
>   
> @@ -409,6 +425,7 @@ static struct net_bridge_fdb_entry *fdb_create(struct net_bridge *br,
>   		return NULL;
>   
>   	memcpy(fdb->key.addr.addr, addr, ETH_ALEN);
> +	fdb_notify_cache(br);
>   	br_fdb_dst_write(fdb, dst);

The entry isn't published yet at this point so nothing can have
resolved a path through it. Is this notification needed at all?
All callers of fdb_create follow it with fdb_notify which bumps
the generation again.

>   	fdb->key.vlan_id = vid;
>   	fdb->flags = flags;
> @@ -1030,6 +1047,7 @@ static void __fdb_update(struct net_bridge *br,
>   		      !test_bit(BR_FDB_STICKY, &fdb->flags)))) {
>   		if (source != old_port) {
>   			br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH);
> +			fdb_notify_cache(br);
>   			br_fdb_dst_write(fdb, dst);
>   			fdb_modified = true;
>   			/* take over HW learned entry */
> @@ -1194,7 +1212,7 @@ static bool fdb_handle_notify(struct net_bridge_fdb_entry *fdb, u8 notify)
>   	return modified;
>   }
>   
> -static bool fdb_update_dst(struct net_bridge_fdb_entry *fdb,
> +static bool fdb_update_dst(struct net_bridge *br, struct net_bridge_fdb_entry *fdb,
>   			   struct net_bridge_dst old_dst,
>   			   struct net_bridge_dst dst)
>   {
> @@ -1205,7 +1223,7 @@ static bool fdb_update_dst(struct net_bridge_fdb_entry *fdb,
>   		br_fdb_dst_replace(fdb, old_dst, dst);
>   		return false;
>   	}
> -
> +	fdb_notify_cache(br);
>   	br_fdb_dst_write(fdb, dst);
>   	return true;
>   }
> @@ -1263,7 +1281,7 @@ static int fdb_add_entry(struct net_bridge *br, struct net_bridge_dst dst,
>   			return -EEXIST;
>   
>   		old_dst = br_fdb_dst_read(fdb);
> -		modified = fdb_update_dst(fdb, old_dst, dst);
> +		modified = fdb_update_dst(br, fdb, old_dst, dst);
>   
>   		set_bit(BR_FDB_ADDED_BY_USER, &fdb->flags);
>   		if (test_and_clear_bit(BR_FDB_DYNAMIC_LEARNED, &fdb->flags))
> @@ -1644,7 +1662,7 @@ int br_fdb_external_learn_add(struct net_bridge *br, struct net_bridge_port *p,
>   
>   		WRITE_ONCE(fdb->updated, jiffies);
>   
> -		modified = fdb_update_dst(fdb, old_dst, dst);
> +		modified = fdb_update_dst(br, fdb, old_dst, dst);
>   
>   		if (test_and_set_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags)) {
>   			/* Refresh entry */
> diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
> index c7e7e924f1557..5717bf33c2667 100644
> --- a/net/bridge/br_stp.c
> +++ b/net/bridge/br_stp.c
> @@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
>   	}
>   }
>   
> +/* Caller holds RTNL or RCU. */
>   u8 br_port_get_stp_state(const struct net_device *dev)
>   {
>   	struct net_bridge_port *p;
>   
> -	ASSERT_RTNL();
> -
> -	p = br_port_get_rtnl(dev);
> +	p = br_port_get_rtnl_rcu(dev);
>   	if (!p)
>   		return BR_STATE_DISABLED;
>   
> -	return p->state;
> +	return READ_ONCE(p->state);
>   }

Nothing in this patch calls br_port_get_stp_state under rcu. Could
this go into the patch that adds the RCU user, or a separate bridge
patch?

Also br_set_state still writes the state with a plain store instead of
WRITE_ONCE.


The patch changes the bridge, netevent, the flow_offload API and the netfilter
flowtable at once. Could it be split so the bridge and netevent parts can be
reviewed on their own?

Cheers,
  Nik

