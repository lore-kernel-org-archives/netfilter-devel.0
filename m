Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440542;
	b=bZK+i0xiw4YISORLm+oRv14bLcaUCIzH0WSsbCW0Bgs/ejP97GUpDejWtFpJc0tnUdsu
	 5ZEuPM0XRDzIZaOu2oVZO9eE1dlbbLkNDYubq2CPDhPxVX0ZZOHoaFVEdQ63mdi7srIr+
	 1GxYxWdX9uTChVmAysx1mnE/MpmJF55syeuJlF0QXeEY24hTYP4mIv6MgjIGj7GRLB1BQ
	 d8YJ4WXaD5vtspRGFpXpjLBrW3F56yhQtjsW7imtvKmm4kEJ/7BRBR3tHgMH7ML/y6P0i
	 tMJzSBWowSZSLz6OHcsWDxPVy/VAACzk1oSJbMFETNUYm9KnfWdsmCTL5jkrC4yhPKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440542;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0Hh0ZlROdih8NdT1iAUBTX+A4AEwJobkvUvI69sqY3E=;
	b=lDCgSaE+t4ObRKJ/DnT51O16PS6j15BuvCYH4AYjI9yFWdmxdBFSCJZL8G063c261J6w
	 tSRNQhwIk+DWQYcm0jt0VEHsv6yuKnX2246puSQ2gCr7s2/saNjX5NY2Vq7bJsac/KnaF
	 j5sn2xcIajA60itcuql+fFHV6rQ6b79y+BQh2g1k6GvAhf6OTl6LYtL5raY3V9U5OpSqo
	 +YUDcfUOj57WIWJrui2UuTkEPxe7kJGpSpyRtOOFr2yBi52p3AV7s/w0zfFPDWFPQjyV2
	 iNk+ff3TnV02M3QtWL2n6KJfICGEu5HSP0u1q8Kp5L6MQTF9A4G9XB6p5YtTzE6lWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ei0cf7Gv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65215606A329;
	Wed, 16 Dec 2026 17:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ei0cf7Gv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3871F0156E;
	Wed, 16 Dec 2026 17:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440542;
	bh=0Hh0ZlROdih8NdT1iAUBTX+A4AEwJobkvUvI69sqY3E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ei0cf7Gviqqiix+1lNtY1C0R0iORdxmtRyu66bqdneKCCuSbXgskZn665FrNh32nH
	 3YvjrQ6LDuXNwZTGx9Y/xkDGC8hQxCgST0h7BeM8V1m6RykhTkaW+VS6LiEWpmWkaS
	 3LO8Qd5YFLL9gXrDPCh1r0MUV9jue+HcpDxncvq6kHAVv+5/RJjf9yZy5/loWFHKjE
	 7ra2hMOCn05qpp2PbQzMcNYJccXQr73pJ/rCrD20n2nnbXWGfdzS4gKw7K/yw6ZcyO
	 nT5UI3CrdyKh1rlB0EZ9Lc8W6Buo7o/YG5E7BXr1A9dVaqTrcI6mkquGOLNGjaJmo+
	 RHzr6hQoTg0JA==
Subject: Re: [PATCH net-next v2 4/6] net: avoid stack canaries in
 skb_try_coalesce() callers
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
Date: Wed, 16 Dec 2026 17:02:19 +0000
Message-ID: <179744053988.3136.7602669155127945268@kernel.org>
In-Reply-To: <20261214020143.1677305-5-xuanqiang.luo@linux.dev>
References: <20261214020143.1677305-5-xuanqiang.luo@linux.dev>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new kernel-doc for __skb_try_coalesce() in net/core/skbuff.c
  says the function returns its results by value "so that callers do not…

--

net: avoid stack canaries in skb_try_coalesce() callers

This commit renames skb_try_coalesce() to __skb_try_coalesce(). The
renamed function now returns its results by value in a new struct
skb_coalesce_res, and a negative delta_truesize means failure.
skb_try_coalesce() becomes an __always_inline wrapper, so the existing
callers do not change, and the goal is to avoid stack canaries in those
callers.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14e..7b1f559ddd22f 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -1370,8 +1370,39 @@ void __consume_stateless_skb(struct sk_buff *skb);
>  void  __kfree_skb(struct sk_buff *skb);
>  
>  void kfree_skb_partial(struct sk_buff *skb, bool head_stolen);
> -bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
> -		      bool *fragstolen, int *delta_truesize);
> +
> +/* Result of __skb_try_coalesce(). */
> +struct skb_coalesce_res {
> +	int	delta_truesize;	/* negative if not coalesced */
> +	bool	fragstolen;
> +};

[ ... ]

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 07405863676a9..1161793fd8bc3 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6629,24 +6629,27 @@ void kfree_skb_partial(struct sk_buff *skb, bool head_stolen)
>  EXPORT_SYMBOL(kfree_skb_partial);
>  
>  /**
> - * skb_try_coalesce - try to merge skb to prior one
> + * __skb_try_coalesce - try to merge skb to prior one
>   * @to: prior buffer
>   * @from: buffer to add
> - * @fragstolen: pointer to boolean
> - * @delta_truesize: how much more was allocated than was requested
> + *
> + * Helper for skb_try_coalesce(), returning its results by value so that
> + * callers do not need a stack canary.

[Severity: Low]
Does this hold on every architecture? struct skb_coalesce_res is 8 bytes
(an int, a bool and padding). It only comes back in registers on ABIs
such as x86_64, arm64 and riscv, and on x86_32, which is built with
-freg-struct-return.

On 32-bit ARM (AAPCS), a composite larger than 4 bytes is returned
through a memory slot that the caller allocates, and ARM selects
HAVE_STACKPROTECTOR. With -fstack-protector-strong, GCC also puts a
canary in any function that calls a function returning an aggregate in
memory.

With CONFIG_STACKPROTECTOR_STRONG=y on ARM32, would the callers that
inline skb_try_coalesce() still get a canary? Those callers are
tcp_try_coalesce(), tcp_add_backlog(), mptcp_try_coalesce() and
inet_frag_reasm_finish().

The precedent cited in the commit message is commit 7a4cd71fa451 ("net:
add vlan_get_protocol_offset_inline() helper"). It uses struct
vlan_type_depth, which is 4 bytes (__be16 type + u16 depth) and fits in
r0 on ARM32, so that precedent doesn't seem to apply here.

The commit message also says:

    On ABIs that do not return
    8-byte structures in registers, the compiler uses a hidden stack return
    slot instead of passing two out-pointers.

This sentence suggests those ABIs lose nothing, while the kernel-doc above
claims the canary benefit with no condition.

Could the kernel-doc say which ABIs benefit? Alternatively, if ARM32
should benefit too, could the result be packed into 4 bytes like
struct vlan_type_depth?

> + *
> + * Return: &skb_coalesce_res.delta_truesize is negative if @from was not merged.
>   */
> -bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
> -		      bool *fragstolen, int *delta_truesize)
> +struct skb_coalesce_res __skb_try_coalesce(struct sk_buff *to,
> +					   struct sk_buff *from)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214020143.1677305-1-xuanqiang.luo%40linux.dev
