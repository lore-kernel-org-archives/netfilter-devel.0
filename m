Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679653;
	b=RSBks3paFJ+LUnNmDnoXULUPBABGQj6fkwpz/Fzp1WmNght3bMppoDrpGpHsycyIcq9L
	 MSIgdpnOf/NaGqUksE18giBRE4Rx9oOkvMyNwPo3ShEn2XuRu6fJvf/U6KhI/A+vz52Ll
	 dTBlENWStHMrTOzcUvTRqzOp21P3D+SI1FfVgnmgXrZdaS6WQICI+c+vHAhxUgAXSe2rU
	 36qZQpBcoH8vMluuOyjpz+jdL3OsyVGIxsIiI4Plti2IqhIJoXt846XKJ6h1idEO6ctkh
	 oQC+nHts0GyEEsRGdmtdTirDS+BcqZq/DqMm6d13qbQv1Wf8W+M76tUFhGAxXmnBXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nEiwh9PHq9gpyqzd1sA38+M0syBudOf8gDvWs70FuZM=;
	b=41hW3j6+w8yeV1mNMW9j7rhEvubf2obtLAhLleEka+iyxRYULyWlf15zJol2o/Ga0A+Y
	 gzuwQwDRq2JPkx5HZFdJGdsQ60OqP+UTU5054thqa2xQlCesZPYEJifuuiRGtc3oXabHa
	 /2l3u7bqMqnzbLWGr4qL9/dzVvkIXgyaQEPVKQD9ZSJ88sv/PXJQe1nMSXmF5gKvor9eF
	 a2LcXUfpnxJ6/mDqHTrWiQ0zYWWbu6sQYgie80a9o6T4OGRJGkSD6W+E2fY+XVLvCu1+J
	 aJOmRfcIgl5VfRpe+YGG97cmTIX7CKKFZHbNLTia6+hwfYOErTVatjDMw65vxVgBPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fIkXf4sG;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7BD606A332
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 11:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7BD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fIkXf4sG
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55e785b41fso405580466b.2
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 03:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679651; x=1798284451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEiwh9PHq9gpyqzd1sA38+M0syBudOf8gDvWs70FuZM=;
        b=fIkXf4sGp7wvq57AfCj0eBT4eSZJZnetSdIBNziQwH+mgjBfKyrNm14IovIbIIQGyV
         yfl8EobMcR+ZmBxSowm0BAs9WAFrR+WRvOVPbSLKCze4uaqmAAFmNoUduS2gY3Nt7GW9
         6AT6rTEonRIFqijMSadFG5wPcAN0Akh4e2zxmAv6GTvU8NyDED0ckJy21t6c4w+tnLKw
         9mauQmNGvjeCjEc9yjlA7yF1WoGiIRREmJ+qkROEjJAwnkg6QkQVzHcQB2Gyj20uB1+s
         XGtrfMzrlRrwFxrXBhTBqHIwoZ94MTRHQrAk1YFFAUsJ33I1VT22P9XdfL5BuPK4SZDt
         if2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679651; x=1798284451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEiwh9PHq9gpyqzd1sA38+M0syBudOf8gDvWs70FuZM=;
        b=bS3mMbmj3M510Fh/SfbNh4oLwhxGGvosFP4SJKaQGuKlcEjasKYtNiV9eqgNLmHwPT
         B+6zSTGGdIAHqGIVhlZzMgq6RBG0Y/kISPdNqpGPrkX++pCwDYFu5AxrcIM7coFSVKF5
         XkiYQ7nvWFPtdw792QNkApM2fZh9XNMCROzJ8rieW5IUkwssrgTXIsm6WQ0M0fiv5Wg/
         uliq0nPWKapS4DhnAk0TNdP1OKnUWRCYngdfAgyoYOkwHNlYlJPgB/Z/W/5B3wfNRD+7
         O+/i/GWMlsAvAGRO33FWBf2XkEMDD4CBsOm455Am0UwLO5r0Q9YkxzneTFNbMsLiyTNb
         XzBw==
