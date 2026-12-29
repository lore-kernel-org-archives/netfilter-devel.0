Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535547;
	b=ue5Lbam3NKw8p7yiLc20O+3ks2mpSi/MzHuBx033Lrv1kKwtBD9SaVn0sJPr6r2wp05O
	 Hg4Jjivk8eGNHQZZZHEJrhfFXHJvK4IHL+k9M90EYwSSyUq0UA4n+xhfgoP/O2Q5Iqapb
	 8pLnZTHEpyraYNTbvZLGO/VFKlx0FOOyHVIGHEEITG2jQZyGgH3zFk0pz8u+Kzv5E/mWe
	 wnpyG/+QLFKDckQOEB63D1DahbrCIHkv3NYqx3vrvaaXgp3ywOTN5jCGWuG1i2V40G2y5
	 3CYFInDDXLnkp5BHs2qKGCYW0HIEZZ2H//pRPm/NqeqgpZ5KSabsOJUcrhxhSIdA7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535547;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C2Up90xKWzHfBXZ3DT8VHTp+dkUxMUEm2oG9hqPS/+g=;
	b=HcqJfVTlpEIFKyvrarpvv19mvsGUs+GVnMJ60cBhP2X1wPglGx1xj2/ipvPTnD5kgGDY
	 jNqXyGiQWYp/hNX/V4uDWr/vJ02mWosKkztxN9c0LGU8bzcPEQURtefd/TmApgdy6Uazw
	 7jYSJR0xmhbSXj/6+AfDzwzGU+Pmhtn47ca66KuN69d7kWJdY3X9enlXWL42ZYVQFv8MX
	 mDe+tC8N3dAKeDXOWGftm3l2Ppf5wKtilMK0qnMiEgZWNlX4Jk+kwW6ScVm65iYg1ufqq
	 iEHxBtzeXfmqwYlDoB0T3GyiT3WFAzlV6ivhhgWxAaoyyJOIyTLU7Ggf79THNm44xMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WdHpG0Eu;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92406606A687;
	Tue, 29 Dec 2026 09:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92406606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=WdHpG0Eu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=WdHpG0Eu8dplhNhJ5qUP81w5l16wF78kzeROQO92FBy6X1hbe17V5uE3wKjecmn3JFCPPa5ILXThn
	 s9+HNHd5sTOpBn4b1PF4BPdikL4B7yc4H9MVui7Yx2XAGHZvfyGqmsi3z6JCLjjutgQujWOuIugtdN
	 Z7xqc1F9u5D8fbQE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b33797825d-883c8;
	Tue, 29 Dec 2026 17:12:24 +0800 (CST)
X-RM-TRANSID:2ee96b33797825d-883c8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3379560e3-a1070;
	Tue, 29 Dec 2026 17:12:24 +0800 (CST)
X-RM-TRANSID:2ee76b3379560e3-a1070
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
	lvjunyu@cmss.chinamobile.com,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	Florian Westphal <fw@strlen.de>
Subject: [PATCH RFC net-next v3 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 17:11:46 +0800
Message-ID: <20261229091148.1522972-4-lvjunyu@cmss.chinamobile.com>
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

Several callers rewrite the UDP checksum under CHECKSUM_PARTIAL even
when the checksum field is zero, and turn the zero into CSUM_MANGLED_0:

	if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
		inet_proto_csum_replace*(&uh->check, ...);
		if (!uh->check)
			uh->check = CSUM_MANGLED_0;
	}

A zero UDP checksum means that the checksum is disabled
(udp_set_csum() with nocheck).  When such a packet is CHECKSUM_PARTIAL,
its offload target is the inner transport header and the outer field
stays zero.  0xffff is a valid checksum value, not
the "no checksum" marker, so the peer verifies a checksum that does not
match and drops the packet.  With the previous patch the delta is
written into the zero field.  Before it, the sites that pass
pseudohdr = true applied the seed formula to the zero field and stored
the folded result; only nf_flow_nat_port_udp(), which passes
pseudohdr = false, skipped the update and left 0xffff.

A valid UDP CHECKSUM_PARTIAL seed is never 0x0000.  udp_set_csum() and
__skb_udp_tunnel_segment() store it as the complement of the folded
pseudo-header sum, and a non-zero one's-complement sum never folds to
0xffff.  All the affected sites can therefore gate on uh->check alone,
matching udp_manip_pkt() and __udpv4_gso_segment_csum().  This also
avoids touching skb_shinfo on the common nocheck tunnel path.  The
existing CSUM_MANGLED_0 conversion still runs only inside the block, so
a disabled checksum is never mangled.

