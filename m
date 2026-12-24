Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119904;
	b=d1bhBL3s/ecus1wuEpb+osR3qpCDbljt8pYGDA6y3OMLyh9IvjNZLQM9VHkX5rt+bHYs
	 wDTWeWifdGC/QA7EZHSVTR1jhGVl3E6oPahVVTYQ5dQHbDv1Zglufjx1uDi/2jdvGX9L7
	 g7aVLi35yoPYIZu6Ec4H9IFzeObXdn8g0gBCJQgNNqOkYUcHSUxSyqQWNx/jnzcRgnIWP
	 Cv6R5g2XbxpuutA78X6SUg3IHEbhsePwFD2mROCmrlQe0V7m/BdeNhFhOQLBX+iI/k1yY
	 ogYnVf/b5wjxOdBLb0OJ3GwXg+vIqXCRylD6TOuSj6e8v/NzGOcokl5FVcdQA4PKHmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=g4fz+h4sPQsijFfFkWZphEU6bUeJxGEJZtzoqG5PjEuwWdxK6u3HEsSSb3w/98iqRQOQ
	 VYOJ6I2/CYQE1zec3AkJvcXO7ASzXUYOAod/UEbVEOoKBQX8bV0xg+HG3wH5x0f4n6LQ3
	 f8CuNQ+YhmVd4/sfCEGllgf2aW+/Rla9yIvenktPsPV4KKH7/noGq+vdAFIzHfIiXoZBb
	 7uAyGu0K29TOwTnN+3dflKssNUPxx5p7PElC5c1xcA9eN+Tj4HN4eIbVciYDdi1tUjI5E
	 Y9oY20dlsdhJlGzLM2guUycftMVBIJPzA02Hx3ToV334dll3kgcBVVIax2gysse4ptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMkzS0Xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C8C606A31A;
	Thu, 24 Dec 2026 13:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMkzS0Xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5961F000D9;
	Thu, 24 Dec 2026 13:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119904;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CMkzS0XuMTf5EW6ZWJYiv6bMdklypVaS+tSP8iZ5BglKFHEuYnknipHFEa9izLZ2z
	 lcPJyW+B/VLvs1ZahZ+VHonkzY8bGJNgIjiGssOthCivll68Pyc9qIdaGY6thKFcRe
	 cFYnTh1ZLK//qFU6/Bo364GOY/VQETOMjDKVn5dnxCJt4ol9qJutD66V/UvRSAba26
	 ssy1d43BD40ydqwW0qao+FtBqjN6A4n9p8f51wC0PgMNClpEZYH4oi3OUgzWnaaYCQ
	 DOFo1uqMIoi0ciLxgvc24Qv7RH2g/2J9t4jQ5zdNvkxdfXlRzMlRF47sigFbuiJhJ3
	 WkDZ3Z5q2v3UQ==
From: netdev-bot+sinfo@kernel.org
To: Karol =?utf-8?q?=C5=81acina?= <karol@lacina.io>
Cc: netfilter-devel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 netdev@vger.kernel.org, bridge@lists.linux.dev, coreteam@netfilter.org
Subject: Re: [PATCH net] net: bridge: Run prerouting Netfilter hook on
 link-local frames
Date: Thu, 24 Dec 2026 13:45:02 +0000
Message-ID: <179811990289.3287.17807708067590721983@kernel.org>
In-Reply-To: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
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
