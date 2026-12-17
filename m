Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560566;
	b=ccc/OdSzaF8MAGdq7YH70kQ8OGOfgAbyVvYraef5ce1XMA6h4fFouTrI7utm39POeYs3
	 5RjPkYy3wIZFCRpZouqoAIaV95Drq49rjVgJgNN1zsHMTNtFLvRvt+r2qLVV8tGPx1+By
	 1Fbi4+N13xU2UhGn0x1OAGX8R87ShHLzUJWqe7Avf7vd4gYJIgnPvP3dnlSwanYvcFB8U
	 Yyco8NZiQ4LJZOZZrFQOxnhoHLp9ZTTdUv+oKNQdsqs4UGAgkcRLqRXqIvZrkuLqiPQRI
	 x9fZHLxUsupYQOnZ7mzEatU0vJ0X2mTbOD6v4XIFayDfCzzGjDXAYDeCcaChymfgjfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560566;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dOTA8YyLgRkXL8KhDFnsAEhYVM9p46BmHkaRRfnFBZM=;
	b=kzWguZxez5g4fXSQeX3hSJkq+gKrURdC93tjhfT7v6FZT2klX9g2hQsRDPPdx976WZpM
	 eSseDyTs8iM/FvXK/80PSix812ZEGcqsPbFLa4K23Fd0IUCEsiwgQQZG6XIU8PxB2bIG6
	 5C60dwE3g7oHw9TNl7UF6cNbq19sOXEQAt1zN59G1noask032iNrDgC49hRQp9QxW1YnO
	 f+nMWirmfSs/sGhl8JD1Ep5J7jyf7JJoGlV6PnpwuD5zUFl2pO3TJczl2ntPpAWTYzVEs
	 PN168G5Bne5WKi8Uug358Hy0GyWvL4AUMuhFvdekEkqX/8YatqCnRcL+X2tKQmv35ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="s/UvpoOD";
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32D27606A31D;
	Fri, 18 Dec 2026 02:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=s/UvpoOD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=s/UvpoODVcnwCLZQYeXsxNIklhnBF2HjjN87WHIcfkE+HnyWnOh5aGm5j4S8/rnGBVTYIHZNOLy5g
	 jNgThGyQFOdDq6LmxXvphfcg5STHdASM3LPCEeMgUy2Ss0b7eXQrLpOfirB0aVxeq5nSYlmMYU8ZcT
	 FsNVWuYdP2k3yOI8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b2498f215e-c1933;
	Fri, 18 Dec 2026 10:22:43 +0800 (CST)
X-RM-TRANSID:2ee46b2498f215e-c1933
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b2498e0ec6-caf41;
	Fri, 18 Dec 2026 10:22:43 +0800 (CST)
X-RM-TRANSID:2ee66b2498e0ec6-caf41
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 2/2] netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath
Date: Thu, 17 Dec 2026 19:29:31 +0800
Message-ID: <20261217112931.303806-3-lvjunyu@cmss.chinamobile.com>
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

The checksum update is now gated on uh->check alone, as in
udp_manip_pkt()'s !!hdr->check gate: a zero check field means the
tunnel has the outer checksum disabled (Geneve over IPv4 by
default, VXLAN with noudpcsum, udp6zerocsumtx) and stays zero, for
GSO and non-GSO skbs alike.

GSO skbs with a nonzero outer checksum keep the current behaviour;
the checksum handling of the UDP tunnel GSO segmentation path needs
its own validation.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Fixes: ac2a66665e23 ("netfilter: add generic flow table infrastructure")
Cc: stable@vger.kernel.org

---

Changes in v6:
- Gate the checksum update on uh->check alone instead of
  (udph->check || CHECKSUM_PARTIAL), mirroring the !!hdr->check
  gate of the classic path, as suggested by Ralf Lici.  This also
  fixes GSO nocheck tunnels, which v5 still updated from zero
- Drop the separate lco && !udph->check check, it is subsumed by
  the new gate
- Shorten the comment in nf_flow_nat_ip_udp()

Changes in v5:
- Skip the checksum update when lco is set and uh->check is 0, so
  tunnels with the outer UDP checksum disabled keep a zero checksum
  after offload, mirroring the !!hdr->check gate in
  udp_manip_pkt(), as suggested by Sashiko AI review
- Factor the lco detection into nf_flow_skb_lco() built on
  skb_checksum_start(), shared by the three helpers
- Reword the comment in nf_flow_nat_ip_udp(): __udp_manip_pkt() is
  used at every NAT hook, not only OUTPUT

v5: https://lore.kernel.org/netfilter-devel/20261214110255.103097-1-lvjunyu@cmss.chinamobile.com/
v4: https://lore.kernel.org/netfilter-devel/20261203090554.158077-1-lvjunyu@cmss.chinamobile.com/
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 include/net/netfilter/nf_flow_table.h | 13 +++++++++++++
 net/netfilter/nf_flow_table_core.c    | 15 ++++++++++++++-
 net/netfilter/nf_flow_table_ip.c      | 27 +++++++++++++++++++++++++--
 3 files changed, 52 insertions(+), 3 deletions(-)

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
index 2aa2647ed9df..6d0836858444 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -641,9 +641,22 @@ static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check) {
+		/* With pseudohdr=false, inet_proto_csum_replace2() is
+		 * a no-op under CHECKSUM_PARTIAL, so the port delta
+		 * would be lost for the same LCO packets that
+		 * nf_flow_nat_ip_udp() fixes up.
+		 */
+		bool lco = nf_flow_skb_lco(skb, &udph->check);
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
index 19cafae748ab..e94d9ea28fd7 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -58,9 +58,21 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check) {
+		/* Same LCO fixup as __udp_manip_pkt() in the conntrack
+		 * NAT path: flip ip_summed so the address update uses
+		 * the complete-checksum path.
+		 */
+		bool lco = nf_flow_skb_lco(skb, &udph->check);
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
@@ -950,9 +962,20 @@ static void nf_flow_nat_ipv6_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check) {
+		/* Same LCO fixup as nf_flow_nat_ip_udp(), with the
+		 * IPv6 address delta (inet_proto_csum_replace16()).
+		 */
+		bool lco = nf_flow_skb_lco(skb, &udph->check);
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



