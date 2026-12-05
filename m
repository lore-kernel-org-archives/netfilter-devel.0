Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505598;
	b=yABtK4cKMYdVC61W9Jly8N/cNH4uj6NGJCFSQb/g9+D5aZzpxD7Dl9bD3OlTgmTe9Q/4
	 Oj6r/Wjmm8oKUnWWo5NzG+RP/cNjZmYQ+oC3xxjqR4KD8GRgNQd6UvIcaTcaRTBKhgZJb
	 kEqQd07Spfl3f7XLZOc6aqrgzWew166uVHElHl1XnMJ6JGsVZZVIWHxHHsOB77kTrPen8
	 iWzrwABkBNIxx82t6LjW5OgpwUgF/LGJx1ByIUyYA5hvy3lJ85nzxjSV26KJnTvujHi9m
	 12903+TaazOwVDs8jmudf3Dm8gPaRtsK6Z7cOIxuMEu29FiNSjdqlWMzzz2bFS0BGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
	b=ofmbENGoc4D6Dg1954n8eelFz8WUX+TZxZ3VQ9utRtSwGD/0M1dJ/lCdRg8jH67/TUgj
	 gOmygHaYfFNDbSu+WLHAg31O8bHx6skBKnf47dcDOSReiUIs4orzcVd8amHESuyf2u3Ag
	 aAgQqCD1RT7DsNSiZ7Su6Z52CBY8FpYX0ZWDSOJ4xIa/K57Fi3eBVlSDnSkauDQ3jHseH
	 c2sM3EdWF9QFvl6SmexlInzMuKdmEhC7/2X5qYpDzLg/J+Pc9Bre1pv+DPYNcQ1LpiHn6
	 OIxc+t/31mTc9wqFgFGbVbP4MeqWeXa92V8g6oicpgrsVqxGPPmi2EbBWD1ATE+DykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZXIu+qH;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ECA606A31F
	for <netfilter-devel@vger.kernel.org>; Sat,  5 Dec 2026 21:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ECA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OZXIu+qH
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so351284066b.0
        for <netfilter-devel@vger.kernel.org>; Sat, 05 Dec 2026 13:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505596; x=1797110396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
        b=OZXIu+qHpMDnEkyiGlI8yBWrt5Q17gXdXEx3L5iBDOLFgjM8z8fBqq2ztkZJaB2YI2
         oMsVpq/TJo00UveKZT6qwNe0xbZA7vB9cYqpbi9L2t/z+qkwH9s8mVJCW3TuGHq7Wubo
         fO3fLuxYQilzx2J27mjVo9tppMBXSrCc8bBoZoSRmtSpRsKMEosH5kZirCtubj4z57YL
         KurvY5qGjgKgrzOX6IKZXH6/BMZJDCU7r1IhDWziDK1Qx/WcmTxHQcoPVkHNQ+u7sqcc
         5YxUyrx+7vI54VML0QnzDQOIjZnjAF78uxktRWz/J3H2DiTBhxboZ0/M1bHXWfgaFv7o
         ycMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505596; x=1797110396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8eaa8Gu5ihbattkoyMmUPLO+XFUMYg1PXNskPJ+f40c=;
        b=hMTXRpGD11BJKVsxBvY6kuOHGCCAEd+97/YLSgf349vgzpINeMK6LKQmbHzaszE9uj
         KYlcAysKSuU0iq5jNUZIqCkxeMnNjeJSYqHAkfGfyqqFjucv+nsEryyNIacHb212DphN
         FStbDtGeP2sgxTCkpfK9wtIPRDN167gtXAhF+m1k4n6VwfjV9rAxa6H9is8yz9V+1gdA
         SEGLqmTVv+i7Gj+KGr5ENjB19gcu9GOQaXbc6D38Pvr9spLBCbLyoJ/YiVQ4761ojryC
         9Ej6X/qI3wsS6YThRuGh0zD5eNH//I0Def8U1CG/4ddv3zUfCK53an5R331vzdBzkRGb
         HwTA==
