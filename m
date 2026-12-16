Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387167;
	b=t/nNv+WhklFoZrD7ktafVokvB0hy2XpOwVG4UwjpGzHtktG0e2A2ymgNYmIDDLwuYw59
	 N6h7lyu58z5s5HeeIUlAXzbGNsrGMkCnO6jGOANezh5DYsYAxcfx2zP333ZT92YAI6wle
	 nOhjcH7AnD7ik/MVD9A+cIfaQQW/mRcp5iXiRbNEFPI16sEoq0JUQDs5egbeDZjpuYLqh
	 VfGxSoO6XZzttd/wlu2IhsT+s/mypy0ClIC9/+B9FZ8hwPfLvZv/krzu5Unjpg6SrKj76
	 TvgBadMtoWl4NUsFI6sZC9U0GBgsFs3j0Wa/atNw2NzEV76v1lc/Ehz40E4DRw5DfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387167;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=Ft7xnTpRJsJGg/9otXdZSzBAszGBsNoGPn+NK27ONf4=;
	b=ukAb9T3WTvK+gHcN5yFkH7lwYdzNn3hTtxoZ+SZJ4ajxUP1gnhlQFOFN1DmjPgxQ0+2E
	 MxY+/j050RtgWa01OU1Jur+sRqYsKUIVwNSUtssDQEDStgI8C4CUixp7txpW1DxoT+qC2
	 7LNaBZvqTKxNbCeFVbCIRzljCHvidPvlZOkqMozqWZ6Btn6X8ylrKloCwmisrhbiU5y4a
	 /STB32mp4Ke/J5+U/wlr7iCSirWVcPLgOAlFCU0JyLUUky7Vp1zP4yLvSDDWtzhh2IGZE
	 4jNDb80xU64VTsGF70XytEqqHvputTuxycxDAsxbW3QAxJbASuo5gSJENY+c8xCmCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=oa2TVggy;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C0BD4606A31D;
	Wed, 16 Dec 2026 02:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=oa2TVggy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797387163;
	bh=Ft7xnTpRJsJGg/9otXdZSzBAszGBsNoGPn+NK27ONf4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oa2TVggyBFy912tt/d6SOPljSD/+3LHyGVeDwx29sShupQSudCIdNTFcoYYAcg8oa
	 73l+GKXvLBRCWiY6JHhKcn+BE3sHqWnQSrHUDm5jeLL7N1KKEhdhzqa4HwziUQ4+wB
	 Zur6epdJSAM4AxfNi5UbrxNv7jONfmpphbCQg4o9Ct+ui/bgzcUsaeXv/0UnUyDMV/
	 n7/I+MSl22/jFT18+sUlJNV8lgfosbKa6nNxRYvGzoV0XRxcbJBWfUsPtN+ei3c0gm
	 AgdV8Ex6oMKNLuYlLhYGrLRG8MsYRbkv7HR6elzeAWoZJtv8x2JXLgqdVMt5uSEmRV
	 DwX02fqqSzLPg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 9149B60081;
	Wed, 16 Dec 2026 03:12:43 +0100 (CET)
Date: Wed, 16 Dec 2026 03:12:40 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
	netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
	edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment
 search at AH
Message-ID: <ayHzmJeFTcdrIxSX@chamomile>
References: <20261216015355.3183366-1-pablo@netfilter.org>
 <20261216015355.3183366-2-pablo@netfilter.org>
 <179738621870.3294.15961286203295924707@kernel.org>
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
In-Reply-To: <179738621870.3294.15961286203295924707@kernel.org>

On Wed, Dec 16, 2026 at 01:56:58AM +0000, netdev-bot+sinfo@kernel.org wrote:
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

This is a regular pull request containing one fix and a MAINTAINERS
file update.

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
