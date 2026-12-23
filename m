Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014560;
	b=MfBLQ7zdRPKoxIvr1fXTQOS5Mxj98fqbeWjaAM7hSm/CrxpblmknYTH7PFL28gtrvuDm
	 tnaCQh6Qsxf/cRv20iBBCYwjkaUfeKH59GCfMUq0CmcHYV4zgbHQjygcuRQ+eF9j4WzLY
	 HSU+q5UC44LaPX/IMPbEp9smOvHUIex5kUoNq9OG7oLvGEm0F7OEitLiEU10FJrkGGcQf
	 ZCFkGib9ZPKn0ZFXmwZ3lAAo6Pea3lSgySOOJ/7lIK3QT2iCrvwgIH8EWlqRxx58GKANw
	 PEkFxe768wFTZuVJyZSmnKnk+KLt5m6RUp/ePEjxInmCI7DLH5bL4QtG8NEYNNCT6Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014560;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AzgfXsMwLi2CgiW4J9tylCuTEDa7gFv5EwQUC1Kx4aI=;
	b=eogz3KXDCXw6uZ101tstXQEQ3mrjV/W7600IlNZH4WH0uC6lvDtKjXYzuGA9rpjgCKrO
	 LjS+9VGrD/GlsnZIbZhlVKgNRncuZZRyGXiPRuSXj3+1A1rBlEIYUFKUN/I32msDpGqdW
	 ajrtTPRR+3x0APDpVCy5+hSbtz8c6hsQAzDhLvKdui+BCKQILFlMXuSCX+BAmLymGT1Rt
	 JfSthzKDacQEinhBcKuWx5z+ial6v+GgxaRwFVAO9/PB+guZuf1LyN0WtwS5me8b6Liqz
	 ooOxWEa4luKbUAUpKcTWe9FomB2Ih7moXynVqfDwe9s+yo/uACogEkss9AYkkLvpHkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9cFQCgn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD73606A31A;
	Wed, 23 Dec 2026 08:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9cFQCgn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798014560;
	b=s8ioaKbB1BkRRZqjlU6qUC3dUBVb82Szj+dHpuSsLCrFW6BTT5I8s30faA9PYMdf27Ei
	 6CBgTih3vfuJHRulRBo6KeL3VJSjL+DqJdWfxg2Y4shfl3LSYlUI/v9Ro8Wwp4s1/1n29
	 X4VHUFcTLcgpOs8Qx4fil5sGAaE7bxD3S4jbIBUFKeyrpyPo5QNxKOqq2B632VVg2kEwV
	 IZ7k9wZDDygy74JBfAFER/nMFUqDUjezZjgN/E3cQkvwiXD/YUL8N7BKv4MhaTofamqfY
	 GUE6zh9saHyUa2F8b8Cs5wLQQCfaBz8sOWeGlOKzRgnERycZxE7uGqX4RSCVgtmSb/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014560;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AzgfXsMwLi2CgiW4J9tylCuTEDa7gFv5EwQUC1Kx4aI=;
	b=NLaabWeV0MiiPBG9xoQ2N77AFgms+3EKE/ZzEpEsAl6Vu8AI87lDp5YtSW1rPR0ri6OT
	 bvP6KXre4ZMoedCSR6DKM+s3kFp6uHJfBg9kkhT6NrseNVLPckyJ/CgdoPVgMkpd8pMJe
	 li2opKCvqkS9WGt/OihWSnyIbz4oocbLxn3yqNKAhA+/IqIOrZH//VVbik0yPZpiNePYL
	 lnHNcKs46Bal3KAUQ4Su1OIA2YvXc5llAB+4CqOc94NPfHQ/ghPIsLb7RzrUFaCm3D6xY
	 unQW9jqfj3kdPG8dAk/JIJub0OLiaTiX/P0xLhVYXP/x4D928xivELFlgLPgxygYhNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 844F21F000D9;
	Wed, 23 Dec 2026 08:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014560;
	bh=AzgfXsMwLi2CgiW4J9tylCuTEDa7gFv5EwQUC1Kx4aI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=f9cFQCgnV1wgB5QW0JJZ4Clcc5EpZrwhPg0e5g1kZpG5c2KHhvtGO1AgDu8ht8vnO
	 X9Wu/WxkBoSotOObsfrXHdVU7VmOFgknVct/iUfx3H703ELSS8FuzTvzTL6g9GKUUB
	 Ow0s6QZj4vCCnHiBNMBWqQtuoPU5OFV1muFG6M8cnQa44YhhqYYVKmYcff41Cvouba
	 hQc29YuXSee1j+O2lbSricmS6GDhHJpENTnpCQQL6G0BkNZY0uzsDA1Ml2Hiygr3GJ
	 BziBCp1L4t30UwmB4x8z9PNUomaeGlVnmAorzyKKV8XGWUYbOO8AqNwedZuFp0tH0x
	 WqXpP8p8cuSpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18A2A56E8B;
	Wed, 23 Dec 2026 08:29:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC nf-next v5 0/2] netfilter: flowtable: expire stale
 direct source MACs
