Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426107;
	b=HIzjzN4pC4fofFiUsYqSBNDeSCsB2MnSXvm+1xEDTVxZXO75DslUpj0jJbd2OKTYs3Bv
	 zRYUTNAKkcbnGJnS8tZEbGIk9mR2Npm8qtVDCUsogPE2Qi378BWautdYBcXL84yinEE+I
	 l5Hqu/xi8NwhUO6PeeBkqZedBNDpr4tRjBBtbXPIJeDbTq5QbJTO/pY6hxy9tz7EPN0LJ
	 upidKMSXVc5N94v5kv6VNu3iG+U5mgYRS1n2WoCbFmpSPZmgi/tokOBFc2KSX6fYuiO4y
	 YfJk1b84H+UJjYwUThgfMCOwNkQVj8Mo8CNnEflTWWxrhfP8UWH+t13X9WDFOl3uxHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426107;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nw/6JFwagzEs9TDexH1cJyk1jjsiSSGw4HYnGOer/s0=;
	b=CsY5LKohz4JDv6n+Ouddg1ZnwpyRcagNXvvuu/yrmD37T/KG7s7N4HW1EbuJKr2UgvYT
	 ZbsyAyAS7RiJmRy511eDOVkuLhjqm2JOQ9CnjgwkCIUANgJN9VBqkAyZnyb79m4LelfUw
	 69eaxaS2jjeRfL+mge8bR4/xB1tZoiKzN1Q5FXU/mBnR1T44R2zPADHhHv6/+2+Y7Ox6k
	 OJiDwsU+ip530rMuSiY1hHDju0QV4MOxOcxwD1RHDoSSd66COK3BSMqco97l8j3ZBjVpc
	 gnRK8ZW1UqMsVNX673e5oUHQj3/hWKwf2NIfW+VjjDMkR9nTBLbvTgswgwzyZ7txTUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hlh61X4J;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF490606A682;
	Mon, 28 Dec 2026 02:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF490606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hlh61X4J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=hlh61X4JihTOiLfWbg71BNNe+pZuLF4vXcAyrHeSWFMzmgKrtM8GF4MRmWEuUuynsRFxCSwr5xbAS
	 i5FghVUt+M5GgEdMyRS13IOE07r/bEVf3cXjQJpGE/r8I3W/zW+sk+Y39HpcetLXKORoobmaLZjqHj
	 BdZ1AWg8HKRaMjOw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b31cdf0ef4-14cdd;
	Mon, 28 Dec 2026 10:48:18 +0800 (CST)
X-RM-TRANSID:2ee86b31cdf0ef4-14cdd
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31cdd8760-32215;
	Mon, 28 Dec 2026 10:48:18 +0800 (CST)
