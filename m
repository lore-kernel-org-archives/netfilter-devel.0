Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797683377;
	b=1Eod89kwHDGm4NBFAH7HkYhTFqhaKr8AnVAjknsW+5gc2TK2LPm9/Eg2YppHbZa8XlgY
	 3wHWtvsa0RMagITVAmzO3Sw2FnmPumsFANlrZKrUX9gaW12WudHmGNCpeifyj8SEkUQKX
	 RCQuFZ8BwfoCavnHa85NRmRJQtUopYkOvBIrINdHAmatqHIsy6trUyHXeW76chSYVXY4S
	 S2aUv6aclD8SyAiLwL4i7smvEKghxJRsU9vgXyFgopBb6HXrUKQyZzcZt4nARV/YAgcDk
	 fVy0hCcR3/OCQmz7Islhb85ruQyoPmFSCYRIrNQEoe8AJWUqquhnf0hsclWUUSMSxog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683377;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=z/e7iyMOzDwlSy53ugaga+c7OkMzSF1ws/+HAqCbv5w=;
	b=WAy4N5HZhYbQHHyo2H/3v4wyoJlZv/SCVXjMeGg48Fy6nmOcq6QJebUa6GWNPI5H8fQd
	 NZKK8FdeKiFMh4SbcVutLImVk9ZKCFJ4EHCAkNIhsJ39tryy4Y3HvYWDdZAM4GKes7VSA
	 Os2FTrn7BxSPZR5a/1yvuj/4JKdkqKkEsBlY8TlGAvkeFSmG6D+Zw5jjyIRvnnjhO37eS
	 DFSZCKhq3KJg4ulLxVuoKOK45V6z7+w70MZwqISu0jQJgaRvdeTbpIURnHo5MYgJognYZ
	 5zEyHN37w3kPiXPC+WrlEkm/fJsoGDQve2TxGdehvhERSGXBwTUZdJZLYXu60I4I85A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRWhMKub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF263606A32F;
	Sat, 19 Dec 2026 12:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRWhMKub
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797683376;
	b=T3WC/A/1OORKMm1BCl5pwFoGMhiSnmWWFr8VdtwH/sSWJWdx3dI00ERaFVBiCHzBvpvU
	 JzCbfEE0jmkjwhs+J0IiDhEJGLzI1WOsF7gN6S0/ZhWrExSB/ag9wrmnuB8pLitEQBkSb
	 ZltvrkANNjJrMPIrUlN6i1tB8qXZJg0lOTwMLf6X4/SoPykhKA2tHduYaXgNznrkJukr4
	 kKhwy6MQU5z5zs15f2IJpO3RU/DK+Ns/A9olDccPwEIRLtdLDHh6O1C09ROoLm0C3Bxta
	 2P/BXQKdOoyMJDIjwANMVdujAOO5boxLMDH0mTocAE9yDF1ownS+Thw3f/cAFdnVeSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797683376;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=z/e7iyMOzDwlSy53ugaga+c7OkMzSF1ws/+HAqCbv5w=;
	b=xN5Ktnb3IFjqeTqCjALnFwtKaZ5BmhCwglXFLeYr28brO2k/og3eC6NPYz43SibrhqVK
	 Kq6Sk8MVRL94gif3EDUZjQ3mr/qLQ7sDr/kChkYP0NuSyAZE+e0VLuXw42TEUonyddNrZ
	 fA7EbYuOMY2sy/UcXwtlpMWuI2K9Aef03r3fAFCB1cZka9bxe4U5Pid0Tf56Nia92mx7r
	 XlPvVMoF5j/RdX4mcGlG3Bc3wPktkk9DjKgFUjIAvG87lXqYZxagDcd3tnaeIN6GSrCcU
	 +/dgnOwSuQEsFHQGPPaN1tN/q9nnxvpcGVPcrI5liU0QS6+vw+5UuGemzBdhm8mvzyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A6D41F000D9;
	Sat, 19 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797683376;
	bh=z/e7iyMOzDwlSy53ugaga+c7OkMzSF1ws/+HAqCbv5w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eRWhMKub8BYI2hjbEisipcNZjA2+j6vWtkuD+zLnTDEwHJC76prbQi4hIp6mAz7/N
	 F2UQY4Xm9lGZCGldoYNa/tc/9fPM9DjzpuTy7fhkzvJ3WpQ0XyooBp/gToyu8YQyIZ
	 3VIsoEVmu8ntd+cUn/usKg6xF5aUVHUo3vpuo4VUxPu3DHP7IYU2k3yGvjgg5SBm3T
	 ceVCnrdxSDzdGg6DYO7Xk6p9sfIp9ZAwBvRit2MVvEcCaf7jRkudjKc9gh9TlNOJ9e
	 9Z0hkRNnVVoyPTlINKPaM7Sl6IqSCWCB12lxBbC82ztKPZgxVwkE+vinhhw4ajIKRo
	 9q3vDsbQ/QoUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F8B95588B;
	Sat, 19 Dec 2026 12:29:35 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC nf-next v4 0/2] netfilter: flowtable: expire stale
 direct source MACs