X-Gm-Message-State: APuU4Z8lbEg75xLu04nlgP+7XRPrWFNrOPOuByb35kxKOoAfXv8YClpU
	U0dQ8/0AnWl7TAiEkEPBAGXHYYmoY4jskeoS0uNZAS2JyShSEztPQUITcCWFYiMPsoL+M9+/Gz7
	A5hpKzNNr
X-Gm-Gg: AZFdTZeoDsPgEj9DB9ICsXIfHQFyRBvBpViWMaYJFiaafeRry4yTEj7IPOv0YVmSY0w
	xad4ljW7p2UxhLuALZY5u4UcBrOAG30JdnCk5FA3+j3cQbnNqkDgiRqfWcyib+qcqBUIip1S0a5
	7m0gtU3Z8LZveFRfg1i736VAYrxrFwF9tEAtTE+NYIigGvUrybqG4n8A8BsK9lB+6eC/hfxqIZW
	YiC8CDj0+srX721JDayIffqyfZJQaHyQDW2hPvJgz8VLOCY82p40Gu1wu6G8NpOT8wczxo7byQw
	iX6Yk/i2fxggN6fF3ScwnfbXAsh5fvdk+4SnDr7KW3xmsOaA37IFM+OcNyT95MiJzHROzg5cHXN
	wLg9mLZQ6OtM2/7Xc/eA/dXJxFs8XHfCp++MNEJwQroVm9upDkIemX8IvEfMkeCtYiMhktXsgc4
	gPnqZKNzrq3iJkN63R1G6RkYgAH0SuNgCMkILN3chRLjlVUPkTG1wxRtRAvNDGN61rr+fiLcXaX
	ifUyDR8VvO4/dVOmDboXYw/unfjCU75eGkIi6dOxGZAYsuGERDIw2oblOQHCWK6BGCL4iAMI5Aa
	2TcvCg+oC/R4aFsRIsz2dvi2KKnS7y21oQsx5xigmvJjFithAvSLdN4jgd0I0UCqTC0JwPfCPnk
	CtKdkB1BhpCRYG/q55eqanljQR5hB1g39/xlClp6T+tGvRqvZ+UGMNnmryEsTCvlweRDY2k2R/a
	xpXEKZaxjiGWNbeSsqw9FF8jURvv0YXKfrfd4Hf7wDusEnAbUZA1c6qvdLIvCRDp9RUWRAXKZ90
	sDJWtJasFIgAQQuJuVolvBUVLcJOkn6nY4WAxAqLPdnLnP50OTOLI9K+DR1V6li87pQEZBaIAfR
	uqORxprewRL6oKBGduXdWkziggukiI4Vuw==
X-Received: by 2002:a17:907:ea5:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c526252d478mr404884466b.44.1796505595770;
        Sat, 05 Dec 2026 13:19:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm282593966b.75.2026.12.05.13.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:19:52 +0100
Message-ID: <20261205211954.22155-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On a VLAN-filtering bridge over switch ports, with the LAN on an untagged
bridge VLAN, the software flowtable never matches packets from the LAN
and, since the transmit path pushes the VLAN itself, sends the replies to
the LAN tagged. OpenWrt reported it on a realtek switch (Link in 1/2).

Patch 1 leaves the untagged PVID of a bridge port out of the flow, for
switchdev ports as it already is for the others, ignores that tag in the
lookup when the switch adds it, and offloads only a VLAN that is the
untagged PVID of the port. Patch 2 adds the software-bridge cases to
nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes: frames to the CPU untagged, the PVID tag
removed by the DSA core, and the PVID tag kept. Without patch 1, every
packet from the LAN takes the forward chain and the offloaded replies
leave the port tagged; with it, both directions stay in the flowtable and
the replies leave untagged, IPv4 and IPv6, UDP and TCP. nft_flowtable.sh
fails its four new checks without patch 1 and passes three runs with it.
All runs with KASAN and lockdep. No struct changes size.

in_vlan_ingress is no longer set after patch 1; I will remove it in
nf-next.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port

 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_ip.c              |  41 +++++-
 net/netfilter/nf_flow_table_path.c            |  29 +++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 132 ++++++++++++++++++
 4 files changed, 193 insertions(+), 10 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

