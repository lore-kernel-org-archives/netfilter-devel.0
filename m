Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246213;
	b=bDn5uO8TnbijytBQkMld4jYnKQRoy+cg0tzUjLs4HETB/gHkZ1NehRSVvDgc0jeK7hgf
	 zpWQtUnIqfAnVK9bUAAL9g3gIi6bpw4ngA58xdT8DTaOmbKg5Z+Z3zDVIqNFg1sVf4avu
	 x7CXq8KFzwK90bk850HpZLb03EEhDcTpHNgR4rrTTJCPo6JXh9ck0XQpcxKRtL2qtDmn7
	 oYUv1pFvih5Fc8x7Z6SgrMIb6bsb0zfkyWZ/chGKl1K8TNOSRSiixeYpSyuF8eJWZB/8H
	 6YeMEx/3TnnbnrMT1lYVtHqRtI51hiUqrAWHFydPKx8et9IfN8pI77gZ+r0Wff5Y9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246213;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FPnT3c+XDDIVUSuHrVmdBCkJn8EGh3EoevnxJi70l3A=;
	b=ZyTv3ej+dliQldU8Zd7cV72p77cIpw2pfDPbK3pWNSQWGO6nO8AMe5207dhPfi+voNnP
	 joPfcoAjVwrzjXiCRK5e4CqqfG/Q61yKIiYpF8pM+k/ZyyggU8ZlzULCl1n1IlJQLw4o9
	 3Dm3cuIneDjNyw45A400PfTmCWixgbT3Qya39wqCmzfISTwrH/zmFNUQq/wiQOiI3VPQA
	 v+wIabgLg4Y4jer8nOnXNp7pPWZtm/6g7NTYLld+HsLr+dRVAAf7+/0fzGil2MTjUBqbV
	 qvbeYEH0jrE0g8eABko+1mCJLx3dhJLWjv3RzBzbsLxegpCHNOh8RvQ2vgQQ0ZJQyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zq9u9bb+;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91CDC606A329;
	Mon, 14 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CDC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zq9u9bb+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=zq9u9bb+lqrj3+0KuomIfe2CO4Mf78QrQtNb8SmvEfpuJmh+BR9x4+vuVSqcB//4npp9mfLKYZRlG
	 y2tVvWwHnOt+uj6pmq3uni0IcC4M/4j3WCSWaeJcj9ajJiFqtljkbcYtd8OcpDHaRqVX8H2fqdciPE
	 sJp1EM/I5OXP6L2Y=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b1fcd00a1d-9dede;
	Mon, 14 Dec 2026 19:03:29 +0800 (CST)
X-RM-TRANSID:2ee46b1fcd00a1d-9dede
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1fccf365a-2b6b8;
	Mon, 14 Dec 2026 19:03:28 +0800 (CST)
X-RM-TRANSID:2ee96b1fccf365a-2b6b8
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Mon, 14 Dec 2026 19:02:54 +0800
Message-ID: <20261214110255.103097-2-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214110255.103097-1-lvjunyu@cmss.chinamobile.com>
References: <20261214110255.103097-1-lvjunyu@cmss.chinamobile.com>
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

When MASQUERADE --random-fully rewrites the outer UDP source port and
address of a VXLAN-encapsulated packet whose inner header has
CHECKSUM_PARTIAL, the outer UDP checksum is not updated correctly.

udp_set_csum() takes the LCO (Local Checksum Offload) branch for
encapsulated CHECKSUM_PARTIAL non-GSO packets, writing a complete
(folded and complemented) checksum into uh->check while leaving
csum_start pointing at the inner transport header.  In this state:

  - inet_proto_csum_replace2() is a no-op (pseudohdr=false,
    CHECKSUM_PARTIAL)
  - nf_csum_update() -> inet_proto_csum_replace4(pseudohdr=true)
    takes the pseudo-header branch which treats uh->check as an
    uncomplemented seed, applying the address delta with the wrong
    sign

