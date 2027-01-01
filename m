Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808986;
	b=R34HTVw7XktaBvHSXHqW9Ntrrh7ePTwaIEcPqGkqu8kjnpIbLvuJ7paYCkXoo09nE6qP
	 VT6Jx3sZWyOcqyagwklQ0QQWox7F8BQ8gNDQ0ydBeLAMoslsBCRBehh6/LxHTTwU9DDvD
	 Otvcdwbt3ZapO8bm99IUpF+CJbbVB4y/y3WviPNoEFOLwMjE/LL17SVcM5+XkEt7qEole
	 XhU3j4tiVWHqIM31a9DyxnJ82SipEHuVneskxI77jC83xYp0URaK0AE1HU/Sxhs8BJ18j
	 aMqeBT77JN+0+Dj7ZhBWbnGCbDVNa74Tv3WB50I9r/XDkZ9lNcnxqsNzhwYWFLrpX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID;
	bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
	b=48W6TQi7wKZNSKh6qfc2op4AS5RWqbv4Xfa538PcsL/sHw8RPoPQ3nOZCtdXwx/l6U3B
	 8jxh3VBSKyC1HnixPbUNdFc8wmVdDltUrSaO/tl9hem10uCY0D+nZJ96G/claRH6OT72b
	 gRKZPWgxLLLFadYU8KnYZfYXt9E0QkeV3Sc1ouiSf9zq7T+Te77+TJnsBjO/uQX1sJp31
	 c4rs8TgnhXGOSEwlBSm1vxN+NOgZeweRzYhBtrC4gFeVp1S5WG4DDZ1jPNBqT4IcT4CvU
	 hCtVQsHMObFp8DB8GUKUXkIM7E0Q8AEcDMZqPCY4ChktOT1uNgV2rhl3hPGqMuUx5LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoB8JOnD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5F3606A31F
	for <netfilter-devel@vger.kernel.org>; Fri,  1 Jan 2027 13:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoB8JOnD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so58715005e9.0
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 05:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798808984; x=1799413784; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
        b=HoB8JOnDrr2m4h6OwM8cda0RruIHp+QkMPGn7QXk8mlEh7wfZf1PyziB1TBS7+45c3
         OYXwnbi1kPhOljd41ZlytMQN6dJpo8qVsq5KWjKo0cA8XuFScspAi0n1dW3OuEJ9xgTm
         hA9JlccOCZaJl+YagXVTyi7WFDmH0yLKIB9J20uOzVlinA5wUqCstdxop9pAS9yQ9uNm
         ISqYCIbRUr42kVGF4pzkVJ65hWCfADwJSZHFRC5xBC+nMn5PbmxNpFOAnNUbldobdhmV
         yfuZiPLsVsV3dHHR37eubBHbfuAv/lLT4Oz6XXB17c4UC40BAU3W6ERgRsXgEY0bU/6I
         xo4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798808984; x=1799413784;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0eale0/wKc82rQGv5VMguoKnoXrn0zklsIv5NqHCT8=;
        b=P4zmrYLDh7lj1LVoq+Bi2gT1I+zD0xrvUZQjhSVVbKK14PdULEPQgZd5SUWsxtsSPH
         eM2Il4F4Bf/DN+U1W9IwumyHkzIMkWv9D2qhxkkYTc6LSCSQ43kafHzc63+vJ+2Cgplw
         Z7DbKiDFZiKqkwQSqBgZzQR/4FgW0yCa0vpD0fmOFzTOQOhUa5WL1SQWWAN7BsVhWJiV
         6iWkbIVAuvc/yIHNeQmNoyGwfVV1X/V1Rn0Tiba25fnUs/V2OWNJv5j2NtUB8ArLl4xF
         M8Yir1wf0ctLj7cN6k0szBG21qVNWq3XWGaSA4kFS729xXCt61+QrtD+2LzBhtV4lPZX
         5QIQ==
X-Gm-Message-State: AB4q+uEjw8xIk4wdWdeaaBEEIhNrseCfO8aptc0YGc8X/Q1l6m4LIrc4
	Jl4vZ9CV4JgoeWzzldmk8jS4sM3xDr2yATkJFesGlkbDA6u81g/HNZf2