X-Gm-Message-State: AB4q+uFYfkXBrxvXbQmmBiAwMIPItEpIln8fw74GZHwHD95+wLeWV1Dn
	Dk8W00Q5TZpkMC8KLV635K8skwXHp/69hEnund4mWLCWQ3i0H2xvTB2Yvzocv3PeHkPWb1p61UF
	rYoe6gj/I
X-Gm-Gg: AZFdTZfy2sJIu8aGJPLqM0bGk+ZCJfWrALx++Tt3q0AT5I/vHoz8wk+Yzhz+4iwWslO
	xwVxDW8/tYCuxE+NOk2rKtRINK+OXqML1p3JaeaeTWuc/FaIJn5L66U8BWZDm/kQ4DrmPHzk9Px
	QNiZjkjJZHCRn8hdOjouIN6Z1D78MvL8XoPtrjWi9YO1SX1OEhV8lx3/g3RvTvUlxH1YHea7JLn
	wvjjp3C//Q9bhPzgjG18OjeJcxB1zvXlXwIfTrbjV9v+Uwnc/FhMGwDvTf6e/AkQEEGGs9BNPa1
	0p+hyv2TWPDIntsQp3hwBRdryHLXQb3QBpOZdoioitffPwcQrNhuELRkqQSXI/ok60bBgDPz2cA
	1NxFY/257II6pqCDgIWMD/OYSjJcWoeNixs9hymn3Y8X3JySWdW2HACZfXkI0poB0d4TDOcAck9
	tIkiz6qq+u1nsyKTJkYHUCQQh/Ca6o3nLUD/4Lt4UJ8J5Vm3JjrHvTTlZX5M4xJBE8IFZQLjjTO
	6Eus9GrL5WCXF2hSbRW40hl3BQW9c2LjZ/eGbNaZtBBHge9SBfjl6CCn/GcPq5H4C8eM1QfG68Y
	m5qpMj+ece3MBWCbQHVhnPb/iToFgiHvmfrgFKjhFYv5/pKVfOd7tDYUqB3eXC/tz5O3eJQw/xs
	uGbgLmi4UliTmtI3IiEzKpTT1huX8iuQd9Np+gBZu4pkNl5BTompP7ba2NX4f6AAiNdTT2T3Xl7
	Ij+5ITiOpxkHp28x/u05ErpH8H4kAvHN0SsKxCxreE7u9p4EDN04909d5WsSiGaTAifdd3llLh3
	bNcLm7UOs5Hnly3TkQCe4/SvrhOonN4JX0edAQPD5xNceALNhbgdjWl7wLkpCx7Dmzb2IY7tr3H
	nrPIB2uwFgVxUTG8w29xETEDo40kGy35wg==
X-Received: by 2002:a17:907:3e10:b0:c34:e9fe:82ed with SMTP id a640c23a62f3a-c599c68f6e7mr70443966b.28.1797679651300;
        Sat, 19 Dec 2026 03:27:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 0/3] netfilter: flowtable: tear down bridged flows on layer 2 roaming
Date: Sat, 19 Dec 2026 12:27:27 +0100
Message-ID: <20261219112730.2589380-1-julius@bairaktaris.de>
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

A flowtable flow that transmits straight to a bridge port keeps sending
to the old port when the host moves to another port, for example a Wi-Fi
station roaming between access points.

The series depends on Pablo's "netfilter: flowtable: cache destination
hw address for XMIT_NEIGH type" (v15 3/4), which is not in nf-next yet:
https://lore.kernel.org/netfilter-devel/20261217004214.3393410-3-pablo@netfilter.org/
It is based on nf-next-26-12-19 (d0d3b08e29cb), which has the other
three patches of v15, with 3/4 applied on top. 4/4 went in before it,
so only the context in nf_flow_queue_xmit4/6() differs from the posted
patch. The fdb check is done next to its nf_flow_dst_check_gc().

