Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163012;
	b=BOg1m/qEezPKZKOMwlozObyTtfcONNZuH3ohsQufO7jq3QtbGLMXJiX2QOoQYWgcXsy3
	 C0IgoU7otlW4bXWnV6AZD/gMBrKVxaJ67ts+QrNGbLAd2A2OnZI0h0nwaL2iw148J3dl0
	 B5j2AlUgFRbQt5/6m1uZ526eqBaEmvR6cNeUbZvUpzJgBNm4GM2JFJEJ7Uxcd5/RP2EoK
	 /VJNK9iTcQtqenHKYunwdGkXiP9KgMQTVAY9S+x0JU+rE2ZAR7/lM1qWg2RtTMlqahgLA
	 D7qrQSw3LRBGLGZGqIi+/JTX21vhnPQe85UT8ywEkkEJxp/6jWXnNR1XJ0sLDQrxweg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=woXDkLvM+J4Z2iDNXKM5qax0A1eAi4KP60HGuufi6cM=;
	b=HhjD2xiR9lUbadUMwW/1TTCjS42XIMOpToJCM9Jneu/lxysbJn08Lveo0W4EXIVSnbfl
	 FyxC2QALWIUqtETpTxPx2V3gu6wYIpfcz97CoCjYS87IeIUJ/MH0EQMBfEEmi6kdq7BbN
	 TeoAYXVJgnqUghWsfy4lQgTrHKzfSYbqspegoc+H7OLU+B8L1rc6n3rIT8xUvryi8uzw7
	 TyZzPM5AxW8fnPHW8WqkKSbry+aARlMLLACCjr9f7JBP9wYYa7kBvMeT1z7PIC4VNwfdf
	 +aAv4z4j4DEuNPD1Ba5HxpIez1pI2ErXXxzDy9IsgTOo2HRFBAENCiI1ZNfHPNJ1KSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC8Ev+Hg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7606606A322;
	Tue,  1 Dec 2026 22:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC8Ev+Hg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7971F000C1;
	Tue,  1 Dec 2026 22:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163011;
	bh=woXDkLvM+J4Z2iDNXKM5qax0A1eAi4KP60HGuufi6cM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VC8Ev+HgIN3OXNOj8IDXbzYWqvy1qRnKmX6QoKD6Yp6ncG+iyYby2IsfhMPn92fGE
	 +4Csd0eTrGCyB/NhZgv46DxG+31TuvMv6YRPLZXAYx4C9KBd4pwn1lfXwY85HcdC2Z
	 ueZnp4iV0Y9fw6Oe7ECrWwH70ZtnbU0t7TrZlWfvy0ODFrjDyVS5N0LE5X3WKdCEA2
	 BEQXXv95SCGD1mGaomzNcRwoUyp+MuCKfCX3qiHq76FNy0Eg1ZKgl0bxIIKesPnG/r
	 KmgC7OO7nDFrbuNhnY/DFFv05zEym6bOp9KiJKoZ0UrRZ7Vcey0ZckHKWfnzT+xN+j
	 DuFx+HzsP23jw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34700380821E;
	Tue,  1 Dec 2026 22:10:11 +0000 (UTC)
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
Subject: Re: [PATCH net 01/10] netfilter: conntrack: prevent helper extension
 relocation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179616300975.1032040.12657474547471272558.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 22:10:09 +0000
References: <20261130215141.1009148-2-pablo@netfilter.org>
In-Reply-To: <20261130215141.1009148-2-pablo@netfilter.org>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg

Hello:

This series was applied to netdev/net.git (main)
by Pablo Neira Ayuso <pablo@netfilter.org>:

On Mon, 30 Nov 2026 22:51:32 +0100 you wrote:
> From: Jaeyeong Lee <iostreampy@proton.me>
> 
> nf_ct_ext_add() may relocate an unconfirmed conntrack's extension blob
> when the current allocation is too small. struct nf_conn_help embeds the
> hlist head for the master's expectations. The first expectation's
> lnode.pprev therefore points into that extension blob.
> 
> [...]

Here is the summary with links:
  - [net,01/10] netfilter: conntrack: prevent helper extension relocation
    https://git.kernel.org/netdev/net/c/9efdefb098e5
  - [net,02/10] netfilter: xt_IDLETIMER: restrict to init_net
    https://git.kernel.org/netdev/net/c/9f841ee30156
  - [net,03/10] netfilter: synproxy: prevent unbounded recursion in transmit path
    https://git.kernel.org/netdev/net/c/62d0ccd038ec
  - [net,04/10] netfilter: conntrack: wait for RCU readers before freeing the hash
    https://git.kernel.org/netdev/net/c/46a9489976c3
  - [net,05/10] netfilter: nft_synproxy: only handle pure SYN and ACK packets
    https://git.kernel.org/netdev/net/c/b3d348de3e99
  - [net,06/10] netfilter: conntrack: limit master chain depth
    https://git.kernel.org/netdev/net/c/fe32ee624fcc
  - [net,07/10] netfilter: conntrack: skip unconfirmed entries in /proc/net/nf_conntrack
    https://git.kernel.org/netdev/net/c/09ef4f3696ff
  - [net,08/10] netfilter: bridge: detach conntrack template on invalid IP frames
    https://git.kernel.org/netdev/net/c/75dc1bad7897
  - [net,09/10] netfilter: synproxy: fix double tsoff application in server ACK TSecr
    https://git.kernel.org/netdev/net/c/3b09b4aa5f54
  - [net,10/10] netfilter: nf_tables: only disable tables on a dormant transition
    https://git.kernel.org/netdev/net/c/ee5c04c7d9d5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


