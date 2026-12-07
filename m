Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636041;
	b=3W7e2KhK0i1YTFvd3JpKHED2DIGNyinoyBi8GfcpV66QDm71Wht+az4nhmSFJimG+VXF
	 r4cojZHAuJ79wdD20fKod7vNsD4+/WJPY+5p94g8Cw2hDRL7cUBiuH1BdL7xVR5c2eO/b
	 e/NrrzCmo3VXaEywq79ZuhggZUBMFtZBXj5t0/Hfgloiq6y2ajEVlN3OBtJrJXqmtLzb3
	 sCaq75Yl0erF+1LRaBq9+4hup1kxG9nGOquviTf7jQm4KNuGi5hHVWR/dwyhKapdfE4m4
	 WAAjAM1RwdEj0ocYibsXhgjSgGSJqsDXV8O2m/CfZ9bB0lCjSCD+NbZRQhLxcQS4Wkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636041;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=eicmKq0HZ34zH9SIz/Eb6njdDv570slBVwbXotHayok=;
	b=WBOsj6H3SmXUug/9qcxspfhVhuw5PuQKNdgGcNv03XwglJsfIa/UnMiuGcS1DDU2JQGq
	 FTI8cxB770hZEdr7Cr+3XmyETnaKxWB9EDU36GSYeg855u98cGMcqxhW4NhG5SY3NxI5O
	 PTzKTQmSmsOS2YpKood3rOj/5e0/aoAEesq/6CZd0A4J8+eJUtO4Ty1OBOoD2PNlnUWm6
	 TQNQntAOmSdDSr/Lo68ltkotxkk7c6QgmF1VfGGKNrxOnuNNWabZN6kJ3dQwW/Fg4+hks
	 Mth2NbIixjjc1PnlvHsHywWoHS7UafLSoUFx0t/y1hgLRPZYogab67GwVa/dw2BOGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=VhjhFByU;
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B729360A263B;
	Mon,  7 Dec 2026 09:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B729360A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=VhjhFByU
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jjcNv49lczLlpr;
	Mon, 07 Dec 2026 10:33:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636031;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eicmKq0HZ34zH9SIz/Eb6njdDv570slBVwbXotHayok=;
	b=VhjhFByUfUpld417HC2p4eyqJd3ZPVCzFufdaNwl6bnjMIl5NkKljKNADxWJPE5wTqqIc3
	xSwGunp39JIV3BuClQE7MSzRM5EJ6iky/Hj90IbFYG1UP+WFKi05GHnAfhjWsm1hjfDXNK
	XA+eyYgJMNioC1P2sNTtMWKOhJxhdu/Hu5+rrmYICmIJdGBaJkEWRfaVw1Nxkn+DSGZLUN
	9CTzCTImG5az/ywKb3nlrMMWQ6uU6zwpITaip51nrH8VVAK/qJ+Jsmcdr9rllWarbIWl19
	u9va93BbAOxf6hImS8ZlbsnOjehgwVkmfwcSP808/XnhkvZk73ckcpeUjhlA8A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org
Subject: [RFC net-next v3 12/15] net: ipxlat: add translated-packet continuations
Date: Mon,  7 Dec 2026 10:33:18 +0100
Message-ID: <be45dd154b5744a5927414c7bb71a2612f3de850.1796635693.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796635693.git.ralf@mandelbit.com>
References: <cover.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNv49lczLlpr

Once a packet has been translated, an attachment harness hands it to the
target family in one of two ways: it originates there, with a fresh
route lookup and the LOCAL_OUT hook, or it is received there, at the
PRE_ROUTING hook. The route lookup stays in the original routing domain
and is a separate step, so a harness can still report a failure to a
local sender.

Like a forwarded packet, the translated one is never delivered to the
translator or broadcast, so the lookup refuses local, loopback and
non-unicast routes; output routing would otherwise hand it to lo, past
input filtering that trusts lo, or send it to a whole link.

Add both continuations to the engine, together with the scrubbing of
state which only described the original packet, so every harness shares
them.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/ipxlat.h |  47 ++++++++
 net/ipxlat/core.c    | 251 ++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 297 insertions(+), 1 deletion(-)

