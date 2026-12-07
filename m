Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636029;
	b=nFKJcgnyVuux1qzgBphTT6GXEb/9QhawXHgKASOWbyCZSgCJo3NxoI31+WWtCaqCcs/5
	 fOTrIxkN8NJr3J+jng21t2Tf19pmyPyA7fYS+I0q8umQcb8+sQjY8l5wf44fJBGwLbWOG
	 fuVpGwyMN7XyP9L93zfGnJqvdHGmcxTHu6YyGyBqIVkIq6yAf0zX8aMpgxbX8DO7wB2BT
	 h6ty7wYQ0OssbQjJkM2ieoKAN6X/sHCREuWdzYQusLntVAJe98Jt19vUF4BGmwCAdzm5U
	 XK+2ude4n4YnWTSq+U49Vl17Z75PnwQ9+rLmF9hkV3Q4Emt7OYqMdOj8l3IKvCWP7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636029;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=d/OYD5dwLPHDTJEQ5uYR3V3yu0d4stbFWOC0s8fuqGo=;
	b=JxeVl6MS5scNLAxzPYuX3HUOzpOsLWfrv3cN49dY8U5Vv+ZUodJ7xaVP4+Hvu/GQA74h
	 SDUKXAQlkzgfPRONsk+FxH6LE8ADtDuJ07B2FN6KD/o9zEJmAKNlJaNnevsi+X3iyzqHD
	 XenYJY//z3eT3osP9B45Dabqv2WhA8CurcmzUBhF3HBJruuDydHgcmImbzg9Yph+v8J9T
	 Z7MowIZonlyB00CUZozAtCRlKX02YyzGXQvH/58JYqpFuXQ5OZejY7QsRLx0u4SO8T2iz
	 x1UuwzCr/UB2U44FfSkJM3o2MgUT7ToXdbmeUE5nkfb5fH9lo0+1jzDucnMd1N30Meg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="al/Bi3w7";
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C582606A338;
	Mon,  7 Dec 2026 09:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C582606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=al/Bi3w7
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jjcNh3MFfzLlb5;
	Mon, 07 Dec 2026 10:33:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636020;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d/OYD5dwLPHDTJEQ5uYR3V3yu0d4stbFWOC0s8fuqGo=;
	b=al/Bi3w7L2wD1MhfLwermMX1oG8bZMlkpYZuRLQ7meDrRSPyBE7klYeuX0wDOB+kiU9fmn
	1WTfjhGLkRnC6LaoKsXDs0xZbOf7aXCoC9WZStk9bNIvfjGYziImdPMwobV+wPim40NUmF
	+XTIs7IaNiNuheYgris8XJhttjnBJNtAxXcQUMfi+nPG2Tnb991wPEWX2gg5c4xf52vqkL
	K+9F/N9VZVnGyWajQFQu/HEs1MCmsbYrt9ECtnlYX3/+By9QBdoDLNu5+ST8bFMS2EM0zJ
	xTZlIuwU3L8QH3aV0f1cST8fw32nHKh84O6olW7HqPw91Z/suTjAx2mOVvpsAQ==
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
Subject: [RFC net-next v3 05/15] net: ipxlat: add packet metadata and header helpers
Date: Mon,  7 Dec 2026 10:33:11 +0100
Message-ID: <d1f2c4619411f1dda896925a52c09505aae8a06e.1796635693.git.ralf@mandelbit.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jjcNh3MFfzLlb5

Define the per-packet parser state a harness provides while a packet is
prepared and translated, together with offset, length, fragment and
pending-error helpers shared by the two protocol families.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/ipxlat.h |  66 +++++++++++++++
 net/ipxlat/packet.h  | 198 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 264 insertions(+)
 create mode 100644 net/ipxlat/packet.h

diff --git a/include/net/ipxlat.h b/include/net/ipxlat.h
index 8f0dade6b061..3932bddb7799 100644
--- a/include/net/ipxlat.h
+++ b/include/net/ipxlat.h
@@ -91,4 +91,70 @@ void ipxlat_config_free_rcu(struct ipxlat_config *cfg);
  */
 int ipxlat_config_validate(const struct ipxlat_config *cfg);
 
