Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.117.36.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120864;
	b=hBuwfNROVRwbhALP0/lAwqdWTs5/Z3d4N5Eca6uWd9DXM3fAdMBmXehNXuC0Opqn6hoz
	 1Zhdz2n+UERZYEEAi0etfQJ/ZoSTm/mkwjs6NZZxgf/UWouwvLc9ab/ZzCWYqjiAQ6fO+
	 C2reRiFTsQp7FPDIQzK11iLwWrz2Qu0hyjFIWnT8rOB5MkEy4tsu1xcffTQFDuTWz1Zof
	 mCCQ4RfS9AgACekaW1sRcg73jyMll7qUG3rYJzqQVnrg5lwLjyK4xhA1tS+94saDZxZnG
	 aWHLeYhWKzGnj+/rg1x8WLlMs2OqvjUBWHRZHiygFvs/z8tpuza36Nu4B+Q8wtU/exA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120864;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:
	 References:Content-Language:From:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=02jSKvg7aigs2fFSzKPS/eOnlqQGmr7XKiKb8lBJQOg=;
	b=nDn8TG9yitDnSJRo/lQvVsIAbBBFFyEZqtV1HWwEHZyfagIQzDCz/WoEBIw0LZaBVter
	 wu+9Qq9acqj1y/R9GkQv3F6qt7XIrUEC3qHK0khYlIcRrfq++OXVvpvBYFZ+eC8jsLuOu
	 sl78WzLR7BzOkP46zT8JWIsEnV2Xa6vV6XonCM+XDg1SuSEabn3nCWeR48Vu3uU66JrUV
	 +PIM7i9pkSABa/da6wzhucYvCHwVG59imll8xZ51UC1ITjB/BHg5ixRrW0aZ40b1w3OY5
	 9mI1yYr4W5M4GP+F1YmnvvN1BESwof1Tv9oHn3ZVizU4JLGqvaTQiZYzwe/tB31H2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lacina.io;
	spf=pass smtp.mailfrom=lacina.io;
	dkim=pass header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=kzx6+NyP;
	arc=none smtp.remote-ip=195.117.36.56
Received: from lacina.io (lacina.io [195.117.36.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57632606A31A;
	Thu, 24 Dec 2026 14:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lacina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lacina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=kzx6+NyP
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=lacina.io; s=mail;
	t=1798120860; bh=ha3yQzMVg9yKL8CGJNx4YJT2ncuSmT/jy9AOn6VNRAM=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=kzx6+NyPCicpmlHKJSpMyyZr7jq6OSgvAa4RO09B22bflVgm/S+Gg3eTd6k+48Z7N
	 MCLqOreRI58WfZPACCuhOBWGRE8DZ5ZaMqvyZdrh/65MNLJlB3SBf+5InNY/sz9aq3
	 cJ9E3bBqYqr/NQOjBJTI63C/hBm+H+YAve72Zr8SPNFkKclJNXe7wUKSbQ5ifRA45V
	 lu8PTVWpSqq8mwp2fI7iuoqMfaO1OHAb4lkOjmYxukMwy2s5a/BQzo+LoTwy8uqG6y
	 wyUJ+X5e8Sk14RpIkolXS7cea10L/O85bN3zMTskYcU5Zbykwjwb52n+9BMW7wMkIm
	 I1ZNPrOzd6AuQ==
Message-ID: <b7729653-c95a-4405-b3e0-7abfbd1a5797@lacina.io>
Date: Thu, 24 Dec 2026 15:00:59 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH net] net: bridge: Run prerouting Netfilter hook on
 link-local frames
To: netdev-bot+sinfo@kernel.org
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
 <179811990289.3287.17807708067590721983@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Karol_=C5=81acina?= <karol@lacina.io>
Cc: netfilter-devel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 netdev@vger.kernel.org, bridge@lists.linux.dev, coreteam@netfilter.org
In-Reply-To: <179811990289.3287.17807708067590721983@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/12/2026 14:45, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

I found this issue while I was configuring a libvirt virtual machine for
sandboxing potentially malicious software. The official recommended way
of configuring networking for such VMs is by having two interfaces: a
bridge device and a transient TAP interface, with the TAP owned by the
VM and slaved to the bridge.

Well, actually it wasn't me who found this issue but rather the LLM with
the help of which I was writing the configuration files, including the
nftables rules. I wouldn't have found it otherwise because this behavior
is not documented anywhere and is actually explicitly excluded in the
manpages for nft:

> All packets entering the system are processed by the prerouting hook.
> It is invoked before the routing process and is used for early 
> filtering or changing packet attributes that affect routing.

The LLM found this by analyzing the source code itself.

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Yes, I quite easily managed to write a reproducer where specially
crafted packets bypassed the prerouting hook.