Patch 1 is a bridge fix the series needs: br_fill_forward_path() fills a
path to a port that does not forward (STP blocking or disabled, an MST
vlan not forwarding), so the flowtable transmits where the bridge would
not. Patch 2 makes the gc tear a flow down when the fdb entry moves or
the port no longer forwards in its vid. It is Pablo's patch with my
changes on top: it keeps his authorship, his Signed-off-by from his
posting and a note of what I changed. Patch 3 adds selftest cases.

The gc finds the bridge port from out.ifidx through the vlan devices of
the path and the bridge from the port, and looks the entry up in the vid
the forward path used, which the tuple keeps in out.br. With two bridges
on the path it also checks the outer one. struct flow_offload_tuple
stays 128 bytes and struct flow_offload 312 bytes on x86_64: the vids
and the outer bridge bits take the four bytes after out.stale. A gc pass
over 2000 flows, 1021 of them offloaded to a bridge port, took 200 to
222 us with the series and 117 to 125 us without it (median of each of
three runs, no debug options), and no flow was torn down.

Florian's "netfilter: flowtable: revalidate cached bridge destinations
during GC" (net-next v4 4/8) also tears down a flow whose bridge port
changed, for a path through one bridge without vlans, by walking
dev_fill_forward_path() again; this series checks the fdb entry in the
vid of the flow, through vlan devices and two bridges, and the
forwarding state of the port. This series does not check the source
MAC; Gleb's "expire stale direct source MACs" (RFC nf-next v3) does, and
Florian's patch does for its case.

Tested on nf-next d0d3b08e29cb with v15 3/4 in an x86_64 guest with
KASAN and PROVE_LOCKING: nft_flowtable.sh passes three runs out of
three, including the twenty roaming cases in both of its passes, with
no KASAN or lockdep report. Without this series every roaming case but
"del" and "age" fails, the two tunnel cases included. net/netfilter and
net/bridge build without warnings with W=1 (x86_64 allmodconfig), each
patch on its own, and with BRIDGE_VLAN_FILTERING off.

I used Claude (Anthropic) to help write these patches.

Changes in v12:
- rebased onto nf-next and Pablo's xmit series v15: the gc checks the
  fdb entry after nf_flow_dst_check_gc(), on every pass rather than when
  out.stale expires
- the vid of the fdb lookup and the outer bridge state are one 32-bit
  bitfield (struct flow_offload_br) in the four bytes left after
  out.stale, so the tuple does not grow
- patch 2 says what two stacked bridges are for (Pablo's question on
  v11: a vlan device of one bridge that is a port of another) and why no
  third one fits
- patch 1: br_port_forwards() has kernel-doc

Changes in v11:
- rebased onto nf-next and Pablo's xmit series: the gc checks the fdb
  entry after his nf_flow_dst_check_gc()
- selftest: the host roams below an IPIP and an IP6IP6 tunnel on the
  router; Pablo's series offloads such a flow as direct xmit to the
  bridge port

Changes in v10:
- the tuple keeps the vid of the fdb lookup (out.bridge_vid) instead of
  the bridge_vlan bit and the port pvid: a bridge vlan that leaves the
  port untagged is popped from the encap stack (DEV_PATH_BR_VLAN_UNTAG)
  or never pushed (DEV_PATH_BR_VLAN_KEEP), so v9 looked in the pvid of
  the port, which is another vlan when the untagged one is not the pvid,
  and kept the stale flow (Sashiko). This answers Pablo's v7 question on
  bridge_vid: no bit can recover that vid
- the gc also tears the flow down when the port stops forwarding in its
  vid (STP blocking or a disabled port, a vlan removed from the port,
  vlan_filtering toggled); v9 kept sending to a disabled port and in a
  vlan removed from the port. The new patch 1 keeps the forward path
  from recreating such a flow
- with two stacked bridges the gc checks the outer one too; v9 checked
  only the bridge of the transmit port and missed a move on the outer
- selftest: vid 10 untagged on ports of pvid 1 through a vlan device on
  the bridge and through the bridge pvid; a move from behind the inner
  to a port of the outer bridge; the host's port disabled; the vlan
  leaving the port; vlan_filtering turned off before a roam
