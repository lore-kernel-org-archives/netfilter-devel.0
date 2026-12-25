Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196181;
	b=TVZ27uMuDy+GSiPNLz0aWeTs6wxdzeUHS8ebK71aeNF3tBqIu0QVihp03yi39pPW0IG+
	 dn/NP3mIFmu5qH/ZSzFCpyzsoBGqbj1NG6VoCEZloSuxAveipGNIpA7AJEQ+Oe/3Zo42a
	 Ku3x0SKPeJ2yl80NqM2fpJDOdUdPWG41uARvxLiLYo7enIJsmKyMEsoyDdHuueOWmNFE8
	 k6+ECLOIntStzqS9bUu4p58Hln1OtTC74BoA6M5+8VKOkBB9sFIlYM1N02woumRg+k3Jy
	 m9xrlfXM3jDkVQ0MRysmNwo4ZX4kmueqnuChTb3tDxdR1DFfAeEjoyBYu3wf50VJhoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=TwBS0F9G/YEEld2SAePBDlmEJK1vi+8WPVRjr2u0801Xyov6Hl3qudIoocdHRap5Vod+
	 stGX17s55dxJ9dsj3hix/gX0M0q65deLk2ISR9hOLEHh42Bfy4Ms81Eqvf9J78+CTFtr9
	 g4dMt7JDOk2KoJjTEG3SYudZxSczppfcsjNITrccA/uZknpjGzIOjIn7SUZaPz68lB95W
	 xp4loCmwzkOnKj0WpciHwc/8N6EDSLuH1wDjvbP7YGU1udJOSMgP+pCU2sLR5Iaw113B6
	 CKaLq1+eok3/rM7DO3MUjwVX7xBefYqo815cXrchvIiGTZTCmxH+BAgoczP1nXvmuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6fdr5gH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86DE606A31A;
	Fri, 25 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6fdr5gH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3221F000D9;
	Fri, 25 Dec 2026 10:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196181;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b6fdr5gHZQG1IFkwRRCk5z50EXngGe8wV59K312KfmTE2rBhStZTjRt/wMTB5m6UZ
	 odujHCYvaEVHdL2XOCpXAp06VPHP6fY3tKpgGT/NeZtNWwJ/VeH3no//0PgfuZDjyG
	 hE2IyUYccz5q/jrDhsGuzyMFkmfxmtQr21jhyjKUAoyRRSiYXgMCfpJsz8Si41FjTk
	 wvae4X0X/6cqvcgeoCqVvE93o7oUObNVrimHo2ByvMYVi38XgJH0j8G8iPImxdJSnK
	 D4VT1IXrrZqILNjwV44JAL/UIxwnHKx/JWToCYo2+dDX5Lf/zsLgHhQuF128BC6rx7
	 AM1yDTRYT6Teg==
From: netdev-bot+sinfo@kernel.org
To: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Cc: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 coreteam@netfilter.org, netdev@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: conntrack: tcp: do not accept right-edge
 FIN as in-window
Date: Fri, 25 Dec 2026 10:56:20 +0000
Message-ID: <179819618072.3287.12738574359223768721@kernel.org>
In-Reply-To: <20261225105330.1995918-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261225105330.1995918-1-yangyx22@mails.tsinghua.edu.cn>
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
