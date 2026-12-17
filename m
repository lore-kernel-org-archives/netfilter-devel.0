Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530660;
	b=fjtGiN3ddouysBRyi9vOqD1jHaUwgdFVjO3hu2XBm5ZBBPCy8rD8lATGlKuvPpj+bTFb
	 ZylcH1q0Rg8M0SXEo9spJsmS3TtMoSicAo5UMhfTyS0+bxsjG39fzm2skiRIoGwHf4a6W
	 F0SVClNF6vk7Wfy2b2VBmk8uYDqJ7eNCvdWmgxrLK4LQ8ys0pbpVV6p0Alx9Kegap86Dv
	 WWvbcL8MlzKt8Sopu9+FqGjSD2hfa7X1R5VyrdpwJ+0L/aRYWqJwYx9EBaiVz8C9gY/X9
	 +bRBMFPnzZeYHIAeZswtxiztoTafijQox5eS9ycK5Lo4FPv/cbHpk7rE4s+vuH+vLaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530660;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RrfFGVjAWCPkkV25lHFR8C5UnTAeF38E7wzTQazDYZ0=;
	b=uI2fwGryZbNgNNZCGyZMwW4KFkiLxR5+W3LD8ePXJ5QOsCZBgD5J821jJ0ih2x+g3CW2
	 9F3yv/OQoGLNB8wGEKHPPF6WDq79xfsdBnqizF1MJglg+nslNSykf2oKSThOcE3hb709F
	 9KW9eQO959ZaqTCnaGWE+kZW/AnJaBu4JO/641tSHazW1SKvYXyvVs1o6Z1kaYABxnynE
	 uNsLBb9Ayt3fYT2QlQT+SItoorzrJ0bvyN3ZFdCwb/X0DYQ0lsep0XAH3hdL2AjuQZoLa
	 cgpp+wAk0mTlNUjq/VPlhgZ6ih5W+6zS/eSgLgkZQMENRxs56wu1MlkgRdZmkeUykNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BfeI/WXH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B57C606A332;
	Thu, 17 Dec 2026 18:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfeI/WXH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797530659;
	b=PBN/FmeZUbVj3q0N0O1eCAwZnx2UAFTiv3cgZG72Qh/wacVBgx1Q8GAlXqZI4LD2tshN
	 uNw3B9xj1WR77h3TpZmj2y0HCyQm5ywL9/McO/DdOwiB1UgxriUkGxUc95bI8tS542RXb
	 yVR5QS7CifQkISRcye45wa8G13c4CRsnJzqHgc+VNbSNa/Z0UjLYOmF5NrJz+hYNK3Op6
	 Ip6YSjquEZ2P4LJh+4cyD0YNqOZ2mHGp7oUUB2DxUogHYx5H9wou++kwYx6frgg+IELoH
	 QLbgoVMXul5Oh49HPSTsH6FVD5/nrKVlhIXP8P3wB/fsva7dK40eKymZKqvVMrBxeIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797530659;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RrfFGVjAWCPkkV25lHFR8C5UnTAeF38E7wzTQazDYZ0=;
	b=Ko345sXLe3gtyvxK0OCoo04W/nu2TlqwrerOAdxuYSLDwatS4tvaA/RXQOX4NFwJDLGj
	 k/AS1DRMB/Zur5jYRXH9B6gkJRBV79GccgRcexZ31ESX1V3tKqfgMT+DEfF5fu6+OlNY3
	 5axcTse0MvtQf2UEakiJcB1uUTgDgaZ50d60fRZ4JDjWR7uZ1sTPUEfk4CtDO4WzH3/pC
	 iLItomkFrxKbr5m+yXyLxRTMS6sNbPU318wje+lv97fOtUqBCVLERVwHdbzAhK4n9QYIZ
	 EyN2c0cIUs0lHu2uqj3MH2GzssvsSDRg+b2psH4JxFYAbabc1ebsr+jEUItbLSmQytg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D3651F000D9;
	Thu, 17 Dec 2026 18:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530659;
	bh=RrfFGVjAWCPkkV25lHFR8C5UnTAeF38E7wzTQazDYZ0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BfeI/WXHujQjmGvgLbVIgXQV/b1aWxH5kp8ySw203pOtnezdcP3dcoNlLcss15/bx
	 IlNKyDEyKYdKO3nop524jLUl18ffHGF1XgY/RjkQbEUGkRfL3Y26E3w0aN0L9Hx7TH
	 Lcqo6B+LkkT4bFXRG/ktqGvekX3lZrFTDot/3WDxNXeMl3HywZEFMc3KAFCQpL/7yk
	 hSPqGjs/8T/cgzBG2p2kDn1OVwsjK2HK9Kc8+nArtKVPxhHBwaZyUcf/cYR4W7Rzz3
	 m14TGyVrOWzXSWIlozx9HUp5V/i6QwEh2k5RLd7X2YMl6KGM3KIvjgMcR6ItE3cxXP
	 2L+BboH2oBrbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F7984119A;
	Thu, 17 Dec 2026 18:04:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC nf-next v3 0/2] netfilter: flowtable: expire stale
 direct source MACs
Date: Thu, 17 Dec 2026 18:04:13 +0000
Message-Id: <20261217-mt7620-nf-flowtable-mac-submit-20261209-v3-0-237b73b34876@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOwW7CMBBEfwX53KXxBpzAqRISH9Br1YPtrBOj2
 KlsN6VC+XecABLH9jizs2/mwiIFS5HtVxcWaLTRDj6L8mXFdCd9S2CbrBkWKDgWNbhUCSzAGzD
 98JOk6gmc1BC/lbMJ7rkdbHBTl0hYikqyTPsKZOx5afpg78fD7GWIp3Nin7d7RpxIp7luvioZC
 VSQXnezlWRoKb0+fnKgszEN4XfZPvIF/O+ZIwcOQutyS6YSefRb66Tt13pwy6wRn7hc/J2LUED
 dIFK9M6rR9MydpukKA+YsrHkBAAA=
