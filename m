Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896824;
	b=5LOHk+OG45PwWR4tQ0t73ERSb+EGnSlbLkp2dhWI6y5cHkaNzRtHHNaqc04SbcbqKQWr
	 6gW1fv1wqUJVm3mq6GnBUEJcYQCIrByggCN9lgUHWMa1sSNdaPI4sIybhwjk5/oZoftel
	 aWvKJO92v3z0+JpOq6KPs70dRl5QBtZnGHl36bn2khCUrq8OGGAsM25ABMtwKRVvJ/6M+
	 Lbf7SN1V1ypgW2gvWI7aqL3luo5MNYPQx4gs6TwGFJvbkr6o5fLoEziv1YJ5n+1BWfcEY
	 5R3dCLnxpsDVzs7TL/L0amg92GNzZaf6HJPW1+bj5NG8L1TAXvELqvIz7awDq1ukrAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896824;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=95T+fr7Dg61wzAtLykbbXK+dJYFuPHuuKSLZFxoCL5w=;
	b=b/z3CcYIbtCILWeEN0p/BhwHoxX9CdciijdbCs8GF5/lgrODfdOyhwSVdy9DYhqIVxAX
	 Q23XtPL8JXS10jPpQtAOJFOSAMRpIfw9IANh8JNlT7Ogbi8huPDLypwpN5KR5EoU1vNM/
	 Icl66yCwb4jltYMHO3uAfSw9Xhz0f4oIIFGsM2MhQVcdLQ2SsS/GwATQBZX9QqXC5PT2Y
	 MDQJoHPgiREewvtsWTWLLuaZIaEvPH7/As9lOOAWNvhOp5qnb6qCXJiQD7biYVz2fSdvF
	 TqgfmeWUz4SppRcD3OYPbz0GscRDre0k5evu0m2HWRFA0vIDhNox5WPgm1t56SXt4yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4WoQQie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCBB606A338;
	Thu, 10 Dec 2026 10:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4WoQQie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E216E1F00A04;
	Thu, 10 Dec 2026 10:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896823;
	bh=95T+fr7Dg61wzAtLykbbXK+dJYFuPHuuKSLZFxoCL5w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=h4WoQQieALSlRTeTBvxY2DoCXGKTN/Z7uv6mpfD2ibHoyLfnlowDLCbHMx1ovF6hr
	 MbVax9ipiPS8hsScr6IkjDgr2kZskJMhSDmKR8JdqLwfLtBU+PVFzoeV6u7ghbTaPh
	 7OqgUvFQ933Ji/oJ+PcWumznqj7PLTwzocaU9uAOn0xrtKfKdJHqbe8mlcxQ4qSM4Y
	 8jGSHFrncOtSi26nsfQp3TtbzOOsYRQnrgLma0ZBAcWACBJDCiNdZzSji7zc+7Zuwo
	 ahfy3ldnd8x26HkHv6fC+i3Afrn/zmbhmvkr/imQeWA1CGdW9fk/vyg+LINMuxPigu
	 AP6gwMtBqcm6A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD3380DBFD;
	Thu, 10 Dec 2026 10:00:23 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 1/3] netfilter: nfnetlink_queue: drain cleanup work on
 netns exit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179689682245.2982641.2895700638608478472.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 10:00:22 +0000
References: <20261208204759.2493808-2-pablo@netfilter.org>
In-Reply-To: <20261208204759.2493808-2-pablo@netfilter.org>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg

Hello:

This series was applied to netdev/net.git (main)
by Pablo Neira Ayuso <pablo@netfilter.org>:

On Tue,  8 Dec 2026 21:47:57 +0100 you wrote:
> From: Junyoung Jang <graypanda.inzag@gmail.com>
> 
> NETLINK_URELEASE unlinks an NFQUEUE instance and schedules its
> destruction through queue_rcu_work(). The RCU callback queues
> instance_destroy_work() on nfq_cleanup_wq. Queued entries retain
> entry->state.net, but nf_queue_entry_get_refs() pins only their
> sockets and network devices.
> 
> [...]

Here is the summary with links:
  - [net,1/3] netfilter: nfnetlink_queue: drain cleanup work on netns exit
    https://git.kernel.org/netdev/net/c/60c6d3f41fd2
  - [net,2/3] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
    https://git.kernel.org/netdev/net/c/1901011103a1
  - [net,3/3] netfilter: nf_conntrack_reasm: do not set transport header to fragment header
    https://git.kernel.org/netdev/net/c/e048a66805d8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


