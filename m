Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535542;
	b=tG6Chu0uG91jRxadz0iT43UpMoPg5t36norF5kVN8ODdtJH1ElndVyUyJJkXhRfAM6xj
	 SATK5Lvp6hZNhKt6GGOol/97HZOttuiIm4lxRMiTZmzR1byNq0vxl/IaAk94iwgEWjP3p
	 jqxlDmIgQU8+nuyMcT0dQkP85UzUsjRBqNSpt56e0n/etz3YiEtedsM9WKSR6C+MbfE3d
	 v5pzQ9Y5bzVp6oqpofdTMLNMYuIvnQWYotO6wQBU3cNdadNQhkbT7Wsl2st784e7L+eOL
	 HtQOTRX4CuaYIlk8ZW6psFvl/l2VRFuPvB5DJHV7JS6ALU8aq8O7XRH9nJ3NfRHpz1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535542;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gy1buy1I5lVVbuJb+1uVzuVpYv0Egv2JPNCdyFQ6Ags=;
	b=REn/OI7U8mAq1Dvf04GqOvPMIEjjsXkRHhHJ54LA3a7brOu+oQOuejufovsS0eUqVWAU
	 5pBIeMR152hgMbHeTrmOTHOWLeYXino6oS+12zv80SCm2V/ViVA+gK2S5W+QCBKg8sMB/
	 NB30qS0z3wyZI9my+AFoQnnZ5JzX8HWcxGc6uiQVe5hzq0Qx4wPz3fyjcCRdHuxCN7Hzi
	 IsTrp2qqvHKiZCSE/khv7N+3Du2GPvF7yPn04/mxq2y2kO4IO1InSirx4TQmqx8byx8yB
	 dtvWlqy320+3xPXFJp4hFIrPmxp959Gw46CTFcMLBTG/4+Umh2szywUFMuowbWRPgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WzpNKqzX;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C60B0606A330;
	Tue, 29 Dec 2026 09:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WzpNKqzX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WzpNKqzXNxKKofpo3JJvZyLY//K0uHzWo+CayPha2bX9sQVdS2EVktILSLhD6GjJaB7Nszzzkgo/z
	 psVgZFbaNwn4QLJnanyFKWSp2b5qgei5b5iD85Hk3HbNXxELjrL0W0zhK7PLxca2xGVkeEKMTUpe4Z
	 YDsUDv5xQYI0MI2s=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b33797270f-7e8a9;
	Tue, 29 Dec 2026 17:12:18 +0800 (CST)
X-RM-TRANSID:2ee56b33797270f-7e8a9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3379560e3-a1060;
	Tue, 29 Dec 2026 17:12:18 +0800 (CST)
X-RM-TRANSID:2ee76b3379560e3-a1060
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
Subject: [PATCH RFC net-next v3 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Tue, 29 Dec 2026 17:11:44 +0800
Message-ID: <20261229091148.1522972-2-lvjunyu@cmss.chinamobile.com>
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
rewrite a disabled UDP checksum therefore leave a zero field alone; a
valid UDP pseudo-header seed is never zero, since it is stored as the
complement of the folded pseudo-header sum.  The follow-up patches
adjust the in-tree callers that need it; the others either do not
rewrite UDP checksums or already test for a zero field.

skb_csum_is_seed() checks skb->ip_summed before reading csum_start and
csum_offset, which share a union with skb->csum, compares the field as
a byte pointer to avoid stricter-alignment pointer casts, and tests the
position against csum_start before loading skb_shinfo(skb)->gso_type.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 include/linux/skbuff.h | 52 ++++++++++++++++++++++++++++++++++++++++++
 net/core/utils.c       |  9 +++++---
 2 files changed, 58 insertions(+), 3 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..c265320044e7 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -3256,6 +3256,58 @@ static inline unsigned char *skb_checksum_start(const struct sk_buff *skb)
 	return skb->head + skb->csum_start;
 }
 
