Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057406;
	b=E/WJIisvP3sJIUxXfM85Oxty2H8NMULafrShcZs5Nk8HmE0xdBjt4KHnUUkdHxx1W1n4
	 v0Mwp93tBWbv8MqYfo4uqIblo1OldZ5uyFpkZrNKbqZ3qnVW21VUiWADIOWo6V+x5K09o
	 reLCL1lkqWULbzumh58Q4Agt/DznOrnTsj1yGSUlLYtcM2hWU6qXZr1hOOEwhm4L5CvJw
	 22UbIQNjw2FF+9EXxcAIL64B6EMwVm3QXAuCRaawgNXq+aUbvxwkdl42k3lPrwUBgElzT
	 XH11r/+fY+EQWTJLc6JCigY9IHvnBAH8yV0y1YiF9q31fC7JDODFXvuLNWdynWcuyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XERKteXI8HXDWXagpAwDSRWsLHKb2S/FlWK6KD0E0Fk=;
	b=JZf2PlZ+Bsbkif1B6mOz8TjqFq+LGb+3LV7J+4s2h7ighzY3PMGMn9Pzy3mqMzc0N3qq
	 UqdCAJdWWu2rEHj1utPb5ZCNa2pEFX0mkgYodHIp+KaxPCyEe36LjQYJFpEYvYpNI6jhH
	 q/9123eLfg7JFhWsi4LkAsEXZTuy+6DWgD8Nm6VXaaZkmahLIJTd34p0XC1wsQ738y1js
	 /bhvg6EY2MxRwArcDH54Tz6vV4tlQnV+hsGVf5RoBXmdbSKHOH7uiM5NZFh7cxDHvALd4
	 Ye4IYUMSFKrT9CTwzSvGtNmqnFPIDqdoFDpOFK+1860hAnVdb/xYaHbtYpZnVAs8y2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZM827cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB6E606A31C;
	Mon, 30 Nov 2026 16:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZM827cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C06E1F000C1;
	Mon, 30 Nov 2026 16:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057405;
	bh=XERKteXI8HXDWXagpAwDSRWsLHKb2S/FlWK6KD0E0Fk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IZM827cccbePyPrKykqGhLcwN2X/4hw4qhYH2g0ZNg1sAqahHfov+GS9OAcTnxre4
	 GnIDbPhy3+wG6ro/Ba/qwSVqxn/NBG0ClVlnFMZF3e2W4qsle0CSzx6Ef/JXwJuPkM
	 +EfXEq28uzdnFoy0LPVP1mAD2Te9rLCAlQAQey0j2yt/UoAhINKhg1ncf8hBEXxsGY
	 DIQ+VszHaUKXb7JregoH5lodk/jDTyg2vZyAJd3QbcyPCKVCmnjHw2LdoklCn2Abq/
	 cHZWmZy/Y83oOkS2ex7rgrva0KgCpS5zadG3KuTVB1XjmL5rwZkD11Fs7BMxOsCmZZ
	 /oBMy5xKqCDNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7173139E8A45;
	Mon, 30 Nov 2026 16:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net] MAINTAINERS: don't CC netdev on netfilter patches
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605740402.3426822.8167315383136673544.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:50:04 +0000
References: <20261124152635.26769-1-fw@strlen.de>
In-Reply-To: <20261124152635.26769-1-fw@strlen.de>
To: Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, netfilter-devel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 16:26:35 +0100 you wrote:
> Netfilter patches are handled by the netfilter maintainers and the
> netfilter-devel list, yet scripts/get_maintainer.pl also suggests the
> netdev maintainers and netdev@vger.kernel.org for them, because the
> NETWORKING [GENERAL] entry matches net/ and include/net/ as a whole.
> 
> Add exclusion entries for every path already listed in the NETFILTER
> entry.  This is done to reduce the mailing list load on netdev@,
> which does not need to be Cc'd on netfilter changes. Patches merged
> into either nf or nf-next tree will still be passed on to the net
> maintainers.
> 
> [...]

Here is the summary with links:
  - [net] MAINTAINERS: don't CC netdev on netfilter patches
    https://git.kernel.org/netdev/net/c/76fca30e8d34

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


