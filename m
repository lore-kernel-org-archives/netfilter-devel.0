Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911386;
	b=38rGTnedtPNzo0jVVXEZH1urPF1RMhylSGpHPTD10LS8rBTZkDSQYmRa7vPjQ4pIV9a7
	 8JtbRgcUcFmFQlW3ASdH2ebPt5aNiTlrsZC2tOI7Xne0YNo9CpjGw8tIZroiSkDxpW9KV
	 wCTkLb1pSEanGAj23+N4EEzHV+PC6c+/MzVHTNlgXktsTS6QRof3HIQ07N6VduoVkq6EO
	 M9QdSoFy0quIFhdqTH786ecuP0vxc/DYYAJOfFFs4ndWDeHVoqfR8iavNMLkjHV4hyauQ
	 Bai+YQHT+SXVQq9TNuUByrI91X5z/E0z/1w/YbU7be8Kd/Dt6QwTCymPchnKxXSWkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911386;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=LX+9igsnxeJjvjxO+Y4yVAAhuu+smA6rxv+YFvJBPY4=;
	b=n9BtCuahRC4nVZQpDnoUqykEUseNeMPhXIVqlNOmVOdB+hbf7Cvz+z7y0dTlFmJipX/H
	 nBTOdHkL1kpvKDf9IxvW3TaRCteh5v+7Xa3++idYOIaMwH9xURYra1E3LRWqmYj2KdLAk
	 hkPxoOnF4JMbhb5Wxycg1H6gB9x8V0qB/T1I+HnWd+vpqVN8nMNNC/8yrCJnyoliHEKz/
	 SUodGzL3lpjK5298e/AC3XW2SFgAluFmtY/zjmuk+KWFfjdeQHkDWiph3E9D7lKn4sSj6
	 e16nhyN+WP7Yw6yQMOZGCCon1//53LMHQ1mreaDpEMyVIyf9tGwniBsnqLqLHegMRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=A+ho3b4J;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1C6DA606A31C;
	Sun, 29 Nov 2026 00:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6DA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=A+ho3b4J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795911383;
	bh=LX+9igsnxeJjvjxO+Y4yVAAhuu+smA6rxv+YFvJBPY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=A+ho3b4JaYNaKJqGqHHxN2f231PaJTfvDoplf1C5y7iOM1XWHP7M0SyZi8Xgd9kTe
	 lBXLq2TDpsudZBW6FxYHJk/x9wOldszwZh9RpQRJ+r2zIo7aOIIUFcVyh0l+OBaO2Z
	 yR3cH7jaCNZwpiOdEksBbHgzajMTiqqiS1BtNASwoawnNVWNlnpnX30LQ+8nvuRvTR
	 VJInGZpXDjp/W2abC+9nlAvx43Z17oPNqtnF219CiAPFU8HnZHXTNbF3U9v21f+unW
	 OyvL8Yhn3mUmJX+2jvAm7ZTBdc3F2D480WuOXWY2fIe/JyOp2zbgigUmkazwzddYvi
	 G2gKi2m27N5NQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id B3CAE6007B;
	Sun, 29 Nov 2026 01:16:23 +0100 (CET)
Date: Sun, 29 Nov 2026 01:16:20 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
	netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
	edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net 01/14] netfilter: conntrack: prevent helper extension
 relocation
Message-ID: <awtu1KkKvDMTwuQ0@chamomile>
References: <20261129000724.797425-1-pablo@netfilter.org>
 <20261129000724.797425-2-pablo@netfilter.org>
 <179591126418.3294.6175601244643568129@kernel.org>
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
In-Reply-To: <179591126418.3294.6175601244643568129@kernel.org>

Hi,

On Sun, Nov 29, 2026 at 12:14:24AM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is PR containing netfilter fixes.

These are mostly LLM finding, unless stated otherwise as described in
the cover letter.

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
