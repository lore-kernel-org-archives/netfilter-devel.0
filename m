Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809959;
	b=O7Roz3xK55pUyvXtk8YEn1sdRwAk2bUjMEICMfcbj/ddNqUstt6v125/y7AvhwuR9VwV
	 aVb38GbIkSHoQJOkLNlDl4EFsHkta1NJuWTbIxTwtOy+/yxJ0J/XiRbYbbfc6Rlbm95Rh
	 XGN1ge0EqwTwdDPFyMxp/bt2EwaaJrWhQjfvumpfsTanHoWxEA7unHEgQh4pw2cstZ7rE
	 MgYFw0T4rqpj0+QZdclJ7Yqlfte1bj1cqFvPtdQDrYTrPpQmN1L9VEawRMLGXDy9c+aHL
	 lZ74nUrt0bkJNUeARTn34Z1EUQ/RLezLi8a2J5+c5+PCZ325Y0hdxJr0hLhsO2lls7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809959;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=3+PrnfpkW/GQM9oRvS9glj3Xy4zAqRQrJY7ETFEj1CU=;
	b=H+bKMmXw16vcmXmApw1Fd78gdXH0xCkM5qiNpghW96zG6qZnk43hkgFcb6LkbsQ/kvaU
	 T2fTBC6SvUmjZmCognaTrTtBCcDI9PaXs+YKrUJEXh5UBtuRtxL4UbuQZnTHDmYQT41tX
	 pmk1VKY1sUe06LYqj7TnV3BiP4kdVeK88TKvKywQTD0rfv61kqOHry/B21g6WDOP+LaJT
	 XNOlzzOA677Air0Zp98m1nutujVHR5oqXEVGrrsrQeFP6YLBRV0N3nCcUNPjCMfUVH/Iu
	 u8jg5QBExrxbR24dDQcB31CpJ5DYRq7iNgP0yEbcBrFHHm5DxCf3PDnoyaBSbXf1v8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=QvILnJxg;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5ADFF606A31D;
	Wed,  9 Dec 2026 09:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=QvILnJxg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796809955;
	bh=3+PrnfpkW/GQM9oRvS9glj3Xy4zAqRQrJY7ETFEj1CU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QvILnJxgjqDvnaJgYoePfaLVSWN9/rxaFGSPOmOsVKRLYyuHVUvyIzWh98zMX1Ckn
	 AV9MlJBSBMHNIYuXklNYj4kycEcLCUtXIl3gnSrCD791LvYxMriThc0xj9yVkOBdyN
	 U+9ewRJ+RCVSYhkgm7olGtqkXVn3rISCmrPCwR85oLoW5ktGURZvWwKA3J5FZJMZKF
	 MAGxPwwdwB3uLVcMo55F7g8rDnxVglDpIL1CA9V7v6TLeCzZa6Q3FTbAJYmMsg0kOj
	 3/dL9dv42JslhwWZLBwCgcBUCRRhNbfmC8IHR4WM2/vvecg2og9CtgDlr0in6YHHbK
	 YxykPvTGDQJpA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3F3B060182;
	Wed,  9 Dec 2026 10:52:35 +0100 (CET)
Date: Wed, 9 Dec 2026 10:52:33 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org,
	fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net-next 0/5] Netfilter updates for net-next
Message-ID: <axkk4eJFDy4JPVFH@chamomile>
References: <20261208011540.2179355-1-pablo@netfilter.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208011540.2179355-1-pablo@netfilter.org>

Hi,

This is a summary of the netdev/sashiko report:

Patch #1 comes with a round of comments on kernel-doc.

Patch #2 complains on memcg for the rhashtable memory, ipset situation
in that regard can be improve, patches are holding after this series:

https://lore.kernel.org/netfilter-devel/20260821143827.183963-6-pablo@netfilter.org/

Patch #3 refers to pre-existing issues in my understanding such
as missing NLM_F_DUMP_INTR, perhaps missing cond_schedule().

Patch #4 refers to probably another pre-existing issue?

Patch #5 refers to a corner case?

This is addressing longstanding issues in the hash ipset backend, it
would be better if we can make progress from upstream.

So please, pull this series!

Thanks!

On Tue, Dec 08, 2026 at 02:15:35AM +0100, Pablo Neira Ayuso wrote:
> Hi,
> 
> The following batch contains Netfilter updates for net-next:
> 
> This series migrates the ipset hash types to the rhashtable, including a
> new rhashtable helper function to flush and destroy the hashtable.
> 
> This is a rework that aims at fixing the existing resize races in the
> ipset hash type, which have triggered a myriad of LLM patches addressing
> the symptoms but not the core issue.
> 
> This large so we prefer net-next for this rework.
> 
> Series from Florian Westphal, plus one patch for rhashtable to add a
> flush and destroy helper function by Herbert Xu; including assistance
> by Jozsef Kadlecsik.
> 
> Please, pull these changes from:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git nf-next-26-12-08
> 
> Thanks.
> 
> ----------------------------------------------------------------
> 
> The following changes since commit d61ae230f2f0abf745283676f206950e8e545bf8:
> 
>   netdevsim: fix the inverted queue count check in flow control (2026-12-07 15:18:02 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git nf-next-26-12-08
> 
> for you to fetch changes up to b199db0c11f1bb8d7a2a077fb0633301abcc6f13:
> 
>   netfilter: ipset: re-add forceadd support (2026-12-08 01:38:27 +0100)
> 
> ----------------------------------------------------------------
> netfilter pull request 26-12-08
> 
> ----------------------------------------------------------------
> Florian Westphal (4):
>       netfilter: ipset: add rhashtable boilerplate stubs
>       netfilter: ipset: replace internal hash table with rhashtable
>       netfilter: ipset: re-add IP_SET_HASH_WITH_MULTI support
>       netfilter: ipset: re-add forceadd support
> 
> Herbert Xu (1):
>       rhashtable: Add rhashtable_flush_and_free helper
> 
>  include/linux/rhashtable.h                   |   40 +-
>  lib/rhashtable.c                             |  186 ++-
>  net/netfilter/ipset/ip_set_hash_gen.h        | 2210 +++++++++++++++-----------
>  net/netfilter/ipset/ip_set_hash_ip.c         |    6 +-
>  net/netfilter/ipset/ip_set_hash_ipmac.c      |    6 +-
>  net/netfilter/ipset/ip_set_hash_ipmark.c     |    6 +-
>  net/netfilter/ipset/ip_set_hash_ipport.c     |    6 +-
>  net/netfilter/ipset/ip_set_hash_ipportip.c   |    6 +-
>  net/netfilter/ipset/ip_set_hash_ipportnet.c  |    6 +-
>  net/netfilter/ipset/ip_set_hash_mac.c        |    3 +-
>  net/netfilter/ipset/ip_set_hash_net.c        |    6 +-
>  net/netfilter/ipset/ip_set_hash_netiface.c   |   73 +-
>  net/netfilter/ipset/ip_set_hash_netnet.c     |    6 +-
>  net/netfilter/ipset/ip_set_hash_netport.c    |    6 +-
>  net/netfilter/ipset/ip_set_hash_netportnet.c |    6 +-
>  15 files changed, 1502 insertions(+), 1070 deletions(-)
> 
