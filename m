Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911265;
	b=y3nqxetmvdYhkttMhWZAh2gK4bkSdv6dlo6FdC4wN5hroiiW/ymwXGr70y1qrRzV9Jpm
	 8rk7HR4pJ7xKnx4TMG3bMqoCAhNCDlKgPEfpaXl1v/zd4Vz9cm5cyoQd+DeQhjE8T0fBI
	 dnrToOhKY2sX+2g0ByGzNocIwxE0DEa3ypdUSXTOncgLcYj23JR9aMU9GWrU2/asVb4j+
	 gbcBSFodm90BvtvCtkyUOD6vPD81tmHjJ5k7RAYiBROUiTlHRBNeBvVKd8Pv4cxcwEMJ5
	 yexZFs6wouxgOy1hRc6MenljoNdwMMYsdY3fV0th1Xhdf9ZTYfSLndE9elbS+ca/7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=gguOqnBcQSGEn0hkhuWUZDWmURlis4co7hwM/Su+vO8cNeFXifKPsXnlIQKDCA/W3zd5
	 tTG8tkYx04159nz1ynU4GFWE00/oCe2cjeIJuShTK91RvQ9pCqhaC0XnpE9q7L4WuPumA
	 2POdvy9ZH5F9KyXaOaEKvVLKLZ1EycPngZ4E/kbeN8cIZYJGyb1R2jTNTr6WdQ7uHyB7q
	 g2AygnUxc0BxmpgDV6A5ML8jK51xdrR/NlNZ1jbitntlmwmtuyTJIUDAb4zTBdUY+qu8f
	 oX2p82Jj5Z+13smZF2p0nEAlGLQEJxz7HRJG4Fp2FTYqsQoZ3L33/F7rhxY9NH0uL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCKRj6Gr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83120606A31C;
	Sun, 29 Nov 2026 00:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCKRj6Gr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB551F000C1;
	Sun, 29 Nov 2026 00:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795911265;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kCKRj6GrkDHK76LznXC+guzsJe0PbSORn02Sv7DQF3g6Iw0j3NXi3BId6hDLKOtsn
	 WuQ1cGksu+Vg0qNlU87B7YxaJKD4nZ6Bv+IjAxubpnnpOr95Z9BR0Rz2XEYNTNtg8d
	 sa1q25zgUqHPJjctljtqFwa9YRXzOcTMNW9/R3pCLGJuX/cwCK79xy7fg2JntShPyt
	 zDIoyYREbgkJuJTAcrXMCbmJUFDF4AB9ZXUQz2CShb9CjW8TVnNE9KAbEj7haoxrwV
	 duaXqOCHRoHUXCt4s1tDEV0VfPPL//qpLkendykYr7jMbNekyko0aAqLyFSrZ3AuTi
	 zmLioSdGlRESg==
From: netdev-bot+sinfo@kernel.org
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net 01/14] netfilter: conntrack: prevent helper extension
 relocation
Date: Sun, 29 Nov 2026 00:14:24 +0000
Message-ID: <179591126418.3294.6175601244643568129@kernel.org>
In-Reply-To: <20261129000724.797425-2-pablo@netfilter.org>
References: <20261129000724.797425-1-pablo@netfilter.org>
 <20261129000724.797425-2-pablo@netfilter.org>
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
