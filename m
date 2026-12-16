Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444722;
	b=NcSIldqdvlfuWDMvPC2SGWiAEA6R1w4JLt5PoVd5XvUHSxs8krBVaxu2CT3uxDV+lJps
	 ozTf7X++8mMGe1Z6MXvAeyTeKDiP2AzvZZxy64BSozbDBy4FgCLOosZ8vzF4YWgex28Zc
	 pwGi5Ecg4AcoQzUr8QJgUEM8goFEr7/cYvIWZpk81XhxFoD5v7Ap06dMIg2pgRbbymDnS
	 uvRRtkmZQ+mPLGeIn1rHGR57i/xGecr55R6LpAkuUJZCzpXNS50GYA0znxNj4WSPgR4GV
	 hJj0okdGbu/SWNRgBPE0goQDoLkwdp+qL/NXkeMBpQ5LaFNQ2MsduQsqYHpXW5Nk1eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444722;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5/VSz1bcX4hj2RilbisY4yZ01jN6+L2Q1BvUvKkE6Q=;
	b=q4EhKnOfX7Ey8P9Q08t3yMesv+u8cHhCMjHEBKStmfVP8iX/wx99hmN+dkEWbV82Gact
	 RsOdsdcXj26WTg1+m78X9EyzlZ6sFKu3ip+uorB8m2LFYVk/kBR3rknUzfJAXl4OTLE4N
	 l3x5ZfHHfavPMsO7CYgdaXiBB4RR1y4d+9hHv00MGg9Y3d+g2O0+AeOvuNxJ2XLa3cbj7
	 G9ZTcE806d1RcWY2SNTb64IsXAuEDUoltPvIwnlLhQO8jzNihQP5Av3t1Xtj0G0xgVE8u
	 6oYWztoIm24NsgIRNBBpmYqSsC+kkC2dfRUUGXQ3hykA1Khah3Su231TdW09FSMDz6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMd3sd2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96225606A6A7
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 18:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMd3sd2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35CD31F01570
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 18:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444722;
	bh=D5/VSz1bcX4hj2RilbisY4yZ01jN6+L2Q1BvUvKkE6Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QMd3sd2nwgUOiMkp+GWhyBI1NtrRHFwQshtXLNhaQHYHkvu3M/3BTWpl/1XmOsdDU
	 ZbMPVoVJ1X+i8mnVySreZWy5kEGQYzKRmPla8n/eU8q+GU8W5R4FYTeTaiyjTlJS25
	 mowY2ZKC1QdRbKa5M2ZUMJs+6BMbM3wLfwSoQODavQZiSnuAqLN/pJOQ22BQjfqUMM
	 AX5A09FVEA4SqXMUoQcE5O0zoqSAhpeaIB7ctTuc1hlNyaueE9pmplbJHL8QeULGhB
	 ebnRuMR6YiAhXPC1Gd0MV/d8FUgOc9Kwp3Nrg6ddSZelpCTM2wdRXMln0DcEAvojmN
	 c7ET/V4FJUAbA==
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8629ef8613aso907813a34.3
        for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 10:12:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLolUWwtY1DXkNwlKuNn97qaK+IY6Rk6ca1iJFIjZfAoFWjyuc/wyc14PcPsQ4k0WrdYB/Ns6bpTRTnl4jN7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9CZ4ovxuqM+CrWPiHNDfx9OzJuQg9p9UqLYvXrYTTsoE2Xcdx
	KrcxwToeYbPg3eaTibHDAaDvGtxxL9ofh2bZUS3iaNlhbNZv1jePaqYZ6M3qYH7C2lbiEeLTOol
	CAJAzhwtRqF7ZqgeWrISoISSvJylYzbs=
X-Received: by 2002:a05:6820:1f13:b0:71c:b9ea:632a with SMTP id
 006d021491bc7-71f6bd185bamr2646755eaf.71.1797444721389; Wed, 16 Dec 2026
 10:12:01 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214020143.1677305-1-xuanqiang.luo@linux.dev> <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
