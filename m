Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196167;
	b=Ix9q0N411lS25il1dyzo9b7YquDCC2bxkCuaULc9czy504v13IR5V61yDDZy+5v5cI/M
	 eFcl6Rm4sqhCZL1xHMnYODWm4c53ELhaIpD6W/S6iKi6JnZw18Kes3pF2SkB8tk/8WkW6
	 Abvk7ca5o/SrGTtMJ0la24/mwXOZcZKag8/3jXN2FWhfl2g9pEA1nR7T5w4KxOB4Fhvgd
	 gWbm6Dur/T1LsOwEZMnoPBOiO/TfLRp5dalxaN9u4vRzpVQUzzHSu5cn1Pd80PeCFDAqv
	 TdIjZTL45vNroztEQ8W37FZbDDm+t7ZlImMGvBDPeP9u/t/XUiNNIQfwfF67TEclS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=J8K+fM3YRKIsYLinCONy44+20xW5tCuvc8nrGLK9PULaSDQOstVsQbQTk7Hgx53NAr9d
	 Vcj/BJ5ij5QKOKiC4sEJYgvSWsIZDHP/nUZ69IKl3ycYYNOW9voNoPITIW2tSbRGY+UQH
	 YSALwCHgu8upO1yhJ94/jiNGwY7J6zAQQxS8oCV81XkggrDh0Y0P+fUdsPcGFzjaZeoYB
	 ziV2E6QtGti/t8KnMptY7phHq4oZ/iWGwazpPatK50sambz4LOHQjNzDlSFg1ROck6iw7
	 iYnOSq7soHBSCq4ylfWqhJ+x4ZNMy16xvOYn9tvkFtabMRjvjx8KKRkNdE6kKgn0Pug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl1s69aO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0383606A31A;
	Fri, 25 Dec 2026 10:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl1s69aO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345431F000D9;
	Fri, 25 Dec 2026 10:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196166;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tl1s69aO0YvQrgcH6nWmPsRBfmC1t92Mh+hrYjL/SplQqroRiHSTj3v/n8iXjPLW4
	 mo4qpZYx/T2/gzg0MnoNUQN7cyUAYciURaeEciwFe+8Lcgb5R4TuuTikoDWhZupuz6
	 zKb2gwqjdTolPkFG63U11993wEd0btaIq1vqY+KzdPp4KbhTPhOMGQsm6NlNXah87x
	 LRAvHJ23LcaS9/OzS3a3eubf9qmbDOzMfp2QtcVHaT7kubsN6ROhM/jfdiDeZVbLy0
	 K60eq32ZReVEupeQF0LSGxRPZy0dpN1TtQ7ok/FlkNCb8vF/YIekKc6fqkDO5k0rrr
	 yLdU6KBgZ1K1A==
From: netdev-bot+sinfo@kernel.org
To: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Cc: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 coreteam@netfilter.org, netdev@vger.kernel.org
Subject: Re: [PATCH nf 0/2] netfilter: conntrack: tcp: tighten pre-established
 RST validation
Date: Fri, 25 Dec 2026 10:56:05 +0000
Message-ID: <179819616571.3287.15877434911210550610@kernel.org>
In-Reply-To: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn>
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
