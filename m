Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399242;
	b=zKqtqFwHGBw2t599mjNBYn5jL1ZLpPimwemzvYS/7Zr4AK8amiZYh3CL4iCEc/tGO4ZT
	 Xf800RBGK3PXOtU8ahw+38CxfHP1UpAA2p7/CLVLMBTbWJWSR4+8ZCjEnmMj78lPua2wK
	 y7cj2BCVCB6gpmYKtVTR3cV3BKaEgWd0TbuP+6R1AuoyxUYW3CiCu+0SnjRiZk9q7rtsf
	 jRB9k8W5WhHlFjm+AM6rdWuZykGdmmbny6eZFPcD8BV144jexDAbH+y7kusPoXFjKr8x4
	 Ii7GDgnS5JY8OIvbusXC7UXyq884j9HamDW8EATqTU+iLYU0P9G2Peax4BmbU37cL4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=CiCPB5OF7Qb6wNMtxzpzg+kZx8619IIqlWp2SjOtUrQ5uOFI6pyXgjXB5VF26ZxOkn5E
	 T8Gk/ZWwRVSAovyg3C1aSHdtWAXIzt1OtBDxmOJrGAMO/Fhztu6/cN+66tZPSRWjAXtQ4
	 ExjXWcX7vNedCcUbMkecfqER4/xBudHCKf4ilraymLD272nujdPRRYKaSAvp9c+gzIotu
	 cg6TFs6q6Tl+CHv1EFLBWzGJVnoe/xeWJEAEtIYwxCBt9JRFrB5AXotU5QGdCRMmxHIzj
	 Hug0H9frvl/FeQpzVV2btj6I96zGFivDcOP1E8kzFGDoptI6n9egCfLpTj005vfgirw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFVGBQ9W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A33606A322;
	Fri,  4 Dec 2026 15:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFVGBQ9W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28CA1F0092C;
	Fri,  4 Dec 2026 15:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399241;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MFVGBQ9WxfUcRGJoUVCeFplXFsul7IU2dNdir4jfl+hAiSPX7O2rpah/00asqwMc3
	 uDLryiXgbL/pJRurLsd+ZMqo8V8AJVefEcg1RIaQyhN0Tf3z7EqwFg/4qWSyUoWOVK
	 QzkDM2ZMtmO/oUCXHEsNUbcdskMClsEvnojaAUlJWT9XN9ke1bfx/HY7nqPY84KYgg
	 FBhNl5BOoqqnzy2cVTIv4oXZuIvZocSqUy5SbsCFjevRmgu0cWrAgUh60OxQR5AQhg
	 8hH3CdQQWhIImQVcdlETADvr9HTtJjE4L88dfZSlmFrU1m1FPQb/gm7DwiN9wwjdlC
	 2ejQC70AnAHhw==
From: netdev-bot+sinfo@kernel.org
To: Qing Lee <l.qing95@gmail.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a
 deleted slot
Date: Fri, 04 Dec 2026 15:47:20 +0000
Message-ID: <179639924046.3305.14799040042850658552@kernel.org>
In-Reply-To: <20261204154307.178115-1-l.qing95@gmail.com>
References: <20261204154307.178115-1-l.qing95@gmail.com>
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
