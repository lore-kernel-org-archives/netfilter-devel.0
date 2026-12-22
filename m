Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931273;
	b=QZWH0N/KH+cMFa3478Nhhq5I/JKzQrexMawfDwP2lB9BOpvbhqhc+OmAiAe4sPm/eVtR
	 RR1BEWoWrxDsA/tc4zfWn1aDsRiHczzh6R+vHpstFlqAiAUavQpNGVNqfI+4a6oH39g19
	 nMjC5B7kq5NLSPsPoeXejoT2Ffd9K2a1tJdk6iPD1xa2X58dAkxP8fZ5W4nzXzZH9AfM/
	 LORhEZDRdcTJzLrOhSDowBjlBGVFi0wnNkzk2JPNQfBA1G6uftOq56jEzfea7mT6G9uir
	 kLJJJxoPRvb33l1S1lizNpxRapyN6+s30zu81yIR6mliXplO6o8sL1LuBkPzhzZuRPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931273;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g9oZ7U+Livha45WnqPv+KErv0Z+KTtm9zHIibzX+CKs=;
	b=C/cWw+BOXaC6hQ7N8Wndsv4yNwwcvFxbBAdyJCutWgqdC6w34UWlz146IJS2pa7T8Nrf
	 Q4m79wOLJNh+3R6wLuJwg+eKl48BJMPtKYMFIpN3+jlUKNRPUL2kuw383hhIdfR73ATEY
	 w5qjI1rOwBnmeGX3vUs2hzAPp1BCIR/oMRJ5Pn8djLJeiP75rjAng58sFSJbuLD3uW7R7
	 BFc6KSV9181FljLeLX/TBOpmp66uanPUzYv+GecR6loDvm15sPwBz6JFOz22QK44z532v
	 3FHBcleEdU5U6vBpoUqQXiNi9aL5bB3hRPQp2mIosFthQ1Y7gTDNMW1gTfHBnp/C3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xScU3H1L;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1CC3606A337;
	Tue, 22 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CC3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=xScU3H1L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=xScU3H1LQuagTygZ7J1AcWJAdNrmrSyBeddbAU84v/FLy+4Qv7FSzHWeRAAn4BC7koHFlbGl8lSiO
	 cz6/IQKRZfKJhCqYp5hU8tIACUGngLT3C5BVbCA+v+OmaWhpjGMJtyY011ZJLJXEeQ5wIjIhD7CzD+
	 x9FvZRuY/IDcsPVo=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b2a40ffb82-825c6;
	Tue, 22 Dec 2026 17:21:03 +0800 (CST)
X-RM-TRANSID:2ee26b2a40ffb82-825c6
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2a40f3ae4-af076;
	Tue, 22 Dec 2026 17:21:02 +0800 (CST)