Affected callers: openvswitch (update_ip_l4_checksum(),
update_ipv6_checksum()), tc act_nat, ila_csum_adjust_transport(), the
netfilter flowtable (nf_flow_nat_ip_udp(), nf_flow_nat_ipv6_udp(),
nf_flow_nat_port_udp()) and nf_nat_mangle_udp_packet(), which skips
nf_nat_csum_recalc() on a zero field.

Cc: Aaron Conole <aconole@redhat.com>
Cc: Eelco Chaudron <echaudro@redhat.com>
Cc: Ilya Maximets <i.maximets@ovn.org>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/ipv6/ila/ila_common.c          | 2 +-
 net/netfilter/nf_flow_table_core.c | 2 +-
 net/netfilter/nf_flow_table_ip.c   | 4 ++--
 net/netfilter/nf_nat_helper.c      | 2 +-
 net/openvswitch/actions.c          | 4 ++--
 net/sched/act_nat.c                | 2 +-
 6 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/net/ipv6/ila/ila_common.c b/net/ipv6/ila/ila_common.c
index b78179bfc4c7..327d96f28048 100644
--- a/net/ipv6/ila/ila_common.c
+++ b/net/ipv6/ila/ila_common.c
@@ -96,7 +96,7 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
 			struct udphdr *uh = (struct udphdr *)
 					(skb_network_header(skb) + nhoff);
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (uh->check) {
 				ip6h = ipv6_hdr(skb);
 				diff = get_csum_diff(ip6h, p);
 				inet_proto_csum_replace_by_diff(&uh->check, skb,
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..04909de1a749 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -641,7 +641,7 @@ static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check) {
 		inet_proto_csum_replace2(&udph->check, skb, port,
 					 new_port, false);
 		if (!udph->check)
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..b4697dc593ed 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -58,7 +58,7 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check) {
 		inet_proto_csum_replace4(&udph->check, skb, addr,
 					 new_addr, true);
 		if (!udph->check)
@@ -950,7 +950,7 @@ static void nf_flow_nat_ipv6_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check) {
 		inet_proto_csum_replace16(&udph->check, skb, addr->s6_addr32,
 					  new_addr->s6_addr32, true);
 		if (!udph->check)
diff --git a/net/netfilter/nf_nat_helper.c b/net/netfilter/nf_nat_helper.c
index 3853f41db499..5b51d488c1bd 100644
--- a/net/netfilter/nf_nat_helper.c
+++ b/net/netfilter/nf_nat_helper.c
@@ -164,7 +164,7 @@ nf_nat_mangle_udp_packet(struct sk_buff *skb,
 	udp_set_len_short(udph, datalen);
 
 	/* fix udp checksum if udp checksum was previously calculated */
-	if (!udph->check && skb->ip_summed != CHECKSUM_PARTIAL)
+	if (!udph->check)
 		return true;
 
 	nf_nat_csum_recalc(skb, nf_ct_l3num(ct), IPPROTO_UDP,
diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index 7691f262294d..d0d843a0a950 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -337,7 +337,7 @@ static void update_ip_l4_checksum(struct sk_buff *skb, __be32 addr,
 						sizeof(struct udphdr)))) {
 			struct udphdr *uh = udp_hdr(skb);
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (uh->check) {
 				inet_proto_csum_replace4(&uh->check, skb,
 							 addr, new_addr, true);
 				if (!uh->check)
@@ -380,7 +380,7 @@ static void update_ipv6_checksum(struct sk_buff *skb, u8 l4_proto,
 						sizeof(struct udphdr)))) {
 			struct udphdr *uh = udp_hdr(skb);
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (uh->check) {
 				inet_proto_csum_replace16(&uh->check, skb,
 							  addr, new_addr, true);
 				if (!uh->check)
diff --git a/net/sched/act_nat.c b/net/sched/act_nat.c
index a201979ac7cf..de3ee44da690 100644
--- a/net/sched/act_nat.c
+++ b/net/sched/act_nat.c
@@ -198,7 +198,7 @@ TC_INDIRECT_SCOPE int tcf_nat_act(struct sk_buff *skb,
 			goto drop;
 
 		udph = (void *)(skb_network_header(skb) + ihl);
-		if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		if (udph->check) {
 			inet_proto_csum_replace4(&udph->check, skb, addr,
 						 new_addr, true);
 			if (!udph->check)
-- 
2.43.0



