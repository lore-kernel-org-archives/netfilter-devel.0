Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560557;
	b=cC6y6tX2Ku0HJmfRLGaNmd5ZbtPSQWbL+ehJ8G2s0GmPXj7Aq6Fc9CKZYCmG8tVMrGpT
	 T3hijV1bzdBFMntExLr1kKWKIF09iqIvSONqWdq1zlwYd8W7ZDmJg+OW6sFGlAM9REAXz
	 UeTl6kRTd8JOKt4zsPFNhqWeZnfkNiE4UNbc2x/3evEpdFw30/hxus0+ed4GW3NpVevi4
	 2wKecu6fEmhyiISDwXmdYfYLgh3sIyOCwffBkPeMccBRninJraRla2u1EYKQf0bMLKzJI
	 vxF6jJQx9O06VipoQcpyjNjpGTBwju4yaonHrnDfV+G4eMPCw16acJAxkuIJi6utDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560557;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IhKiHv4Tg76xcHO7Q9rtpOtV5ZWGNlbb1P+n7gHjnug=;
	b=5VZTrsVC7y8t9giy1YiO9nHugliWncEzmqUbBa14t3zUHNdMqjANRt+gt8v9jfuU8HJS
	 ZNUUeLGz19jKYFqzVXrZMWgCuKstWOIs/QrUhBixzdtQ74jE0x+8FGnUpJEX/QPWZWPvW
	 4K8A5lLtbEw9899IeexbVMRTUl1mOTmKfQg3Q7O8oCXhnpk+/VrvlDGPzTLx2/dHgxWj5
	 3h3IOdjF7dcPKCdqYI9BJqNml+cSH1Ik1pST0TZRGkoI1Gfd85B4JihK7Ey2dViYXl4N+
	 iEdSoK59KIJxcYG2LVDDlmZjmkH4XnHYx8Ft+LhN3W01QWDmDQE2VXvB9SyRQvhbbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=j5gJ5HRA;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8892B606A31D;
	Fri, 18 Dec 2026 02:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8892B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=j5gJ5HRA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=j5gJ5HRAwCCs6oX/PeUVB8bOqAk6CeMhyWXJQpWgQN/Dtg9x64tCziJ0VOxurTtmEK+H4Sjsvb+Wj
	 Zj8nnY5Fk37wQBJv3seDys+E4+TLgYlGfeEJFlfs11lMjMjwVRl3x7mKD0/zM7cwTnbnPiNTYfzB/f
	 yt99OibWap6E/a00=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b2498e8ebf-c1862;
	Fri, 18 Dec 2026 10:22:35 +0800 (CST)
X-RM-TRANSID:2ee86b2498e8ebf-c1862
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b2498e0ec6-caf1f;
	Fri, 18 Dec 2026 10:22:35 +0800 (CST)
X-RM-TRANSID:2ee66b2498e0ec6-caf1f
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH v6 0/2] netfilter: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Thu, 17 Dec 2026 19:29:29 +0800
Message-ID: <20261217112931.303806-1-lvjunyu@cmss.chinamobile.com>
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
with noudpcsum, udp6zerocsumtx) keep a zero checksum on this path too:
the flowtable helpers gate the update on uh->check alone, mirroring
the !!hdr->check gate of the classic path, for GSO and non-GSO skbs
alike.

The CHECKSUM_PARTIAL seed assumption in inet_proto_csum_replace*()
itself is the underlying root cause shared by all the callers; a
net/core fix covering every user is being pursued separately, this
series keeps the fixes local to the netfilter callers until that
lands.

Testing (netns + veth + vxlan + iptables MASQUERADE --random-fully):
without the fix, the first TCP connection through the tunnel always
paid a ~1s SYN retransmit because the SYN-ACK was dropped for a bad
outer UDP checksum; with this series applied the first SYN succeeds
and no bad outer checksum is observed.

Changes in v6:
- Patch 1: shorten the comment in __udp_manip_pkt(), mention the
  planned net/core helper fix in the commit message (Ralf Lici)
- Patch 2: gate the checksum update on uh->check alone instead of
  (udph->check || CHECKSUM_PARTIAL), mirroring the !!hdr->check
  gate of the classic path, which also fixes GSO nocheck tunnels;
  drop the separate lco && !udph->check check, subsumed by the new
  gate; shorten the comment in nf_flow_nat_ip_udp() (Ralf Lici)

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

v5: https://lore.kernel.org/netfilter-devel/20261214110255.103097-1-lvjunyu@cmss.chinamobile.com/
v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
v3: https://lore.kernel.org/netfilter-devel/20261008054228.752274-1-lvjunyu@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20260921130312.686493-1-lvjunyu@cmss.chinamobile.com/
v1: https://lore.kernel.org/netfilter-devel/20260920074543.525572-1-lvjunyu@cmss.chinamobile.com/

lvjunyu (2):
  netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated
    packets
  netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath

 include/net/netfilter/nf_flow_table.h | 13 +++++++++++++
 net/netfilter/nf_flow_table_core.c    | 15 ++++++++++++++-
 net/netfilter/nf_flow_table_ip.c      | 27 +++++++++++++++++++++++++--
 net/netfilter/nf_nat_proto.c          | 17 +++++++++++++++++
 4 files changed, 69 insertions(+), 3 deletions(-)

-- 
2.43.0