Date: Sat, 19 Dec 2026 12:29:32 +0000
Message-Id: <20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-0-2a13a3149ca8@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPzU7EIBAH8FfZcHa0DBVaTyab+ABejQegQ8ump
 ZuCdc2m7y6tHhpP63E++M2fK4s0eYrs6XBlE80++jHkorw7MNvp0BL4JtcMC5QciwqGpCQWEBy
 4fvxM2vQEg7YQP8zgE/zu1VBiWQkkFFJplrXzRM5ftktv7PXluPYyEuiS2PvPPBMnsmk9t06Nj
 gRm0sF2a2t0zluv+4f8KukWOPJ6Xet8TOP0tf1g5hv/77AzBw7SWvFITskc/bkdtO/v7Ths4Wb
 cuVze7iIUUDWIVNXONJb+umLvqttdkV0UyihhRFkpuXeXZfkGEOerUNcBAAA=
X-Change-ID: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 syzbot@syzkaller.appspotmail.com, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797683374; l=3547;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=ziyqD5yw0S+0KAzLEydbpTiI43TM+2UJA/y3vQodtBg=;
 b=GepeOW7CJeMqpH4HDTu3W4Zy9qiHyTR95GGwaS8EvdIq20daLtnbYtFKbFZRKBN4TX0U4Q0pl
 7F26/dJDM34CtSkpSffIi8PxYg88sIpEVpZbfHgj2c460KaSYVHEcDk
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

When a bridge changes its MAC address, an offloaded flow can keep
sending frames with the old source even after the peer updates its
neighbour entry. The same cached source goes into hardware rewrite
actions.

Patch 1 records the device that supplied the source address. A per-net
generation avoids device lookups during stable GC passes. V4 places
the generation in the portion of struct net used for mutable fields,
filters notifier events to Ethernet devices while flowtables are
active, skips non-direct flows and samples the generation once per GC
pass. These changes address the medium and low findings from Sashiko.

Patch 2 adds the regression to nft_flowtable.sh and checks offload
using the forward-chain counter. It does not need a separate selftest
file or conntrack userspace command. The new check fails on the base
kernel and passes with patch 1.

The source can remain stale until the next GC pass and hardware
teardown. This delay is part of the current asynchronous design.

The changes are based on nf-next-26-12-19 (d0d3b08e29cb). Julius
Bairaktaris's RFC v12 L2 roaming series is based on the same tag plus
Pablo Neira Ayuso's v15 patch 3/4. The v4 source selection preserves
the bridge path handling used by Julius. A local combination with his
three patches needs one mechanical GC condition merge to retain both
source MAC and destination FDB checks. The combined kernel compiled.

The selftest failed on the base kernel and passed with v4 in x86-64
QEMU. The existing flowtable tests, UDP, VLAN, bonding, tunnel, PPP
and cross-namespace cases also passed. WE826-T2 tests covered RAM
boot, source MAC replacement, IPv4 NAT, routed IPv6, hardware PPE
bindings, and restoration of the stock system. IPv4 had four of four
PPE directions bound in both final runs. IPv6 forwarded traffic with the
new source address, but only three of four PPE directions bound in those
runs; a hardware hash collision remains possible. The board used local
MT7620 DSA and PPE development drivers, which are outside this series.

OpenAI Codex (GPT-6) assisted with the revisions, tests and this
changelog.

Changes in v4:
- Place the generation beside mutable net namespace fields.
- Count active flowtables and filter irrelevant netdev events.
- Sample the generation once per GC walk; skip non-direct flows.
- Put the regression in nft_flowtable.sh without conntrack userspace.
- Preserve bridge path source handling alongside Julius v12.
- Link to v3: https://lore.kernel.org/r/20261217-mt7620-nf-flowtable-mac-submit-20261209-v3-0-237b73b34876@gmail.com

---
Gleb Pesin (2):
      netfilter: flowtable: expire direct flows with a stale source MAC
      selftests: netfilter: check source MAC changes on a bridged flow

 include/net/net_namespace.h                        |   3 +
 include/net/netfilter/nf_flow_table.h              |   4 +-
 include/net/netns/flow_table.h                     |   3 +
 net/netfilter/nf_flow_table_core.c                 |  48 +++++++-
 net/netfilter/nf_flow_table_path.c                 |  20 +++-
 net/netfilter/nf_tables_api.c                      |  10 ++
 net/netfilter/nft_flow_offload.c                   |   7 ++
 .../selftests/net/netfilter/nft_flowtable.sh       | 128 +++++++++++++++++++++
 8 files changed, 214 insertions(+), 9 deletions(-)
---
base-commit: d0d3b08e29cba02a8816d3e1e6091d80ac2aa244
change-id: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


