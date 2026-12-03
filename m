Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272817;
	b=zAYDB7UziSq6P3uB7+DVX9B0DtoG84mZAIrKe+KTNg6wFDJocQx9L5bCoktv3o6SawZk
	 ztUWqqZNWW+QtnS6djWG+Rc5g3M8d7EXND/hiOiT+m5XvFjtDAXU4ngNPKKqlKBz7Z/8T
	 U4TrWnaHJH9C+OR+1SA5ovbuoOHGQELOC/idfW0+Nz8O6AaOLL6K8g2Euipsyd2Rr/p8G
	 tmMBs0o6Ku30LIN0qPVhS5e6twl+BwP9F8i0IEkr34JYfEtK+IKmAHLv5RHfbxbLYOih6
	 QZrLafCdU4EHTxB4BDtMw5FdSxx6PVc0TZbpPl87uEm86mxrajjajTGhnEHfabhrQqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272817;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wYgL21y3dACIkMIw0whzNRTth7RvglxpyYxzaxk/GhA=;
	b=ChtkEouy883I478AWIhT4Owpwt3My9u+ZYy6iuua8pPG360OntMP4DdiG7FSf64OBfYD
	 0D0M+12gMk/O4WJkruK/qlZ+lYLm8OXSoeiMGb8P6RF/CSfH+lZs1iQzGwAO1q7VEaR/F
	 snPriug5GjuP1nY9S70IBsJj2Fgi5quHwuR2dWJ1xCZ+QD7Dq5PzMNrOmmIu6WRrUB8/u
	 91ehP99IuP+r30hKW+tCWgtyeR/lYae4HSfGmQwWoy8aveM2FzAGl8v84uajR7EXXYDB4
	 u+2mtxZUys0FXnYWI/cAIlf9tO7B9H7dcL1rhSBhmwY2Pgxr5XUipGAaM6zm8rJVhNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1Q9BKG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDCA606A6B4;
	Thu,  3 Dec 2026 04:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1Q9BKG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0341F008A0;
	Thu,  3 Dec 2026 04:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272816;
	bh=wYgL21y3dACIkMIw0whzNRTth7RvglxpyYxzaxk/GhA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=H1Q9BKG+pl7aYHkg5kDnnVnIXZKGadKhQnO8JElZKkeZmbAkkZKuD3laY4ieSIThf
	 +AR1+K4HIyGfE66Im/dwXcuBphvZ5CoQnAvVtDoOWW5+caKFERfroakloU1jrQLGiQ
	 G5TdCLzKz//7tsgPHzp5ZrILKsuoZ7FooJx4bqTE/wdDUIhP1CtKsB3rmHQRtJyJq/
	 a/B2t+eHcrd/WTtldeQl40tMYzgMLw97Bj7Q3YZU8IOYWf6nZiUcC5EPVFimoa9fOU
	 JgTmnZQKx91b693cM8P4Hr/vu7VVhWWsq07RUNjh9FM40KaI2d6wVhtk6B+DKJ2dEZ
	 3vlfB+47R8KEw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8233808236;
	Thu,  3 Dec 2026 04:40:16 +0000 (UTC)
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
Subject: Re: [PATCH v2] selftests: netfilter: fix nft_nat_zones.sh diagnostics
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627281525.2359732.15935342758824810123.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:15 +0000
References: <20261125084416.23282-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261125084416.23282-1-zhiqizhangg@gmail.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 shuah@kernel.org, netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 16:44:16 +0800 you wrote:
> nft_nat_zones.sh starts all client pings in the background and then
> uses a bare wait to collect them. In bash, wait with no arguments
> returns zero after all known children have been waited for, so a ping
> failure does not set ret. The diagnostic after that wait is also outside
> the client loop, so it would name only the final client even if it ran.
> 
> Store each ping PID and wait for it next to the matching client
> namespace. This makes failed pings set ret and reports the client that
> actually failed.
> 
> [...]

Here is the summary with links:
  - [v2] selftests: netfilter: fix nft_nat_zones.sh diagnostics
    https://git.kernel.org/netdev/net-next/c/9065c850b80d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


