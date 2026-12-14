Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246208;
	b=UbHlSeH2+HHK0EoZxVC0Phv8xbzrSZ5oVuZqENXfZvRxQgCENeTXFn3nsXCgCy5KuF0+
	 VQXSaqL1FLU2s7Yh4D33inKUYy1vFNYRGjq2L5KVAAjn4jw21mjXmCU+M7JjBzdnGoH9o
	 4Q/b3JAFnILLBDBlHbv+TZmeCfemmoZ9u5vPxHkApejLce91/8QhRaaEtkRfNo0BcdT0d
	 EjY4UkARSCDRSGu7P9Tonl6NvMojvJ0HK/stlVCYL++cxl3qLljhAuhAfEcGGgVwcHutR
	 kDm7tNAyWldcfR9rdW6vPcHD/VDPrzfuBHAUL3ui28vm62UvhRuju0lSQKmBTPAyGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246208;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TVTVoqPQxzfs+mmaeIdwUSFepIxHRM3MqrGWpKTGtwI=;
	b=Iz52CY7EieoDsozxHX5ocHLvUCpcU+jiSMGmCnCbnfUxzPck0+jiBF9FnoyGKOTtIgnL
	 5wcOetTsEcPeSt1NaATZKu/yo4fqWd1oG7m5hNIDZzM+sYjrJzRP3R4wTqFgzzZS++oA5
	 P7DVj9Az4hEAqpueBFEiKkqrypZW9bD1am/qcc+2Vse0S/nSPOdR5qcx2PMc0IoslYFyK
	 uY6nySBh3dmxnhsDjkLqXd+MGxedMfmpGk8f/xFy6bdRCP57jaP0XtU076bpx3R9uZR8d
	 lb3c++JmBZGaRYFrpbuNV26Evq4XxM2I7RZmwtiOAIFncRe4aAKVbp9h24FJqJPbw9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JXVPQkOB;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DED9606A31D;
	Mon, 14 Dec 2026 11:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DED9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JXVPQkOB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=JXVPQkOBGFantEgd7h2nN/88AsxQ4O2waTCztJQSHytg3RTGG9hymEuTxO5y1LnCh7Wp8rwV7mpPd
	 xTiFovsz8a3uH7WJSr0A1fwTBtKz3BsT/vgvJx7mK7jtqNAHVdZMA/PMbtcQ5Yaix2K9+BLg20U+s8
	 DxXB8cD8swSm2mG4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b1fccf33d2-f9dea;
	Mon, 14 Dec 2026 19:03:24 +0800 (CST)
X-RM-TRANSID:2ee56b1fccf33d2-f9dea
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1fccf365a-2b6a2;
	Mon, 14 Dec 2026 19:03:24 +0800 (CST)
X-RM-TRANSID:2ee96b1fccf365a-2b6a2
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH v5 0/2] netfilter: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Mon, 14 Dec 2026 19:02:53 +0800
Message-ID: <20261214110255.103097-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

VXLAN and other UDP tunnels can carry locally generated packets whose
outer UDP header holds a complete checksum in the LCO (Local Checksum
Offload) state: the skb is CHECKSUM_PARTIAL and non-GSO, but csum_start
points at the inner transport header rather than at the outer udphdr.
When NAT rewrites the outer header of such a packet, the incremental
checksum helpers either update a value the NIC later recomputes from a
stale seed, or skip the update entirely, so the peer receives packets
with a bad outer checksum and drops them.

This series fixes both NAT paths such a VXLAN flow can take:

Patch 1 fixes the classic conntrack NAT path (__udp_manip_pkt()).
Patch 2 fixes the flowtable software fastpath, which a flow enters
once its conntrack entry is offloaded, and which would otherwise keep
corrupting the outer checksum of every packet after offload even with
patch 1 applied.

Tunnels with the outer UDP checksum disabled (Geneve by default, VXLAN
with noudpcsum, udp6zerocsumtx) keep a zero checksum on this path too,
mirroring the !!hdr->check gate of the classic path.  GSO skbs keep
the current behaviour in both patches; the checksum handling of the
UDP tunnel GSO segmentation path needs its own validation.

Testing (netns + veth + vxlan + iptables MASQUERADE --random-fully):
without the fix, the first TCP connection through the tunnel always
paid a ~1s SYN retransmit because the SYN-ACK was dropped for a bad
outer UDP checksum; with this series applied the first SYN succeeds
and no bad outer checksum is observed.

Changes in v5:
- Patch 1: point Fixes at 179bc67f69b6, the commit that introduced
  the LCO state, instead of the commit that only moved
  __udp_manip_pkt() between files; generalize the comment and commit
  message, the offload-target test applies to any UDP header whose
  check field is not the CHECKSUM_PARTIAL target; use
  skb_checksum_start() for the offload-target test.
- Patch 2: skip the checksum update when lco is set and uh->check is
  0, so tunnels with the outer UDP checksum disabled keep a zero
  checksum after offload, mirroring the !!hdr->check gate of the
  classic path; factor the lco detection into a shared
  nf_flow_skb_lco() helper built on skb_checksum_start(); reword the
  comment, __udp_manip_pkt() is used at every NAT hook.
- Both patches: state that GSO skbs keep the current behaviour.

v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
v3: https://lore.kernel.org/netfilter-devel/20261008054228.752274-1-lvjunyu@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20260921130312.686493-1-lvjunyu@cmss.chinamobile.com/
v1: https://lore.kernel.org/netfilter-devel/20260920074543.525572-1-lvjunyu@cmss.chinamobile.com/

lvjunyu (2):
  netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated
    packets
  netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath

 include/net/netfilter/nf_flow_table.h | 13 +++++++++
 net/netfilter/nf_flow_table_core.c    | 19 +++++++++++++
 net/netfilter/nf_flow_table_ip.c      | 40 +++++++++++++++++++++++++++
 net/netfilter/nf_nat_proto.c          | 30 ++++++++++++++++++++
 4 files changed, 102 insertions(+)

-- 
2.43.0



