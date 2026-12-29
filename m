Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535542;
	b=RKxJFk2BZHgdQS97LsphmC4eZ64RDw+YtC46WxWhhTjFl5EWyWciVvTdHLlKPdcHk2m8
	 3vQAQUtab0W6j0lfDtwlB8L5UTZzTElx9pUAKgi0xBcf3go1F9F5lregZ1kIJn0f8f2Tp
	 EPAZ4ssOz/I3PHzOi3TXleSQc3wVNcsN3PfvChWTbWyD945KmZSxSDVL5TvKJCur6nYja
	 brdcVngyJcdB/qD9JxVCsCNvytvdTbDNaR/iEyy6A6GRc4PFKnxJlKLIdWXB/lSGe/M35
	 bQgT7HXkluc7Ujim1VmgsNSIRmfOjT2jHniUIhBu7DLMSmURRhsT/dZPXgAtcK6s/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535542;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vz7f5SzNaQIlI44IZgWzNWkwkFW+D02zvsK5No3ONc8=;
	b=FGQUY68t5An2qBgeD4KTcKxVzhAJfsIzz3kbpDG9p9AC8uED3NnHzABv8qsl833Jvtvg
	 h5pCx0hshXgoQsuFON5XnwSKPTA8oqHmBITkYfgwMUQTwB9eZTe19wdaiyo6OCo+NPbBg
	 cm4V+ebg15RWMOJdKjTAmnDTct+hrLXR9be+5UI1yM85uvc1a6khHaCqoBmqiUVzuTejH
	 ikhLemeV5fUIYh4ibnxhPAaqz/QWTQBMRJsH/q5IrU3EaJfdKZa27hhLUx7ITlDc9gprp
	 Gs3FRhnJrnB9w0OT9U1h3Oe4Fdrfwwo/ijVIHiTOqsKRurI1WzAhqSPZ8xx0wkXr1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=joEGf8qY;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90233606A31F;
	Tue, 29 Dec 2026 09:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90233606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=joEGf8qY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=joEGf8qYLxWZwiMeejiZybKMMPL755i2B/HBltYuHeS+6AAKEYZdx/XYuQY65BXUnYsQS2QZoGlBb
	 OxvkGbVGfwzljD/dCu5D/uinI/CSDEo7YLwfC6QfRDorIclDicyUrtGr//GkhsDBOCaMYYd8MlfjaC
	 ngoclEQgs84PrCYk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b33796f254-883bf;
	Tue, 29 Dec 2026 17:12:15 +0800 (CST)
X-RM-TRANSID:2ee96b33796f254-883bf
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3379560e3-a1029;
	Tue, 29 Dec 2026 17:12:15 +0800 (CST)
X-RM-TRANSID:2ee76b3379560e3-a1029
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com
Subject: [PATCH RFC net-next v3 0/5] net: handle LCO complete checksums in inet_proto_csum_replace*()
Date: Tue, 29 Dec 2026 17:11:43 +0800
Message-ID: <20261229091148.1522972-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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

This is version 3.  The series fixes the stale or wrong checksum that
results when inet_proto_csum_replace*() is called on a CHECKSUM_PARTIAL
packet whose updated field holds a complete checksum rather than the
pseudo-header seed: the outer checksum of a locally generated
encapsulated packet (LCO), a transport header aggregated by fraglist
GRO, or a header embedded in an ICMP error.

The seed semantics is kept for the fields that hold a seed, and every
other checksum field is updated in place.  The two kinds of seed are
identified by the new skb_csum_is_seed(): the offload target, and the
outer UDP checksum of a GSO tunnel.

A separate netfilter series that addressed the LCO case in the callers
("netfilter: Fix stale outer UDP checksum on VXLAN encapsulated
packets") has been withdrawn in favour of this one.  Ralf Lici is Cc'd.

Changes since v2, from Ralf Lici's review of v2:

  - Patch 1: skb_csum_is_seed() now takes (skb, sum), checks
    ip_summed before reading csum_start/csum_offset (which share a union
    with skb->csum), avoids reading shinfo on the common paths, and
    compares checksum fields as byte pointers to avoid alignment UB.
    All three helpers now collapse to a single condition,
    if (!skb_csum_is_seed(skb, sum)), removing the duplicated branches
    and comments.

  - Patch 2: reduced to a short LCO note pointing to skb_csum_is_seed(),
    with the seed rule and caller contract moved to its kernel-doc.
    The inaccurate Suggested-by: tag is dropped.

  - Patch 3: a valid UDP CHECKSUM_PARTIAL seed is never zero, so the
    eight callers now gate on uh->check alone instead of also calling
    skb_csum_is_seed(), matching udp_manip_pkt() and
    __udpv4_gso_segment_csum() and avoiding an shinfo load on every
    nocheck tunnel packet; nf_nat_mangle_udp_packet() now leaves a zero
    checksum alone under CHECKSUM_PARTIAL as well.

  - Patch 4: skb_ensure_writable() is pulled up so both branches use a
    writable pointer directly, dropping skb_copy_bits() and
    skb_store_bits() on this path; uses nft_pf(pkt) for the family.

  - Patch 5: gates the length and port updates on old != new,
    simplifies the zero-check in udp_partial_csum_update(), and drops
    redundant comments.

Comments welcome.

lvjunyu (5):
  net: update complete checksums in inet_proto_csum_replace*()
  docs: checksum-offloads: add a short note on LCO checksum rewriting
    helpers
  net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
  netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
  ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates

 .../networking/checksum-offloads.rst          |  8 +++
 include/linux/skbuff.h                        | 52 +++++++++++++++++++
 net/core/utils.c                              |  9 ++--
 net/ipv6/ila/ila_common.c                     |  2 +-
 net/netfilter/ipvs/ip_vs_proto_tcp.c          | 36 +++++++------
 net/netfilter/ipvs/ip_vs_proto_udp.c          | 42 +++++++++------
 net/netfilter/nf_flow_table_core.c            |  2 +-
 net/netfilter/nf_flow_table_ip.c              |  4 +-
 net/netfilter/nf_nat_helper.c                 |  2 +-
 net/netfilter/nft_payload.c                   | 31 ++++++-----
 net/openvswitch/actions.c                     |  4 +-
 net/sched/act_nat.c                           |  2 +-
 12 files changed, 138 insertions(+), 56 deletions(-)

-- 
2.43.0