+/**
+ * struct ipxlat_pktinfo - per-packet parser state
+ * @l4_off: outer L4 header offset
+ * @payload_off: outer payload offset
+ * @fragh_off: outer IPv6 Fragment Header offset, or 0 if absent
+ * @inner_l3_off: quoted inner L3 offset for ICMP errors
+ * @inner_l4_off: quoted inner L4 offset for ICMP errors
+ * @inner_fragh_off: quoted inner IPv6 Fragment Header offset, or 0
+ * @l3_hdr_len: outer L3 header length including extension headers
+ * @l4_proto: outer L4 protocol (or nexthdr for IPv6)
+ * @inner_l4_proto: quoted inner L4 protocol
+ * @is_icmp_err: packet is ICMP error and carries quoted inner packet
+ * @saddr6: translated outer IPv6 source address for 4->6
+ * @daddr6: translated outer IPv6 destination address for 4->6
+ * @inner_saddr6: translated quoted IPv6 source address for ICMP 4->6
+ * @inner_daddr6: translated quoted IPv6 destination address for ICMP 4->6
+ * @saddr4: translated outer IPv4 source address for 6->4
+ * @daddr4: translated outer IPv4 destination address for 6->4
+ * @inner_saddr4: translated quoted IPv4 source address for ICMP 6->4
+ * @inner_daddr4: translated quoted IPv4 destination address for ICMP 6->4
+ * @emit_icmp_err: datapath must emit translator-generated ICMP on drop
+ * @pending_icmp_err: ICMP type/code/info cached for deferred emission
+ * @pending_icmp_err.type: ICMP type to emit
+ * @pending_icmp_err.code: ICMP code to emit
+ * @pending_icmp_err.info: ICMP auxiliary info (e.g. pointer/MTU)
+ *
+ * The IPv6 and IPv4 address fields share storage, since each direction only
+ * fills the ones of its target family.
+ *
+ * Harnesses provide this state, typically on the stack, and pass it unchanged
+ * from ipxlat_prepare to ipxlat_translate and ipxlat_emit_icmp_error. Its
+ * contents are private to the engine.
+ */
+struct ipxlat_pktinfo {
+	u16 l4_off;
+	u16 payload_off;
+	u16 fragh_off;
+	u16 inner_l3_off;
+	u16 inner_l4_off;
+	u16 inner_fragh_off;
+	u16 l3_hdr_len;
+	u8 l4_proto;
+	u8 inner_l4_proto;
+	bool is_icmp_err;
+	union {
+		struct {
+			struct in6_addr saddr6;
+			struct in6_addr daddr6;
+			struct in6_addr inner_saddr6;
+			struct in6_addr inner_daddr6;
+		};
+		struct {
+			__be32 saddr4;
+			__be32 daddr4;
+			__be32 inner_saddr4;
+			__be32 inner_daddr4;
+		};
+	};
+	bool emit_icmp_err;
+	struct {
+		u8 type;
+		u8 code;
+		u32 info;
+	} pending_icmp_err;
+};
+
 #endif /* _NET_IPXLAT_H_ */