X-RM-TRANSID:2ee36b31cdd8760-32215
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
Subject: [PATCH RFC net-next v2 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Mon, 28 Dec 2026 10:47:45 +0800
Message-ID: <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com>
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
passed in *sum holds the uncomplemented pseudo-header seed that the
device folds into the final checksum: with pseudohdr they apply the
seed formula to it, without pseudohdr they do nothing.

That assumption is incomplete.  The field can hold a complete checksum
while the skb is CHECKSUM_PARTIAL:

  - locally generated encapsulated packets (LCO): udp_set_csum()
    writes the outer UDP checksum while csum_start points at the inner
    transport header
  - a transport header embedded in an ICMP error, with ip_summed
    referring to the ICMP checksum
  - the inner transport header of a tunnel packet aggregated by fraglist
    GRO, which keeps the complete checksum and the tunnel GSO type

Rewriting such a field through the helpers either corrupts the
checksum (pseudohdr applies the seed formula to a complete checksum, so
the delta ends up with the wrong sign) or drops the update (no
pseudohdr, no-op), and the peer drops the packet with a bad checksum.
act_nat, the OVS actions, IPVS and nft_payload have the same problem
where they open-code the update.

Under CHECKSUM_PARTIAL, keep the seed semantics for two kinds of fields
only, identified by the new skb_csum_is_seed():

  - the offload target, the field at csum_start + csum_offset
  - the outer UDP checksum of a GSO tunnel, which holds the seed the
    device combines with the checksum it computes from the inner
    transport header.  It is recognised by SKB_GSO_UDP_TUNNEL_CSUM,
    without SKB_GSO_PARTIAL, since __skb_udp_tunnel_segment() turns the
    seed into a complete checksum during a partial segmentation, and by
    its position before csum_start: a fraglist GRO aggregation sets the
    same GSO type on a packet whose inner transport header, at or after
    csum_start, holds a complete checksum.

Every other field holds a complete checksum and is updated in place
with the formula of the non-CHECKSUM_PARTIAL path.  A zero field is not
skipped: zero is a valid checksum value, and a caller that chains
updates on the same field needs a zero intermediate result to be updated
by the next call.

A UDP checksum of zero means that the checksum is disabled and cannot
be told apart from a complete checksum of zero.  Callers that may
rewrite a disabled UDP checksum therefore leave a zero field alone
unless skb_csum_is_seed() reports it, since a zero seed still has to
follow pseudo-header changes.  The follow-up patches adjust the in-tree
callers that need it; the others either do not rewrite UDP checksums or
already test for a zero field.

The non-CHECKSUM_PARTIAL path is unchanged.

An audit of the direct in-tree callers (plus the
inet_proto_csum_replace2() wrapper, which forwards to
inet_proto_csum_replace4()) shows the behaviour only changes for
CHECKSUM_PARTIAL skbs where the updated field is not a seed: the states
that produce a wrong or stale checksum today.  Seed users such as TCP
sequence adjustment are bit-identical, and the GRO/GSO segmentation
helpers are unaffected.

The BPF bpf_l4_csum_replace() helper forwards to these functions and
gets the fix for free.  Without BPF_F_MARK_MANGLED_0 it no longer leaves
a zero field alone under CHECKSUM_PARTIAL, which is what it already
does for the other ip_summed values; the flag is what keeps a disabled
UDP checksum at zero.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Fixes: 179bc67f69b6 ("net: local checksum offload for encapsulation")
Cc: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 include/linux/skbuff.h | 39 +++++++++++++++++++++++++++++++
 net/core/utils.c       | 53 +++++++++++++++++++++++++++++++++++-------
 2 files changed, 83 insertions(+), 9 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..4b72085dde0f 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -3256,6 +3256,45 @@ static inline unsigned char *skb_checksum_start(const struct sk_buff *skb)
 	return skb->head + skb->csum_start;
 }
 
+/**
+ * skb_csum_is_seed - does @sum hold a pseudo-header checksum seed?
+ * @sum: checksum field within the packet data
+ * @skb: the socket buffer
+ *
+ * Under CHECKSUM_PARTIAL, the device folds the pseudo-header seed into the
+ * final checksum it computes.  Two kinds of checksum fields hold such a
+ * seed:
+ *
+ * - the offload target, the field at csum_start + csum_offset;
+ * - the outer UDP checksum of a GSO tunnel (SKB_GSO_UDP_TUNNEL_CSUM),
+ *   which lies before csum_start.  After a partial segmentation
+ *   (SKB_GSO_PARTIAL) it holds a complete checksum instead, and so does
+ *   a transport header at or after csum_start of a packet aggregated by
+ *   fraglist GRO, which carries the same GSO type.
+ *
+ * Any other checksum field of a CHECKSUM_PARTIAL packet holds a complete
+ * checksum, and a zero UDP checksum field then means that the checksum
+ * is disabled.
+ *
+ * Return: true if @sum holds a pseudo-header seed, false otherwise.
+ */
+static inline bool skb_csum_is_seed(const __sum16 *sum,
+				    const struct sk_buff *skb)
+{
+	unsigned char *target = skb_checksum_start(skb) + skb->csum_offset;
+	unsigned int gso_type = skb_shinfo(skb)->gso_type;
+
+	if (skb->ip_summed != CHECKSUM_PARTIAL)
+		return false;
+
+	if (sum == (const __sum16 *)target)
+		return true;
+
+	return (gso_type & (SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) ==
+		SKB_GSO_UDP_TUNNEL_CSUM &&
+	       sum < (const __sum16 *)skb_checksum_start(skb);
+}
+
 static inline int skb_transport_offset(const struct sk_buff *skb)
 {
 	return skb_transport_header(skb) - skb->data;
diff --git a/net/core/utils.c b/net/core/utils.c
index dd86913988f4..8593b6012d6d 100644
--- a/net/core/utils.c
+++ b/net/core/utils.c
@@ -432,10 +432,30 @@ void inet_proto_csum_replace4(__sum16 *sum, struct sk_buff *skb,
 			skb->csum = ~csum_add(csum_sub(~(skb->csum),
 						       (__force __wsum)from),
 					      (__force __wsum)to);
-	} else if (pseudohdr)
-		*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
-						    (__force __wsum)from),
-					   (__force __wsum)to));
+	} else if (skb_csum_is_seed(sum, skb)) {
+		/* A pseudo-header seed: update it as such for the fields
+		 * it covers; other fields lie within the range that is
+		 * checksummed, which needs no update.
+		 */
+		if (pseudohdr)
+			*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
+							    (__force __wsum)from),
+						   (__force __wsum)to));
+	} else {
+		/* A complete checksum: the LCO checksum of a locally
+		 * generated encapsulated packet, or a transport header
+		 * aggregated by GRO or embedded in an ICMP error.  Update
+		 * it in place, as on the non-CHECKSUM_PARTIAL path.
+		 *
+		 * Zero is a valid checksum value here, and a chained update
+		 * must not lose a zero intermediate result, so the field is
+		 * not skipped.  A UDP checksum of zero means that the
+		 * checksum is disabled and cannot be told apart from a
+		 * complete checksum of zero; callers that may rewrite a
+		 * disabled UDP checksum test for it before calling.
+		 */
+		csum_replace4(sum, from, to);
+	}
 }
 EXPORT_SYMBOL(inet_proto_csum_replace4);
 
