Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369816;
	b=HIdJWEveLpxQ9ZNLjjRjEeQe4vadNRgI5JLARCa918rt21IeNtA3hvpfmVcJifGl3407
	 gn4YFc2p3h/X3ES/VGJiUbphYO6oTWo7wkNhLiUjBloU4lZdh87DuS78F+iyhjExgGtzD
	 ZUidLG1IokUs/gjwh531llNd/aPPWdN8JwrvC8rWL6iGcXtku1eULL+alwAIQAzveVqId
	 3p3vJ8PuVezTTyHm21n6YJHSYPjGzYawEdo8ML6WhcHFODPCkSbNO/mJOatwU0axlC/a2
	 CXFwHXiR+Q2mnKaQMJPi6RXAvFM9c51kG3iCItXZkT0Mh7rwXd7rI6hbdeg02bCVCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ID5QpI5MQ3i8mzlf0+8aLex0i8z6LjPNSnEk2eqvK3CwGdFBTuk6Q0wBzuN41PCEe/ES
	 BY8rt09BArsgstBVI9pwf+Hh7MBdDp13uOhgHb8ExvPzVqfVFEfU7QEqXmawjoDerA1Cu
	 QpvADZTTcpjPthuBqDax2aKI/SIyNzGqXmxskcadw0Pt/J9bwFCqVxcDH92JlnSWxgDmi
	 8U/5nnzBRvHAzyzY1eeL4fEdUpbGrGF592UXP5XPP7BPMOo2z0uuoafHiYHzHrirnXHV2
	 bLmYb3f+P8reO1ATNAKn/q0hjnHNUZG7G9TBa0I7vA5Ysh/fxTEXbCvQhObtHUKquPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqAc2rNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9539606A322;
	Fri,  4 Dec 2026 07:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqAc2rNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14351F000CE;
	Fri,  4 Dec 2026 07:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369816;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HqAc2rNrqiCSzZuxX4zOPlfyQZvTq2f8qdLnUb9USJEdVwUop7jLxlj2K+XR7Eb2b
	 BpM8Z9+7YDRoBZJAtmE6OGr7LkhH8Ct5pB3fcDI0YgYEdaJ5amcK+rJE8a0D/GygHe
	 6XKWRA1IprItbEl/256zn+V/O6Vd2XtKNS98AinDmhletYe6INkSySewORIYk4ZmuW
	 8s5BBVdyf1EDYsGJpqdq/KvFIMTewLAzd06aUt/cGC9OWoR6pyFkPIeQQrRKudtLWC
	 /eQpaEzoUbnQlroEisXLmgozsCsNMYaO5yN7HJ06m7cBOIBdPq70glPR3aYgRUwf0E
	 3bgrRaqKaHfmQ==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH v4] netfilter: nft_ct: reject shared conntrack extension updates
Date: Fri, 04 Dec 2026 07:36:55 +0000
Message-ID: <179636981522.3305.2381449609621739803@kernel.org>
In-Reply-To: <20261204073358.67941-1-alex000young@gmail.com>
References: <179636957458.3305.6694386152606528641@kernel.org>
 <20261204073358.67941-1-alex000young@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
