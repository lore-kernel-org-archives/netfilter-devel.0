Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007555;
	b=C/FuvZKywBXcQWte6Be8USGptYJdLykBrZuqSuMPcBdG0tsfE0k7DBU0hviXMJNfSGUz
	 GFCo61ItEeHHRwMs5pwNk6fnGu5l8fykz067yDkRvNdxdya/vDNNMLagkqBvJv4waHTne
	 SVmTOWl3HHyxu2D3cy66hxtRkLdfp7cjkfBmPqlM5zUXKgUGHXPFkVYPIMkbgY0/wRzEW
	 OTzXXaUpU8DiP76a9jyKfPpX7WdkMkCmTB/2B2+gDaPPWzpNpgKiUUiPywu/f4Hbq2D6c
	 BD22RaMIFInILfPcesz7n8CjQ5bdQyPXUDsPhlgv35gNGN7zj+/YOPuMCmaIPEHAvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=nyuq1WVa4NzIULKh5e51YTikq/xwnfSdmqYGTrgg8EAXiRzeO5gyMF82rsyeWH8gFcK9
	 9JSL/nfn5wxmxbpxn4YuAJjQWIe4pxydfj0mGNSlN67EtkPgo0skIVjbe9k1rFHzad9u5
	 QXr4Ev1+V69drcDZHzMO1olwpfeEUgYPIEgbtltL+mBToXIqz55+p1RBHiElaNxmCnkwC
	 t7iRU339uR6kXOw4kYweCWd7u8fo8zEqDADXRjuS9F1fn2/bYLDqfEQYMi0DWVIbcEdVT
	 heO+cWaERlFX3HZ4mtnQkR5em2ZAWi5G2Fx9wW7/vaRrZLzerTIszG0KKJon3VKSddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN5FVbPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDB2606A329;
	Mon, 30 Nov 2026 02:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN5FVbPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52CD1F00919;
	Mon, 30 Nov 2026 02:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796007555;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fN5FVbPuLYvv6omPnYT8Lx4ITEdEmf1p0F3nXPfymoLS7d64BlHZS4VGTxwMCCAg3
	 tNiDJN+uKPAhjrRdK30a1+fU0z2Mtc6nPA2WJq0TsOwdYWly6xeQwUgFQXhUk3jJhC
	 +DgIGDQUh+iKO0o4WW29lgQ2/d3dUXpkUs1iZH0s51BsR2cwU3mKwdXpGdaYwKCRAc
	 gk9ZsyGv7UhI/t5km6U9hnB42chkTmSw22t29/svkc+RHTskccOJLN2cWEePXNp6DV
	 /wpGRR/GIBdBFSBHGae08HKB60LJjGS/fOBj0Wf5/g6j6efq8irsHWdlnSyr9b0sfe
	 c41xFjSFrNATQ==
From: netdev-bot+sinfo@kernel.org
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] netfilter: nft_set_rbtree: clear stale rbe_end on
 unexpired start element
Date: Mon, 30 Nov 2026 02:59:14 +0000
Message-ID: <179600755431.3305.2560932631899691797@kernel.org>
In-Reply-To: <54EEAAE000DA2911+1796007358.199103-1-huxinyao@kylinsec.com.cn>
References: <54EEAAE000DA2911+1796007358.199103-1-huxinyao@kylinsec.com.cn>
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