Whenever this check field is not the CHECKSUM_PARTIAL offload target
it holds a complete checksum - this also happens for a UDP header
embedded in an ICMP error, with ip_summed referring to the ICMP
checksum.  Check if this check field is the offload target, and if it
is not, temporarily flip ip_summed to CHECKSUM_NONE so that both the
address and port updates use csum_replace*() (the complete-checksum
path).

Test results (10 connections, single netns vxlan + veth environment):
  Before fix: ~1080ms avg first-connection latency, 10 SYN retransmits,
              UdpInCsumErrors incremented per connection
  After fix:  ~29ms avg first-connection latency, 0 SYN retransmits,
              UdpInCsumErrors unchanged

This fixes the conntrack NAT path.  The follow-up patch fixes the
flowtable fastpath.  Other paths that rewrite UDP addresses or ports
make the same seed assumption and need separate fixes.  GSO skbs keep
the current behaviour; the checksum handling of the UDP tunnel GSO
segmentation path needs its own validation.

Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
Cc: stable@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>

---

Changes in v5:
- Point Fixes at 179bc67f69b6, the commit that introduced the LCO
  state, instead of the commit that only moved __udp_manip_pkt()
  between files, as suggested by Sashiko AI review
- Generalize the comment and the commit message: the offload-target
  test applies to any UDP header whose check field is not the
  CHECKSUM_PARTIAL target, including headers embedded in ICMP errors
- State the scope: this series fixes the conntrack NAT and flowtable
  paths, other UDP rewriters need separate fixes; GSO skbs keep the
  current behaviour

Changes in v3:
- Reword comment to distinguish port delta (no-op) from address
  delta (wrong sign) as suggested by Sashiko AI review

Changes in v2:
- Fix both address and port delta (v1 only fixed port delta)
- Use offload-target test instead of skb->encapsulation as the LCO
  discriminator (addresses Sashiko AI review feedback)
- Update comment to describe both CHECKSUM_PARTIAL states

v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20260921130312.686493-1-lvjunyu@cmss.chinamobile.com/
---
 net/netfilter/nf_nat_proto.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/net/netfilter/nf_nat_proto.c b/net/netfilter/nf_nat_proto.c
index 64b9bac228ea..7a766e9ecc67 100644
--- a/net/netfilter/nf_nat_proto.c
+++ b/net/netfilter/nf_nat_proto.c
@@ -54,9 +54,39 @@ __udp_manip_pkt(struct sk_buff *skb,
 		portptr = &hdr->dest;
 	}
 	if (do_csum) {
+		/*
+		 * If this check field is not the CHECKSUM_PARTIAL offload
+		 * target, it holds a complete checksum.  Locally generated
+		 * encapsulated packets (non-GSO) reach this state through
+		 * the LCO branch of udp_set_csum(): uh->check carries the
+		 * complete outer UDP checksum while csum_start points at
+		 * the inner transport header.  A UDP header embedded in an
+		 * ICMP error sees it too when ip_summed refers to the
+		 * outer (ICMP) header.  In this state:
+		 *   - nf_csum_update() -> inet_proto_csum_replace4(pseudohdr=true)
+		 *     takes the pseudo-header branch and applies the address
+		 *     delta with the wrong sign (to an uncomplemented seed).
+		 *   - inet_proto_csum_replace2(pseudohdr=false) is a no-op:
+		 *     neither branch is taken for CHECKSUM_PARTIAL when
+		 *     pseudohdr is false.
+		 * Temporarily flip ip_summed so both use the csum_replace*()
+		 * path that correctly updates the complete checksum.
+		 */
+		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
+			   !skb_is_gso(skb) &&
+			   skb_checksum_start(skb) + skb->csum_offset !=
+			   (unsigned char *)&hdr->check;
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_NONE;
+
 		nf_csum_update(skb, iphdroff, &hdr->check, tuple, maniptype);
 		inet_proto_csum_replace2(&hdr->check, skb, *portptr, newport,
 					 false);
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_PARTIAL;
+
 		if (!hdr->check)
 			hdr->check = CSUM_MANGLED_0;
 	}
-- 
2.43.0