@@ -455,6 +475,9 @@ EXPORT_SYMBOL(inet_proto_csum_replace4);
  * update skb->csum, because update in 3 fields a.) IPv4 src/dst address,
  * b.) IPv4 Header checksum and c.) L4 header checksum results in same diff as
  * L4 Header checksum for skb->csum calculation.
+ *
+ * See skb_csum_is_seed() for the fields that hold a pseudo-header seed
+ * under CHECKSUM_PARTIAL.
  */
 void inet_proto_csum_replace16(__sum16 *sum, struct sk_buff *skb,
 			       const __be32 *from, const __be32 *to,
@@ -467,9 +490,16 @@ void inet_proto_csum_replace16(__sum16 *sum, struct sk_buff *skb,
 	if (skb->ip_summed != CHECKSUM_PARTIAL) {
 		*sum = csum_fold(csum_partial(diff, sizeof(diff),
 				 ~csum_unfold(*sum)));
-	} else if (pseudohdr)
-		*sum = ~csum_fold(csum_partial(diff, sizeof(diff),
-				  csum_unfold(*sum)));
+	} else if (skb_csum_is_seed(sum, skb)) {
+		/* Pseudo-header seed, see inet_proto_csum_replace4(). */
+		if (pseudohdr)
+			*sum = ~csum_fold(csum_partial(diff, sizeof(diff),
+						       csum_unfold(*sum)));
+	} else {
+		/* Complete checksum, see inet_proto_csum_replace4(). */
+		*sum = csum_fold(csum_partial(diff, sizeof(diff),
+					      ~csum_unfold(*sum)));
+	}
 }
 EXPORT_SYMBOL(inet_proto_csum_replace16);
 
@@ -480,8 +510,13 @@ void inet_proto_csum_replace_by_diff(__sum16 *sum, struct sk_buff *skb,
 		csum_replace_by_diff(sum, diff);
 		if (skb->ip_summed == CHECKSUM_COMPLETE && pseudohdr && !ipv6)
 			skb->csum = ~csum_sub(diff, skb->csum);
-	} else if (pseudohdr) {
-		*sum = ~csum_fold(csum_add(diff, csum_unfold(*sum)));
+	} else if (skb_csum_is_seed(sum, skb)) {
+		/* Pseudo-header seed, see inet_proto_csum_replace4(). */
+		if (pseudohdr)
+			*sum = ~csum_fold(csum_add(diff, csum_unfold(*sum)));
+	} else {
+		/* Complete checksum, see inet_proto_csum_replace4(). */
+		csum_replace_by_diff(sum, diff);
 	}
 }
 EXPORT_SYMBOL(inet_proto_csum_replace_by_diff);
-- 
2.43.0



