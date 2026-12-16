Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386220;
	b=MhPQH624dqtawUphdjxLeicFdz5DCFiI9NefeapImFNTZGT0Y6WgqHFWRuwOVaOZctYv
	 JdDlYBc7wmt+AJhVvKbUBTVuWCqEE0u1VOJvhM7Q4H5RL1gnoF0ynOjDbPrGsytzAxB3O
	 6Qn+f80kOvJk85SoZAUqRtVtZlfSr6wxKCA1fyQpc+oYHuYNfY+X+Q10qAY8C38PjFje+
	 Y7thBaKS1BbTrE8vDfj2pud6zVmavEQbDbJ5jJVMtoWoGe5KxFrtdk5i13a3ZAgc7MonU
	 iBgUXIPHQlgk9Tj1MSlNo7/2UYHU4ZRFlGjj+yFXIs0eAG1OxgX7J3pJkVqhX291RaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=HjwcnNbl/GHcZ6reNF9zpf0d1h3YdSh9j4jSFJXu96TKG9iOzsEsROrXXpp74O3rN4iT
	 MCEGMnw2+AU7LwG2ZxwXga/80FgpmXfkzPHOol44eIdpBr83RSxd10sLDlgSu58e1Fh27
	 +Qa/7ZwPA+9XykmvgslG1IFziWfvdPuRaHrAr3EJJBVsPX7MJr1ngALGT8e9t1uBSlnSc
	 n6XEkZ2RViByYL3pjl68umHfn8ULHk0epDgvf2eNj7D2rc5VEx7WOQTTaun4bh7usRLy9
	 uiJsnAD35uYiO38/EZcjJaK7Sv8UatY10aizV61FL+Ae8XruW13XmjvuJSiLQ+qemvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIwRGf3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D90C606A31D;
	Wed, 16 Dec 2026 01:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIwRGf3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3467E1F01562;
	Wed, 16 Dec 2026 01:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386219;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JIwRGf3VaMu8TdTAwgt6wCZtV7YwQn8WOw1kMtcydGYBgVT0LQPIPi+ebfvx2BreH
	 RTKsYJ2xzYr87UfjRZDFulUIoPJ1M9EYMa2U8bDUxGsF1/ttNubDYiv+8NqGAJRSV8
	 e/55NVoBtnrKZHHXAAR8cW0og6peixDOZYX0baf6TvkR1W5vnRKqRoDn51GQWRQP6H
	 bHkwx08DTJtj+bbtIInltudmPWEvbA9lP3qDnJv1sZ1Eml2iKkD3dSK65MPpGH6E4V
	 plsnX/2bFUhvtWwKdIIyVf2TtP8u0Yb/+kobmj+UbIC07rBIHgKBO4jULt7T3v1xUN
	 7MK1ba9kgyJ0w==
From: netdev-bot+sinfo@kernel.org
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: 
 Re: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment search at AH
Date: Wed, 16 Dec 2026 01:56:58 +0000
Message-ID: <179738621870.3294.15961286203295924707@kernel.org>
In-Reply-To: <20261216015355.3183366-2-pablo@netfilter.org>
References: <20261216015355.3183366-1-pablo@netfilter.org>
 <20261216015355.3183366-2-pablo@netfilter.org>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
