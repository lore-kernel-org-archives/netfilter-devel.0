Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931449;
	b=aeYkA/QKPdjMv+k5BoQhjtLr0rzGh2ssElx974AVE9eundENUfYOjJKjzM2cT96A3CCR
	 ZN4ONF2wN66yiZ3e/b1ORvmOiBikGj9I3VBNpqK9h7OLKWfA91/nGLEdBgXR5PO+xYm16
	 dioHynY6MTHOG37l+49D9U/QrSFzpG1v8h9XizuRZWpxBzw7yxk/ljL2ixjV9lkrMhwjX
	 sAc1XgnASm5Luwq2GcpPJbZQAAwZIgbYASU2bGr3aC6hMEpq63n4ffNY91+6TusP7qE4R
	 VMCyRqs15nfXY2ZliiXIE5XtKox+OsjwhyT0f9HpNB5Wl+vHetgcEEcKnamDDjHsKeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=dtGLdbXUfGhsF2KZUOj/YoO+FPLDKYTYkFGhUrWWru/4bfX/x/rZvQUGp/uBXepdiBX6
	 8xeCk1yYi498dtjhejK/FXYSKUlkt/9TsvtXv5+5q5f1JjhCLTelKKWwWQUF1KiXERT2V
	 KIbcsUiptrBzUzLv6LH/QaHqvz034D8PutAin9utsZx3Y5MSQIPI6vimjdsIZc5XxuHde
	 GKnNZEzpDb33qX9D5kyTd1RP/49lLazjmxPCMitb48Kd80kl7hFR7CdsQcgnsYKw3uRVh
	 uFvXK+nGqUmWzfleiGip0oyc30nYztgRth4Qzt1iE8ilMEf8D7Wr0C/YsG13VrBuQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I2FG+/8F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0158B606A31A;
	Tue, 22 Dec 2026 09:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2FG+/8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03F3A1F000D9;
	Tue, 22 Dec 2026 09:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931448;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I2FG+/8FdAe7mmjsPw1JdNF4lISBAeG8VwOfAyWR7ua/CcJCm8nzuI7tGrfl0rb62
	 vAFs1n6zleQ5NkA10Kp9Z1OyqC/9CPaEyaDkApuF3V/THJpLhUeY+IUVZqv7hjR1Eq
	 koKGmsF+J5UjdX9de6Ub8LIVfFXH/TQPquv+4Ayz+MOyORem1KZjuWzSr2NlzevTKG
	 L3JxcB8L3y1vH8wQTjEPctw5b0k3DsUh1euKVCpIsUjtwIqS1y2fFcjWicqF2ctk2J
	 Z6i1nAoLE8+Yyrwocra0T8pDgrn0NhoNDtR5QQVe2L3Prf33iHPb48rSn26FBgnpLX
	 eP++mwzeSCvkg==
From: netdev-bot+sinfo@kernel.org
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, ralf@mandelbit.com,
 horms@kernel.org, pablo@netfilter.org, netfilter-devel@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/5] net: handle LCO complete checksums in
 inet_proto_csum_replace*()
Date: Tue, 22 Dec 2026 09:24:07 +0000
Message-ID: <179793144755.3287.8970372967792482144@kernel.org>
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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
