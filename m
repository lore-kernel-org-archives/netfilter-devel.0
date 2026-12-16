Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439228;
	b=kK8mVhGK4XeiIeSDjQyncRVQ/haUFxmFj+nQ9EdMjNSzR799rkS2//h/S588TZU730Qi
	 nJxUE3RfAuMfL85+HweMlqbvzkbE5nTaZxDFyjJkWtjU7snbopo+QkLpF9vIVqvswIMGQ
	 evyd6pGqoLvHtUXem/BnSTP/B/kT/daPX2apJOcXXG8jE4LTmRPknNnWT1WMKV3kR19Ab
	 XKnXx7+X6K1GVyvHh59g8a/g8PxDKe0WMD7yAGG+JfGmjC707wq1LC7/Tel5R35pHAHzb
	 4UtKpQmB8+VYcx8xoNmeLrVslf3P+OJ/hrPsMFIqBbP2oAmg21M3XvVqspPnFwcJN3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439228;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WVebA7fAINsGfSIRrUMgpIcAv1a5d1Ix4XYz3kd84MA=;
	b=GCKio8CPPOmG2ep/UTqV/J2FuBk95MS17TbPLzwUaD1uihyc1gSRlug3zeAp6Rd3gMNs
	 KA/p8n90l2FnkmXsC4pXedwuNtZ8A5eVe6tgVgnu+5B+Q6ugmAIcj6TtrZf6sfbL/FYf0
	 UpqkjSvlSuqw6pO7vaqcXnR+kjRMeLPHHkwsyE3D6mSAtSRafia50ODvkBjQGKqFKlbvG
	 4Xxr4gGyu4XThKAYjxxGvS0c+/b1+ofC0pSnNHG99VB5U30X+U9H61JJSgcsL/cGUDAyK
	 rtDrf2TPXi+0cwzPVjasqQ+KBi6sPO3QT6i4ejLtVza5AvJacrw5ZMEiFrjKQ9pmVHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBkuqnVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8B9606A31D;
	Wed, 16 Dec 2026 16:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBkuqnVa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797439228;
	b=Wsu8pi1Tn9k2aovA2AzDwZ7ZN115VF2wpn0/zgPR1x3Mw0Tav6mrwW0rP7i1/LsYns4h
	 NuRlC7MwAhAoRDZEThsJgC6zarm0Wumq6fOp/uEoUNg05iO5VMPhlJlJCVYbvS0aHEJQG
	 JtFm4CdNplveoxr/RG7PJMZxTlSNe9aFAWN0Uxh4OrAu5NtU34p4aKvPUlRg04336PKWs
	 4GHXVlTwWclyeV4ru4QIoCPOvbvn/2cb9zezTYDapwRmLcPUfqA0hXVQdpC1k7tyjnw7Y
	 EVe3tJL0DVHi9F0OSFwyrMirV5W7rvVXCcv70KJ5ar8zG1hEEF3VYl8tyEwZlh/1gAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797439228;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WVebA7fAINsGfSIRrUMgpIcAv1a5d1Ix4XYz3kd84MA=;
	b=HGlJmNDwkkT0N5Ry46ZZcD2uP0EkmpfbBB2RHLVMEWaM26RsfwJI8hdwFdSxeWwRXOPk
	 bwuA0qAEQISC9AwozQzFHjDoqS5oTR+7VF/JaQy0SnC9NlZZWKo6BWUeGd/gGKrwn1jpN
	 o+1nNnNiZaK3eNY1t9/ldu5Yd7+tGRli6WcMhO/3nsIoaSr4uiahLacFODeIH4tqh1m8Y
	 1ZhPXogTHojGvMbm1Ou0tkqD5Fj9lhj/7/OJ+IU0KCMy7/YMd4nyWR0Ev2so2fLVrVMj5
	 ZGybR3JKByxsSJVYojwoDaYtNC7jfO8omPR9WbvgIubwgzmDoYjgOKl1E59P3TDAk9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 628B71F01562;
	Wed, 16 Dec 2026 16:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439227;
	bh=WVebA7fAINsGfSIRrUMgpIcAv1a5d1Ix4XYz3kd84MA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gBkuqnVa9iRBH9xfzFgSlVnR/13KB91Zkm8cvf/AK5cwDvbjD1ZmDyRj7YdHurngp
	 hsn2C5mZNPF4c8yuANsFZgpqa88rl5K29x9Jf5N6JdK36yDT53it5e6aL0HBQBnEmz
	 3kKBP82NuPdCXEUH4FNMJvSVKJDldx8dGKBaF0i7MmXOJ5uvoRGfmdUzesnsMhuTTh
	 OcoWH5Mola9vqgtj3vt75AbVzPJ3g+dnclXrRA8DWM29OUtn8QuaI6obdVuW04Pugy
	 3WnLLEdJrgYSLC0jNBMS5WT2pyQtx3dOdDi1bqeBI87e60inRMP/s9kIIs8uJxAwN+
	 Fd8IMe5cl+GTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2AA854814;
	Wed, 16 Dec 2026 16:40:26 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC nf v2 0/2] netfilter: flowtable: expire stale direct
 source MACs
