Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246224;
	b=HczaBdNYVyraRtHaXmQoeWYZTCP3ePK3JEiA33Obwl+jFUIomMGGjhhkyuOqgbOzg84O
	 YlXJQJpq+JPoOSCdYZkzFig5rYF8HEq5qoCv49JHBx/fTaJt+3/2rB4bOK7xqTDKqZI+c
	 Egy5RrP2wn8WRc8U605YIP4xIFBUkCLMXQNZiwIlgHSjxUTROFwF3Hwoqb9PhBrfM5VJ5
	 NAP5l4UHPbgXJLTS6o6opBgMNbWUdA/NH6eflCvq5y/sDRl4VvvmFqfT1CJ8y4XM5M4YM
	 KVNtkF9db3uUAOBLAFibVAW2g67CrZGGQJWhEVaowhKHTrfnp/j3AleZxqlnt9VFHVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246224;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jetXGUG1GpMZRkr2fLJXUx8z/pkX3G3GYNFed4VehgY=;
	b=om8EGbNFiSSoSegW9HS326qnR6W6Lw4dwqxPeyfi6VBGC2hT0iqVsvyS1c6ufRJCxiAt
	 M+zmkGK7Na7gnrvWAcWy7oVGbwqnL0hltyCUVnAXqXi8eg5swrfr3n0+k6Gr7DlS1ZnIe
	 IG+dk69djIgs8F1WelFO6ovfmFInDXhsiUBsG+V4kQOnZL6GAlegk9bYaikSothOxJdsO
	 9YiZ8Ozxnhp/LJTMQ6S3giITxWhGbDztUvG6K0cvbJNSWMhTHrtfrGFiQGP8CCGiw0RMD
	 iUYYB8zi7BPxsVZRg+XxcdXZ+BWKnqIypb8SLBlItqXNT8ebULsSZ+Tboqh+D1xiQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nMweouk8;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0F7F606A31D;
	Mon, 14 Dec 2026 11:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nMweouk8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=nMweouk8Qf5wDM898oTjNzyHqalr7ug7jq4ImPjwExEuwBNmfNXRHxNw9GbPNfLorpwNN5W908rrl
	 SFtccSqbaP7fyLqHyNiPzMEvWj6QGztMvSyr3nJmz4Dp5V6sQsH+6UkGJ0Imls5JhJcH/VkUkeSKuU
	 ZuOYpEJdhlBTpQ78=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b1fcd096b0-03027;
	Mon, 14 Dec 2026 19:03:40 +0800 (CST)
X-RM-TRANSID:2ee96b1fcd096b0-03027
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1fccf365a-2b6cf;
	Mon, 14 Dec 2026 19:03:40 +0800 (CST)
X-RM-TRANSID:2ee96b1fccf365a-2b6cf
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/2] netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath
Date: Mon, 14 Dec 2026 19:02:55 +0800
Message-ID: <20261214110255.103097-3-lvjunyu@cmss.chinamobile.com>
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

The flowtable software fastpath has the same LCO (Local Checksum
Offload) defect that was fixed in __udp_manip_pkt() for the classic
conntrack NAT path.

Once the conntrack entry of a VXLAN/Geneve flow is offloaded,
subsequent packets of the outer flow bypass __udp_manip_pkt() and
are NATed by the flowtable helpers instead:

  nf_flow_nat_ip() -> nf_flow_nat_ip_udp()
  nf_flow_nat_ipv6() -> nf_flow_nat_ipv6_udp()
  nf_flow_snat_port()/nf_flow_dnat_port() -> nf_flow_nat_port_udp()

For locally generated encapsulated packets in the LCO state
(CHECKSUM_PARTIAL, non-GSO, a complete folded checksum in
uh->check while csum_start points at the inner transport header):

  - inet_proto_csum_replace4/16(pseudohdr=true) takes the seed
    branch and applies the address delta with the wrong sign.
  - inet_proto_csum_replace2(pseudohdr=false) is a no-op, so the
    port delta is lost.

Locally generated VXLAN packets keep CHECKSUM_PARTIAL across a veth
pair, so in a netns/container VXLAN deployment where the flowtable
hook sits at the ingress of the receiving netns these helpers are
reached with LCO packets.  Packets before the flow is offloaded are
fixed up by the __udp_manip_pkt() change, but every packet after
offload corrupts the outer UDP checksum again, the peer drops it
and the inner TCP flow stalls.

Mirror the __udp_manip_pkt() fix: the three helpers share a
nf_flow_skb_lco() predicate that detects the LCO state via the
offload target (csum_start + csum_offset does not point at this
udphdr->check) and temporarily flips ip_summed to CHECKSUM_NONE so
both the address and port updates use the csum_replace*() complete
checksum path.

Tunnels with the outer UDP checksum disabled (Geneve over IPv4 by
default, VXLAN created with noudpcsum, IPv6 tunnels using
udp6zerocsumtx) leave uh->check zero while ip_summed stays
CHECKSUM_PARTIAL and csum_start still points at the inner transport
header.  The classic path never rewrites a zero checksum (the
!!hdr->check gate in udp_manip_pkt()), so the LCO update is skipped
in that case too and the zero checksum is kept after offload.

