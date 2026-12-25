Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.117.36.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161522;
	b=L+1g6rjD3mU2N1Jx6GKvzM2x7xEKQbijKbxQ2+OtF5ASYjhWb3Xw5gSadRipQBT9G9l1
	 YfatIpSqKdqFpTqeRTasCsnY0GaqlPJZtWxbcOJT3I1qnbSaK+/dv8Ry5yoPB+2j5ec02
	 3HR/tTJjCYChFfbxdZr3oJafjxxyOrwXOz+4NitjlHYpQ8Q2xbSN6KIujZMSbNyQOnulQ
	 LVW3E7uYymxNcpqy+grgesOl4BDs4f4scvwBA2W3gd56XZaXgoIQkOdspP8OsU/bjU0sE
	 sQPjBpNoQeqwUEZ28Npe1NOBoQmTQ1n4Oe2Sb71P/NCm19j1bhH7s/ALDjy72KFUMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161522;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:Content-Language:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cmfvfQyeFsserCibFQtWlPcz/kxAFcjtVttF3SHvu1M=;
	b=EPEq1ho8on5j5MvuhQ5TLHQEq8I7OW9e0RDG08PQ+WbYHQMXkjmajMgKBsALC/V1c3z0
	 IWCECSlRzQ+znv58R/fTX3TmdzbXzC0McDPBO1IlWFxdizMeifxoK+BbRR5J5DMYszxDW
	 A3o0p0Wkj8g+ijvfdRPW8CTrRV4BHszxLn95LEg1nuWL/SUcn8ncLIndbFFbdws0fGKH/
	 yNgguSrY0yFFbt16A+S/Y0j0uFCPSZFqUSXv9EKLA4mTO0bEveZurWebjWf/xLmWvG260
	 84fu447yoEd3oFeQdcFpdnwuo32bL8UDTir1FZs3vCM76vhN2Iv1P08a2hXF2sEaIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lacina.io;
	spf=pass smtp.mailfrom=lacina.io;
	dkim=pass header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=bw1HtHF1;
	arc=none smtp.remote-ip=195.117.36.56
Received: from lacina.io (lacina.io [195.117.36.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC9B606A31A;
	Fri, 25 Dec 2026 01:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lacina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lacina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lacina.io header.i=@lacina.io header.a=rsa-sha256 header.s=mail header.b=bw1HtHF1
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=lacina.io; s=mail;
	t=1798161513; bh=cmfvfQyeFsserCibFQtWlPcz/kxAFcjtVttF3SHvu1M=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=bw1HtHF1EnWfJtpSGvLPAJik80M3fHG9CcG0KyZVUoPdOOAMGRyzKNGWHITZ2Q5jO
	 IBx0ZJU60psM3Ggia8ScwvVfLyCVfsHcscx2gaS+OViVqSWoBuepByGejMX2kkLsUt
	 JoN1+GGO5UcNbEHtV2+APfPJOY2WbaYgFRRMe5YU7uMyL6/0xjGsjjfKa43NklCmeq
	 TCynkqU6lw6Kbpdi7yJPRCfYMyJh20cHdDpMROcAoKkYaLqP5QjFvl4bNKimH+doUV
	 B6q1Mad7Ivs0rjtzRrNPfRyhI2jAJAzbr6TDC7Rhfg7jz5rOrwKbJM6/Hm7xwdHXPG
	 wrZKr9X7Jukpg==
Message-ID: <aa61a49e-0204-4211-a720-d4b7cb5aa25b@lacina.io>
Date: Fri, 25 Dec 2026 02:18:32 +0100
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
To: Andrew Lunn <andrew@lunn.ch>
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
 <a1694369-b67b-4e30-8895-69d172de50df@lunn.ch>
From: =?UTF-8?Q?Karol_=C5=81acina?= <karol@lacina.io>
Content-Language: en-US
Cc: netfilter-devel@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Nikolay Aleksandrov <razor@blackwall.org>,
 Ido Schimmel <idosch@nvidia.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 netdev@vger.kernel.org, bridge@lists.linux.dev, coreteam@netfilter.org
In-Reply-To: <a1694369-b67b-4e30-8895-69d172de50df@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/12/2026 16:33, Andrew Lunn wrote:
> Please could you think about it from the other direction. Is the bug
> in the documentation?

Yes, that's one of two possible solutions. The code and the
documentation don't agree with each other, so you can either fix the
code or fix the documentation.

If you fix the code, then some user configurations that depended on
link-local Ethernet frames (such as STP or LLDP) being excluded from
bridge-family prerouting hooks might break. Conversely, fixing the code
will unbreak the configurations of those who believed the documentation
when it said that "all packets entering the system are processed by the
prerouting hook".

If you fix the documentation, then you leave one additional edge case,
which people could miss, making security that tad bit trickier. In
particular, now, if you want to filter all frames entering the system
through a bridge port, you have to duplicate the same nft rules in both
prerouting and input. It would be handy to have just one place where you
could specify rules for all incoming traffic, no exceptions, just as the
documentation promises us.

> Logically, link-local is never routed, it is link local. So why should
> it be processed by the preroute hook?

That is a good point. The documentation doesn't agree but the name
"prerouting" does suggest something that will be routed.

And it is true that no "routing" for link-local Ethernet addresses
normally occurs because their "route" is already predetermined - it's
always "input". (Through, they may be later routed by the IP stack
because IP packets with link-local destination Ethernet addresses can
have any destination IP address.) But on the other hand, the stp_state
and group_fwd_mask settings on the bridge interface can force the frame
to be forwarded. Can that conditional forwarding be called "routing" or not?

For comparison, I looked at how link-local IPv4 addresses are handled
and, surprisingly, it seems there is no exception for them in the IP
code. They are passed through the prerouting Netfilter hook and
forwarded just like any other packet, which directly violates RFC 3927
[1]. There was even discussion about this on the mailing list a few
years back [2] [3] but ultimately last year there was a patch cementing
this behavior as intentional [4]. Link-local doesn't always mean no
routing, in the kernel at least.

So... I don't know. This is a bigger mess than I initially thought.

The only thing I'm sure of now is that my patch will make firewall
configuration less tricky.

[1]: https://www.rfc-editor.org/info/rfc3927/#section-2.7
[2]:
https://lore.kernel.org/netdev/1277227295.3057.697.camel@edumazet-laptop/
[3]:
https://lore.kernel.org/netdev/20151203.143531.282555789343463670.davem@davemloft.net/
[4]: 5e0b2177bdba ("selftest: forwarding: router: Add a test case for
IPv4 link-local source IP")
