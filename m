Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931270;
	b=ImP5rRckxTdrY2uOPEKDn/nGZnZ9SYDznJn3Zgdwxjz+ON8KWBx+ydjahQtWnsMIVy3k
	 bTMeUcbRnhJhR/flXDNmeKzSu4RZfL7JHx2nNW26EET2UTSNtAWVMsZay3AyEg0Px1/Ex
	 hnSDXiNMvzDNv8tvP2377pdBxxD78nmTEzqBfZuLisraGQ4IuA7fbE/05xD/zpkq4y3nv
	 Uz3ukJQVQx+D4+fbWn74F284M5phFK1Rf/oUKo//49a+HPAKtsyEEeG1gKtCbdA5gqFs2
	 1z79awR9IxHWbAV7dTHUeQwf+PvSIDhOGLRC6AKxv8js1ZOMrAFP9RCQQuiGiu21dSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931270;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LvXu3C3IdZDkq813IO8VKyy3hI8F9a+sAeAvzV8RiKE=;
	b=WbTNGLLgegAWAHjL+l+e2swOquBFl9cQSi/xwEuRAJE+ZtuFxHf4RykhA2YD/wIyKFWg
	 DUjaxIykk/G/AcslWZKgvCP+AREi7P2dSa6IUidzoIQ14rWsv4jFusDw8PkMCRU5r3Hhs
	 gW3oA6Zaliwywg2QL6h06oQQl05RBvwB7DkP9YC48Rt/SPpdcGNgMQrIsbPdC66FIh57+
	 8nZ3v8D4pNfiwdxOadrZadUYFuDFP93BDB02nboP4aK9kVE6/6xt1678XqxyxWLbJpK2h
	 SmnV6I/avrhM9KvVbAOILTglo/zrqHjzN0Gqq4KSSy0d5vss1NaqRXEHWvr59eRWemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tRc8IAmc;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10EB2606A31A;
	Tue, 22 Dec 2026 09:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=tRc8IAmc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=tRc8IAmccIFPPJz3qqgQLhJl14xb3eYKALrnnodhsGlYOnRwl1rlJFrFhovuQiGLXBld1AdNwqNOz
	 XOpofqHLqR3WUrwq8maosItaBUbhvsEkvFn0j+vRWuDnRcHUZDwiO8zDrJYCj1o7mD88wlkkFruyMz
	 xi8K4doTAGxVDiJA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b2a4102df6-22e07;
	Tue, 22 Dec 2026 17:21:06 +0800 (CST)
X-RM-TRANSID:2ee16b2a4102df6-22e07
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2a40f3ae4-af080;
	Tue, 22 Dec 2026 17:21:06 +0800 (CST)
X-RM-TRANSID:2ee26b2a40f3ae4-af080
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
	dev@openvswitch.org,
	Florian Westphal <fw@strlen.de>
Subject: [PATCH RFC net-next 3/5] net: do not mangle a zero UDP checksum to CSUM_MANGLED_0
Date: Tue, 22 Dec 2026 17:20:48 +0800
Message-ID: <20261222092050.523576-4-lvjunyu@cmss.chinamobile.com>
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

Several callers rewrite the UDP checksum through
inet_proto_csum_replace*() under CHECKSUM_PARTIAL even when the check
field is zero, and turn a zero result into CSUM_MANGLED_0:

	if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
		inet_proto_csum_replace*(&uh->check, ...);
		if (!uh->check)
			uh->check = CSUM_MANGLED_0;
	}

Now that the helpers leave a zero field alone under CHECKSUM_PARTIAL -
a nocheck tunnel, GENEVE by default - this turns the disabled
checksum into 0xffff, which the peer rejects: 0xffff is a valid
checksum value, not the "no checksum" marker.  Before the previous
patch the nocheck tunnel was broken as well: a pseudo-header update
left the address delta in the field, and a port update left the zero
that was then mangled to 0xffff.

Keep the unconditional update for CHECKSUM_PARTIAL, since a zero seed
at the offload target still has to track pseudo-header changes, but
apply CSUM_MANGLED_0 only when the field was nonzero before the
update, i.e. when the checksum is enabled.  The non-PARTIAL path is
untouched: a zero field is still skipped there.

Affected callers: openvswitch (update_ip_l4_checksum(),
update_ipv6_checksum()), tc act_nat, ila_csum_adjust_transport(), and
the netfilter flowtable (nf_flow_nat_ip_udp(),
nf_flow_nat_ipv6_udp(), nf_flow_nat_port_udp()).

nf_nat is not affected: __udp_manip_pkt() already skips the update
when the check field is zero.  bpf_l4_csum_replace() is not affected
either: with BPF_F_MARK_MANGLED_0 and without BPF_F_MARK_ENFORCE it
returns early on a zero checksum.

Cc: Aaron Conole <aconole@redhat.com>
Cc: Eelco Chaudron <echaudro@redhat.com>
Cc: Ilya Maximets <i.maximets@ovn.org>
Cc: dev@openvswitch.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/ipv6/ila/ila_common.c          |  5 +++--
 net/netfilter/nf_flow_table_core.c |  6 ++++--
 net/netfilter/nf_flow_table_ip.c   | 12 ++++++++----
 net/openvswitch/actions.c          | 10 ++++++----
 net/sched/act_nat.c                |  6 ++++--
 5 files changed, 25 insertions(+), 14 deletions(-)

