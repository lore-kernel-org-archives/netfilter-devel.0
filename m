Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598319;
	b=4R+NWI3XX//YzK0+3iFL/OVWY7+2R6etAIehOvVFdyg1bmVQBggsWS4njfrpKHCVnmCE
	 P+1b51bjjhnNcKpz57d9KgHfhty3m7iHBZw0KA023itdnnqCn1KnUsZg3fF+U4MzM1m5u
	 aWSbbxIlQZAoZ9Ti949YTFzO0cq8wqh6MCNyPRb537lb82YXfEITOUKvj0PwHePiJbgby
	 4YHupeGPY0unVjwYr2igubeA9+4NHSsLl4ILaJoD0RVM9VY2BIhNP1EzAF4A2sHeiCt/B
	 fKqbxia0NrThZCOWFhC0qXzDSaKMiJCBA2PnvhOBX6O0lll75ZM+mbVWyjUvlGGYIBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
	b=3QHhyCLBk3u1Zvs7tM3/nLmDz2M+CImDN4DAG1MCOOdV+7p13t7zXr24ZT/2jZ6MzjON
	 NdYK2YnqWPUgf3qIndD2PK/+wAeK+uskKkQshKMKiZHuebhHeoaWykqkNP3D4otfGHkvO
	 fcxvvw6i9f+MsABe+lNWOVyG23Tg6OOdwrx662FsW2J38IvW3tkcbuom8w050KQm7XXU5
	 J1dwPCnQv8JylehVevdDqQE+1MVOPz00uQoSUe+LdE06va05HfN3oUsDuqKnbYrkF80Tu
	 VDG+jn2ckbxZ0q49oSJyo1G1sWuJJfPuNjADXs+j4CZfUr7Ru03MHfeFQK6Dzi2uA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sOj9TsGJ;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BDF60A6F64
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BDF60A6F64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sOj9TsGJ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3884286a12.0
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598317; x=1797203117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
        b=sOj9TsGJq2MccuCxs9Y1JIvRmb4hifuHgJ/x7h/6mbleMbEerF2hDa8jxCZrCvyi6D
         VsufIl5bjeZRwgZlB0v5muHr+h4qBbAaVq6FOO5uTTj6G9X3jCZeRmod5ymgJmcJ7ins
         YpTaU5DYP1CznmIpTy29Zx+FaeygrdZT+2HMO0/p8ehQotiXLSLDxbkZCKCgctQCbkFN
         gQfmYOnevaSpdy98GqjyNi82dOlTEXdsWe/Znq5oQiIFCmK6UKsrzy7F4/LnYVTOL5lc
         JEOAedBXhYn7Z2AVGAJZbo+KtYo7hmOnP1g8ny5Mnult4WpEhqSqcv+rV2jUbmKNFR0x
         yvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598317; x=1797203117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRCkh0dpHRLFWfxSP3kzRHQkC2khFB5CaRA9OUrdSNU=;
        b=Alb+bbAs0uGTz/9EuKaJwKCFg8JALYEUKgCZ/Cy95Gf6MumoGPNB4Po6FBpfZlaWTT
         56xaLkODs4F2rUnZsPlF9C+BNS6H5xCdVidnU0gpswsP0QeOHnuDGJrK7K43aEmUBVq3
         vVddj9fDnbdOlasEnldEUq7azhsyb/WRiF50oX0MOjjsbHqdpPfJarCFpn0y9Ks6LhRa
         YT0s7Eg5nrNvX8ivZ8OVd1dIXTC/2Ixunqnu7cYp4OzXJQhryYXADjiO54bKoMUsQi9X
         rXO0OO9moVPWvjBKQxGGtKOY3uLdfpRQgF0SKBeImxw7nf1fWxMFu3QLCftD4grZKYJZ
         SkPg==
X-Gm-Message-State: APuU4Z887GtUBhKg4uKPt3apdo+gP3kxsPEc0IAQUigNVBNrA5rHst5P
	yi8OhGzs19zgwBVhHK6xsxTabk8bNyEE2ntJiped7Zu3Zdn10fO3b3xpEPZe395YxbWNi5cDA6K
	G9q9ljcjb
