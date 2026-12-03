Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288829;
	b=aIlQqrr4f/5XktFGbEddlxb5RX4pscP5ZJ3INk/zsd3xv3QRjzChg2OeWUHkdE8Yt6Aq
	 OGPRWbR8nq4C6yF9t8PYHqay+IQX0gCLpP0j+wJpTrBxQ6BPf2IzWCEIR72U8SJFc706e
	 yqR5SO97OQq+1fV2Q8JazXBeBvF3it1Gn18CuQTW1DY1ucxKg8SV0JyQ6IaIfDdn4iclT
	 8xUfLbczxaRFzXnxYn96ECkHI/BzYOgDlT6tnC6lRdo8A+VmfnBH/pHH8Zo1yfRBo9SUo
	 31j//d07bak7Eqv/AHcWv3ZevPGUt0NuqX/3Xwy6eEYngOGvQq++KerBRzQdlDGcGcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288829;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wpNtQxn4eFQ/htUmt59EO1Z+9m3EqF4sQjYJusYUk3Q=;
	b=SU972ddATvuuy/ee0GkLnzOSK0mleSK9/pTBNMKoaSJ7iKSJQUv1x4ils+tysNDT6Cdf
	 r6jZJHljbsx7iCdttGD5gSevQpu0Vs6xMuqz0dAC32WaEHiCbZqz9tKGKlnz/1vZT+5XG
	 YlobrYyQ5G/gqz5JPwuxIzR+ETZRXqvaQsWyXmw3KjmfqjwLduC/qbVzG9DT9RsTD/ziN
	 QTyjMFCQAnvMH5ZsLk5a43zuD6ePjRmVDJ0MOFv6TzKoFxnE6dHNtKvNdUPDKTfP4JFN0
	 1/Ps0eBpXl9Dpk/zGluAOQBxbp247YFw1Y3a6POtdnH4MB5o0YEC+0wWtD4kqoj7QUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="Iz4CQ/Tn";
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 469F9606A32C;
	Thu,  3 Dec 2026 09:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Iz4CQ/Tn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Iz4CQ/TnrbqH8wINmbjsISoOwJvgd/feRV5Tw2BDww6GK+ibiNMH49Qq6AitmtACytfE/O+VybfWN
	 nLPOD3rlTfbESm3aGbspF9kLu1r69AQC5f/M7xT3UULDYjky99FLTpmC/GT2V13zW4tb3cXZbRjxg6
	 odayBwN9rsgEvX5Q=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b113139484-3a2a1;
	Thu, 03 Dec 2026 17:07:06 +0800 (CST)
X-RM-TRANSID:2ee46b113139484-3a2a1
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b11310a2f6-6531d;
	Thu, 03 Dec 2026 17:07:06 +0800 (CST)
X-RM-TRANSID:2ee16b11310a2f6-6531d
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH v4 2/2] netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath
Date: Thu,  3 Dec 2026 17:05:53 +0800
Message-ID: <20261203090554.158077-3-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203090554.158077-1-lvjunyu@cmss.chinamobile.com>
References: <20261008054228.752274-1-lvjunyu@cmss.chinamobile.com>
 <20261203090554.158077-1-lvjunyu@cmss.chinamobile.com>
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

Mirror the __udp_manip_pkt() fix: detect the LCO state via the
offload target (csum_start + csum_offset does not point at this
udphdr->check) and temporarily flip ip_summed to CHECKSUM_NONE so
both the address and port updates use the csum_replace*() complete
checksum path.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Fixes: ac2a66665e23 ("netfilter: add generic flow table infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nf_flow_table_core.c | 16 ++++++++++++++
 net/netfilter/nf_flow_table_ip.c   | 34 ++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..1971ab36134d 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -642,8 +642,24 @@ static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
 
 	udph = (void *)(skb_network_header(skb) + thoff);
 	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* With pseudohdr=false, inet_proto_csum_replace2() is
+		 * a no-op under CHECKSUM_PARTIAL, so the port delta
+		 * would be lost for the same LCO packets that
+		 * nf_flow_nat_ip_udp() fixes up.
+		 */
+		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
+			   !skb_is_gso(skb) &&
+			   (skb->head + skb->csum_start + skb->csum_offset) !=
+			   (unsigned char *)&udph->check;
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
index 19cafae748ab..4b69527942f6 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -59,8 +59,28 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
 
 	udph = (void *)(skb_network_header(skb) + thoff);
 	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* Same LCO state as __udp_manip_pkt() in the NAT
+		 * OUTPUT path: for encapsulated CHECKSUM_PARTIAL,
+		 * non-GSO packets, udp_set_csum() writes a complete
+		 * checksum into uh->check while csum_start points at
+		 * the inner transport header.  inet_proto_csum_replace4()
+		 * would take the pseudohdr seed branch and apply the
+		 * address delta with the wrong sign.  Temporarily flip
+		 * ip_summed so the complete-checksum path is used.
+		 */
+		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
+			   !skb_is_gso(skb) &&
+			   (skb->head + skb->csum_start + skb->csum_offset) !=
+			   (unsigned char *)&udph->check;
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
@@ -951,8 +971,22 @@ static void nf_flow_nat_ipv6_udp(struct sk_buff *skb, unsigned int thoff,
 
 	udph = (void *)(skb_network_header(skb) + thoff);
 	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* Same LCO fixup as nf_flow_nat_ip_udp(), with the
+		 * IPv6 address delta (inet_proto_csum_replace16()).
+		 */
+		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
+			   !skb_is_gso(skb) &&
+			   (skb->head + skb->csum_start + skb->csum_offset) !=
+			   (unsigned char *)&udph->check;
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



