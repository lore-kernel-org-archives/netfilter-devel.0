Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450686;
	b=F0VNyMECyM4+3V8KS+yhtK5n/qOyzo+BOV09c/sa/+yabvPkTEpkBbwarDo5GGH1GA3J
	 OKcOOjW6JImRAmt80xuCS8yyk33RTLJ1i5MDiaSSVxc3TuTIQaFzd2anAr9CoEGH164Tl
	 9d+zR2KwSxt+IM2vGGBPPM2znO9dQWncq1XTHwb7CRhX1SygtWl5raGXjmfO1JdLlcpxm
	 Q4DYDHY4jkE1SY5cgp1yjTJAOPltxxT0qYTumUFSRIwMldi3iBWk91ne0vZnUpEhvzXIZ
	 rC3rEqDLLM/YsagG8nq7cKoP/R9BP70HxvWifhNNeBC5goVIiyx+g2ZydModaRV5irA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450686;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FjoUDsmkliDVf10wPrRzIoQ+xQtShBcfTw5U1Jpv4oo=;
	b=wLMwSUlYyIK8U5gS8BSwpNExIY82pJLn8n3w8dw9/JidUDOu4GpjC+2izf3xZcnTpV+W
	 KgzVc7cDTmjA4FWBMcqNUedxtR/bLdUepa+fveRdwEHqFsWFLT0lhi4s0oVF0Hz+X6BqC
	 48ZC4OyS7XknAYBfDEaBRWpgsahss8BPvBa+BnUJTQFYqe2xXLA21Gx2DW8ZI1/q3j3Xd
	 5GeEXiwTrsrP02pL+2fnUZo6ATszCnxNpcpVa0gHXq2qdXJnUrUwcZlLo/0vQXSGiFJWT
	 eWEs/ANAdD2oLWiBPlrXboSdDzHqVzZH7R9Lium1U46DuOw9/WDSsZidinmrCyFMQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4029606A322
	for <netfilter-devel@vger.kernel.org>; Sat,  5 Dec 2026 06:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4029606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 4D9096028A; Sat, 05 Dec 2026 07:04:43 +0100 (CET)
Date: Sat, 5 Dec 2026 07:04:42 +0100
From: Florian Westphal <fw@strlen.de>
To: Wanhui Fu <fuwh1120@163.com>
Cc: pablo@netfilter.org, phil@nwl.cc, coreteam@netfilter.org,
	netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf-next] netfilter: xt_TPROXY: enable defrag after
 protocol validation
Message-ID: <axOo0qs5VMxSWoXY@strlen.de>
References: <20261204140044.1822125-1-fuwh1120@163.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204140044.1822125-1-fuwh1120@163.com>

Wanhui Fu <fuwh1120@163.com> wrote:
> Both tproxy_tg4_check() and tproxy_tg6_check() enable defragmentation
> before validating the rule protocol. If protocol validation fails,
> the target destructor is not called, leaving the defragmentation
> user count elevated.
> 
> Move protocol validation before enabling defragmentation to avoid
> leaking references on rejected rules.
> 
> Found by a self-developed static analysis tool and compile-test passed.

Acked-by: Florian Westphal <fw@strlen.de>