In-Reply-To: <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 19:11:50 +0100
X-Gmail-Original-Message-ID: <CAL4Wiiqwnv0wz5kFkaSm9=HQNC8-rkbvuFg5DtdkeFCsf9nASQ@mail.gmail.com>
X-Gm-Features: Aa3M54pHcshdPOBDUhrcnqNDTjuy7FwB7moN3ZHEUQIGaAXchKh-exRt_LV7YkI
Message-ID: <CAL4Wiiqwnv0wz5kFkaSm9=HQNC8-rkbvuFg5DtdkeFCsf9nASQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 2/6] ipv4: avoid a stack canary in ip_finish_output2()
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	David Laight <david.laight.linux@gmail.com>, Gang Yan <gang.yan@linux.dev>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 03:03, Xuanqiang Luo <xuanqiang.luo@linux.=
dev> a =C3=A9crit :
>
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> ip_neigh_gw4() passes the address of its by-value @daddr argument to
> __neigh_create() when the lockless lookup finds no neighbour.
>
> Once inlined, this forces a stack canary (CONFIG_STACKPROTECTOR_STRONG=3D=
y)
> into its callers, ip_finish_output2() being the one in the transmit path
> of every IPv4 packet, although creating a neighbour is rare compared to
> finding one.
>
> Change ip_neigh_gw4() to take a pointer to the address, like
> ip_neigh_gw6(). All callers have the address in the route, in the packet,
> in static storage or in another object that is not on their stack.
>
> Call it only once in ip_neigh_for_gw() and ipv4_dst_neigh_lookup(), so
> that the lookup and the creation are no longer inlined twice there.
>
> Change the type of ipv4_nh in struct bpf_nh_params to __be32, since its
> address is now given to ip_neigh_gw4().
>
> Note that skb_do_redirect() and nf_flow_offload_ip_hook() still need a
> canary for other reasons.
>
> $ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
> add/remove: 0/0 grow/shrink: 1/5 up/down: 3/-769 (-766)
> Function                                     old     new   delta
> nf_flow_offload_ip_hook                     2065    2068      +3
> ip_do_fragment                              1441    1425     -16
> skb_do_redirect                             4529    4446     -83
> ipv4_dst_neigh_lookup                        684     587     -97
> vrf_finish_output                           1614    1345    -269
> ip_finish_output2                           1775    1471    -304
> Total: Before=3D24077656, After=3D24076890, chg -0.00%
>
> Reviewed-by: Simon Horman <horms@kernel.org>
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> ---
>  include/linux/filter.h           |  2 +-
>  include/net/route.h              | 16 ++++++++--------
>  net/core/filter.c                |  6 ++++--
>  net/ipv4/route.c                 | 15 +++++++--------
>  net/netfilter/nf_flow_table_ip.c |  4 +++-
>  5 files changed, 23 insertions(+), 20 deletions(-)
>
> diff --git a/include/linux/filter.h b/include/linux/filter.h
> index 84d770aea722..71002d80b91d 100644
> --- a/include/linux/filter.h
> +++ b/include/linux/filter.h
> @@ -871,7 +871,7 @@ struct bpf_skb_data_end {
>  struct bpf_nh_params {
>         u32 nh_family;
>         union {
> -               u32 ipv4_nh;
> +               __be32 ipv4_nh;
>                 struct in6_addr ipv6_nh;
>         };
>  };
> diff --git a/include/net/route.h b/include/net/route.h
> index 3fccd31eb74d..1571e1c6082c 100644
> --- a/include/net/route.h
> +++ b/include/net/route.h
> @@ -406,15 +406,15 @@ static inline int ip4_dst_hoplimit(const struct dst=
_entry *dst)
>  }
>
>  static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
> -                                            __be32 daddr)
> +                                            const __be32 *daddr)
>  {
>         struct neighbour *neigh;
>
> -       neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
> +       neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)*daddr);
>         if (unlikely(!neigh)) {
>                 struct neigh_table *tbl =3D arp_table(dev_net(dev));
>
> -               neigh =3D __neigh_create(tbl, &daddr, dev, false);
> +               neigh =3D __neigh_create(tbl, daddr, dev, false);
>         }

I think Sashiko is right on this one [1].

rt->rt_gw4 can be changed while we only hold rcu_read_lock():
when an ICMP redirect is received, update_or_create_fnhe() calls
fill_route_from_fnhe() on the cached fnhe_rth_input / fnhe_rth_output
routes, and rt->rt_gw4 is overwritten in place, under fnhe_lock.

Before this patch, rt->rt_gw4 was read once, and both the lookup and
___neigh_create() were using this private copy.

After it, ___neigh_create() reads rt->rt_gw4 again, in
trace_neigh_create() and more importantly in

memcpy(n->primary_key, pkey, key_len);

key_len is not a constant, so nothing guarantees a single 4-byte load
here. In theory we could insert in arp_tbl a neighbour for an address
that is neither the old gateway nor the new one.

The window is tiny, but there is no good reason to add this, and a much
smaller patch avoids both the canary and the issue.

Please keep the current ip_neigh_gw4(dev, __be32 daddr) prototype, and
only move the slow path out of line, something like (untested):

/* net/ipv4/arp.c */
struct neighbour *ip_neigh_gw4_create(struct net_device *dev, __be32 daddr)
{
return __neigh_create(arp_table(dev_net(dev)), &daddr, dev, false);
}
EXPORT_SYMBOL(ip_neigh_gw4_create);

/* include/net/route.h */
static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
    __be32 daddr)
{
struct neighbour *neigh;

neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
if (unlikely(!neigh))
neigh =3D ip_neigh_gw4_create(dev, daddr);

return neigh;
}

(The export is needed, ip_neigh_gw4() and ip_neigh_for_gw() are used
from modules.)

The address of @daddr is only taken in the out of line helper, so
ip_finish_output2() and friends no longer need a canary, and the
creation path is no longer duplicated in each caller.

Then there is no need for:

- the static const __be32 in bpf_out_neigh_v4()
- the bpf_nh_params.ipv4_nh type change
- open-coding rt_nexthop() in nf_flow_queue_xmit4()
- the changes in ipv4_dst_neigh_lookup()

Calling ip_neigh_gw4() once in ip_neigh_for_gw() is still fine if this
helps the generated code, but this could be a separate patch.

[1] https://lore.kernel.org/netdev/179744053738.3136.4752608148687368101@ke=
rnel.org/

pw-bot: cr