X-Change-ID: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 syzbot@syzkaller.appspotmail.com, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797530658; l=4983;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=JK//dv15I+AC6EBzzM6AFBV2zrlioGzgX/v2Gpaxtl8=;
 b=qIX01KkKSL13xGlQL9Th/TGA0i0PwcVsnkmcvB2NvdKp8r3s2uqkIRWTIeMXneWhWLTOJNcXG
 zG24VCO1SRNA7+h4/rF03z5pQhFAEDE07jHiMqD7z5WRyMBjqGyucpO
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

When a bridge changes its MAC address, a busy offloaded flow can
keep sending frames with the old source even after the peer updates
its neighbour entry. The same cached source goes into hardware
rewrite actions.

Patch 1 records which device supplied the address. It uses a per-net
generation counter to avoid looking up devices on every GC pass.
The notifier only advances the counter. This avoids the workqueue
dependency syzbot reported on v1 during bonding failover [1]. The
syzbot tag follows the request in that report.

This is still asynchronous. Packets may carry the old source until
GC and hardware teardown complete. Pending hardware work can delay
the check. An unrelated local address change can cause up to two
lookups per routed flow on the next eligible pass. Is this a
reasonable trade-off? I have not benchmarked large tables.

Patch 2 needs direct transmit in both directions. A cached dst in
the opposite direction can mask the bug by invalidating the flow.
That is why the test uses two bridges on one router instead of
extending test_bridge() in nft_flowtable.sh.

This revision targets nf-next, which has Marek's tunnel fix
ada5902116b4. On v2, IPIP over PPPoE and VLAN put the tunnel's
local IPv4 address in the source MAC. On nf-next and v3 the VLAN
supplies the address. A separate PPPoE test with the VLAN in a
different network namespace now stays on the slow path.

Florian's bridge revalidation patch [2] also checks the router MAC
for untagged bridges. This series covers VLAN uppers and standalone
ports but does not check FDB moves. Pablo's v15 [3] checks the
destination for NEIGH. I tested both this series alone and a merge
with all four v15 patches, removing a duplicate include in the merge.

In x86-64 QEMU the new test failed on nf-next and passed with v3.
Both v3 builds passed nft_flowtable.sh (54 checks), the four UDP
cases, VLAN, bonding and tunnel tests. I also ran the bridge, VLAN,
bonding, tunnel and cross-namespace cases with lockdep and PROVE_RCU.

On a WE826-T2 with separate MT7620 DSA and PPE development drivers,
the receiver saw one transition to the new source in each of four
IPv4 NAT and four routed IPv6 bidirectional TCP tests. There were
TCP retransmissions. Two IPv6 tests had three of four hardware
directions bound before and after the change. Both directions of
one connection hashed to a pair with one reserved slot. A control
with two usable slots had all four directions bound.

OpenAI Codex (GPT-6) helped investigate the v2 review, implement
both patches, run the tests and draft these messages. The task was
to reproduce the reported issues and verify the changes on a WE826.

[1] https://lore.kernel.org/r/6b2253e9.4d0c2b3a.33b95a.0002.GAE@google.com
[2] https://lore.kernel.org/r/20261209203411.1103378-5-florian.fainelli@broadcom.com
[3] https://lore.kernel.org/r/20261217004214.3393410-3-pablo@netfilter.org

---
Changes in v3:
- Target nf-next and keep the first Ethernet source and its index
  together. Decline direct offload for a foreign source namespace.
- Move the indices out of the lookup tuples. On x86-64 and arm64
  the tuple shrinks from 128 to 120 bytes compared with v2. The
  full flow stays at 312 bytes. On MIPS32 the tuple shrinks from
  120 to 116 bytes and the full flow grows from 272 to 276 bytes.
- Check sources only after an address change or unregister event
  in this netns. Sample the generation before resolving either path.
- Use socat for both peers and return SKIP for missing kernel
  support. These changes address the Sashiko review of v2.
- Link to v2: https://lore.kernel.org/r/20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-0-8d22e89fbdce@gmail.com

Changes in v2:
- Replace synchronous notifier cleanup with direct source checks.
- Point Fixes at the introduction of the cached direct source.
- Add a software regression test.
- Link to v1: https://lore.kernel.org/r/20261208-mt7620-nf-flowtable-mac-submit-20261209-v1-1-6cc35ef76424@gmail.com

---
Gleb Pesin (2):
      netfilter: flowtable: expire direct flows with a stale source MAC
      selftests: netfilter: check source MAC changes on a bridged flow

 include/net/netfilter/nf_flow_table.h              |   4 +-
 include/net/netns/flow_table.h                     |   3 +
 net/netfilter/nf_flow_table_core.c                 |  40 ++++++-
 net/netfilter/nf_flow_table_path.c                 |  27 ++---
 net/netfilter/nf_tables_api.c                      |   8 ++
 net/netfilter/nft_flow_offload.c                   |   7 ++
 tools/testing/selftests/net/netfilter/Makefile     |   1 +
 .../selftests/net/netfilter/nft_flowtable_mac.sh   | 117 +++++++++++++++++++++
 8 files changed, 193 insertions(+), 14 deletions(-)
---
base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
change-id: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


