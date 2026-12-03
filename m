Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291987;
	b=dQfWSxROlgnDa5StgBOszgHdSkf7ZXT9RrESJID/pYX18KbgOpRYD/HNAZkHVGhIEdpa
	 J+51KFXEqk34Ufz/fqIe2GxPAH9USrLUISSfChg0yZW/0bSWVkHkAu9SnWxOzwA483jgn
	 3WguX0YY4cAcURz/MyrYQ3xzit/EN9BmsohpV04Ry+gVibYsutY2f8Ce3miKDVOMJi4ib
	 RGyWa3QUfUk04ZgpGwRkTA8F/RG8G1dIPTEWfEnDOV3aoIqx+g71mKSKONLOP7AzhiVzD
	 zpSgp0571jwZAv4Aa4neqL22+tP1h/g6ARy5jke+ur9SABJ4YqxP2fAUPldnmF4gPMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=nRaSGRhmFKLsc8iM1hczVJc8x0jxqYlxll5EDgQ5/JTun8cfR0HO5AcFG5hnUVnYrNoy
	 NEGIq7tWib0GrG2FoqsGpwxu7hNG9MHs+gW664/KqsinF96xLuGgp6c6fxj6ohOuZ9OVG
	 ydlM5+HDqg37JUqDSe7/aEtXzK8dHUFsQq8q26zj89jW8EJsRuhGDmRgyB8R1b9VTLohl
	 v6t3DvtxH0Gy2qrrvgzGMbgfrhXYqopwO3BzgAt7nvBCiYjdKunEDUJqp5+4tvnpAy4VE
	 MyWTpkrv0BSZysCZphXwA9iSllTEIMp8KdtJy1Kn4vFA/EOyzxpFzMUXhDJIPI07kbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTjL1RJr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B207C606A322;
	Thu,  3 Dec 2026 09:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTjL1RJr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169651F000C1;
	Thu,  3 Dec 2026 09:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291987;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iTjL1RJrgI635St2ec1/HId9ZKFVr0twoBlQW2WfadcZ9+sdek8iFTfeT9uFT1wIV
	 T0J51WD8TbmPLwMGhjLARAWKwGkz6EUkvRMNMdkIBMeJi6HW3qDSW6ty8PZu3Dim1R
	 SZERYjFKQFhp2Caw9wFKReAqGilQ1WI1tWBC8n7GyAYh6ikGJHu5qrvlZvnGaPJNGq
	 df6P+cLtexjBdNAWUZEd8CMZL0iiV8XxEftPEf/4AzIBgCqWFY8L79kaE+7OJGQi2k
	 u+L7hR4FkMH1+E8BzkBaqQN8tP6UOeb9l80cQjSDVlclq6K39v/ewRY3fJjC2daeD/
	 hmh/WH1kAKT1w==
From: netdev-bot+sinfo@kernel.org
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org,
 coreteam@netfilter.org
Subject: 
 Re: [PATCH] netfilter: flowtable: update skb csum after pppoe header push
Date: Thu, 03 Dec 2026 09:59:46 +0000
Message-ID: <179629198658.3305.14661516513402704264@kernel.org>
In-Reply-To: <20261203094901.164422-1-lvjunyu@cmss.chinamobile.com>
References: <20261203094901.164422-1-lvjunyu@cmss.chinamobile.com>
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
