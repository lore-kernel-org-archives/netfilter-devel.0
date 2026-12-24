Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126431;
	b=z8IBEJxjCxedIMJ2r7/aJUwGGFg8AETTvsUnRsbnIk91zPYRs83DYboKzzco4Kmj9xup
	 VLKMR7zAuFjYYaBAE5XK3N5cgEDsqOpAjam88GKbC/0WFVYjlB5G1C8/dTT+oXGn4Mnm6
	 lNE15neC0qWopgayTB1Kl+vRNutxDSQBcJRnTLhS4+tQf+D6gSnzpkxsME3QDQ1RWQD5q
	 xefAe4cZf85WxPc+UJ+hvAQhyMTqL0c0z4UcK5DAYlz4Tulhcx/Dcjwua0LoENBelsrua
	 NVl60XG06xk6dAgxbOq4zHrn1s67y6eC1+YLwhS2Ux6pUTiCj740Q85DtVq8rxJRh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126431;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/r1Kqrb3twjU6pMTYsL6Ar8CIxkgISwG1q39fVA6hxM=;
	b=nvHx1qrEoaLvI++GZPBz92kGsWjEZaxDO7ord+n7ev7JTuQpc/Job6py3EvqxT0Od4gq
	 zZNPSparx55nTZQByXj0DDccty8CNpTpBmj7ZDeLjmsYhy7LzCrpucUwAatW+2ifpn+ob
	 LjLSTqsq9Z+LbBWevOvv0zul1BLnbrI6Cz62SeJWvYg1xlb3sa4035DBhwUMtJVosANxO
	 VRwNyE7iQC5rnqGpfmQSkHrg7E35IO6C6cIPDeGsJkzVwDIdm4cjwGoIl9Zw6IlY9RI9d
	 rpmfsw3HOZ7EYVqGpidnqgGW4Lr0GZ1fEXF0qnYuBPoJLA8q1BXzBScUcjr/AUoq9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IpZaN8+s;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F5C606A31A;
	Thu, 24 Dec 2026 15:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IpZaN8+s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=/r1Kqrb3twjU6pMTYsL6Ar8CIxkgISwG1q39fVA6hxM=; b=Ip
	ZaN8+sn7K3xHYHEPvEbnUlUO+3DRuPIjxf6it0nkth/OzbytEvDcvSCj224fYzHYFUuDvev5VDoLl
	4dujTtrVQI+uhBGIZqFJY9WHiyHIyDVXOjuT7lsJLiKqPHPCjiBfzqaZ1hZIHAyyF6mqrXt5B42tm
	7mAZPoRCTZp0IVU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgkov-006vfc-Mx; Thu, 24 Dec 2026 16:33:33 +0100
Date: Thu, 24 Dec 2026 16:33:33 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Karol =?utf-8?Q?=C5=81acina?= <karol@lacina.io>
Cc: netfilter-devel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	netdev@vger.kernel.org, bridge@lists.linux.dev,
	coreteam@netfilter.org
Subject: Re: [PATCH net] net: bridge: Run prerouting Netfilter hook on
 link-local frames
Message-ID: <a1694369-b67b-4e30-8895-69d172de50df@lunn.ch>
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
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
In-Reply-To: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>

On Thu, Dec 24, 2026 at 02:42:29PM +0100, Karol Łacina wrote:
> Before this patch, arbitrary frames arriving through bridge ports with
> a link-local destination address would only be processed by the input hook.
> That contradicts the user documentation for nftables, which unconditionally
> says that the prerouting hook is called before any routing decision is
> made.
> 
> This patch fixes the above issue by consistently running both prerouting
> and input hooks on all non-forwarded link-local frames.
> 
> Running the prerouting hook on link-local frames does introduce a bit of
> complexity though, because when br_netfilter is enabled, the frame may be
> stolen by br_nf_pre_routing, which will later pass it down to
> br_handle_frame_finish instead of br_handle_async_local_finish. But that
> only happens when the frame is an IPv4 or IPv6 packet, and the link-local
> addresses are reserved and should carry only special link-layer protocols,
> not IP. We could accept such weird packets but bypassing user-defined
> firewall rules is worse for security than unconditional dropping.

Please could you think about it from the other direction. Is the bug
in the documentation?

Logically, link-local is never routed, it is link local. So why should
it be processed by the preroute hook?

At minimum, the commit message should indicate why you think the
documentation is correct and the code is wrong, just to help justify
your change.

     Andrew
