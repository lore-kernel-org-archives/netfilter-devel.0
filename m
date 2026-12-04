Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403901;
	b=vsqM/PEBS2Ck94Y2MBk5aGhVniAIVecAskBuXfWMPjpsok5C0YrVM/++aFbiXxIX+038
	 u8yZZollAiMsnFIblIb/6lcxPHrAtT/K3H2Q3aD6LnLTtupHXkEox7niKJosZwvLgpjlv
	 kpIruyY26eSnIm6FFx854DZ5jTjBAhd4kBnaAMCQlkFnSSOMRnS2gAhssKLF0D/AFyKSC
	 NTCCIe+/IklP1Q5qTfJrlqFP2zPLGZvro1rNg38WEGMNH3F0ivLDKZjX7af25VOUBotkG
	 t8S2vW6h1rfkYpTVg3eUp28jbEo5PUgjXGqulBtfjXA9xkUgBcNsVYE0PTkaYphsRww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403901;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LcNSLKC3UOX1O6Br45RbyOM/+VsFCgGZHqQjlbnbcjw=;
	b=BeNVozvD5xKZmaembC7iTXEQ8KHhcWEBkQt/Gx1vbWwCMXVu8MYK3mwgkJ2kTl0bb7hC
	 1tLHygnTppLDl7nQkndoLLzub925DGc3kk/oXt5nYJUoE7wZ0wMrX3AK/8X7jcnRjSL7l
	 q/rhPIVXvkvfRqSiONoeGPIsk2cdh0WR1Uf1ECkxV5xv1SLGDcBfySQDh8p8P185bKxU7
	 6nYsGc1g4oNy+TdnX+7nEC0bSvVrfx+r1663V+6x8w/IVfal3w893TIlHgqHBqTOumgHv
	 B7fsB/mZ35eZiM0OPZ3eisl23wxU+n7kUPhtKG0oz3nlI2rdrEkR6bJH+yT75t94zUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeCt6nDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28C6606A335;
	Fri,  4 Dec 2026 17:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeCt6nDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9271F0093A;
	Fri,  4 Dec 2026 17:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403900;
	bh=LcNSLKC3UOX1O6Br45RbyOM/+VsFCgGZHqQjlbnbcjw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WeCt6nDanirjzGeB8XTT07BZ9KP+v3xehLEZRncBf/rpLSnN91VP/StKGcQRgjrTa
	 kuqVmR+Sia/KrLxzCfNu8Zqr0Zmoyh7H7KPVyFY0k3d8Z15niRgQtyW8OF8dBzcvVQ
	 kwmXS3/bXFQfGvZTXP5J3OPJFUh9GEGmGDtTFNZW4mYhPjrDFXZ5oKZJk4HtxPn4xf
	 CheuMjwiGCpXo9OFLMDp2liCi/EcjLlOEhh9QDtnkvjqRhBAZ/ma4/QlnnhFeDrEcT
	 N8BiGu1jZ1ulmZ49J3qAaa+NHROsfjfQ3aR2BPzQ2a8dVzFfL2/hUQLSsAkX9Gl5Vf
	 R7CLP+3TGiIPw==
Date: Fri, 4 Dec 2026 17:04:52 +0000
From: Simon Horman <horms@kernel.org>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>, David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	mptcp@lists.linux.dev, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: Re: [PATCH net-next v1 3/6] ipv4: raw: do not use
 skb_header_pointer() in icmp_filter()
Message-ID: <20261204170452.GB192805@horms.kernel.org>
References: <20261124130631.1886963-1-xuanqiang.luo@linux.dev>
 <20261124130631.1886963-4-xuanqiang.luo@linux.dev>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124130631.1886963-4-xuanqiang.luo@linux.dev>

On Tue, Nov 24, 2026 at 10:06:28PM +0900, Xuanqiang Luo wrote:

...

> @@ -166,10 +164,10 @@ static int icmp_filter(const struct sock *sk, const struct sk_buff *skb)
>   * RFC 1122: SHOULD pass TOS value up to the transport layer.
>   * -> It does. And not only TOS, but all IP header.
>   */
> -static int raw_v4_input(struct net *net, struct sk_buff *skb,
> -			const struct iphdr *iph, int hash)
> +static int raw_v4_input(struct net *net, struct sk_buff *skb, int hash)
>  {
>  	int sdif = inet_sdif(skb);
> +	const struct iphdr *iph;
>  	struct hlist_head *hlist;
>  	int dif = inet_iif(skb);
>  	int delivered = 0;

nit: If you have to respin this patchset for some other reason then
     please preserve reverse xmas tree - longest line to shortest - order
     for local variable declarations.

> @@ -178,13 +176,19 @@ static int raw_v4_input(struct net *net, struct sk_buff *skb,
>  	hlist = &raw_v4_hashinfo.ht[hash];
>  	rcu_read_lock();
>  	sk_for_each_rcu(sk, hlist) {
> +		iph = ip_hdr(skb);

FWIIW, I would lean towards declaring iph in this scope.

>  		if (!raw_v4_match(net, sk, iph->protocol,
>  				  iph->saddr, iph->daddr, dif, sdif))
>  			continue;
>  
>  		delivered = 1;
> -		if ((iph->protocol != IPPROTO_ICMP || !icmp_filter(sk, skb)) &&
> -		    ip_mc_sf_allow(sk, iph->daddr, iph->saddr,
> +		if (iph->protocol == IPPROTO_ICMP) {
> +			if (icmp_filter(sk, skb))
> +				continue;
> +			/* icmp_filter() might have changed skb->head. */
> +			iph = ip_hdr(skb);
> +		}
> +		if (ip_mc_sf_allow(sk, iph->daddr, iph->saddr,
>  				   skb->dev->ifindex, sdif)) {
>  			struct sk_buff *clone;
>  
> @@ -208,8 +212,7 @@ int raw_local_deliver(struct sk_buff *skb, int protocol)
>  {
>  	struct net *net = dev_net(skb->dev);
>  
> -	return raw_v4_input(net, skb, ip_hdr(skb),
> -			    raw_hashfunc(net, protocol));
> +	return raw_v4_input(net, skb, raw_hashfunc(net, protocol));
>  }
>  
>  static void raw_err(struct sock *sk, struct sk_buff *skb, u32 info)
> -- 
> 2.43.0
> 