+/**
+ * skb_csum_is_seed - does @sum hold a pseudo-header checksum seed?
+ * @skb: the socket buffer
+ * @sum: checksum field within the packet data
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
+ * checksum: the LCO checksum of a locally generated encapsulated packet, a
+ * transport header aggregated by GRO, or a header embedded in an ICMP
+ * error.  The helpers update it in place, as on the non-CHECKSUM_PARTIAL
+ * path.  Zero is a valid complete checksum value, and a caller that chains
+ * updates relies on a zero intermediate result being updated by the next
+ * call.  A zero UDP checksum means that the checksum is disabled and cannot
+ * be told apart from a complete checksum of zero, so a caller that may
+ * rewrite a disabled UDP checksum has to test for zero itself, as
+ * udp_manip_pkt() and __udpv4_gso_segment_csum() already do.  A valid
+ * UDP seed is never zero: it is stored as the complement of the folded
+ * pseudo-header sum, which is never 0xffff for a non-zero pseudo-header.
+ *
+ * Return: true if @sum holds a pseudo-header seed, false otherwise.
+ */
+static inline bool skb_csum_is_seed(const struct sk_buff *skb,
+				    const __sum16 *sum)
+{
+	const unsigned char *start;
+	const unsigned char *p = (const unsigned char *)sum;
+
+	if (skb->ip_summed != CHECKSUM_PARTIAL)
+		return false;
+
+	start = (const unsigned char *)skb_checksum_start(skb);
+	if (p == start + skb->csum_offset)
+		return true;
+
+	if (p >= start)
+		return false;
+
+	return (skb_shinfo(skb)->gso_type &
+		(SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) ==
+		SKB_GSO_UDP_TUNNEL_CSUM;
+}
+
 static inline int skb_transport_offset(const struct sk_buff *skb)
 {
 	return skb_transport_header(skb) - skb->data;
diff --git a/net/core/utils.c b/net/core/utils.c
index dd86913988f4..895a48a4ae12 100644
--- a/net/core/utils.c
+++ b/net/core/utils.c
@@ -426,7 +426,7 @@ EXPORT_SYMBOL(inet_addr_is_any);
 void inet_proto_csum_replace4(__sum16 *sum, struct sk_buff *skb,
 			      __be32 from, __be32 to, bool pseudohdr)
 {
-	if (skb->ip_summed != CHECKSUM_PARTIAL) {
+	if (!skb_csum_is_seed(skb, sum)) {
 		csum_replace4(sum, from, to);
 		if (skb->ip_summed == CHECKSUM_COMPLETE && pseudohdr)
 			skb->csum = ~csum_add(csum_sub(~(skb->csum),
@@ -455,6 +455,9 @@ EXPORT_SYMBOL(inet_proto_csum_replace4);
  * update skb->csum, because update in 3 fields a.) IPv4 src/dst address,
  * b.) IPv4 Header checksum and c.) L4 header checksum results in same diff as
  * L4 Header checksum for skb->csum calculation.
+ *
+ * See skb_csum_is_seed() for the fields that hold a pseudo-header seed
+ * under CHECKSUM_PARTIAL.
  */
 void inet_proto_csum_replace16(__sum16 *sum, struct sk_buff *skb,
 			       const __be32 *from, const __be32 *to,
@@ -464,7 +467,7 @@ void inet_proto_csum_replace16(__sum16 *sum, struct sk_buff *skb,
 		~from[0], ~from[1], ~from[2], ~from[3],
 		to[0], to[1], to[2], to[3],
 	};
-	if (skb->ip_summed != CHECKSUM_PARTIAL) {
+	if (!skb_csum_is_seed(skb, sum)) {
 		*sum = csum_fold(csum_partial(diff, sizeof(diff),
 				 ~csum_unfold(*sum)));
 	} else if (pseudohdr)
@@ -476,7 +479,7 @@ EXPORT_SYMBOL(inet_proto_csum_replace16);
 void inet_proto_csum_replace_by_diff(__sum16 *sum, struct sk_buff *skb,
 				     __wsum diff, bool pseudohdr, bool ipv6)
 {
-	if (skb->ip_summed != CHECKSUM_PARTIAL) {
+	if (!skb_csum_is_seed(skb, sum)) {
 		csum_replace_by_diff(sum, diff);
 		if (skb->ip_summed == CHECKSUM_COMPLETE && pseudohdr && !ipv6)
 			skb->csum = ~csum_sub(diff, skb->csum);
-- 
2.43.0



