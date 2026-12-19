Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642523;
	b=cr3J00kZy4YzruMg70Jt2714Ypo+Yf/+ejljBoaC4aAF7TtqWq8NKqL3aXotsHQHQlrx
	 nMaQcL9eDzSg/4MgjBjZQfKtfpgHNlVrVozkKBxujgV4L2HsYkuG6LvoEq8ModOMOENL8
	 ghUPAxy1X5Fp7LgGEKyu28rjU3tc5RX0GZPVku8mJg4ZK18RhPI7MmZdXt9wCAA/GpoJG
	 sr6Xe1xkr5Vui6WnKCSDqhbNtwLHhpdbXBWplno0AxkXOCCPlNn5uonZ6bx3cNW3MOIxG
	 w6DLz0vh68A/cW2l4i5HLZx/26930Dg7M6mSCEBrOJ1Pmz6syI1SPvcSzGdIo6nJV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=kvTGGD+5f4ysxsSDpUcNNQipclgWs/Ir0Kk0UQdM6yKmX9l8+5d8ZB5RsQAUaouAZUea
	 8e3w6yYzB576QNS8/MesG1fdZrmq2kXzdfQ9sQ5OHwD+WoCkLCyH9vePBdvtmTwOGrgVT
	 sa6uHuy5lBjwTlpq6anCxKhmoETZh0VxFvGKCMy4iaqtbT0cNRrGdi7LylSRv9lqz8qGK
	 wUpsjdbx3xCH4Gyph0AeHLNZkfu0u/8fhPajlhSBrcsSBlqZe9l4qMYQS8wLLejguMdOl
	 QOEbo07X1sJm76amdcG2Ygd+d6coKoJ+om9aGZ4HcY0f+7zxhSeItO3BVbRJlEmjmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBOvgREQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB16606A32D;
	Sat, 19 Dec 2026 01:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBOvgREQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 864491F000DA;
	Sat, 19 Dec 2026 01:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642523;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nBOvgREQF3yX6qubCbK39JiJdO8QezBPR5f/yPkY+wYGmRkxrgQgpwduLrXB+wIje
	 FBV7ixZT8mfMuhNKNm8I7QsOTP34aoUkQH4FKM7oggQ7vFB/ECum7IhuvfJElz5YNk
	 uqBaFJs8EDL7v/tirjJmZ0VL7XQKMnjGmTkhAK5YCD91aiOm41vsWlhbQwgzrLvOpm
	 4Y6UsXEcUk5phBbUTwFepTB2elRUNL3+8GdiQ64fW7mlzM045vUAtwNpe7MkaBfAn3
	 2p6s3KpxY9QD5nD9ebWhD0Fv2auVEv1imilMj0Oz678HyFdp9cMNYXQ2SMnoowr+D/
	 GF50vy0Zve9qg==
From: netdev-bot+sinfo@kernel.org
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net-next 01/14] netfilter: conntrack: prevent
 nf_conntrack_buckets race condition
Date: Sat, 19 Dec 2026 01:08:42 +0000
Message-ID: <179764252205.382735.16300426550211612776@kernel.org>
In-Reply-To: <20261219010440.3670534-2-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
 <20261219010440.3670534-2-pablo@netfilter.org>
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
