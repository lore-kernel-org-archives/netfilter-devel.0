Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196174;
	b=WdnXCaAoHASZrSaTHwTWfPrPpeRnDF0h2jGHwIlxZMpDdFkBXB38H922DcdfW2KZr3TX
	 IzPPOPRc0mxTVRPDGGVAUZN3kBA4/eE1ouzmTLTJd3mHvqBqMFBK9mldoGQ6hsYWs5Hy3
	 O1ICSTJT/0ghcfOKqJM3VMHdKqrHwSuoIftDIQkqEO0lHm3KWNuMqqpAqZ4HsmghI8Eyf
	 bc6u6x06FTpJ9VGLN0S+QpsOfc8v0EG7+wi6tpKjDtupz12afDJ0n/jAd3sZgqWouPSqw
	 UZlQYBn0Rt9q6QiSQ0bqmtb4fP1rJmmLuOqDw1Vi5C8xlijf7yG2V0sKFKXBKnGcC1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=lpfsPHrYNZNN/p29jSFiEeBr1ZORiFM/RlW3lxLFPBHDNpB2KXR+1PjI/4C8aG9mYwbC
	 KTtBVJxbtNn054GYFL7Zv1ql16bWpwH5pQh/Ug/DR6EtN0DPj6C/FD8cTVh5+f87q8+xU
	 fLixrQN6tlyYS5wtQ6dADVvNUFfWmBkwK+z5wsh6TmeI9Vpomdoi+iVBnlNcsl+B4+Z1k
	 XC3fAkRprS4/kfIa24TKTZaxmybYuOxl0fRwqYf9k5Y2gyXvTYPZVrNE62+ASIzgRmmYH
	 +h4IUnuhAoJOIHe4mDASp4EB3ZNW7I2F7lH3kgp0Mjh+o+lQ7tqaQAgY9/Z3uXTLuUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CQeHP/HT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E8F606A31A;
	Fri, 25 Dec 2026 10:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQeHP/HT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCAD11F000D9;
	Fri, 25 Dec 2026 10:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196174;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQeHP/HTlmgs92I5aUSdlDJySxA9uDpgnm3P5vRJqiIwMufeiLuRorzhR9aLzSgjK
	 wiIffTDf5HJHT5+tAmEfJfi8CAOHMBugaiYgYR0QKJky3oa3S+Y4WAeqvm4PguNeXD
	 Loiw3kSi5VUHf3/AW8i3t45VN3boAJBjlJrDGNxh6M62uQm1UM4MKqbpMA4YE2DMir
	 vwCtl7C1yC3Cspf/7j0NBoC8+wmR3sQ2oU1mgq/yKE8UXIcy+165jYH6mhoT63IMD8
	 PIFKQf8KBDa3cwmf0pT138+mumzCgWpRUkR44NF8/kcZdbRd/fBDsduW4xqnlKiiSa
	 2X1B6O/meKyqw==
From: netdev-bot+sinfo@kernel.org
To: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Cc: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 coreteam@netfilter.org, netdev@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: conntrack: tcp: do not enter FIN_WAIT on
 already-ACKed FIN
Date: Fri, 25 Dec 2026 10:56:13 +0000
Message-ID: <179819617331.3287.4870792051569218905@kernel.org>
In-Reply-To: <20261225105310.1995168-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261225105310.1995168-1-yangyx22@mails.tsinghua.edu.cn>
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