- selftest: the IPv4 roaming cases turn IPv6 off on the host, whose
  router solicitations crossed the bridge and refreshed the entry the
  "age" case waits to expire (2 of 8 runs failed)
- selftest: lines wrapped to 80 columns, namespace names initialised
  (NIPA checkpatch and shellcheck on v9)
- Cc coreteam and linux-kselftest (NIPA cc_maintainers on v9)

Changes in v9:
- reset port_vlans at each bridge in the forward path, so the gc checks
  the bridge the flow transmits on: with a vlan device of one bridge
  enslaved to another, v8 counted the vlans below both bridges, looked
  up the bridge port from the wrong device and read past encap[]
  (Sashiko)
- selftest: a bridge port that is a vlan device of another bridge
- selftest: the roaming cases give socat five times SOCAT_TIMEOUT, as
  roam_stop() ends it; on a loaded host a case took 109 s and the 60 s
  timeout ended the transfer before the check
- authorship: Pablo's patch is credited as such, with his sign-off from
  his posting and a note of my changes, instead of Co-developed-by; his
  paragraph on the switchdev notifier alternative is back in the commit
  message
- rebased onto current nf-next

Changes in v8:
- drop bridge_ifidx and bridge_vid (Pablo): the bridge port is found
  from out.ifidx through the vlan devices below the port, the vid comes
  from the encap stack (bridge_vlan bit) or is the pvid of an untagged
  port of a vlan_filtering bridge
- the fdb check sits in nf_flow_dst_valid() next to nf_flow_dst_check(),
  the hook is fdb_valid_dst() again, and the comments Pablo pointed out
  are gone

v11: https://lore.kernel.org/netfilter-devel/20261121205535.1888592-1-julius@bairaktaris.de/
v10: https://lore.kernel.org/netfilter-devel/20261115005555.645727-1-julius@bairaktaris.de/
v9: https://lore.kernel.org/netfilter-devel/20261108155344.35845-1-julius@bairaktaris.de/
v8: https://lore.kernel.org/netfilter-devel/20261017235849.1066624-1-julius@bairaktaris.de/
v7: https://lore.kernel.org/netfilter-devel/20261014235628.197976-1-julius@bairaktaris.de/
v6: https://lore.kernel.org/netfilter-devel/20261004171605.3544792-1-julius@bairaktaris.de/
v5: https://lore.kernel.org/netfilter-devel/20260914072541.897040-1-julius@bairaktaris.de/
Pablo's patch: https://lore.kernel.org/netfilter-devel/20261014210256.1573072-1-pablo@netfilter.org/

Julius Bairaktaris (2):
  net: bridge: fill a forward path only to a port that forwards
  selftests: netfilter: nft_flowtable.sh: roam a host between two bridge
    ports

Pablo Neira Ayuso (1):
  netfilter: flowtable: tear down direct xmit flows when the fdb entry
    moves

 include/linux/netfilter.h                     |   7 +
 include/net/netfilter/nf_flow_table.h         |  21 +-
 net/bridge/Makefile                           |   2 +
 net/bridge/br.c                               |   2 +
 net/bridge/br_device.c                        |   2 +-
 net/bridge/br_forward.c                       |  26 ++
 net/bridge/br_nf_utils.c                      |  35 ++
 net/bridge/br_private.h                       |  14 +
 net/netfilter/core.c                          |   3 +
 net/netfilter/nf_flow_table_core.c            |  68 ++-
 net/netfilter/nf_flow_table_path.c            |  27 +-
 .../selftests/net/netfilter/nft_flowtable.sh  | 390 ++++++++++++++++++
 12 files changed, 591 insertions(+), 6 deletions(-)
 create mode 100644 net/bridge/br_nf_utils.c


base-commit: d0d3b08e29cba02a8816d3e1e6091d80ac2aa244
prerequisite-message-id: <20261217004214.3393410-3-pablo@netfilter.org>
prerequisite-patch-id: 6061547e1c64ac7b36667cf221d7b1eef9152db7
-- 
2.53.0

