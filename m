Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721951;
	b=YsVo58MWJttVIKgOFx8JtBw9mAN4TQGNBzvm2JkDmxE/KcKMY1g3U40YWpfTl1j/b9Cy
	 W6gGOqETynwML4kc2OuBz8PG3bXx9UbsPwr3kfH/9HATP11o5cHwBlgQ4cMZjl2XMJlTd
	 bF81nnY4yJlDYErxre5jfGsqfYqz6y3grIWlpJgO+e1D7C9TgZp/8TSARWAnThfnQ/TSN
	 TDXweJZShpNTeyIuAPPKGvTC/bO95eIETkq6FJOAxG/yJMTQPy3vrKgbvNJqyqrE0/0AR
	 HM/7eqTZTW/1jXauK3ds4/1v9FqJWdv+tAz1UvAVdonCRC264aM4fPYSUDFIR+fC7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721951;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=A5WqLUhjU+sArPx5bOc03GE59A+tc/uUx8Ju3pAsdRU=;
	b=weP9ffreOGISTiRZcK4cZeS6iLX4B9rFA1STUU6JZtiwV3ntgnEAR4O+TyQ5zsvHW3R6
	 IGSSVzaO2Cg1hhpfy/2UyeFIhrp4A3s/92s++n7FMjlu+mHy3x68psZTEtqD6p0FfRnY2
	 aGjak9cuzpnd2LoYarJP+qdkqGDSfTL8Mpwz+yuHU7gMMWhw50OHndygf9NCwJFRBjYNm
	 pJYwXAyhqbc1kM/KDkRgNET3WlswhaSa3c2AJxlcOKmIVLYsMr441JRLsU8Xl2fBML9/t
	 QiQbRbmlaAXiamwtqV7IXB9H6vwjziCpWVw/YQvD8NUNsfhnbzy4qrxjNM1wVdf0qFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RmjHIrmt;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 69F87606A32D;
	Tue,  8 Dec 2026 09:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RmjHIrmt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796721949;
	bh=A5WqLUhjU+sArPx5bOc03GE59A+tc/uUx8Ju3pAsdRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RmjHIrmt7MzZj9Bj0yU8KJd8DFHw/Ox1mre53nRR/79ATcZsVxU8LZbd7+AJ38Xzj
	 TRFC9Wqt83WikV/In+bpHqsrJmbA05LYLJPZANtW0Lpxbixxjl3ZUqw4uqd3SfGlc8
	 pJ8P2SjQqro+NMe4JyUWTT2TB8GPIcc/H1cQRMh7Lpnzg2kBr+AVA//nLaBq0U0HTn
	 gD4wk4COh/RhTnlBdYMQE5xoAzSdeA567lpKO8ur/9oN+nfYHRGTq3SKJcTJuzkVd9
	 h7bAogRrIsii9zR6Q+a/PNhfPIWMHURKe25bcPrwn2huyDF58E3Ex599k6INfkezuc
	 Eke39Eth/3FOQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3CA4460056;
	Tue,  8 Dec 2026 10:25:49 +0100 (CET)
Date: Tue, 8 Dec 2026 10:25:46 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Paul-Louis =?utf-8?Q?Charri=C3=A8re?= <plcharriere@gmail.com>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	netdev@vger.kernel.org, Jalen <jalen.lin@gmail.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>, regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: flowtable: remove hardware flows before
 unbinding
Message-ID: <axfNGhqpyMk-5lYr@chamomile>
References: <CAHqkChbVoGHrWtaFyGFaLQDiAunWw1qOpW-vKSgkKxWEfQ_tCg@mail.gmail.com>
 <20261026035651.40052-1-plcharriere@gmail.com>
 <a41e4ebb-cee7-49f8-a4e6-85bb94492b17@leemhuis.info>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a41e4ebb-cee7-49f8-a4e6-85bb94492b17@leemhuis.info>

On Tue, Dec 08, 2026 at 10:21:44AM +0100, Thorsten Leemhuis wrote:
> On 10/26/26 04:56, Paul-Louis Charrière wrote:
> > Since commit 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable
> > binding"), FLOW_BLOCK_UNBIND is called when the flowtable hooks are
> > unregistered, in the commit phase, and nf_flow_table_free() only tears
> > the flows down later.  Their FLOW_CLS_DESTROY requests then find no
> > block callback, so the rules stay in hardware: the flows keep being
> > forwarded, and drivers such as mtk_eth_soc and mlx5 keep their entries
> > and reject a later flow with the same cookie with -EEXIST.
> > Commit 5acab91458ce ("netfilter: nf_tables: unbind callbacks from
> > flowtable destroy path") had placed the unbind after nf_flow_table_free()
> > for this reason.
> 
> Did this change and the report from Jalen (linked below in the quote)
> fall through the cracks, or will this be addressed by one of the various
> patches from Pablo that are trying to address problems 13210fc63f35 caused?
> 
> https://lore.kernel.org/all/?q=13210fc63*

This is on my radar, I'm testing different approaches on real hardware.

Thanks