Date: Wed, 16 Dec 2026 16:40:24 +0000
Message-Id: <20261216-mt7620-nf-flowtable-mac-submit-20261209-v2-0-8d22e89fbdce@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5VOSw6CMBC9Cpm1o1C0oCsTEw/g1rAodQo1tJi2o
 sZwdwt6AZfv/97gyWnysEve4GjQXvc2ArZIQLbCNoT6EjGwlPGMpSWaUHCWolWouv4RRN0RGiH
 R32ujA/58W1yzdZkzYjkvBMS2myOln/PSGU7Hw8RZBdVXiukryTAtTUItPGHthJXtRAXhGgqra
 I9aq33o3Wt+PGRz3d/nhgwz5FLmG1IFj1f3jRG6W8reQDWO4weMBK1JFwEAAA==
X-Change-ID: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a
To: netfilter-devel@vger.kernel.org, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, "David S. Miller" <davem@davemloft.net>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 syzbot@syzkaller.appspotmail.com, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797439226; l=4334;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=SvttEKI8GySSPu7gHdHjqjGyk60ndol63F/RkN02UqY=;
 b=yQ574f0iZOnJgf0B7D/biFFqqyAy01WdsBmq+OeYQ7IRyUzLh3TSIoYZ4i91PFzSkm+AvJ8pz
 eGCN2zu6tDaB3xktxsxDqRER7iRUSCq+XwM/8QM9EXW2Tq557SHFp/d
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

An offloaded TCP stream can keep using the old source MAC after a
bridge address change even when the peer has updated its neighbour
entry. The transmitting port can differ from the device supplying
that address.

syzbot reported a workqueue dependency warning with v1 [1]. A
balance-alb failover reproduced it here. The bond monitor runs on a
reclaim-capable workqueue and ended up flushing flowtable GC work.
The notifier also missed upper devices and flows inserted after
the invalidation walk.

Patch 1 records the ifindex of the device supplying h_source.
The regular GC walk checks both directions of DIRECT flows. This
covers software forwarding and hardware source rewrites. Patch 2
adds a software regression test with a bridge on each side.

This overlaps with the router MAC check in Florian Fainelli's
bridge revalidation patch [2] for untagged bridges. This RFC also
handles VLAN uppers and standalone ports. It does not check FDB
moves. Would it make sense to share the source check?

Pablo's nf-next v14 [3] checks destination addresses for NEIGH.
There is a merge conflict with its first patch in the tuple union.
The resolution keeps the single out.ifidx from v14 and places
out.src_ifidx next to it. A separate nf-next build with this
resolution and the four v14 patches passed the bridge, VLAN and
bonding tests, all 54 nft_flowtable.sh checks and all four UDP
cases in QEMU.

The cost is up to two device lookups per direct flow per GC pass.
sizeof(struct flow_offload) went from 264 to 272 bytes on MIPS32
and from 296 to 312 on x86-64 and arm64 in the builds tested.
Large flow tables have not been benchmarked. RCU protects device
lifetime. A MAC read can still overlap an address change. Traffic
can use the old address until a GC pass and hardware teardown.
Pending work may delay this further. Is this trade-off acceptable?

On nf/main (6902a2bb708c) in x86-64 QEMU the two-bridge test failed
on the base and v1 and passed on v2. A separate VLAN-over-bridge
case failed on v1 and passed on v2. Only v1 triggered the bonding
warning. All 54 nft_flowtable.sh checks passed on both versions.
The syzbot tag follows the request in its v1 report.

On a WE826-T2 (MT7620N) with a separate development tree including
DSA and PPE drivers, the source MAC changed during bidirectional
TCP over IPv4 NAT and routed IPv6. In the last run, both updated
source rewrites were visible in the hardware table 799 ms and
588 ms after the address command returned, respectively. These
are polling observations. There were TCP retransmissions. In one
earlier IPv6 run only three of four hardware directions were bound
both before and after the change. The final run had all four for
each protocol.

Codex (OpenAI GPT-6) helped investigate the v1 feedback, implement
the fix and selftest, run the builds and tests and draft these
messages. The task was to address the review and verify the result
on a WE826-T2.

[1] https://lore.kernel.org/r/6b2253e9.4d0c2b3a.33b95a.0002.GAE@google.com
[2] https://lore.kernel.org/r/20261209203411.1103378-5-florian.fainelli@broadcom.com
[3] https://lore.kernel.org/r/20261216114830.3256632-2-pablo@netfilter.org

---
Changes in v2:
- Replace synchronous notifier cleanup with direct source checks.
- Point Fixes at the introduction of the cached direct source.
- Add a software regression test.
- Link to v1: https://lore.kernel.org/r/20261208-mt7620-nf-flowtable-mac-submit-20261209-v1-1-6cc35ef76424@gmail.com

---
Gleb Pesin (2):
      netfilter: flowtable: expire direct flows with a stale source MAC
      selftests: netfilter: check source MAC changes on a bridged flow

 include/net/netfilter/nf_flow_table.h              |   3 +-
 net/netfilter/nf_flow_table_core.c                 |   1 +
 net/netfilter/nf_flow_table_inet.c                 |  32 ++++++
 net/netfilter/nf_flow_table_path.c                 |  17 +++-
 tools/testing/selftests/net/netfilter/Makefile     |   1 +
 .../selftests/net/netfilter/nft_flowtable_mac.sh   | 108 +++++++++++++++++++++
 6 files changed, 157 insertions(+), 5 deletions(-)
---
base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
change-id: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