X-Gm-Gg: AZFdTZfXYmSbMT7OoLWrWEsH3udPTgUK5dqO9ktNcXtmhYVMfGUUwdDThhgfcorAVAh
	cK1N0wFkySrUyHjwmEhDN521I8R8luWjrONl4yD7OOXQJd7daF1dWpTbziWTnqrfBIOHsmJEqWS
	CZ9I2zrlsRFK93TdoBgU8S3l+JdCmNYKhRlr2UyFRdXtDaDhY23pgqpbNrT/smY5G3hnXQlwZne
	8VPKUptBu1S/lIbPLg29BxR8JL8zvjqtlcBtqBSqSiLihq2Okh8NOpGIhEC/7ehWv7aSMctoExw
	ATkakQX7CV3JK4TOO4DhixGkiOaREP7XkWTTJzr0X6hEtUOW6jN22a2GhRVXRJKbsxPm3Yt4Mz4
	3faIHodWkhjXZvJvIkfyzleKVi7aB5QlRdWlAafGpsaDmJ8Js+VA8s2yJyTjoD8trAlZvgqHxsF
	xV9GXFqo3+aKhZwqBCHkwawR8g8CSGnv/3dvAS1i62yZSKBxgOxn+d3SA7f3O/U95fH5XiwyfpK
	AelB+d/givQuEE8Lfjj9w/aWBp8NjHbBpJaOFQMxF6G0i2SGIQoofjw9xD1xryFTYTaxs3ctiGU
	bXjlJ+nTaKCwuJ9pl4X1TNAgezdsvSTq6kUoKbJ9nNvmbTt0dvKfw66OJ8XwXY1d9zOTNjXKTzs
	MXI1M/iW8PsVDi/hZDi+ygXVF++5yEjHIFLrXhIuQG1Kdfaj05ZsU9ym0+XEmK2zFbNuTOnU+MG
	FlNhZglvJ3RQ+NcYroZMR5HD2ZCikJg9DEwXT49DiuqtDBDO0U0smA0F2/yIWI0/ZVkaghtRvjU
	px4Hchud4MJ93X7WRbz1M8BE3b91t0oMegCYlK5EgI1gyKqond96OajEaUzMrzlry31QF5AXbuC
	KohI8zMi/BdshTymnMPNh6kVwvlZmW6NYJXZnaXa74I=
X-Received: by 2002:a17:907:c48c:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c52624d3568mr549624866b.25.1796598317525;
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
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
Subject: [PATCH nf v2 0/4] netfilter: flowtable: untagged pvid of a bridge port
Date: Mon,  7 Dec 2026 00:05:12 +0100
Message-ID: <20261206230517.631458-1-julius@bairaktaris.de>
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
the LAN tagged. OpenWrt reported it on a realtek switch (Link in 1/4).

Patch 1 leaves the untagged PVID of a bridge port out of the flow, for
switchdev ports as it already is for the others, ignores that tag in the
lookup when the switch adds it, and offloads only a VLAN that is the
untagged PVID of the port. Patch 2 adds the software-bridge cases to
nft_flowtable.sh.

Patch 3 (new) checks a port that keeps the bridge VLAN: with the address
on the bridge itself, a port that sends the bridge PVID untagged takes
an untagged frame into its own PVID, which reaches the bridge untagged
only if the bridge has that VLAN untagged too. Otherwise the frame would
be routed with the flow of a VLAN it is not in. Patch 4 adds these
cases to nft_flowtable.sh.

The switchdev path was reproduced in QEMU with dsa_loop and a switch
model on a veth, in three modes, as for v1. nft_flowtable.sh: with v1
only, the four "other port pvid" checks of patch 4 fail (IPv4 and IPv6,
two transfer sizes); with this series all 74 checks pass, three runs.
All runs with KASAN and lockdep. No struct changes size.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- Patches 3 and 4 (new): the PVID check for DEV_PATH_BR_VLAN_KEEP.
- Patches 1 and 2 unchanged.
- v1: https://lore.kernel.org/netfilter-devel/20261205211954.22155-1-julius@bairaktaris.de/


Julius Bairaktaris (4):
  netfilter: flowtable: leave the untagged pvid of a bridge port out of
    the flow
  selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a
    bridge port
  netfilter: flowtable: check the pvid of a port that keeps the bridge
    vlan
  selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on
    a port

 net/netfilter/Kconfig                         |   1 +
 net/netfilter/nf_flow_table_ip.c              |  41 ++-
 net/netfilter/nf_flow_table_path.c            |  61 ++++-
 .../selftests/net/netfilter/nft_flowtable.sh  | 245 ++++++++++++++++++
 4 files changed, 338 insertions(+), 10 deletions(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

