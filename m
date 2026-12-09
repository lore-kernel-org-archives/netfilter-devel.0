Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826006;
	b=OC0qhnqNDfL2uo9LXYinyNTRsbQkCUhcUEyn4wtsRgNNdfc71GWdx4GTsqLCmsjSJPrU
	 VmAd43SVAMhBOf/Ff+CXfSxKNZLOz0SDZGRxvS+OcSgzBsOFof6qyoWQI2dzCHWnPlyZ5
	 XzNwLjDIl2CnL6bSx4B3Ac+8lMjOY2Ls8Qh1L9yRK42ch8WshdYGgkWqvSJOGBCyMNpRa
	 fHa+ulLvttR1pca89umbzF0vE2SToBn3T2YKXRXGGR3zdcX53qVWJo/QUQtzMe5Cgw7Rn
	 Bz1z5jOjfOFG6qGbyfagVwCU6zDs+aQPxb2X+tHCYRNKI8LCw6SnFXeq9uclt/mzofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rB1vKJl8s51gIrr7Fw2tSgtPvKor6UAkxK2D4GcEhZU=;
	b=w/9fqlONFemvxlFn6P79A7bqkxU1X1PQVamDSU2xc7hDPVBwM1RbTVQSN04SfBvWy3DZ
	 1F0lBQtEoAjSkxhvJ39l5CfXNMbu7YPAGuvaxmw2HpYoYZ+z+w78CqaC63mvLI5pENtIl
	 Ujnm1L/HiLIfNT0xuNKCOmzHl5OP2opwS3W0NkhNdxjvyr+mfgPrQEKs0vxHg1h2MmCuw
	 G1WY9B6sffJDKHDQjLi0Z7gXL8I8WSOTJfu7lPOe1OHrjj4iyYBrQjWVHCDsmbOKkKU+F
	 630gcELc4Tkvw3zm4YxiYrjzpgNV++q97Qg5o6/t/W0LYt87S71ZaDaRRyJzGedzNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuwEXMiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A40606A31D;
	Wed,  9 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuwEXMiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D9F1F00936;
	Wed,  9 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826006;
	bh=rB1vKJl8s51gIrr7Fw2tSgtPvKor6UAkxK2D4GcEhZU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AuwEXMiX2qHNZsszFbWM0csp1NFAUyA4efc3eGCsHYDScabTJQiUmnaJFlTPMIyhP
	 snOY5dcT9INboeYjHRuTMTidxK8vwCSCVx9Df5LdRmo/PPFrpSLnjLOLMUL1Bs5DU2
	 atpTjBbBec71Cit53T9pbf0xcnHV9lADN4B7lhsmSrI2cSLUqDOVT/QAk1/uOTZQCU
	 AEVM8lmVwvF3LgvqfnYTm8TE95R3S31ruItXkJenpMbAFvw7BBBJaTCqPhvQIOfFLz
	 RrzoleDt1EbFZN1nm+cnbZMh9EQySbNeH+gtca73H4mMPqamvj0GgctEowShPpVyMz
	 ekcjgFk8A/qDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59DB53809A0D;
	Wed,  9 Dec 2026 14:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next 1/5] rhashtable: Add rhashtable_flush_and_free
 helper
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179682600517.1914122.14693350041353371869.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 14:20:05 +0000
References: <20261208011540.2179355-2-pablo@netfilter.org>
In-Reply-To: <20261208011540.2179355-2-pablo@netfilter.org>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg

Hello:

This series was applied to netdev/net-next.git (main)
by Pablo Neira Ayuso <pablo@netfilter.org>:

On Tue,  8 Dec 2026 02:15:36 +0100 you wrote:
> From: Herbert Xu <herbert@gondor.apana.org.au>
> 
> This patch adds the helper rhashtable_flush_and_free and its
> rhltable counter-part.  The intended user is netfilter:
> 
> https://sashiko.dev/#/patchset/20260828152256.8759-1-fw%40strlen.de
> 
> [...]

Here is the summary with links:
  - [net-next,1/5] rhashtable: Add rhashtable_flush_and_free helper
    https://git.kernel.org/netdev/net-next/c/4a8e2951642b
  - [net-next,2/5] netfilter: ipset: add rhashtable boilerplate stubs
    https://git.kernel.org/netdev/net-next/c/dabf1b282141
  - [net-next,3/5] netfilter: ipset: replace internal hash table with rhashtable
    https://git.kernel.org/netdev/net-next/c/d9e64be130e1
  - [net-next,4/5] netfilter: ipset: re-add IP_SET_HASH_WITH_MULTI support
    https://git.kernel.org/netdev/net-next/c/4ae39e890499
  - [net-next,5/5] netfilter: ipset: re-add forceadd support
    https://git.kernel.org/netdev/net-next/c/b199db0c11f1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