diff --git a/net/ipv6/ila/ila_common.c b/net/ipv6/ila/ila_common.c
index b78179bfc4c7..615f220cdc24 100644
--- a/net/ipv6/ila/ila_common.c
+++ b/net/ipv6/ila/ila_common.c
@@ -95,13 +95,14 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
 		if (likely(pskb_may_pull(skb, nhoff + sizeof(struct udphdr)))) {
 			struct udphdr *uh = (struct udphdr *)
 					(skb_network_header(skb) + nhoff);
+			__sum16 old_check = uh->check;
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 				ip6h = ipv6_hdr(skb);
 				diff = get_csum_diff(ip6h, p);
 				inet_proto_csum_replace_by_diff(&uh->check, skb,
 								diff, true, true);
-				if (!uh->check)
+				if (old_check && !uh->check)
 					uh->check = CSUM_MANGLED_0;
 			}
 		}
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..58ee1f2a7642 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -639,12 +639,14 @@ static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
 				 __be16 port, __be16 new_port)
 {
 	struct udphdr *udph;
+	__sum16 old_check;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	old_check = udph->check;
+	if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 		inet_proto_csum_replace2(&udph->check, skb, port,
 					 new_port, false);
-		if (!udph->check)
+		if (old_check && !udph->check)
 			udph->check = CSUM_MANGLED_0;
 	}
 }
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..fd9c9ca1c69c 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -56,12 +56,14 @@ static void nf_flow_nat_ip_udp(struct sk_buff *skb, unsigned int thoff,
 			       __be32 addr, __be32 new_addr)
 {
 	struct udphdr *udph;
+	__sum16 old_check;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	old_check = udph->check;
+	if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 		inet_proto_csum_replace4(&udph->check, skb, addr,
 					 new_addr, true);
-		if (!udph->check)
+		if (old_check && !udph->check)
 			udph->check = CSUM_MANGLED_0;
 	}
 }
@@ -948,12 +950,14 @@ static void nf_flow_nat_ipv6_udp(struct sk_buff *skb, unsigned int thoff,
 				 struct in6_addr *new_addr)
 {
 	struct udphdr *udph;
+	__sum16 old_check;
 
 	udph = (void *)(skb_network_header(skb) + thoff);
-	if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+	old_check = udph->check;
+	if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 		inet_proto_csum_replace16(&udph->check, skb, addr->s6_addr32,
 					  new_addr->s6_addr32, true);
-		if (!udph->check)
+		if (old_check && !udph->check)
 			udph->check = CSUM_MANGLED_0;
 	}
 }
diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index 7691f262294d..d82035119316 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -336,11 +336,12 @@ static void update_ip_l4_checksum(struct sk_buff *skb, __be32 addr,
 		if (likely(!skb_ensure_writable(skb, skb_transport_offset(skb) +
 						sizeof(struct udphdr)))) {
 			struct udphdr *uh = udp_hdr(skb);
+			__sum16 old_check = uh->check;
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 				inet_proto_csum_replace4(&uh->check, skb,
 							 addr, new_addr, true);
-				if (!uh->check)
+				if (old_check && !uh->check)
 					uh->check = CSUM_MANGLED_0;
 			}
 		}
@@ -379,11 +380,12 @@ static void update_ipv6_checksum(struct sk_buff *skb, u8 l4_proto,
 		if (likely(!skb_ensure_writable(skb, skb_transport_offset(skb) +
 						sizeof(struct udphdr)))) {
 			struct udphdr *uh = udp_hdr(skb);
+			__sum16 old_check = uh->check;
 
-			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+			if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 				inet_proto_csum_replace16(&uh->check, skb,
 							  addr, new_addr, true);
-				if (!uh->check)
+				if (old_check && !uh->check)
 					uh->check = CSUM_MANGLED_0;
 			}
 		}
diff --git a/net/sched/act_nat.c b/net/sched/act_nat.c
index a201979ac7cf..600c0cf2d16c 100644
--- a/net/sched/act_nat.c
+++ b/net/sched/act_nat.c
@@ -192,16 +192,18 @@ TC_INDIRECT_SCOPE int tcf_nat_act(struct sk_buff *skb,
 	case IPPROTO_UDP:
 	{
 		struct udphdr *udph;
+		__sum16 old_check;
 
 		if (!pskb_may_pull(skb, ihl + sizeof(*udph) + noff) ||
 		    skb_try_make_writable(skb, ihl + sizeof(*udph) + noff))
 			goto drop;
 
 		udph = (void *)(skb_network_header(skb) + ihl);
-		if (udph->check || skb->ip_summed == CHECKSUM_PARTIAL) {
+		old_check = udph->check;
+		if (old_check || skb->ip_summed == CHECKSUM_PARTIAL) {
 			inet_proto_csum_replace4(&udph->check, skb, addr,
 						 new_addr, true);
-			if (!udph->check)
+			if (old_check && !udph->check)
 				udph->check = CSUM_MANGLED_0;
 		}
 		break;
-- 
2.43.0



