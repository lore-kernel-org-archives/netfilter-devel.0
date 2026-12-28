Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426110;
	b=ZdVvtmbcsSbl/+GyRIB03cRudpNVEiFeaS3+LYl2dd0veeROuFBHeR9NMQHs6L0Sblro
	 yVOAAqodzAYEAmJa/sZF+pKNPaBrBtlPwy0Q7V9eGcij+7uNHlHNAq7pl2Ny0U2isnShu
	 NX5Ux7+PwFN76qyIOaG1n8q1HGDpmnH863xN6lzbEzQG3CaYm/POpO2k0EX0Ih89BGlkq
	 whd1KpfjGLMWqvZljZOzRywmFLyHYgXnSAG2FXV6kMSnBZoXby8AGy+GxKDBVmljhp7fZ
	 qo4WbVu0TAnDO4l93eAEORv1TjR47AJPdKmesV5x3MShJ2aPxXFknhoLm7eIqqTNouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426110;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GAuM4E7Az/SsPtC8/bKb2U7bbSt+5uum+oCItff7BqA=;
	b=S/qGYkDDhSPT0FQ1alpU533VP5CVhbwQYgaChsVkaIXEWC/Ob5x5+H5JQz5WALm/YegP
	 NEIqJgVl2I2uu8IrJuch0uiQtMyCWRFRh7+BGUMeQqedTPkAxXC/KpqrMSt54xY6BXcLH
	 8MzNsDFrWpWnCk2mSgHV5JOr7/vsUd/0HgpMdS2mCkJycbcPehiY2MHt460R9GBFd9M2h
	 rC4Sd2sFbi1ucJSC/vfG/qEkYOyx4cHr029SlYF6NqRIkdCG9U6DWrqGvDSOnEzlEmblK
	 k6mz0h6sOqogg9SGvJwf/FDx20YBn7tHtDlzyNOVfC5bXmW6SimKD6jUlrPehd/RA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zpHpcWge;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C588606A6AC;
	Mon, 28 Dec 2026 02:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C588606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=zpHpcWge
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=zpHpcWgeSkUW39bYBg+f96pvSmAs3MQtbTTsTVeG2hm6IRnwNvSEFwXaRbhmDvR9KNQc38McUZ207
	 OD+vzwwsgubl8M+hqj5Xy/yurGgtz2+/8jTg18EPRuMPQM6YbH/2vj4atjBMD6KvfK2u5K54FrB96U
	 wxlMEeppJNOyHxBQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b31cdf6b41-402a3;
	Mon, 28 Dec 2026 10:48:22 +0800 (CST)
X-RM-TRANSID:2ee36b31cdf6b41-402a3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31cdd8760-32222;
	Mon, 28 Dec 2026 10:48:22 +0800 (CST)
X-RM-TRANSID:2ee36b31cdd8760-32222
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
Subject: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
Date: Mon, 28 Dec 2026 10:47:47 +0800
Message-ID: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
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
match and drops the packet.  Before the previous patch the update
itself was skipped for a zero field and only the 0xffff remained; now
the delta is written into the field.

Keep the update for a zero field only when the field holds a
pseudo-header seed, where zero is a legitimate value that has to follow
pseudo-header changes: the offload target, or the outer UDP checksum of
a GSO tunnel.  skb_csum_is_seed() identifies both.  A disabled checksum
is not updated at all.

Affected callers: openvswitch (update_ip_l4_checksum(),
update_ipv6_checksum()), tc act_nat, ila_csum_adjust_transport(), and
the netfilter flowtable (nf_flow_nat_ip_udp(),
nf_flow_nat_ipv6_udp(), nf_flow_nat_port_udp()).

The other in-tree callers that rewrite a UDP checksum already leave a
zero field alone: nf_nat, the UDP GSO segmentation, nft_payload and
set_tp_port() in openvswitch.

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
 net/openvswitch/actions.c          | 4 ++--
 net/sched/act_nat.c                | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/ipv6/ila/ila_common.c b/net/ipv6/ila/ila_common.c
index b78179bfc4c7..435b692cd419 100644
--- a/net/ipv6/ila/ila_common.c
+++ b/net/ipv6/ila/ila_common.c
@@ -96,7 +96,7 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
 			struct udphdr *uh = (struct udphdr *)
 					(skb_network_header(skb) + nhoff);
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
 				ip6h = ipv6_hdr(skb);
 				diff = get_csum_diff(ip6h, p);
 				inet_proto_csum_replace_by_diff(&uh->check, skb,
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..e4086ee24905 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -641,7 +641,7 @@ static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
 		inet_proto_csum_replace2(&udph->check, skb, port,
 					 new_port, false);
 		if (!udph->check)
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..64438e1447a9 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -58,7 +58,7 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
 		inet_proto_csum_replace4(&udph->check, skb, addr,
 					 new_addr, true);
 		if (!udph->check)
@@ -950,7 +950,7 @@ static void nf_flow_nat_ipv6_udp(struct sk_buff *skb, unsigned int thoff,
 	struct udphdr *udph;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
 		inet_proto_csum_replace16(&udph->check, skb, addr->s6_addr32,
 					  new_addr->s6_addr32, true);
 		if (!udph->check)
diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index 7691f262294d..bc310794af07 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -337,7 +337,7 @@ static void update_ip_l4_checksum(struct sk_buff *skb, __be32 addr,
 						sizeof(struct udphdr)))) {
 			struct udphdr *uh = udp_hdr(skb);
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
 				inet_proto_csum_replace4(&uh->check, skb,
 							 addr, new_addr, true);
 				if (!uh->check)
@@ -380,7 +380,7 @@ static void update_ipv6_checksum(struct sk_buff *skb, u8 l4_proto,
 						sizeof(struct udphdr)))) {
 			struct udphdr *uh = udp_hdr(skb);
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
 				inet_proto_csum_replace16(&uh->check, skb,
 							  addr, new_addr, true);
 				if (!uh->check)
diff --git a/net/sched/act_nat.c b/net/sched/act_nat.c
index a201979ac7cf..6db968ad1f0d 100644
--- a/net/sched/act_nat.c
+++ b/net/sched/act_nat.c
@@ -198,7 +198,7 @@ TC_INDIRECT_SCOPE int tcf_nat_act(struct sk_buff *skb,
 			goto drop;
 
 		udph = (void *)(skb_network_header(skb) + ihl);
-		if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
 			inet_proto_csum_replace4(&udph->check, skb, addr,
 						 new_addr, true);
 			if (!udph->check)
-- 
2.43.0