Date: Wed, 23 Dec 2026 08:29:14 +0000
Message-Id: <20261223-mt7620-nf-flowtable-mac-submit-20261209-v5-0-e66747d525dc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPzU7EIBAH8FfZcHa0DF2gnkxMfACvxgPQYYvph
 ylY12z67tK6h2ZP9Tgf/ObPhUUaA0X2eLiwkaYQw9Dn4nh3YK4x/Ykg1LlmWKDkWGjokpJYQO/
 Bt8N3MrYl6IyD+GW7kOC6V0GJpRZIKKQyLGufI/lwXi+9sdeX56WXkZ7Oib3/zTPxQS4t55apN
 ZHAjqZ3zdIavA8umPbh+go4Ii57TYhpGH/WL0x89f+dduLAQTonjuSVzNmfTp0J7b0bujXdhBu
 Xy/0uQgG6RiRdeVs7unXF1lX7XZFdFMoqYUWplbx1y61b7XfLxTVcGMHLyhm9ded5/gX/frkoM
 AIAAA==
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
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798014558; l=4792;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CXVDNrrrbCeXED7AEVmkRYpMePgQYxxw7mZgJuP7mSQ=;
 b=0O4mtGE+pbdTIvrnUYxthdQMdrknn60239k4yGqjR3BGqvvj1brrE79FZyuOsNRnN5KuSdRWn
 7kec9XI4trfCFhKqRQIFOcNje0IvFjLhLrRN309tCmbOG3pdYRo8rtx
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

Patch 1 records the device that supplied each direct source address.
It checks for changes during route GC. The source can remain stale
until the next GC pass and hardware teardown.

The v4 generation check in generic GC and the table user count in
generic teardown depended on the namespace outliving deferred act_ct
cleanup. Drop both dependencies. Use 32 counters per namespace (128
bytes plus alignment padding), indexed by the source ifindex.
This trades two generation reads per bidirectional direct flow per
pass for fewer lookups and writes when unrelated devices disappear.
An ifindex collision can still cause extra checks for that bucket.

Patch 2 covers a bridge and a VLAN upper on a bridge. Both cases
fail on 73726e7bf8e6 and pass with patch 1. I also tested the relevant
parts of Florian Fainelli's Northstar v4 (patches 3 through 5)
on this base. They fixed the plain bridge case, but the VLAN case
still used the old source. The two series overlap on plain bridges.

Both cases passed together with those changes after merging
uses_bridge in nf_flow_table_path.c. Both also passed with Julius
Bairaktaris's v12 roaming changes and their prerequisite after
a manual merge preserving the bridge encapsulation index.
All twenty roaming cases passed in four groups of five, with
fixed MTUs and transfer size. The unmodified long runner reached
its QEMU time limit.

In x86-64 QEMU the full flowtable test, UDP, VLAN, bond, tunnel,
PPP, cross-namespace, repeated address changes and veth churn
passed. Creating, querying and deleting standalone tc ct actions
also passed. In a separate GCC 14 build, tc ct commit processed
bidirectional TCP, conntrack reported OFFLOAD, and three namespaces
were removed while their TCP sessions were active. The tests also
passed on the unmodified base. No kernel warnings were observed.
With KASAN, lockdep and DEBUG_ATOMIC_SLEEP enabled, active tc ct
cleanup, ICMP, standalone actions and both source MAC tests passed.

On a WE826-T2 with local MT7620 DSA and PPE development drivers,
I ran three bidirectional IPv4 NAT and routed IPv6 tests from RAM.
The receiver saw one transition to the new source in each case.
All four directions were bound before and after the address
change except in one IPv6 run. Both directions of one connection
hashed to the same pair with one reserved slot. Only three of
four directions were bound in each snapshot despite both flows
showing HW_OFFLOAD. The development drivers are outside this series.

OpenAI Codex (GPT-6) assisted with the revisions, tests and changelog.

Changes in v5:
- Rebase on nf-next and compare with the Northstar v4 path changes.
- Isolate counters from adjacent fields and acquire only on a
  generation mismatch in GC.
- Add a VLAN upper case alongside the plain bridge test.
- Keep namespace accesses out of generic table GC and destruction.
- Drop the racy users check and group events by source ifindex.
- Sample the generation before copying each direct source address.
- Remove the obsolete intermediate source address and both writes.
- Preserve skip and failure status while running the remaining tests.
- Link to v4: https://lore.kernel.org/r/20261219-mt7620-nf-flowtable-mac-submit-20261209-v4-0-2a13a3149ca8@gmail.com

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

 include/net/netfilter/nf_flow_table.h              |   5 +-
 include/net/netns/flow_table.h                     |  14 ++
 net/netfilter/nf_flow_table_core.c                 |  47 ++++++-
 net/netfilter/nf_flow_table_path.c                 |  36 +++--
 net/netfilter/nf_tables_api.c                      |  10 ++
 .../selftests/net/netfilter/nft_flowtable.sh       | 152 +++++++++++++++++++++
 6 files changed, 250 insertions(+), 14 deletions(-)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