X-RM-TRANSID:2ee26b2a40f3ae4-af076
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
Subject: [PATCH RFC net-next 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Tue, 22 Dec 2026 17:20:46 +0800
Message-ID: <20261222092050.523576-2-lvjunyu@cmss.chinamobile.com>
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

inet_proto_csum_replace4(), inet_proto_csum_replace16() and
inet_proto_csum_replace_by_diff() update a transport checksum field
after a header rewrite.  Under CHECKSUM_PARTIAL they assume the field
passed in *sum is the offload target described by
csum_start/csum_offset and holds the uncomplemented pseudo-header
seed that the NIC folds into the final checksum: with pseudohdr they
update the seed, without pseudohdr they do nothing and rely on the
NIC recomputing the covered range.

That assumption is incomplete.  The field can hold a complete
checksum while the skb is CHECKSUM_PARTIAL:

  - locally generated encapsulated packets (LCO): udp_set_csum()
    writes the complete outer UDP checksum while csum_start points
    at the inner transport header
  - a fraglist GRO aggregation of CHECKSUM_PARTIAL skbs (a locally
    generated stream re-injected through tap, for instance):
    udp4/6_gro_complete() takes the is_flist path without rewriting
    the outer checksum into a seed, so the complete checksum is
    carried over onto the aggregated GSO skb
  - a transport header embedded in an ICMP error, with ip_summed
    referring to the ICMP checksum

Rewriting the outer addresses or ports of such a packet through the
helpers either corrupts the checksum (pseudohdr applies the seed
formula to a complete checksum, so the delta ends up with the wrong
sign) or drops the update (no pseudohdr, no-op), and the peer drops
the packet with a bad outer UDP checksum.  The netfilter NAT path
and the flowtable fastpath carry local workarounds today; act_nat,
the OVS actions, IPVS and nft_payload have the same problem.

Distinguish the three states under CHECKSUM_PARTIAL: *sum is the
offload target, or the outer UDP check of a GSO tunnel
(SKB_GSO_UDP_TUNNEL_CSUM - set by udp_tunnel_handle_offloads() and
by tunnel GRO, in both cases together with a seed), or neither.  In
the first two cases keep the seed semantics.  In the last case the
field holds a complete checksum and it is updated in place with
csum_replace*(), matching the non-PARTIAL path; a zero field stays
zero, which under CHECKSUM_PARTIAL means the checksum is disabled (a
nocheck tunnel).

The non-PARTIAL path is unchanged and still rewrites a zero field,
so callers keep their zero check for it, and callers that turn a
zero result into CSUM_MANGLED_0 must not do so when the field was
zero before the update; the follow-up patches adjust the in-tree
callers.

The offload target test runs first, so the common non-encapsulated
path does not touch skb_shinfo.

An audit of the 54 direct in-tree callers (plus the
inet_proto_csum_replace2() wrapper, which forwards to
inet_proto_csum_replace4()) shows the behaviour only changes for
CHECKSUM_PARTIAL skbs where the updated field is not the offload
target and does not carry a GSO tunnel seed: the states that produce
a wrong or stale outer UDP checksum today.  Seed users such as TCP
sequence adjustment are bit-identical, and the GRO/GSO segmentation
helpers are unaffected.  The BPF bpf_l4_csum_replace() helper
forwards to these functions and gets the fix for free.

This is the shared-helpers fix that supersedes the netfilter-local
workarounds (the nf_nat and flowtable series of the same author);
those can be simplified away once this lands.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
Cc: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/core/utils.c | 67 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 58 insertions(+), 9 deletions(-)

diff --git a/net/core/utils.c b/net/core/utils.c
index dd86913988f4..51d35a261056 100644
--- a/net/core/utils.c
+++ b/net/core/utils.c
@@ -432,10 +432,33 @@ void inet_proto_csum_replace4(__sum16 *sum, struct sk_buff *skb,
 			skb->csum = ~csum_add(csum_sub(~(skb->csum),
 						       (__force __wsum)from),
 					      (__force __wsum)to);
-	} else if (pseudohdr)
-		*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
-						    (__force __wsum)from),
-					   (__force __wsum)to));
+	} else if (sum == (__sum16 *)(skb_checksum_start(skb) +
+				      skb->csum_offset) ||
+		   skb_shinfo(skb)->gso_type & SKB_GSO_UDP_TUNNEL_CSUM) {
+		/* *sum is the offload target, or the outer UDP check of a
+		 * GSO tunnel: it holds the uncomplemented pseudo-header
+		 * seed that the NIC (or the segmentation path) folds into
+		 * the final checksum.  Update the seed for pseudo-header
+		 * fields; other fields lie within the recomputed range.
+		 */
+		if (pseudohdr)
+			*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
+									(__force __wsum)from),
+							    (__force __wsum)to));
+	} else {
+		/* *sum is not the offload target and does not carry a GSO
+		 * tunnel seed: it holds a complete checksum - the LCO state
+		 * of a locally generated encapsulated packet, a fraglist
+		 * GRO aggregation, or a transport header embedded in an
+		 * ICMP error - or zero when the tunnel has the outer
+		 * checksum disabled.  Update a nonzero checksum in place,
+		 * keep a zero field zero; a zero checksum of a protocol
+		 * that has no nocheck mode is indistinguishable from the
+		 * latter and is left alone too.
+		 */
+		if (*sum)
+			csum_replace4(sum, from, to);
+	}
 }
 EXPORT_SYMBOL(inet_proto_csum_replace4);
 
@@ -467,9 +490,23 @@ void inet_proto_csum_replace16(__sum16 *sum, struct sk_buff *skb,
 	if (skb->ip_summed != CHECKSUM_PARTIAL) {
 		*sum = csum_fold(csum_partial(diff, sizeof(diff),
 				 ~csum_unfold(*sum)));
-	} else if (pseudohdr)
-		*sum = ~csum_fold(csum_partial(diff, sizeof(diff),
-				  csum_unfold(*sum)));
+	} else if (sum == (__sum16 *)(skb_checksum_start(skb) +
+				      skb->csum_offset) ||
+		   skb_shinfo(skb)->gso_type & SKB_GSO_UDP_TUNNEL_CSUM) {
+		/* Offload target or GSO tunnel seed, see
+		 * inet_proto_csum_replace4().
+		 */
+		if (pseudohdr)
+			*sum = ~csum_fold(csum_partial(diff, sizeof(diff),
+						       csum_unfold(*sum)));
+	} else {
+		/* Complete checksum (LCO/fraglist/ICMP-embedded) or zero
+		 * (nocheck), see inet_proto_csum_replace4().
+		 */
+		if (*sum)
+			*sum = csum_fold(csum_partial(diff, sizeof(diff),
+						      ~csum_unfold(*sum)));
+	}
 }
 EXPORT_SYMBOL(inet_proto_csum_replace16);
 
@@ -480,8 +517,20 @@ void inet_proto_csum_replace_by_diff(__sum16 *sum, struct sk_buff *skb,
 		csum_replace_by_diff(sum, diff);
 		if (skb->ip_summed == CHECKSUM_COMPLETE && pseudohdr && !ipv6)
 			skb->csum = ~csum_sub(diff, skb->csum);
-	} else if (pseudohdr) {
-		*sum = ~csum_fold(csum_add(diff, csum_unfold(*sum)));
+	} else if (sum == (__sum16 *)(skb_checksum_start(skb) +
+				      skb->csum_offset) ||
+		   skb_shinfo(skb)->gso_type & SKB_GSO_UDP_TUNNEL_CSUM) {
+		/* Offload target or GSO tunnel seed, see
+		 * inet_proto_csum_replace4().
+		 */
+		if (pseudohdr)
+			*sum = ~csum_fold(csum_add(diff, csum_unfold(*sum)));
+	} else {
+		/* Complete checksum (LCO/fraglist/ICMP-embedded) or zero
+		 * (nocheck), see inet_proto_csum_replace4().
+		 */
+		if (*sum)
+			csum_replace_by_diff(sum, diff);
 	}
 }
 EXPORT_SYMBOL(inet_proto_csum_replace_by_diff);
-- 
2.43.0



