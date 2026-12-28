Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479496;
	b=38eU+ZyD94+xf1jBIzZsqIGVodHIO2/U350UNUVHo9QYLPVzDLAaMPMyIx42sFqHjWDU
	 zPE/cNhisBICUlPLeYNbHimDL/a9kkB3Nd8JbBAExXOXe2wtL4h60ksoWXcg2dMrjUTdE
	 6x+q+OuzCHXm8JW4BeEMztfbblgXgQE1l7765i4nC7DSTEfDhW/6S9lhaugT8Hx2vjGtm
	 dB1Mk8vS9+2UezEeMEMi5sOk4pvbmFgzpBkAloRShRuJrJIRALjTVj+wnROKCSa5I3/6l
	 /LPdfnaZShiLokYTXPQe1mLinU4xVUeT4Eke8Axqhm7O6bUZcCyeg8dnYC1uWM/Nylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
	b=tlmSTJLJE/3dnKmyX5AitIq2eAzgp7kivyyyAcC3d+muFXNUu+6lQAievuXFkLkKQui5
	 ZGtVlaPdRNfeYx482U07qMBRcarE8nDNF5sB7/7ZsQvN/ub9DCJ0CWz41MyR3KAZ+bNJf
	 7XJJuyHXPzvVGOVO5dpV4k170lSJg0WYp5EyxUXDXiZqSiuq68xV1NKSEAkldobix8PeC
	 HwXi2SsPAPEfk6l65wTFvdEdCpZXUvEkFtZBnbyyqZvlrOtzzGsYUQsQR17GaSQSIJ4ab
	 7NN0a8GuV56prU/xCNdhfGu3GC7A9aVOX+m+nVeAd1if8VHryW3kRrPde6w6Y0ntZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RFK1acMz;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF8E606A682
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF8E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RFK1acMz
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so8764977a12.0
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 09:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479494; x=1799084294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
        b=RFK1acMzuYZAsWAdADi4b9RCS3RvKG0Yk4vGJFTM3XGt4mkvJEBf4Xo0jn5vL9EhzK
         xt9ziSif9HDTuA9G0wZXQxK3q1Y5P5hCWfTMTXU03L7fSpEZilqLhjIsBJriup0eCxgN
         tEhH617I4n/3KLddrRx9J8cqPnIn1pIOtC0gMphShlr8VA37wg6KpsQDfKHh3eZ8FqLW
         xvdvJazlRg0DUqYRlI9MHd2fmjBTFGTeicloTdmduNP3KjJPyNdXcQ5vKyoE6hqddiVr
         rc3ZwbULBjKfK1ALGtEkQDbDLWyIjdbAQyozyFyOnQ7KACN09Tsq3tShx1xH6Zva9QLN
         FKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479494; x=1799084294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xn+sJwQf10YEOy/pyxMUwhiZCtvNMryFSdWM512G37I=;
        b=jgjwupj3/vx5xYrY5V4l07qhIaUuAw0JU8vkonxE/m2HCjNmzgBV/W5pOfPVc5B6Am
         e6wHkLqtx2a0GuqXJTRf8Jnx+y13MpTZIqCZkoTXWM6g7mC4HAVbvEwpebI8qjxOUjkK
         c3972ACuU6Hr38HBzqaf19oBWZOLwV6GzPNRFP+NPwxvZx+1MOLEPwNwVgqvCO19X4z7
         bGH4mK7v1MWnCXrMuCo1deJ1kLpyxBxuhzYrQs5aXYxyDel+pE21sgZWGy7i2hHHXY2L
         QB4Ykztan+r48rJdXmSbBeVXPO5RG8dA3T6mSVRCcyz/dOvcDPjHfq+n8BKsIFCQFsAX
         Tndg==
X-Gm-Message-State: AB4q+uFJxm4Sz1yg/AuLF+QH8n+tEvkvAdyjs2tYz7EWszbtOGZ1yEBe
	23g3s7+oNWzLJ2MZofBCFVEK319HtHSzfItplR9lY3r+Ql8c5sMYQd5x3UUulq+q0V73qAt4Kkq
	qKN5kgLzO