GSO skbs keep the current behaviour; the checksum handling of the
UDP tunnel GSO segmentation path needs its own validation.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Fixes: ac2a66665e23 ("netfilter: add generic flow table infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>

---

Changes in v5:
- Skip the checksum update when lco is set and uh->check is 0, so
  tunnels with the outer UDP checksum disabled keep a zero checksum
  after offload, mirroring the !!hdr->check gate in
  udp_manip_pkt(), as suggested by Sashiko AI review
- Factor the lco detection into nf_flow_skb_lco() built on
  skb_checksum_start(), shared by the three helpers
- Reword the comment in nf_flow_nat_ip_udp(): __udp_manip_pkt() is
  used at every NAT hook, not only OUTPUT
- State that GSO skbs keep the current behaviour

v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
---
 include/net/netfilter/nf_flow_table.h | 13 +++++++++
 net/netfilter/nf_flow_table_core.c    | 19 +++++++++++++
 net/netfilter/nf_flow_table_ip.c      | 40 +++++++++++++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb140..2c326cbb48f1 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -216,6 +216,19 @@ static inline __s32 nf_flow_timeout_delta(unsigned int timeout)
 	return (__s32)(timeout - nf_flowtable_time_stamp);
 }
 
+/* A UDP checksum field that is not the CHECKSUM_PARTIAL offload
+ * target holds a complete checksum, as left by the LCO branch of
+ * udp_set_csum() on locally generated encapsulated packets.
+ */
+static inline bool nf_flow_skb_lco(struct sk_buff *skb,
+				     const __sum16 *check)
+{
+	return skb->ip_summed == CHECKSUM_PARTIAL &&
+	       !skb_is_gso(skb) &&
+	       skb_checksum_start(skb) + skb->csum_offset !=
+		(unsigned char *)check;
+}
+
 struct nf_flow_route {
 	struct {
 		struct dst_entry		*dst;
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..978b1dadc0ef 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -642,8 +642,27 @@ static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
 
 	udph = (void *)(skb_network_header(skb) + thoff);
 	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* With pseudohdr=false, inet_proto_csum_replace2() is
+		 * a no-op under CHECKSUM_PARTIAL, so the port delta
+		 * would be lost for the same LCO packets that
+		 * nf_flow_nat_ip_udp() fixes up.
+		 */
+		bool lco = nf_flow_skb_lco(skb, &udph->check);
+
+		/* nocheck tunnels keep a zero outer checksum, mirror
+		 * the !!hdr->check gate in udp_manip_pkt().
+		 */
+		if (lco && !udph->check)
+			return;
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_NONE;
+
 		inet_proto_csum_replace2(&udph->check, skb, port,
 					 new_port, false);
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_PARTIAL;
 		if (!udph->check)
 			udph->check = CSUM_MANGLED_0;
 	}
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..6468bfcd4fe3 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -59,8 +59,31 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
 
 	udph = (void *)(skb_network_header(skb) + thoff);
 	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* Same LCO state as __udp_manip_pkt() in the conntrack
+		 * NAT path: for encapsulated CHECKSUM_PARTIAL,
+		 * non-GSO packets, udp_set_csum() writes a complete
+		 * checksum into uh->check while csum_start points at
+		 * the inner transport header.  inet_proto_csum_replace4()
+		 * would take the pseudohdr seed branch and apply the
+		 * address delta with the wrong sign.  Temporarily flip
+		 * ip_summed so the complete-checksum path is used.
+		 */
+		bool lco = nf_flow_skb_lco(skb, &udph->check);
+
+		/* nocheck tunnels keep a zero outer checksum, mirror
+		 * the !!hdr->check gate in udp_manip_pkt().
+		 */
+		if (lco && !udph->check)
+			return;
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_NONE;
+
 		inet_proto_csum_replace4(&udph->check, skb, addr,
 					 new_addr, true);
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_PARTIAL;
 		if (!udph->check)
 			udph->check = CSUM_MANGLED_0;
 	}
@@ -951,8 +974,25 @@ static void nf_flow_nat_ipv6_udp(struct sk_buff *skb, unsigned int thoff,
 
 	udph = (void *)(skb_network_header(skb) + thoff);
 	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* Same LCO fixup as nf_flow_nat_ip_udp(), with the
+		 * IPv6 address delta (inet_proto_csum_replace16()).
+		 */
+		bool lco = nf_flow_skb_lco(skb, &udph->check);
+
+		/* nocheck tunnels keep a zero outer checksum, mirror
+		 * the !!hdr->check gate in udp_manip_pkt().
+		 */
+		if (lco && !udph->check)
+			return;
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_NONE;
+
 		inet_proto_csum_replace16(&udph->check, skb, addr->s6_addr32,
 					  new_addr->s6_addr32, true);
+
+		if (lco)
+			skb->ip_summed = CHECKSUM_PARTIAL;
 		if (!udph->check)
 			udph->check = CSUM_MANGLED_0;
 	}
-- 
2.43.0



