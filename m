Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313506;
	b=366wX7WYaXnk9AMCGn6F5niwLSXHTf24qX31E9aLW02s1QMfPyEPoe7AXbKkhv70rAEa
	 fl5lGE1/sZ4kSfzxw9oPLovl7dNUr8YU8qoF9AI1v7aUNMquFGGgUhARwZoqiLmXQdDyU
	 01tWC70Niuj6WRXLLxiq7Pq1ebziaYGXCswN2aEvQ7ck+Xrg62CzqMKjQtnb/X0jAQMe4
	 1Qz9wz4btiLe2ioBujwv1P6RlPcX44z2obGXKhyMOZAAHQw1kbm0l40+FhMfrLqabGtW9
	 a1il4fqPsndo3xM4XcAzQSwVlU+SD76uxOds5cGva/5D/jGprjJ6b911Hy/BFDCp+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313506;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kOlzsfyNkecMjRuloeriwKZ+v3Rxz8oJvqlQaA+EC9c=;
	b=FaEWraxTl8rCIiJ9c54CVvxlo0aU/seJAIHBABC/PIS6/bN/dWLuRZ5BWj4bktX4sFnp
	 uvyDeY7hdowNoXFUYb9WM4xAQfdZNFbPf2r0Jmg/1vhDPX1LSDW1AqCj4Hm6a5HYegtHn
	 m/OzlhPlSyfDSQ1c1iH13864UHrZ1CxPthvgo/CPBFYlppXRw7/aKYbql//D4zx+MEN4q
	 RRDK1hTdMrjvLcW+j+1AVgFmY3L9AMOvf1HS9aW1RyRJJH0SxFeR4BnnkgI3n0zxxx/Xh
	 m2qFxRud+CpdtdwKzeSzQ42eGYCgg++QqnBW6GOHrJ7tVsOZmr3gr7YylV3YCGkn24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE5B606A32C
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 15:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE5B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 83AB760538; Thu, 03 Dec 2026 16:58:23 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next v4 0/9] netfilter: harden conntrack vs ingress pipeline rewrites
Date: Thu,  3 Dec 2026 16:58:03 +0100
Message-ID: <20261203155812.8873-1-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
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

Many chnages since v3:

Had to drop the original first patch, there are corner cases,
e.g. fragemented ipv6 on loopback, that require exceptions to not break,
rendering revalidation there moot.

First two patches are new in this series, but are technically unrelated,
they are LLM-drive-by findings.

Note I was unable to make this AI-review-clean, no matter what I do
it always triggers some low or medium findings (some nothingburgers,
some contradictory findings, some theoretical findings that fall apart
once pressing the agent for counter-proposals)

I'm giving up on making it AI-clean, mission impossible.
As long as sashiko findings for this v4 can be refuted this will have to
do.

1) Reject l4 protocol 0 in nfnetlink_cthelper netlink policy. Prevent
userspace helpers from bypassing the l4 protocol check in
nf_ct_call_helper().

2) Register the H.245 conntrack helper as TCP instead of UDP. Fixes the
OVS/act_ct path, which compares helper l4proto to connection protocol and
was skipping the helper.

3) Split nf_confirm() into nf_confirm_get_protoff() and nf_ct_call_helper()
to separate protocol-offset lookup from helper dispatch. Always account
NF_DROP via NF_CT_STAT_INC_ATOMIC, fixing a previously elided path.
Document that fragmented traffic precludes stricter tuple validation for
re-seen packets.

4) Verify the packet's L4 protocol against helper->l4proto before invoking a
conntrack helper. Skip helper calls for IPv4/IPv6 fragments and
zero-payload packets. Exempt protocol-agnostic helpers (l4proto == 0) from
the check.

5) Replace open-coded conntrack helper invocation with new
nf_ct_call_helper(). Select helper by nf_ct_l3num(ct) instead of
caller-supplied protocol, fixing a family mismatch for OVS/act_ct. Drop
the now-unused proto argument from nf_ct_helper().

6) Harden conntrack helper invocation by revalidating the live packet tuple
against the tracked entry and adding TCP/UDP header sanity checks. Skip
helper invocation for UDP packets with a zero length field. Add missing
nhoff parameter to ipv6_skip_exthdr().

7) Confirm the conntrack entry when helper l4 header validation fails,
instead of returning NF_ACCEPT with the entry still unconfirmed. Fall
through to nf_conntrack_confirm() on this path so the entry is added to
the hash table before the skb leaves the host.

8) Validate timeout object protocol against conntrack tuple protocol before
attaching, preventing out-of-bounds reads on protocol mismatch. Reuse the
same check in nft_ct_helper_obj_eval.

9) Add a .validate callback restricting ct zone set to pre-conntrack hooks
(PREROUTING/OUTPUT, raw-priority base chains, non-NAT, ip/ip6/inet/bridge
only). Extend the chain validation cache with min/max priority tracking to
prevent priority-check bypass via cached validation.

Florian Westphal (9):
  netfilter: nfnetlink_cthelper: reject l4 protocol 0
  netfilter: nf_conntrack_h323: register H.245 helper as TCP
  netfilter: conntrack: refactor helper call logic in nf_confirm()
  netfilter: conntrack: verify L4 protocol before calling helper
  netfilter: conntrack: replace open-coded helper invocation
  netfilter: conntrack: harden helper invocation with tuple revalidation
  netfilter: conntrack: confirm ct when helper validation fails
  netfilter: nft_ct: validate timeout object protocol
  netfilter: nft_ct: validate hook and priority for ct zone set

 include/net/netfilter/nf_conntrack_helper.h |  10 +-
 include/net/netfilter/nf_tables.h           |   4 +
 net/netfilter/nf_conntrack_core.c           |  45 ++--
 net/netfilter/nf_conntrack_h323_main.c      |   2 +-
 net/netfilter/nf_conntrack_ovs.c            |  57 +----
 net/netfilter/nf_conntrack_proto.c          | 258 +++++++++++++++++---
 net/netfilter/nf_tables_api.c               |  51 +++-
 net/netfilter/nfnetlink_cthelper.c          |   2 +-
 net/netfilter/nft_ct.c                      |  92 ++++++-
 net/openvswitch/conntrack.c                 |   4 +-
 net/sched/act_ct.c                          |   2 +-
 11 files changed, 400 insertions(+), 127 deletions(-)

-- 
2.56.1