diff --git a/include/net/ipxlat.h b/include/net/ipxlat.h
index 6241e759cc86..21f9dfa55cd9 100644
--- a/include/net/ipxlat.h
+++ b/include/net/ipxlat.h
@@ -215,4 +215,51 @@ int ipxlat_translate(struct net *net, struct sk_buff *skb,
 void ipxlat_emit_icmp_error(struct net_device *dev, struct sk_buff *skb,
 			    const struct ipxlat_pktinfo *pi);
 
+/**
+ * ipxlat_scrub - drop state which does not describe the translated packet
+ * @skb: translated packet
+ *
+ * Clears route, conntrack, socket and control-block state of the original
+ * family. Keeps the mark, the ingress identity and the fragmentation
+ * ownership set by ipxlat_translate.
+ */
+void ipxlat_scrub(struct sk_buff *skb);
+
+/**
+ * ipxlat_route_output - route a translated packet in its new family
+ * @net: namespace of the translator
+ * @skb: translated and scrubbed packet
+ * @l3mdev: L3 master device (VRF) of the original route, or 0
+ *
+ * Performs a fresh route lookup in the target family, as for socketless
+ * kernel-originated traffic within the routing domain of @l3mdev, and
+ * attaches the result to @skb. Like a forwarded packet, the translated one is
+ * never delivered locally or broadcast: non-unicast, local and loopback
+ * routes are refused with %-EHOSTUNREACH. @skb is not consumed, so a harness
+ * can still report a failure to a local sender. Must be called under RCU.
+ *
+ * Return: 0 on success or a negative errno.
+ */
+int ipxlat_route_output(struct net *net, struct sk_buff *skb, int l3mdev);
+
+/**
+ * ipxlat_output - originate a translated packet in its new family
+ * @net: namespace of the translator
+ * @skb: packet routed by ipxlat_route_output, consumed
+ *
+ * Sends the packet through the target family's LOCAL_OUT hook.
+ *
+ * Return: the result of the output path.
+ */
+int ipxlat_output(struct net *net, struct sk_buff *skb);
+
+/**
+ * ipxlat_receive - continue a translated packet at the new family's input
+ * @skb: translated and scrubbed packet received on skb->dev, consumed
+ *
+ * Context: softirq, under rcu_read_lock.
+ * Return: the result of the PRE_ROUTING hook or of the input path.
+ */
+int ipxlat_receive(struct sk_buff *skb);
+
 #endif /* _NET_IPXLAT_H_ */
diff --git a/net/ipxlat/core.c b/net/ipxlat/core.c
index e16f878abfb9..dab8cec08d4e 100644
--- a/net/ipxlat/core.c
+++ b/net/ipxlat/core.c
@@ -14,10 +14,13 @@
 #include <linux/icmp.h>
 #include <linux/icmpv6.h>
 #include <linux/module.h>
+#include <net/flow_dissector.h>
 #include <net/icmp.h>
 #include <net/ip.h>
-#include <net/route.h>
+#include <net/ip6_route.h>
 #include <net/ipv6.h>
+#include <net/route.h>
+#include <net/sock.h>
 
 #include <net/ipxlat.h>
 #include "address.h"
@@ -208,5 +211,251 @@ void ipxlat_emit_icmp_error(struct net_device *dev, struct sk_buff *skb,
 }
 EXPORT_SYMBOL_GPL(ipxlat_emit_icmp_error);
 
+/* Continuations shared by the attachment harnesses: once a packet has been
+ * translated, it either originates in the target family (fresh route lookup
+ * and LOCAL_OUT) or is received by it (PRE_ROUTING and input routing).
+ */
+
+/* Populate routing and XFRM selectors from the target-family packet.
+ * Fragmented packets deliberately use only addresses and protocol so every
+ * fragment follows the same policy.
+ */
+static void ipxlat_flowi4_selectors(const struct sk_buff *skb,
+				    struct flowi4 *fl4)
+{
+	struct flow_dissector_key_icmp icmp = {};
+	struct flow_keys keys;
+
+	/* classify the translated packet, not an encapsulated inner flow */
+	if (!skb_flow_dissect_flow_keys(skb, &keys,
+					FLOW_DISSECTOR_F_STOP_AT_ENCAP))
+		return;
+
+	fl4->flowi4_proto = keys.basic.ip_proto;
+	if (keys.control.flags & FLOW_DIS_IS_FRAGMENT)
+		return;
+
+	fl4->fl4_sport = keys.ports.src;
+	fl4->fl4_dport = keys.ports.dst;
+	if (keys.basic.ip_proto == IPPROTO_GRE) {
+		fl4->fl4_gre_key = keys.keyid.keyid;
+	} else if (keys.basic.ip_proto == IPPROTO_ICMP) {
+		/* the default flow-keys dissector does not collect ICMP data */
+		skb_flow_get_icmp_tci(skb, &icmp, skb->data,
+				      skb_transport_offset(skb),
+				      skb_headlen(skb));
+		fl4->fl4_icmp_type = icmp.type;
+		fl4->fl4_icmp_code = icmp.code;
+	}
+}
+
+static void ipxlat_flowi6_selectors(const struct sk_buff *skb,
+				    struct flowi6 *fl6)
+{
+	struct flow_dissector_key_icmp icmp = {};
+	struct flow_keys keys;
+
+	/* classify the translated packet, not an encapsulated inner flow */
+	if (!skb_flow_dissect_flow_keys(skb, &keys,
+					FLOW_DISSECTOR_F_STOP_AT_ENCAP))
+		return;
+
+	fl6->flowi6_proto = keys.basic.ip_proto;
+	if (keys.control.flags & FLOW_DIS_IS_FRAGMENT)
+		return;
+
+	fl6->fl6_sport = keys.ports.src;
+	fl6->fl6_dport = keys.ports.dst;
+	if (keys.basic.ip_proto == IPPROTO_GRE) {
+		fl6->fl6_gre_key = keys.keyid.keyid;
+	} else if (keys.basic.ip_proto == IPPROTO_ICMPV6) {
+		/* the default flow-keys dissector does not collect ICMP data */
+		skb_flow_get_icmp_tci(skb, &icmp, skb->data,
+				      skb_transport_offset(skb),
+				      skb_headlen(skb));
+		fl6->fl6_icmp_type = icmp.type;
+		fl6->fl6_icmp_code = icmp.code;
+	}
+}
+
+static struct dst_entry *ipxlat_route_output4(struct net *net,
+					      struct sk_buff *skb, kuid_t uid,
+					      int l3mdev)
+{
+	struct iphdr *iph = ip_hdr(skb);
+	bool select_icmp_source;
+	struct flowi4 fallback;
+	struct flowi4 fl4 = {
+		.daddr = iph->daddr,
+		.flowi4_dscp = inet_dsfield_to_dscp(iph->tos),
+		.flowi4_proto = iph->protocol,
+		.flowi4_mark = skb->mark,
+		.flowi4_uid = uid,
+		.flowi4_l3mdev = l3mdev,
+		/* the source comes from the mapping, like that of a forwarded
+		 * packet, and need not be a local address
+		 */
+		.flowi4_flags = FLOWI_FLAG_ANYSRC,
+	};
+	struct rtable *rt;
+
+	/* The engine uses a dummy IPv4 address when translating ICMPv6 errors
+	 * with non-convertible source addresses. The route lookup replaces it
+	 * with a local IPv4 source when possible and keeps the dummy address
+	 * otherwise.
+	 */
+	select_icmp_source = iph->saddr == htonl(INADDR_DUMMY) &&
+			     iph->protocol == IPPROTO_ICMP &&
+			     icmp_is_err(icmp_hdr(skb)->type);
+	fl4.saddr = select_icmp_source ? 0 : iph->saddr;
+	ipxlat_flowi4_selectors(skb, &fl4);
+	fallback = fl4;
+
+	/* the translated packet has no socket, so only global XFRM applies */
+	rt = ip_route_output_flow(net, &fl4, NULL);
+	if (unlikely(select_icmp_source && (IS_ERR(rt) || !fl4.saddr))) {
+		if (!IS_ERR(rt))
+			ip_rt_put(rt);
+
+		/* If routing cannot select a local IPv4 source address, send
+		 * the error from the reserved dummy address
+		 */
+		fl4 = fallback;
+		fl4.saddr = htonl(INADDR_DUMMY);
+		rt = ip_route_output_flow(net, &fl4, NULL);
+	}
+
+	if (IS_ERR(rt))
+		return ERR_CAST(rt);
+
+	/* Like a forwarded packet, a translated one is neither delivered
+	 * locally nor broadcast. Output routing would hand it to lo, past
+	 * input filtering that trusts lo, or send it to a whole link.
+	 */
+	if (unlikely(rt->rt_type != RTN_UNICAST ||
+		     (rt->rt_flags & RTCF_LOCAL) ||
+		     (dst_dev_rcu(&rt->dst)->flags & IFF_LOOPBACK))) {
+		ip_rt_put(rt);
+		return ERR_PTR(-EHOSTUNREACH);
+	}
+
+	if (unlikely(select_icmp_source)) {
+		iph->saddr = fl4.saddr;
+		ip_send_check(iph);
+	}
+	return &rt->dst;
+}
+
+static struct dst_entry *ipxlat_route_output6(struct net *net,
+					      struct sk_buff *skb, kuid_t uid,
+					      int l3mdev)
+{
+	struct ipv6hdr *ip6h = ipv6_hdr(skb);
+	struct flowi6 fl6 = {
+		.daddr = ip6h->daddr,
+		.saddr = ip6h->saddr,
+		.flowi6_proto = ip6h->nexthdr,
+		.flowi6_mark = skb->mark,
+		.flowi6_uid = uid,
+		.flowi6_l3mdev = l3mdev,
+		/* translation currently leaves the Flow Label at zero, but
+		 * carrying the complete flowinfo also preserves Traffic Class
+		 */
+		.flowlabel = ip6_flowinfo(ip6h),
+	};
+	struct dst_entry *dst;
+
+	ipxlat_flowi6_selectors(skb, &fl6);
+	/* the translated packet has no socket, so only global XFRM applies */
+	dst = ip6_dst_lookup_flow(net, NULL, &fl6, NULL);
+	if (IS_ERR(dst))
+		return dst;
+
+	/* as for IPv4, neither local delivery nor anycast */
+	if (unlikely((dst_rt6_info(dst)->rt6i_flags &
+		      (RTF_LOCAL | RTF_ANYCAST)) ||
+		     (dst_dev_rcu(dst)->flags & IFF_LOOPBACK))) {
+		dst_release(dst);
+		return ERR_PTR(-EHOSTUNREACH);
+	}
+	return dst;
+}
+
+int ipxlat_route_output(struct net *net, struct sk_buff *skb, int l3mdev)
+{
+	struct dst_entry *dst;
+	kuid_t uid;
+
+	/* route socketless translated output as normal kernel-originated
+	 * traffic
+	 */
+	uid = sock_net_uid(net, NULL);
+	if (skb->protocol == htons(ETH_P_IP))
+		dst = ipxlat_route_output4(net, skb, uid, l3mdev);
+	else
+		dst = ipxlat_route_output6(net, skb, uid, l3mdev);
+	if (IS_ERR(dst))
+		return PTR_ERR(dst);
+
+	skb_dst_set(skb, dst);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(ipxlat_route_output);
+
+int ipxlat_output(struct net *net, struct sk_buff *skb)
+{
+	/* an originated packet has no input device, while skb->dev still
+	 * names the original family's egress device
+	 */
+	skb->dev = NULL;
+	if (skb->protocol == htons(ETH_P_IP))
+		return ip_local_out(net, NULL, skb);
+	return ip6_local_out(net, NULL, skb);
+}
+EXPORT_SYMBOL_GPL(ipxlat_output);
+
+void ipxlat_scrub(struct sk_buff *skb)
+{
+	bool frag_source = false;
+	bool ignore_df = false;
+	int iif = skb->skb_iif;
+
+	if (skb->protocol == htons(ETH_P_IPV6)) {
+		ignore_df = skb->ignore_df;
+		frag_source = IP6CB(skb)->flags & IP6SKB_FRAG_SOURCE;
+	}
+
+	/* translation invalidates route, ct and other family-specific state */
+	skb_scrub_packet(skb, false);
+	skb_orphan(skb);
+	skb_set_queue_mapping(skb, 0);
+
+	/* The target-family stack reads skb->cb as IPCB/IP6CB, but it still
+	 * holds the original family's control block, apart from the fragment
+	 * ownership 4->6 translation recorded. Clear it and restore only the
+	 * ingress identity and that IPv6 fragment provenance.
+	 */
+	skb->skb_iif = iif;
+	if (skb->protocol == htons(ETH_P_IP)) {
+		memset(IPCB(skb), 0, sizeof(*IPCB(skb)));
+		IPCB(skb)->iif = iif;
+	} else {
+		memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
+		IP6CB(skb)->iif = iif;
+		if (frag_source)
+			IP6CB(skb)->flags |= IP6SKB_FRAG_SOURCE;
+	}
+	skb->ignore_df = ignore_df;
+}
+EXPORT_SYMBOL_GPL(ipxlat_scrub);
+
+int ipxlat_receive(struct sk_buff *skb)
+{
+	if (skb->protocol == htons(ETH_P_IP))
+		return ip_rcv_inject(skb);
+	return ip6_rcv_inject(skb);
+}
+EXPORT_SYMBOL_GPL(ipxlat_receive);
+
 MODULE_DESCRIPTION("IPv6<>IPv4 stateless translation engine (SIIT)");
 MODULE_LICENSE("GPL");
-- 
2.56.1