X-Gm-Gg: AZFdTZdgNar/r6Fove0uuDKRb6rZxClK9x8PVyM4abkMiHzoFdy2a7h5+rOhVEAJaFw
	OMa5oCTMW7F8GLoZun0GbXv0Msz4ZrTYpavzEYn8+AggWdvZeAA9NxMBkkHxwAPH41fVqY9xTE0
	MkXIEJYQ5P+0F8ulki4rAFNI5mg1lD4yvz8EQDnBZsT9k0URA5rMNmVLIBASI2RdclOQvU4YY+8
	q8EP7QV88QELkRC0xTbAcpXiXKOoMjwInunlUV1LPJOd0ilm3YCiaqBKGRnc30YlIo1/2XGuF79
	NmZgvfDvA814S6GkQPErtNFl5zics5PanvlCvxzNQfuquw5TWog9bCh0WDXPOj+W6nL6vjG97Ya
	VKTij2a7HlGy0CzqEUxW/leT91enpZ5u+ZILHKu5Dyve780hdmqJC5eCnQEpcfC5wra3iVG3m2a
	0iAbde75IIDWM7AOwPmYT8FJf7CxwWMQML3TpKr6aXaHMQRn5Ey+qDrx+XNX29xMehTE7pUKgfQ
	MDpUY8W6bfgne5e8udDRpHeFwvkpHd1IlxZSTOgpO3+letMREB0kkTh31B12OA+ia8xHUODyigH
	bzY/GYfOA11ASJXDsUcwjCLsjdXY+kiPyH0WiAv7pLJXVt0pQElNmGvs788KiFnoxWY+sESNbPi
	ib0olTRqqG0THQbyR5Ro42y6Gfv9g+H+5kGPdspmuDAm067vfqDrHrsSRE9WnJs2L1DaSM+9j1K
	EMR7RNQElGtVNhnbIz46qoDYMF2wqhT7rtjZ8jDAyP/eetSvmIt3djr2OeoafreaVP3huwbSAKz
	wjRQvZJL5UOY73+MSJ1fnf97kVzV2Q+ehN8NQN2deEebj0dBZoLmu02MrqIs8WkZbtgwuibqnxu
	/TE+QSfPtoajlaxAzrssmi9n+qKBfCwxaEIYzh4lgwe15/YJqluCWWonGm+6Hg==
X-Received: by 2002:a05:6402:c550:b0:6d6:38e:ba62 with SMTP id 4fb4d7f45d1cf-6d6038ebf39mr4603379a12.43.1798479493603;
        Mon, 28 Dec 2026 09:38:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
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
Subject: [PATCH nf v4 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Mon, 28 Dec 2026 18:38:09 +0100
Message-ID: <20261228173811.3078484-1-julius@bairaktaris.de>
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

On a router with its LAN address on a VLAN device of a VLAN-filtering
bridge over switch ports, TCP connections stall once the software
flowtable takes them, because the replies leave the port with a VLAN tag.
OpenWrt issue 27001 shows it on a D-Link DGS-1210-10P.

Patch 1 leaves the untagged PVID of a bridge port out of the flow and
ignores its tag in the lookup. It adds a bridge helper for that. Other
VLANs that a port sends untagged and some stacked VLANs, on software ports
as well, are no longer offloaded: frames of another VLAN matched their
flows. Patch 2 adds the cases to nft_flowtable.sh, with a software bridge.

Tested in QEMU with KASAN and lockdep:
- dsa_loop, changed to use the mtk tag, with a model of the switch that
  delivers frames of the PVID untagged, or tagged with DSA removing the
  tag, or tagged with DSA keeping it. Without patch 1 the replies leave
  the port tagged in all three. With it both directions are offloaded and
  the replies leave untagged.
- nft_flowtable.sh: without patch 1, the checks for five of the six new
  cases fail, IPv4 and IPv6. With it, all checks pass, three runs with the
  bridge built in and three with bridge and flowtable as modules.

The check in the lookup takes about 36 ns for a frame with the tag of the
PVID and 30 ns with another tag, in a KVM guest without KASAN; untagged
frames skip it. struct flow_offload stays at 296 bytes; the two removed
fields were bits.

I used Claude (Anthropic) to help write these patches.

Changes in v4 (the first five from Sashiko's review of v3):
- 1/2: keep the tag of the PVID in the lookup if another VLAN tag follows.
  With an 802.1ad bridge, such a frame matched the flow of a VLAN device
  on the port.
- 1/2: one bridge helper instead of several calls and a hash lookup per
  packet.
- 1/2: do not offload a VLAN on top of the untagged PVID if a frame with
  only the inner tag is in another VLAN.
- 1/2: read the PVID and its untagged flag consistently while they change.
- 1/2: a bridge port that is a VLAN device itself: compare the port with
  the lower device of the VLAN device, not with its real device.
- 1/2: with the address on the bridge itself, offload only if the PVID of
  the bridge is also the untagged PVID of the port. This replaces 3/4.
- 2/2: new cases for a VLAN on top of the untagged PVID and for the address
  on the bridge, which replace 4/4; ns1 uses VLAN devices and static
  neighbours.
- Rebased onto nf, commit messages rewritten.
- v3: https://lore.kernel.org/netfilter-devel/20261219113041.2591059-1-julius@bairaktaris.de/

Changes in v3:
- 1/4: keep the tag in the lookup when a VLAN device on the port receives
  the frame; depend on BRIDGE || !BRIDGE_VLAN_FILTERING; remove
  ingress_vlans and in_vlan_ingress.
- 2/4: new case with the address on a VLAN device of the port.
- v2: https://lore.kernel.org/netfilter-devel/20261206230517.631458-1-julius@bairaktaris.de/

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
- v1: https://lore.kernel.org/netfilter-devel/20261205211954.22155-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port

 include/linux/if_bridge.h                     |   8 ++
 include/net/netfilter/nf_flow_table.h         |  17 ++-
 net/bridge/br_vlan.c                          |  49 ++++++-
 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_core.c            |   2 -
 net/netfilter/nf_flow_table_ip.c              |  28 +++-
 net/netfilter/nf_flow_table_offload.c         |  10 +-
 net/netfilter/nf_flow_table_path.c            |  46 ++++--
 .../selftests/net/netfilter/nft_flowtable.sh  | 136 ++++++++++++++++++
 9 files changed, 266 insertions(+), 31 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

