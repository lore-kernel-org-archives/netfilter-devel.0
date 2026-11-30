Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075659;
	b=L7bg89/E7CJWWJ80+5On2YW2krBrwwhqHRCJfP1SGeyiFil9sRnHnG5JXtZfqmkvlFdv
	 x6x0a083QP2IXJwKFe7VynnZlrOU1EWUP6b5i35GiFbIWfJozoHWYDkSkEOUOhyw1VPX9
	 bvkP9wkoARbAhnzjfGc+h+uMyR01Z37cgPd/pu/xV+SsEMi656I0ypgRkSueIi5438IEo
	 SDl96uqGQz36dPAl7wjereECxEKWOOUgyG/2RDz9n4Xr1o6pXL2iAOu6oOwItGuiZOd62
	 /wJJs/4PHemEwcffs1GZ0yjmrb360hIrUKHW+lkiu+n3GLxY+C9ZbxP5ER/bVwZLXFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=QmvH94Ea/E/o4dxbC7ttNSU/5G/qLUOSZOPZJv3MclTzV0/3u/4HCS1eiEXRDCK2e7zk
	 J9d7r9eEmRopExct9KhNCuXR5VnW7ywb9Q6H9OUFgmwEP9wI8mFsanu+CkqgvwSPl8JwU
	 EDxpTOGagn+2BIGEORiqnf2F8j6POKye2wrWdLQHpm+MHPvzTs0HsZpXP4b0y+WRioKBz
	 CvV94H1rxpJAjDmZo5fUQMJ5FjRXB+/r5JH8+tcoJ4vGY22hmaz/Ymxj1pfWj5zm5wj5i
	 YqSe7uJ05J2kB4ZZdADWw8Sf1BQmNYhHrI8zkrWkgc1GZnMWjR+o/RcBa/Zwf4Vywmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg31Hh0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330D3606A320;
	Mon, 30 Nov 2026 21:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg31Hh0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C611F00897;
	Mon, 30 Nov 2026 21:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075658;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mg31Hh0BtLC058D6hZVQweuEEUIFYr+KjHuAkonduOoRUBgegzjHWlu6QURSrvcfM
	 msSMk1ktLmeC5KHmp8/33LkZBwPPxZlx9iKkdvjHhOHbgOnUVVWAn9rmkZiZgb/ict
	 yWUyYLo80rSg0bczqk3jHYrNGqkA/UoIW8pLC6EgO5nAgIMcPM6zK/0Cn+tJF3uJuF
	 Ds84zgSOPTsXpq4/Fi+Y8Rq4uAmST0b/1ibY9UtFlvufOqVaMVQeu/HXrcbzbyyAKc
	 UtMQHuluTp5w2wvW2AQC8dT9BZqiezlhh95N5XXSNNeSsecDAsIXc+ygUyGsGtkcy/
	 c30K+I4Gb2cmg==
From: netdev-bot+sinfo@kernel.org
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net 01/10] netfilter: conntrack: prevent helper extension
 relocation
Date: Mon, 30 Nov 2026 21:54:17 +0000
Message-ID: <179607565775.3305.8953966162138273416@kernel.org>
In-Reply-To: <20261130215141.1009148-2-pablo@netfilter.org>
References: <20261130215141.1009148-1-pablo@netfilter.org>
 <20261130215141.1009148-2-pablo@netfilter.org>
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
