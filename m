Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861331;
	b=LtyCkUjBne7LBhiSap5UZHTU0yrixZ/NiQVhegQ98zq7E7AuPNPHHfqvc+Wv+zsIk4Ib
	 e6P/FCkIwb/Kp3rOs/uY+L76IUOKPxXSXJQ02tj8gVgirQBYSM+0ETTOlbZH6TtjeBPLr
	 pv8Wxwtxb4cfo18FMhXyXCyy6ceK2qxChsCnIq5ajnCJLIO3UD48ZFxTFHA5B3sh6ndrB
	 C2VKQ5MfImxb8Em1wgZ2toE/rcCVe4Myv8DNcj+7+tsSuBsXx4GfhEVdcjHWL3SsU2ztP
	 Zyf1dv/q1nuPBwB7I8EzH++cCdEUpZ7XJJ8kG8+IRT/ml/1Zl+MKM79n3+YNVzn/7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861331;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=OBzi+XUQ4OqcNsjmtD+7WI6WWbSFqqD0N6qaI6DNAd8=;
	b=aH/mH+TFSQEIhn4IgpS0w+7QT9FxF6UAc6bQIKhA59/v8JKv9S6JrqSGXnQ5hF6a9wMv
	 r4labf891qqsPTN+9NzYyPUW0zFh8G/BzHuzAqtDhSTWbNZBy0VcBt8eINmDwyZ4gDAn+
	 m3Z5M3jIgwLw7pS4ZZ2KpVFX1iUO5f/aT1yWtqSt8pvtyre3IcMn8vGMt7zYM1nOODRQK
	 JfLt/wJnVWBfNYDc5m4tTrchLoCR9DbRkEjCz3NddvdnL0WlXibaX7DrG4IKgeXYOdPJC
	 Q9K7Cf1s2zUmXv2HUlnFMkgEOVlF5q7PQ7297+71UuETlYa0PnSwrga3PoHy8yO64Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=cUAmdUtb;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 59E00606A334
	for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 13:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E00606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=cUAmdUtb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797861328;
	bh=OBzi+XUQ4OqcNsjmtD+7WI6WWbSFqqD0N6qaI6DNAd8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=cUAmdUtb6/m9q9nOt+s27FlQGi410vx0/Tp1TwAVCwgcEys7f+j5LRnsPVrQ3Y77z
	 ru/q3u3FXeaFn94WunHaD6RPNqKzQfPh+UssHTXdAgVNJylmM5gOShlxBSbAjse1qS
	 f1byaWgzPuMBEeQdOoE8Xm/HNa0DbR0Ao672nKzoe0Z3OIRFBH0Ju56obWV7XM2MHQ
	 BDILVyVVLie8eOqNINg/TC9XzFwDek7DaaHSG5U/fsmChVljWrmVPrpWEsHWYmPh5X
	 wdzmoTnrux4ne9K6q5dwOjJBjyUtSDJt4e5/p4puV9Jx5H//Q77tmo4g5CFIepkFPK
	 7+/dFhE/pAzyQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id CC15B6007B;
	Mon, 21 Dec 2026 14:55:28 +0100 (CET)
Date: Mon, 21 Dec 2026 14:55:26 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: CLS Labs <cls-labs@protonmail.com>
Cc: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PING] [RFC] nftables: Irreversible ruleset lockdown until reboot
Message-ID: <aykvzuV4B0pN8lsJ@chamomile>
References: <GU_4oHCpG4KRgWwbjGOCAUBqKyDOJAgwAZP0i7ZYTZIhhU4zKRbMhnrELnimPygg0YiTEbMCYzCxPP3n5vBY7k_FbtpzQnno87QTxmic1-w=@protonmail.com>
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
In-Reply-To: <GU_4oHCpG4KRgWwbjGOCAUBqKyDOJAgwAZP0i7ZYTZIhhU4zKRbMhnrELnimPygg0YiTEbMCYzCxPP3n5vBY7k_FbtpzQnno87QTxmic1-w=@protonmail.com>

On Fri, Dec 18, 2026 at 05:36:18PM +0000, CLS Labs wrote:
> Hi,
> 
> Following up on this RFC submitted on December 11 [1].
> 
> Could an irreversible ruleset lockdown mechanism be
> implemented in nftables and considered for upstream inclusion?
> 
> I would like to encourage a technical discussion on this
> proposal, including potential implementation strategies,
> design considerations and the next steps towards integration.

I'm missing how this feature make it your box more secure.

> Regards,
> CLS Labs
> 
> [1] https://lore.kernel.org/netfilter-devel/6AAtjtjRQQfT7abOHBd0W98W5tV0yNGDl-ExUxgt_gXHJp1JsxP4dxnGEiNK0dNYyOhlTjHZJyRTls7JnGIdyEdYBg3NKRRy30uyJfuu_GA=@protonmail.com/
> 
