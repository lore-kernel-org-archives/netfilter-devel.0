Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426106;
	b=doXaywBIwG4oWxI8n+nFJE0n6zNqEzSENLhfEDSd3FHtOTvkOMUFAphicU9doghAg1gi
	 V72A7kvX3Ts1mMjh8qx2QKqtQ51FzxRkd5bZMLLjcxDuedKztxt4ibaUQBcUbDfKvPT7D
	 sYVjjStWXg3wRgqmPQygMrg0+LgW/iu7lDFWbM/CX+zo2mc8W8xiCRlHYSs0GFZlpHFns
	 /WJqK/2Y5gURsKXgkUcFzC9zJU94QueyErhQu6X4T0Wlz9klHe0aTUEo+vRX66imTU/vB
	 c78e2F8xRepwXKUzzFKBzuIV5u397jPddzw/p6jap3G28IY/0LuJ6cepaSr/Ojl9XUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426106;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W7mWL/wfBwwwBveAW0tX/uUNQGubjbiHRvynhQxZZCE=;
	b=liLPUVL+VoxW2dZkQw1o/NB5EggI6BO7/5jMNLKeuDWzknf9gbAYhZlWa0wLdDRRT5fE
	 L5o/XuwDh27rVVtTAKNMZjbszPhA8dAevk+ZiYh+zZPfTE6HWfeL7XyKwQvIEv/MajzqX
	 4AAJvjcZz3Ix/ikMVuTVbsRiM5S+zwSWSxh/+5bgqYQpzn3iDeSv8ChJVQHz7GtqWHrtq
	 JyqQ3KLbEdj2tzhnyPKt6pLJnthxMN6AphvRImZ1A8xkrB/Y7dZzalVgW0B54vUIPQsia
	 oAUfAAZfUKRbWCz6YFGpZ2ztl7Y2/8cPWJAmIjfgwGwAEbgMo3+BYFTUdB4hDTPXrUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WufWISIt;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 016B7606A31F;
	Mon, 28 Dec 2026 02:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WufWISIt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WufWISItvDE1ZL9mgdpUBwReA55JCCGUGs0gN9szb+svBcLSrE7uUBI/9MaocWMjaYc0TTnB2q7OB
	 0Mraf4qaOUGoufDl6SarTkNdOFGjVHAKhhHnbYJO3e1W04mB2SWz8EglYxBVfA6QscN/x8jzeD0Stn
	 JfKE902YnO/IA9i8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b31cdef7ae-708d4;
	Mon, 28 Dec 2026 10:48:15 +0800 (CST)
X-RM-TRANSID:2ee56b31cdef7ae-708d4
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31cdd8760-321d2;
	Mon, 28 Dec 2026 10:48:15 +0800 (CST)
X-RM-TRANSID:2ee36b31cdd8760-321d2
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
Subject: [PATCH RFC net-next v2 0/5] net: handle LCO complete checksums in inet_proto_csum_replace*()
Date: Mon, 28 Dec 2026 10:47:44 +0800
Message-ID: <20261228024749.1312869-1-lvjunyu@cmss.chinamobile.com>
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

This is version 2.  The series fixes the stale or wrong checksum that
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
packets") has been withdrawn in favour of this one.  Ralf Lici
suggested fixing the helpers instead, and is Cc'd.

Changes since v1, all from the sashiko review of v1:

  - Patch 1: the SKB_GSO_UDP_TUNNEL_CSUM test alone also matched two
    fields that hold a complete checksum: the inner transport header of
    a fraglist GRO aggregation, and the outer checksum after a partial
    segmentation.  The GSO tunnel seed is now recognised only without
    SKB_GSO_PARTIAL and only when it lies before csum_start.

  - Patch 1: a complete checksum is updated unconditionally.  The
    "if (*sum)" guard of v1 dropped the update when an earlier call of
    a chained update had folded the field to zero.

  - Patch 1: the commit message no longer refers to netfilter
    workarounds that are not in the tree.

  - Patch 3: rewritten for the new rule.  With the guard gone from the
    helpers, the callers that rewrite a UDP checksum when it is
    nonzero or the skb is CHECKSUM_PARTIAL would write the delta into a
    disabled checksum.  They now skip a zero field unless it is a seed.

  - Patch 4 (nft_payload): the commit message no longer claims that the
    helpers keep a disabled checksum at zero, since nft_payload already
    skips a zero UDP checksum.  The CHECKSUM_PARTIAL branch now stores
    CSUM_MANGLED_0 when an update of a complete checksum folds it to
    zero, matching the non-PARTIAL branch.

  - Patch 5 (IPVS): tcp/udp_partial_csum_update() now also apply the
    transport port delta to a complete checksum, leave a disabled UDP
    checksum at zero, and write CSUM_MANGLED_0 after the last update.

Patch 2 documents the behaviour.

Comments welcome.

lvjunyu (5):
  net: update complete checksums in inet_proto_csum_replace*()
  docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
  net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
  netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
  ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates

 .../networking/checksum-offloads.rst          | 32 +++++++++++
 include/linux/skbuff.h                        | 39 ++++++++++++++
 net/core/utils.c                              | 53 +++++++++++++++----
 net/ipv6/ila/ila_common.c                     |  2 +-
 net/netfilter/ipvs/ip_vs_proto_tcp.c          | 33 ++++++------
 net/netfilter/ipvs/ip_vs_proto_udp.c          | 46 ++++++++++------
 net/netfilter/nf_flow_table_core.c            |  2 +-
 net/netfilter/nf_flow_table_ip.c              |  4 +-
 net/netfilter/nft_payload.c                   | 28 +++++++++-
 net/openvswitch/actions.c                     |  4 +-
 net/sched/act_nat.c                           |  2 +-
 11 files changed, 195 insertions(+), 50 deletions(-)

-- 
2.43.0