diff --git a/net/ipxlat/packet.h b/net/ipxlat/packet.h
new file mode 100644
index 000000000000..1e95e31dcf2e
--- /dev/null
+++ b/net/ipxlat/packet.h
@@ -0,0 +1,198 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*  IPXLAT - Stateless IP/ICMP Translation (SIIT) engine
+ *
+ *  Copyright (C) 2024- Alberto Leiva Popper <ydahhrk@gmail.com>
+ *  Copyright (C) 2026- Mandelbit SRL
+ *  Copyright (C) 2026- Daniel Gröber <dxld@darkboxed.org>
+ *
+ *  Author:	Alberto Leiva Popper <ydahhrk@gmail.com>
+ *		Antonio Quartulli <antonio@mandelbit.com>
+ *		Daniel Gröber <dxld@darkboxed.org>
+ *		Ralf Lici <ralf@mandelbit.com>
+ */
+
+#ifndef _NET_IPXLAT_PACKET_H_
+#define _NET_IPXLAT_PACKET_H_
+
+#include <net/ip.h>
+#include <net/ipv6.h>
+
+#include <net/ipxlat.h>
+
+/* bytes from the transport header to the end of the packet */
+static inline unsigned int ipxlat_skb_l4_len(const struct sk_buff *skb)
+{
+	return skb->len - skb_transport_offset(skb);
+}
+
+/* return the L4 length of one segment rather than the GSO aggregate */
+static inline unsigned int
+ipxlat_skb_l4_seg_len(const struct sk_buff *skb,
+		      const struct ipxlat_pktinfo *pi)
+{
+	const struct skb_shared_info *shinfo;
+
+	if (skb_is_gso(skb)) {
+		shinfo = skb_shinfo(skb);
+		/* legacy UFO's gso_size already includes the UDP header */
+		if (shinfo->gso_type & SKB_GSO_UDP)
+			return shinfo->gso_size;
+
+		/* TCP and UDP-L4 GSO sizes describe payload bytes only */
+		return pi->payload_off - pi->l4_off + shinfo->gso_size;
+	}
+	return skb->len - pi->l4_off;
+}
+
+/* the Traffic Class straddles the priority and flow label fields */
+static inline u8 ipxlat_get_ipv6_tclass(const struct ipv6hdr *hdr)
+{
+	return (hdr->priority << 4) | (hdr->flow_lbl[0] >> 4);
+}
+
+/* fragment offsets in bytes */
+static inline u16 ipxlat_get_frag6_offset(const struct frag_hdr *hdr)
+{
+	return be16_to_cpu(hdr->frag_off) & IP6_OFFSET;
+}
+
+static inline u16 ipxlat_get_frag4_offset(const struct iphdr *hdr)
+{
+	return (be16_to_cpu(hdr->frag_off) & IP_OFFSET) << 3;
+}
+
+/* an unfragmented packet counts as its own first fragment */
+static inline bool ipxlat_is_first_frag6(const struct frag_hdr *hdr)
+{
+	return !hdr || ipxlat_get_frag6_offset(hdr) == 0;
+}
+
+static inline bool ipxlat_is_first_frag4(const struct iphdr *hdr)
+{
+	return !(hdr->frag_off & htons(IP_OFFSET));
+}
+
+/**
+ * ipxlat_replace_l3 - replace an outer or quoted L3 header in place
+ * @skb: packet containing the L3 header
+ * @old_l3_end: current offset immediately after the L3 header
+ * @new_l3_end: desired offset immediately after the L3 header
+ * @transport_off: transport header offset after replacement
+ *
+ * The caller must provide valid offsets and enough headroom. Bytes following
+ * @old_l3_end remain unchanged, and the network header is reset to @skb->data.
+ */
+static inline void ipxlat_replace_l3(struct sk_buff *skb,
+				     unsigned int old_l3_end,
+				     unsigned int new_l3_end,
+				     unsigned int transport_off)
+{
+	skb_pull(skb, old_l3_end);
+	skb_push(skb, new_l3_end);
+	skb_reset_network_header(skb);
+	skb_set_transport_header(skb, transport_off);
+}
+
+/**
+ * ipxlat_pktinfo_rebase_offsets - shift cached offsets after skb relayout
+ * @pi: parsed packet metadata
+ * @delta: signed byte delta applied to cached offsets
+ *
+ * All cached absolute offsets include the old outer L3 length. Apply the same
+ * delta to keep them pointing at the same logical fields after replacement.
+ */
+static inline void ipxlat_pktinfo_rebase_offsets(struct ipxlat_pktinfo *pi,
+						 int delta)
+{
+	pi->l4_off += delta;
+	pi->payload_off += delta;
+
+	if (unlikely(pi->is_icmp_err)) {
+		pi->inner_l3_off += delta;
+		pi->inner_l4_off += delta;
+
+		if (pi->inner_fragh_off)
+			pi->inner_fragh_off += delta;
+	}
+}
+
+#ifdef CONFIG_DEBUG_NET
+/**
+ * ipxlat_pktinfo_offsets_valid - validate offset order and bounds
+ * @pi: parsed packet metadata
+ *
+ * Checks that L4 precedes payload, quoted L3 follows the outer payload and a
+ * quoted Fragment Header lies inside the quoted L3 area before quoted L4.
+ *
+ * Return: true if cached offsets are internally consistent.
+ */
+static inline bool ipxlat_pktinfo_offsets_valid(const struct ipxlat_pktinfo *pi)
+{
+	if (unlikely(pi->payload_off < pi->l4_off))
+		return false;
+
+	if (pi->is_icmp_err) {
+		if (unlikely(pi->inner_l3_off < pi->payload_off))
+			return false;
+		if (unlikely(pi->inner_l4_off < pi->inner_l3_off))
+			return false;
+		if (unlikely(pi->inner_fragh_off &&
+			     pi->inner_fragh_off < pi->inner_l3_off))
+			return false;
+		if (unlikely(pi->inner_fragh_off &&
+			     pi->inner_fragh_off >= pi->inner_l4_off))
+			return false;
+	}
+
+	return true;
+}
+#else
+static inline bool ipxlat_pktinfo_offsets_valid(const struct ipxlat_pktinfo *pi)
+{
+	return true;
+}
+#endif
+
+/**
+ * ipxlat_mark_icmp_drop - record an ICMP error for a dropped packet
+ * @pi: parser state of the dropped packet
+ * @type: ICMP or ICMPv6 type
+ * @code: ICMP or ICMPv6 code
+ * @info: ICMP or ICMPv6 auxiliary information
+ */
+static inline void ipxlat_mark_icmp_drop(struct ipxlat_pktinfo *pi, u8 type,
+					 u8 code, u32 info)
+{
+	pi->emit_icmp_err = true;
+	pi->pending_icmp_err.type = type;
+	pi->pending_icmp_err.code = code;
+	pi->pending_icmp_err.info = info;
+}
+
+/**
+ * ipxlat_v4_validate_skb - validate and summarize an IPv4 packet
+ * @skb: packet to validate
+ * @pi: parser state to fill in
+ *
+ * Ensures required headers are present and consistent, populates
+ * &struct ipxlat_pktinfo for subsequent 4->6 translation, and may mark a
+ * translator-generated ICMP action on failure paths.
+ *
+ * Return: 0 on success, negative errno on validation failure.
+ */
+int ipxlat_v4_validate_skb(struct sk_buff *skb, struct ipxlat_pktinfo *pi);
+
+/**
+ * ipxlat_v6_validate_skb - validate and summarize an IPv6 packet
+ * @skb: packet to validate
+ * @pi: parser state to fill in
+ *
+ * Ensures required headers are present and consistent, populates
+ * &struct ipxlat_pktinfo for subsequent 6->4 translation, and may mark a
+ * translator-generated ICMP action on failure paths.
+ *
+ * Return: 0 on success, negative errno on validation failure.
+ */
+int ipxlat_v6_validate_skb(struct sk_buff *skb, struct ipxlat_pktinfo *pi);
+
+#endif /* _NET_IPXLAT_PACKET_H_ */
-- 
2.56.1

