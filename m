Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560561;
	b=LMTiZ+IASCN2IV8BkuXJDmf8J6ELyBjniRTlAxLRBSWkFEWstDfBvuQotHCDsepm60iM
	 njSfWG7nq8qshUPSU79Qo+ZUIYiONjJcb0AjSjTwNF7qmbvdL05+9nTdoD0tQAyZrvqH6
	 zi/V2/MvXexFCJ+HF/xx/2kLMi32oqwUvPdKBimc8q0+Mzx9T8zUwHrzjBpfO+OuSlAmJ
	 IpJGZQcqIOEyrvrmTl+ZAVf4B3Yf7mDZnuTxlp3+YnQmMClQn90tz7E6LFXUneGih3L7+
	 bnaiqSgwIAzjQeV5pZ5NYTd8p4oRFf6UlMlJ/AcNnGHRjGNUKQ/QTNnDJCp/zSmi6UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560561;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C6NyDyOAYtz0HyXdhxdSm19VyeGYc1yRTGkxnob07gw=;
	b=tAU9abQYT0Vzu+Ef+xeJhg9XQtJ1+FvMXSoCQ7Cme868UnqcAa8daimLjKEUffN3kemv
	 37M6Np02hfSQKdBFH2rTXtdGHxjIsA39VrJ73vbsFdTATP5rnepSQ/PkvqUJflG0auxrr
	 ZEmZWQs5duvaREX5Un80xylx7gr328C1wLFVgdtHXcB2Fap1BkNSmTQunOf3vnABFC4ba
	 5agrW0E8nv8mr98k8dABVtGfg4xFy40PYIQlncqnnVnhx2kw59dy81rNSOvqZnvzNaeRV
	 btt8OG2xxL3+45OpzpqGZZaxNwPx4/20Nt3v3MOE+Nhh6V3Xx4sD0M96J7RBscpbF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=G0p941ZK;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FBB5606A333;
	Fri, 18 Dec 2026 02:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBB5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=G0p941ZK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=G0p941ZK0Lk+MhRKdzwdJXYY/XBnTYj/SsTe+5FpYX7vhwCE9FQKYOMS47ZXqwaKxDeA9pBcRN0+x
	 O/U3zGuEYv/GgyxfUFjqfP/Jp53Mn2p41/DMcXE9/e8+KenVx4iY5YRm+OqZUzASNubXV4Uo6JY9Ae
	 Usxufu9GHfN+0ZEM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b2498ecc3f-fdb03;
	Fri, 18 Dec 2026 10:22:38 +0800 (CST)
X-RM-TRANSID:2ee16b2498ecc3f-fdb03
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b2498e0ec6-caf37;
	Fri, 18 Dec 2026 10:22:38 +0800 (CST)
X-RM-TRANSID:2ee66b2498e0ec6-caf37
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Thu, 17 Dec 2026 19:29:30 +0800
Message-ID: <20261217112931.303806-2-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217112931.303806-1-lvjunyu@cmss.chinamobile.com>
References: <20261217112931.303806-1-lvjunyu@cmss.chinamobile.com>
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
flowtable fastpath.  The CHECKSUM_PARTIAL seed assumption in the
helpers themselves is the underlying root cause; a net/core fix
covering all users is being pursued separately, this series keeps
the fix local to the netfilter callers until that lands.  GSO skbs
keep the current behaviour; the checksum handling of the UDP tunnel
GSO segmentation path needs its own validation.

Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
Cc: stable@vger.kernel.org

---

Changes in v6:
- Shorten the comment in __udp_manip_pkt(), as suggested by Ralf Lici
- Mention the planned net/core helper fix in the commit message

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

v5: https://lore.kernel.org/netfilter-devel/20261214110255.103097-1-lvjunyu@cmss.chinamobile.com/
v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20260921130312.686493-1-lvjunyu@cmss.chinamobile.com/
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nf_nat_proto.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/netfilter/nf_nat_proto.c b/net/netfilter/nf_nat_proto.c
index 64b9bac228ea..eefa4ed8fbdf 100644
--- a/net/netfilter/nf_nat_proto.c
+++ b/net/netfilter/nf_nat_proto.c
@@ -54,9 +54,26 @@ __udp_manip_pkt(struct sk_buff *skb,
 		portptr = &hdr->dest;
 	}
 	if (do_csum) {
+		/* LCO skbs carry a complete checksum despite
+		 * CHECKSUM_PARTIAL, as does any check field that is not
+		 * the offload target; temporarily flip it to CHECKSUM_NONE
+		 * so the helpers update the complete checksum.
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