X-Gm-Gg: AZFdTZcFHxpSv9VNy3ae2ZCZ1XC+9t995jv/STjGHTG4DXZOdIM7R2gL32Eic/PSJS/
	BZdMybOpyxVx1fFdkGiD9QxU8rMgzAu69H8s1C4tOJBTyd/VQLFn6gkJMt0kDsLzev1bZnez0vj
	Tt0z6S5J/XMVJWXlmN49YBTa1uBnWyNVU4M31wae82fwbaM0n6PcyMTXjkuzihuY+VFfHmLytlj
	3kwTf3z+o6+6IUWbXzqvvC7Dc7RbIPMx9mXrABbgg0DmMNVoccZkUdmbye2IlnvuPT4M7I8MNqT
	rJ6mnGbt7DFTX8n2mWhTHsDR7Sc3Cxjefd7S0MAhMlpbBdEMNAjDLbAm/TeoPog+rs5GDLqhaIX
	3aJp6DQardpUCdv3P3cnx3JAZ327+/EBPsxU1mOoO+S1GgyJXCkSFGKN/l8bQjAyN5uJm1MA9H2
	uNKkqlNn0Kgk4+LHum7lnhv3w0YXrZ2X4o2a9dqnJgpJGrfCm9io14W9kTkdzQP3fmpoNUroj60
	lBgBSb2ho0AxMj4X0gsCs2UGyOwzNvEh8S4njJiaNpIcbGJbybASynGQhdQj4yqZnZLGmy9LNI5
	ocpu4l1M7uYxysVuGGt1QpupdC24SWYEcm3enU4wwrmzq/uhJccHaekzh//4d8ecyxPXZqQNdoX
	KwdpkSfrwyi5QytlvtnUXiHHlyh3W9R2UUzvvsaVXMZ6CZ9wtM/Fj4U+AG5qWw/X3+nW8Xt9cYQ
	2dBiYnb1ryAIZkJkdIAqIOO4aIDyS4ytN1vT5N67ScHZM2VG5SvrcEmohsgZ7pvJ/xEqi+znxve
	RQbWnX5kTg=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr514206875e9.20.1798808983806;
        Fri, 01 Jan 2027 05:09:43 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm76856924f8f.1.2027.01.01.05.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:09:43 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: Re: [PATCH nf v4 1/2] netfilter: flowtable: leave the untagged pvid of a bridge port out of
 the flow
In-Reply-To: <20261228173811.3078484-2-julius@bairaktaris.de>
References:
 <20261228173811.3078484-1-julius@bairaktaris.de> <20261228173811.3078484-2-julius@bairaktaris.de>
Date: Fri, 01 Jan 2027 13:09:37 -0000
Message-ID: <179880897702.244594.8280532088377062508@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list

On Mon, Dec 28, 2026, Julius Bairaktaris wrote:
> On a router with its LAN address on a VLAN device of a VLAN-filtering
> bridge, over switch ports that send this VLAN untagged, TCP connections
> stall once the software flowtable takes them: the replies leave the port
> with a VLAN tag.

I ran into the same problem with the in-tree mt7530 driver and tested
this patch on a Z8102AX router (MT7981 with an MT7531 switch) on
net/main 32e1a480465c. Both patches applied with git am.

Setup: bridge with vlan_filtering 1, lan1 with pvid 20 untagged, the
router address on br0.20, a flowtable on lan1 and the WAN port.

Without the patch, TCP stalls right after the handshake in all 16 cases
I tried: software and hardware flowtable, IPv4 and IPv6, with and
without NAT, both directions. 12 to 14 of 13 to 15 frames towards the
LAN carry tag 20. Without a flowtable the router forwards 109 to 125
Mbit/s.

With the patch:
- software flowtable: 155 to 162 Mbit/s in all eight cases;
- hardware offload: 926 to 939 Mbit/s for IPv4, IPv6 and IPv4 NAT, with
  one bound entry in each of ppe0 and ppe1;
- 0 of 2000 captured frames per case carry a tag, towards LAN or WAN.

IPv6 NAT is not bound in hardware with or without the patch and runs
through the software flowtable.

Three other bridge setups behave the same with and without the patch:
address on br0 with VLAN 1 untagged, VLAN 20 tagged on the port with
the address on br0.20, and VLAN 10 on the WAN port. No kernel warnings
with PROVE_LOCKING and PROVE_RCU.

Not tested: a switch that hands PVID-tagged frames to the CPU (MT7531
removes the tag before the flowtable sees it, so as far as I can tell
the new check in the lookup does not trigger here), an untagged VLAN
that is not the PVID, a VLAN on top of the PVID, 802.1ad, changing the
PVID under a running flow, and the selftest from patch 2.

The same case also works with patch 1 on a WE826 (MT7620), but that
runs out-of-tree MT7620 switch and PPE drivers.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7981 + MT7531, untagged PVID on a DSA port
