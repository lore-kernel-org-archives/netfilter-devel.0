Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903447;
	b=ZxhiA3H+fi3QRlSiCudlgc4x3DkYc52FeL0d+ARmLT5Ena9N99d2I7Ysw6gR9yVV8VqD
	 p3M9rictDr1bDisgQGw6bK7jZ2QiN2yphQH9jpRsskxxCAgvvtR6MR4cX+AOe7bBJCoG6
	 c1oy55RjW3+TP2xaLQbcpqj+iKxbzopJ+0AJjlHCK+fh2gwwHUsPpzGtVD1QlKsy1FqsW
	 A5K5oa4S0jAED80cL50nd4kyoVMe70S0BbM56siacV8H4ex8cU97YfnNaD95G1anYFb7W
	 CVmpv+5hC1SvfFpu82ebgcRGKgpiD2mCwEK2yMqrEhQOI0J18xmqpqc8Jhe0hQHGhtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903447;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=xV2+4ZRZ9tvJAEhrdBkg66Ib8ivkwCBPeYM7A3yh9Zg=;
	b=l7y1uJgLL54yehbreFQ79ibL4nCXUdJRuMLQ7K/9g8LSALp539N/8p4i1JweipajaSDa
	 tmEPZhBYv1sZyU5TgqABIJO4g5Hgq/X0KKv+uF93MbJbCvp/rmq8ps3SQ6kXC5XvGW9qs
	 NcdAqtZd2wU3EWTlTNraCU6efyPZ0HAqNq9Oyxic7gfmZos6K3t6uiBd748DJsh+CqZ8L
	 fsSfQ3I4Y4pWgrnrQyKjtdtD+QKRGh43cvXmDQp2TUa42N/RKbONumnwqsQgrw2rVrD3u
	 irHOouljxZcZnq1SfbTscJ4eo1t9VcYV3fQ9ag2dVdPHb5abSEZiwsstrQTH3xZjVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=qQfPLKOL;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 899FE606A321;
	Sat, 28 Nov 2026 22:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=qQfPLKOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795903444;
	bh=xV2+4ZRZ9tvJAEhrdBkg66Ib8ivkwCBPeYM7A3yh9Zg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qQfPLKOLxCsyetk0VMfrng5kLFkVP1uw+FUDO6EbatV3qxLT4pmox2F5SjyKZCtSa
	 yxBNQy7SULbFaumKx7ls6OrM5H4WN408IMxfO4IvjGaHwUUZ2HsJ4orSupfMPoKMvP
	 n9RqXZi68C2X0BBpqq+WMlHh3BYlI5hWhoXwGD1exI8qVZOYRWqE7ui9Ijkgu1Jqpl
	 ZrR7ScrZ2PZt0bvYgxFWKG92OYFqEjZH9EwvewlmD/J1cSpyyAFEpB1+RPTspV/pW/
	 hH4mJcmsbz3/kbD619SycwcZLQizEUNlCQKEBzDOKykvvFN2wP1/DRHjZ7lD38Gl46
	 dkNSUGFCeNvWg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id B993360085;
	Sat, 28 Nov 2026 23:04:04 +0100 (CET)
Date: Sat, 28 Nov 2026 23:04:02 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: henry martin <bsdhenrymartin@gmail.com>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Peter Oskolkov <posk@google.com>,
	netdev@vger.kernel.org, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, stable@vger.kernel.org
Subject: Re: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment
 reassembly
Message-ID: <awtP0lW3xmefK1Ol@chamomile>
References: <20261128143710.811389-1-bsdhenrymartin@gmail.com>
 <CAEnQdOpWPRRjNepc4zoL56hQqPFr32UoUbuaGmHKj8TPRkADjg@mail.gmail.com>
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
In-Reply-To: <CAEnQdOpWPRRjNepc4zoL56hQqPFr32UoUbuaGmHKj8TPRkADjg@mail.gmail.com>

On Sun, Nov 29, 2026 at 01:04:26AM +0800, henry martin wrote:
> Sorry for the noise - this posting is a duplicate of
> 
>     https://lore.kernel.org/netdev/20261128144437.819730-1-bsdhenrymartin@gmail.com/
> 
>  Please disregard this copy and follow up in the other thread instead.
>  The patch content is identical in both postings.

Yes.

We're now see a flood of duplicated reports from "security AI folks"
that do not follow the mailing list.
