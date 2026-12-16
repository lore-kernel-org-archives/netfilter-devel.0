Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440540;
	b=YHnwSNQaHDPvgYrSBpKQ6uNic1AUxvlQdyu70Kqa2pksvQVBR6kt+bSRN6t4kipUiEG7
	 ertruFBCtJKsIR1BYKVkF3n0EhZ612dLQfUlXakWrvKoQntY/HgycJe40jU2xdiMKgJPk
	 eq7JlBV3qPpJezozA9MZB4IYNdOMj0rQWfEx75XfQtngbvFK3cNJSN9rmU7y/J3U0IoCU
	 5jrLtfTQPXe6ogL6ffWXLeDdAAgDOCvdwyBv6gLv40Tz8qBrvclq7+Vxztpvntj2SljdN
	 mC84tvFHALByrK6irNhbQixHTTg/qKwsw9rJ7+Vd0ezgPxUiKzd1rMkVoj0moq3PMOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440540;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tDTHA0tVqYfex35dWhT6sqG6NK7XX3QWEq5vW2nmUDw=;
	b=cnUlA+5MPjfNXQpKICX5q1HE0CCS8pjs1QCCqfM7H0DAHw8WO30Ui+PQzDI0+ws4nbwV
	 BMW3G/bGb0GF4yNtmr2AvI0zSBaOnI2Cu8lcLbodoSU8v1SsToV5h4VzkeMFUaOFGQRt1
	 OylXFVnjYcyNo78R0kmpBLIKOQE/ASd73ffa1Uiz6Ew1H71cduzNh4mtdvXY2Qy0zXs25
	 V2tSHrTYukfjUUZ5XsEXd4/Yk35JgjjkBzZoY9/XPYYvv3GhHcnJ+0RZGR5s8mmI58BFc
	 j51APqOwQStKEbZALdRzJSc5EOhsBFQ0CKuO90A3S+R42E62MgXBVmyY/fkiXgsOq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcpCeBRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A21606A327;
	Wed, 16 Dec 2026 17:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcpCeBRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51A21F0156C;
	Wed, 16 Dec 2026 17:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440539;
	bh=tDTHA0tVqYfex35dWhT6sqG6NK7XX3QWEq5vW2nmUDw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gcpCeBRSxp+6/Ke1tjV7YmyXMV0hiDAWghD5Kx3jeSx5tKoJQDbDRPJjqyDOnAlTs
	 Z8G5qfpZigeQf5av9LixQ9EKZt5htzJJ7++8sy33m/Tjch7BsGZUOWE2GikXWQRC+S
	 HSgTa2sRD1J0ygVjcJyp0JMr6ZtCiJRY1BdL+OoEc/02loDYQWpMIzeep7knmBcNHr
	 ZDB5rQkASoQZph9BSct9S8aKs79DFolWYHrkr+sgmVk9eFWti9Wbn9LIok0kH4lVr0
	 RHU9vWSMKcn8G6iA06+OmIacF45PhvuhN0Sdz9SCgd6/sCKCItHn0xQ2xvUvWud9el
	 eiAu6Le/3C0fA==
Subject:
 Re: [PATCH net-next v2 2/6] ipv4: avoid a stack canary in ip_finish_output2()
From: netdev-bot+sashiko@kernel.org
To: xuanqiang.luo@linux.dev
Cc: netdev@vger.kernel.org, horms@kernel.org, david.laight.linux@gmail.com,
 gang.yan@linux.dev, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 john.fastabend@gmail.com, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, matttbe@kernel.org, martineau@kernel.org,
 geliang@kernel.org, dsahern@kernel.org, idosch@nvidia.com, sdf@fomichev.me,
 ncardwell@google.com, kuniyu@google.com, pablo@netfilter.org, fw@strlen.de,
 phil@nwl.cc, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 mptcp@lists.linux.dev, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, luoxuanqiang@kylinos.cn
Date: Wed, 16 Dec 2026 17:02:17 +0000
Message-ID: <179744053738.3136.4752608148687368101@kernel.org>
In-Reply-To: <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
References: <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ipv4: ip_neigh_gw4() passes mutable &rt->rt_gw4 to
  __neigh_create()

--

> diff --git a/include/net/route.h b/include/net/route.h
> --- a/include/net/route.h
> +++ b/include/net/route.h
> @@ -406,15 +406,15 @@ static inline int ip4_dst_hoplimit(const struct dst_entry *dst)
>  }
>  
>  static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
> -					     __be32 daddr)
> +					     const __be32 *daddr)
>  {
>  	struct neighbour *neigh;
>  
> -	neigh = __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
> +	neigh = __ipv4_neigh_lookup_noref(dev, (__force u32)*daddr);
>  	if (unlikely(!neigh)) {
>  		struct neigh_table *tbl = arp_table(dev_net(dev));
>  
> -		neigh = __neigh_create(tbl, &daddr, dev, false);
> +		neigh = __neigh_create(tbl, daddr, dev, false);
>  	}
>  
>  	return neigh;

[Severity: Medium]
With this change ip_neigh_gw4() no longer works on a private copy of
the gateway. For the route cases (ip_neigh_for_gw(),
ipv4_dst_neigh_lookup() and nf_flow_queue_xmit4()) daddr now points at
rt->rt_gw4 of a live, RCU-visible rtable. That pointer is dereferenced
once for __ipv4_neigh_lookup_noref() and then handed on to
__neigh_create(). There, ___neigh_create() reads it again in
trace_neigh_create() and in memcpy(n->primary_key, pkey, key_len).

rt->rt_gw4 is not stable for these readers, though. On an ICMP
redirect, __ip_do_redirect() -> update_or_create_fnhe() calls
fill_route_from_fnhe() on the cached fnhe->fnhe_rth_input and
fnhe->fnhe_rth_output routes. That rewrites rt->rt_gw4 in place under
fnhe_lock, while ip_finish_output2() and friends only hold
rcu_read_lock().

Before this patch the gateway was loaded once into the by-value
argument, so the lookup key and the key stored in the new neighbour
were always the same value. Now a redirect landing between the lookup
miss and the memcpy() can make the entry created differ from the one
that was looked up.

key_len is not a compile time constant, so the memcpy() is also not
guaranteed to copy the four bytes in one access. A torn address that
matches neither the old nor the new gateway could then pass the
memcmp() duplicate check and be inserted into arp_tbl. The change also
turns one racy load of rt_gw4 into several, which KCSAN is likely to
report.

The commit message says all callers keep the address in an object that
is not on their stack. That does not make the address stable for the
duration of the call.

Could the slow path be moved into a noinline helper that takes the
address by value instead? The fast path would still have no addressable
local, and __neigh_create() would keep working on a private copy. Or is
there something that prevents the in-place rt_gw4 update from racing
here that I am missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214020143.1677305-1-xuanqiang.luo%40linux.dev
