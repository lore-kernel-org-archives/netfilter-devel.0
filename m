Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075790;
	b=CPNKQG+28ymgylF0ZiPWzPSmhV0oygswk7e5Geuo1Hb5bcC12LE6jNIeoQrR01xW9/54
	 tci3QFk/WbFZx7nceTXgKIFEXjZNibfjUryLLLVy1BCfEzYBI9PZ1lHqiAtFl2ztwcWT4
	 cZGx5vlBV6bzucxYH63ZZDc+UIrwZyqZ4M+8gr+U1i+CsBuXHcqNO+MPTJN/j90NlJI0n
	 D7rCVcAf/QScG5LwWVplC4ADkdAyqv4fdN28LD4CMbG1KkqHmW2HnjJwGcRHkejwHgxdC
	 fgaRrmNriYxOB2CqbQ8e3RVItVvptRXfMVvoRH36KOO2w9UJl91FT5xcLpXo9/8cOSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075790;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=rZ701pfavEea5iQacuml0MXjSxjkl3PJ0EIF8lqgXFw=;
	b=FUmFoPRxeFwLkL5k2ecCbU+u4ilFZVMPGEZaSc2cr30PnGQpNAfc6vk03OkxvwwbNfUx
	 AnxVk8+ByGX6gpFxVqmK12pQOAExg4RVMu7YEXlIgUOwStJUDTRFY4LIVvGaCE7bro984
	 0wXwFokyASLx/Fox3k516L7iUiH2mWzTQYSHArKyeKxCdjyYi9yMyIkmcMg5Gyc5XXkGn
	 d2HyynJjBiqqHSAVK0UaHh39HWNvPwko5qan/eWwaPA1ovfQfKDkTH0gq3/G3pTJKE7Ju
	 9ZdrPuQdYTtR/E/OghQ/bcXsB4hiwQv97F9tPG40k2JZfLwu9HdsiCQxg5D8YKPDlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Cv9mrFAG;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 40083606A31A;
	Mon, 30 Nov 2026 21:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40083606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Cv9mrFAG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796075788;
	bh=rZ701pfavEea5iQacuml0MXjSxjkl3PJ0EIF8lqgXFw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Cv9mrFAGvPiti2twJW/psJN+9K+grXweqfkkBIf5Niqmio+UjNbXdP9Svr8b3yoqw
	 YsqWVy1dH49V1E31a+Lplf4wUXQEWGsCXrPYFLRkeBYr7c1YJoL7kZg2two8ayQl5Z
	 zgTORSADHeXvX+bqDIY5srqsUfzWKXrXCjjNgj8mfaWwEkxiUKryr8dT2oacdzaxQ0
	 6kagilL639dKbzUrcyDMIbl6fuJGSByUv1lqjW+d2foiEhuNeisd5/jnKnak6q9sZM
	 b7Y0+GiJwLHB7ibeV7g7PY7Lcx4Tou77BfAEQCOybYOBXavUwTWb67wWWrTa9TF0U3
	 LfENpRlc/Manw==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 1314B6005F;
	Mon, 30 Nov 2026 22:56:28 +0100 (CET)
Date: Mon, 30 Nov 2026 22:56:25 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
	netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
	edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net 01/10] netfilter: conntrack: prevent helper extension
 relocation
Message-ID: <aw3xCam3pWgOfZHa@chamomile>
References: <20261130215141.1009148-1-pablo@netfilter.org>
 <20261130215141.1009148-2-pablo@netfilter.org>
 <179607565775.3305.8953966162138273416@kernel.org>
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
In-Reply-To: <179607565775.3305.8953966162138273416@kernel.org>

On Mon, Nov 30, 2026 at 09:54:17PM +0000, netdev-bot+sinfo@kernel.org wrote:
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

This is a submission including netfilter fixes for net.

This new round drops patches where sashiko reports issues.
