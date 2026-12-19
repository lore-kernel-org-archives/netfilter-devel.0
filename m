Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700816;
	b=HtLWk17rKkhFnBK1SESC8wMlKudtNGR+4axAWtgo8N8ucRE08tGUSkvMLuXDJwrsl7Gr
	 vwHw/sSd/G3QqiuL+McYNvfbXtwKSUOOiu18u0KNMbZchvdxUKpRqA3yPVLJGWH0EZUaj
	 7IECixGPSJY1p/ZJ4cvVPPNQO0hhWVa8i+uCsQKm6YusZGRRbg7/0WbicmR/y51O29iab
	 CppsVPVzs9SsRdLJIKQ6L6YXgczIu1lCQYk/lwAZGuueO36QbfIPQ6CC3CY8Gb1VsnHLZ
	 iTFUwmyhj6KLOnzkrJi1ZNLKIiVLXOcH2mCsP3bhiz/nteNUIQ+VoymzVtzWH+J91QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KdHwToP0EU7nwaiAgcwxqbkhccSbEJoBdKUWN+yV4Sg=;
	b=UfqriTRTiwVkZ3LA4Q6Zf3ZQ9HqG1DRMrqgy/OnsqqWeaAPdferudppMxUqF1A4k4MOM
	 fikl+0nmZD5xbtEh6+XAxoFWLlasVoz7vTFrNJXZSRA3Z+XVEBVwzriGdT/pIgLUilSwM
	 5fvPFw5TORxfv+jo69c7e4Du2NfDi/VAZ60mJmhczldBBwwQwNx/2vI6043N/jk85ZIlm
	 q8SUv6KpZlMVutQJzWqH/8EM0PTu5a4ZXcs/yD+d+oBnJ+SRpVcJ8MXD0tW0vY1+TThYg
	 L1ClZqY2TflDJ+FYRetQgxfJFQbXBbory46uv7nehRJbHg4gwVinOwWQrt16/N2zmNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fg+5COD6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4BC606A33D;
	Sat, 19 Dec 2026 17:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fg+5COD6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6061F000D9;
	Sat, 19 Dec 2026 17:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700816;
	bh=KdHwToP0EU7nwaiAgcwxqbkhccSbEJoBdKUWN+yV4Sg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fg+5COD6RpbPscAupfjK+PYeifnkEwJZj0cJ77CFGqHcN//dlkC7oa6mlFIYb+oix
	 u6K3qBLgpbPU5xvMxd11/c9NSbk+4ZZvDRNIokp/IcZTEChQq0Q1z5F7ypR7w089Qs
	 9VdDbzP8np1w+rLgxpCPUFbewSDreWq8E0n605l+41JoJ/rEdJlC3OEM8kVRbDIzVp
	 djY56bbc4QOw95VQJeU/TnU0+XclGf+kgMm6w7kEUVwmiD7Cx3H2WE44Jt61a6sqWB
	 0TI9USR+8HIOtFyycYjQ/4xPu6U78FCvml3LTYIwDIm2MdFVkmeJcrSzgy03X0jimz
	 MzLYGS3ffWUBg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B6139D0C2F;
	Sat, 19 Dec 2026 17:20:16 +0000 (UTC)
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
Subject: Re: [PATCH net-next 01/14] netfilter: conntrack: prevent
 nf_conntrack_buckets race condition
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770081474.2405585.4874955632420076422.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:20:14 +0000
References: <20261219010440.3670534-2-pablo@netfilter.org>
In-Reply-To: <20261219010440.3670534-2-pablo@netfilter.org>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg

Hello:

This series was applied to netdev/net-next.git (main)
by Pablo Neira Ayuso <pablo@netfilter.org>:

On Sat, 19 Dec 2026 02:04:27 +0100 you wrote:
> From: Fernando Fernandez Mancera <fmancera@suse.de>
> 
> There is a race condition in the nf_conntrack_buckets sysctl handler.
> The implementation uses a single global variable as a temporary buffer
> to parse user input. Because sysctl handlers are not locked, a
> concurrent read or write can overwrite this shared variable after a
> writer has parsed its input but before the actual resize occurs.
> 
> [...]

Here is the summary with links:
  - [net-next,01/14] netfilter: conntrack: prevent nf_conntrack_buckets race condition
    https://git.kernel.org/netdev/net-next/c/7abbab1a98c4
  - [net-next,02/14] netfilter: conntrack: annotate data-races around conntrack sysctls
    https://git.kernel.org/netdev/net-next/c/ec66d79215a5
  - [net-next,03/14] netfilter: conntrack: annotate data-races around timeout and tcp sysctls
    https://git.kernel.org/netdev/net-next/c/3560534c693b
  - [net-next,04/14] netfilter: ctnetlink: support port filters for SCTP
    https://git.kernel.org/netdev/net-next/c/f8c6fc019dd0
  - [net-next,05/14] netfilter: flowtable: unify hardware offload handling in GC worker
    https://git.kernel.org/netdev/net-next/c/d3414260db0a
  - [net-next,06/14] netfilter: flowtable: remove HW_DYING bit after new pending bit
    https://git.kernel.org/netdev/net-next/c/ec8a7174f26f
  - [net-next,07/14] netfilter: conntrack: do not let userspace clear IPS_HELPER
    https://git.kernel.org/netdev/net-next/c/515197fb5cf9
  - [net-next,08/14] netfilter: flowtable: remove redundant ifidx field in tuple output union
    https://git.kernel.org/netdev/net-next/c/29419bf7f6bb
  - [net-next,09/14] netfilter: flowtable: GC skips dst check for flows in teardown state
    https://git.kernel.org/netdev/net-next/c/e05aa30d6b49
  - [net-next,10/14] netfilter: nf_tables: take chain priority into account for validation cache
    https://git.kernel.org/netdev/net-next/c/8e939b68dafb
  - [net-next,11/14] netfilter: nft_ct: validate hook and priority for ct zone set
    https://git.kernel.org/netdev/net-next/c/96fb050700a6
  - [net-next,12/14] netfilter: ipset: limit hashsize to 2^30
    https://git.kernel.org/netdev/net-next/c/33e4052edc82
  - [net-next,13/14] netfilter: ipset: remove obsolete data_next stubs
    https://git.kernel.org/netdev/net-next/c/2360be342213
  - [net-next,14/14] netfilter: flowtable: consolidate device lookup in xmit path
    https://git.kernel.org/netdev/net-next/c/d0d3b08e29cb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


