Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723332;
	b=McQxg8H7ecu0oMkVcf7MjSY80HAd8yRknAth4QevlafePawqe9yNKPTuy/rSdNTVbJEb
	 OoGOuWe+B1UL5OjBsG2C97oFzlzhK0z7CVVxDw66xE2gooiLWu0+wPZdkW+lxzLuiobPP
	 KitemDm7RV3TlO9xET4VkItr9QruOT7QImvy5FR5YbGT7ntXB/18V0/3QNssfnzIHrMg1
	 N5tFbBk0DoFIJjtTYakYoZzyFLTglYc8W0DK1VOMIyMj3dy+YoKl4oEFLDWlH2J2x+Q7U
	 cl7JI3TLAWpSAVKPoJTkr59+nFT/CBtCKbjVVkMfkoUETqvyldMGOi7na56mVy9UItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723332;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xkqOYaKLLRTuG4KRCtKzp0AqgthMmKuTq4UQjcRnN3o=;
	b=Q6bkUJzF5WZU18UU7MF2MLdKp9QxMYOhI3xFp+5R4W8SqfWGlFWFF7PZV+MptrurvLVv
	 ExBPHhKWorkcebAjb2OjJnkzvkEMn64MQSV1u15OJgreqSWS5ShMzI6mJmbQmzpnVOZFO
	 aVllPua5mF8nuWS1YeIobVi3sy6P3SSVbwqgqAkxoN3rpXmXnBNA9OX+skz6vNoyY067i
	 pur+Kwq1Dxl9yM5AjB/EFtyV0aEC/SzYIKTXQJs8e9pAQ3Bi3VJ954B+FkJ2AdafSR1X1
	 SQ+7jx+OUK4EVr8cjqwsz48cCkW8WEptRhRaCRfgwxpk1dGPNR+TC+4PIwGMULAlpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emGrlZ+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFE4606A31F;
	Thu, 31 Dec 2026 13:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emGrlZ+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3A01F000DA;
	Thu, 31 Dec 2026 13:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723332;
	bh=xkqOYaKLLRTuG4KRCtKzp0AqgthMmKuTq4UQjcRnN3o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=emGrlZ+Se8jBSImUdoaw6L8rAOtwMm8lNtgDgAOx4L92Rgyp0UC2ptX3KHlz+pQni
	 lr83sKwJxy0jb4NzYsgW4o7O1eiIbEPIIUD1YpXeF6aW/XgAbgc85AIKc4Sm4zSNGu
	 VBRJtbIifXWYNugAYMqUymQrpz2eepdBH89vasexyAy0G3JQFWhPmifBspWy4aTKuS
	 VzOJT9e9El6ZlcUxFLgq2G+5URlLxs5yvB1VeuGUlOVQYEVlIgg4OGcjRl0JJGcOJB
	 9Mw6gLJjnaoCOpHO8DY8IPZyh0De4bwId4qSgbgFZHOL31gRjiZ6RtqbfQfK0mPSzZ
	 93xttYuPGwvsA==
Message-ID: <e4c4ab1e-b405-4820-b346-fe66d93d83f1@kernel.org>
Date: Thu, 31 Dec 2026 14:22:06 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH nf] selftests: netfilter: nft_meta.sh: count December 31
 into the year
Content-Language: fr
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Shuah Khan <shuah@kernel.org>,
 Fabian Frederick <fabf@skynet.be>, linux-kernel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 linux-kselftest@vger.kernel.org, Netdev <netdev@vger.kernel.org>
References: <20261231122709.978513-1-eva.kurchatova@virtuozzo.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261231122709.978513-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Eva,

+cc netdev

On 31/12/2026 13:27, Eva Kurchatova wrote:
> nft_meta.sh fails on every December 31:
> 
>   FAIL: icurrentyearcounter, want "packets 2", got
> 
> The year rules end at "$currentyear-12-31", which nft takes as midnight
> at the start of that day, so the last day of the year is outside both
> ranges. End them at 23:59:59 instead. Happy new year!

Thank you for the fix!

For the record, the netdev CI (NIPA) is hitting this too, on both the nf
and nf-dbg runners, since the net-next-2026-12-31--06-00 branch:


https://netdev-ctrl.bots.linux.dev/logs/vmksft/nf/results/978283/34-nft-meta-sh/stdout

It was the same last year, and it should pass again by itself tomorrow.

The fix looks good to me. Happy new year!

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

Note for NIPA, this test is now temporally disabled.
Cheers,
Matt
