Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369576;
	b=NONlpneY4yiRvKzpDa3aGpxCeEYLWtC+bJJTv8MIhly6QIZlJouQ65q4mfflM6ULCvus
	 AfIl7s1zMenwkgawLvANQlyYlkXY9z4XJYBCMgwIlNhIXPLDwKNIH5aXkzG7IdY44JEy4
	 p01P2To65otc5WyDp2RfIv80juYYy8oMMUVcibf+hR4PMd35GVk4jpzbnSJ7juYUQ4of1
	 eDg24jHAOvUWQouu0meLYJ6GFT8B1X21H4zSqTelt1UEbv+fMBuaVNBBQZLDKFDIgmTri
	 sTXhUhLhnZOWOZt+VV61QT1p24E6r52bvtMMmLFcWjSosKIZxwcU2I8soH4PMqRQYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=FSjY4AHmfa72r9DZoE6AIdk3xctgiP4htL7CUN43/6kEggnzptIX/626gXsGt9LJ4q14
	 Zv/OtmP2m9vo8GWO0fUwn+F050bgG4bq68Ouo9Sc0kzyK8BG1tlNbOhiyDqC2Oq/FMECD
	 d2nzQgJLepBAt64gu2VQiKADk4XD3JOp2O9dDcnjP7aBlymRxtigChi2uihnX2xaykJCe
	 h7pmP63W0FhSwIto22USYb5pMUqAEP9Z5LSrJTnIXZTk1wcLX8A7bKJhopQd2T9UngtDM
	 GgdfzahHPe6KZy2gvRV89bjTChAhqZ0RjjbqZtPPEkKilt5JecK+KcrIVae5Siv7grw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SafJIhhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E66606A322;
	Fri,  4 Dec 2026 07:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SafJIhhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E3A1F000C2;
	Fri,  4 Dec 2026 07:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369575;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SafJIhhusdl4XksSqg9/0OD4WuvVfjiT9FXLTzXPYjpQ2GBpaY+thkYaK9bkxVZX+
	 dOrB2GfHaB8TCUIKXEY1oXMt8Tbbq7irPqV5CjxfVhovHbBK2vNaeCc4PN4SuuT76c
	 PjSsqMZbAVGntamMMEwHKxQ9S/+7ulWkRfkhN1xdzOgpP0DYl/yjhIAKwmcd/Efdls
	 eVKs8FFz/CFaugqDBR19SFxSOO98j3ILWxnnHzgt/8KRrCt80qUzLvyBDexdoA2HuJ
	 hVjc7Dwg5gySP7lgvMmEDM8W07fLIQ9/75A5RTxBVuUfCyyswD89pdIQGa4BPm76Jm
	 2am6KapZTDcJw==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH v3] netfilter: nft_ct: reject shared conntrack extension updates
Date: Fri, 04 Dec 2026 07:32:54 +0000
Message-ID: <179636957458.3305.6694386152606528641@kernel.org>
In-Reply-To: <20261204071902.36828-1-alex000young@gmail.com>
References: <20261204071902.36828-1-alex000young@gmail.com>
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
