Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931261;
	b=Y6rfVNy42tSVG231pyNFN4Fh+G+QulHOPROd4JgkHJGwJuxX7JalxaRdkOC/ZdvUedPr
	 Lz3anmazcTV+TihDqwcVjXVE34lVzltooQZ45NDtHmurGIqcwASdEhV0SKQp1vyBHRQFC
	 LdvLUpXjDkOMw7TvQwWmj23ObFKXtMjn/W6RCjOIElQGoCy2EoE6cOtYOgBlJ4E3kpmZ8
	 kw6Fl9ICCIgxK3P58Hm26Q33gtgDXVmRNNZA12RfdLhO80MaWRK+qeKrNlgkjf9cRVMIl
	 NMCdXDTv9JWsDxkUYHly7bxOf+hHKjRaG0KH8jaWlyGlxb5f2n4ETMHWZYaNPjEx//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931261;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JZyyxJ4kE0bRaop4ZNwCayXl9r0C3hoK4oG/nbDyRW4=;
	b=T2DfiQqX3v6ZUQ/dJ1p1krKzYJk/q8Xmr6lbJrFgk5aNi/T2KhRtgV0c+RI8ykymrN7L
	 wmtw0qamGiqTVtYF2h8b/qMD1gduW7p66OA0XP3gXrgK0ZnrN5HUBpFuOJjWWmEQNIq7C
	 vkrZWoFpSt+yOtkl+9Y6EbOl05wlyXB2VsdoGXFAXFLm78Id+nQS+kf8ymJjYWM93Ob30
	 mdp6DUbECWQVSRseuzrTFHesi+/f8jUrsQx86xLYMTurCzTIXhkIQ+Qsp0WCAW/KAoYb5
	 oG1zCsIR9p3xTKS59vjAD+EfgA+iWFuwCRr2wJcJytplLDkKdYn0APbjNCaF8wAcfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=totVTQ1B;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B96D8606A31A;
	Tue, 22 Dec 2026 09:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=totVTQ1B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=totVTQ1BqJJqnUlhGIaD6ik17y9ZRuSfYu+Zky3LkdCZhLB+O/DNrcM6Ao1mxPoCzIHxw3We3hCoD
	 yjqQIf/DGqM91MSsa5t7qA6ZOd5x9Li6QTtr+KvVVF2lVvCrxy8CbdMnaR3ScGca7qaz7cvcN6DLlS
	 ouIyAQmWLGZ7PJ0M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b2a40fa139-4bf26;
	Tue, 22 Dec 2026 17:20:58 +0800 (CST)
X-RM-TRANSID:2ee96b2a40fa139-4bf26
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2a40f3ae4-af060;
	Tue, 22 Dec 2026 17:20:58 +0800 (CST)
X-RM-TRANSID:2ee26b2a40f3ae4-af060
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
Subject: [PATCH RFC net-next 0/5] net: handle LCO complete checksums in inet_proto_csum_replace*()
Date: Tue, 22 Dec 2026 17:20:45 +0800
Message-ID: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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

This is the shared-helpers fix for the LCO checksum issue.  It
supersedes the netfilter-local workaround series ("netfilter: Fix
stale outer UDP checksum on VXLAN encapsulated packets"): those
caller-level fixes stay correct on their own, but landing both would
create churn, and Ralf Lici independently suggested fixing the root
cause in the helpers during review of the netfilter series
(https://lore.kernel.org/netfilter-devel/20261216173654.894971-1-ralf@mandelbit.com/).

The seed semantics of inet_proto_csum_replace*() under
CHECKSUM_PARTIAL is kept for the actual offload target and for the
SKB_GSO_UDP_TUNNEL_CSUM seed.  A field that is neither holds a
complete checksum - the LCO state of a locally generated encapsulated
packet, a fraglist GRO aggregation, or a UDP header embedded in an
ICMP error - and is updated in place; a zero field is a nocheck
tunnel and stays zero.  The offload target test runs first, so the
common non-encapsulated path does not touch skb_shinfo.

An audit of all 55 in-tree callers is included in the patch: the
behaviour only changes for CHECKSUM_PARTIAL skbs where the updated
field is not the offload target and does not carry a GSO tunnel
seed - the states that produce a wrong or stale outer UDP checksum
today.  Seed users (TCP sequence adjustment and friends) are
bit-identical, and the GRO/GSO segmentation helpers are unaffected.
inet_proto_csum_replace2() is a wrapper and the BPF
bpf_l4_csum_replace() helper forwards to these functions, both get
the fix for free.

The netfilter workarounds can be simplified away once this lands; a
follow-up will take care of that, and of the remaining same-pattern
callers (act_nat, OVS actions, IPVS, nft_payload) which this fix
covers already.

Testing: the netns/vxlan repro of the original report (netfilter
path) plus a matrix of {checksum on/off} x {GSO on/off} x {v4/v6}
planned for the follow-up; the caller audit covers the static side.

Comments welcome, in particular on the seed-state discrimination
and the nocheck handling.

Ralf Lici <ralf@mandelbit.com> is Cc'd, he offered to review this
approach.

Suggested-by: Ralf Lici <ralf@mandelbit.com>

lvjunyu (5):
  net: update complete checksums in inet_proto_csum_replace*()
  docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
  net: do not mangle a zero UDP checksum to CSUM_MANGLED_0
  netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
  ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates

 .../networking/checksum-offloads.rst          | 21 ++++++
 net/core/utils.c                              | 67 ++++++++++++++++---
 net/ipv6/ila/ila_common.c                     |  5 +-
 net/netfilter/ipvs/ip_vs_proto_tcp.c          | 25 +++----
 net/netfilter/ipvs/ip_vs_proto_udp.c          | 25 +++----
 net/netfilter/nf_flow_table_core.c            |  6 +-
 net/netfilter/nf_flow_table_ip.c              | 12 ++--
 net/netfilter/nft_payload.c                   | 18 ++++-
 net/openvswitch/actions.c                     | 10 +--
 net/sched/act_nat.c                           |  6 +-
 10 files changed, 142 insertions(+), 53 deletions(-)

-- 
2.43.0



