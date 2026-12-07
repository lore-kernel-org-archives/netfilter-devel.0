Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636035;
	b=Zv3BnADAishOjzImhDqq2l2BzKUnCL0i8krronalxer7MvBueE5hEgO5JEHdDUq1hETr
	 m8PZvJwnk31uZjAAwYDXFjbdwGznV210IJ8jKI4F3YNQRGyA7Ob1dOIyvr6P2JvWpygCZ
	 YQE4sh4XZIQ6VONkNUNgcmywjx3IplbRCzdHF3+C/BD4Ez7jgXfTxhNRIpvOZSjEXTy+B
	 yvPdVS7v2n3eHz08jd3iWrXx/15UU9o34qpScw1BnuKbsp3EfboNLi0lMpGLH//Hy4J3Y
	 jRUNUtKoBsZt9bqJSf1A7qKJudRglzqdUKTYzfapezW/dhzBZjvk9YOWM4UT62xj6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636035;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=MotraIBWnOt2RjCWytXAr1Qvur5Z2IZ61SNgVbA2LB0=;
	b=rWLtyHHJkEyq/wVhrEspZKrdSCt3tbo+QJVVCvCzlZd+Q/BHeny1LjptDE1pr9JdriUV
	 f9RSbZ8Yre+lwap4Cp69wx0G3kJw1eVSM2fha74OvDCoIysXqwNOvZnG8En6j2mboKB/W
	 WHpJYIM8phbzDZnlqwBkpHqocSmjtBs4biCOUJRgIco4xWR50sXdDjaCQWlwhN3l4VmZC
	 F2E38SqRgcGKmDLSVLl252nblygYLuMmE1feU15LAgWnUuJPzeo6i3WqY5mxN+Nt/eSNg
	 MGuuVG5mRQ8NgqvAS01S4Cf8fXU1QLfmrf4lb6eKUDVTwFTZoxIYJA/EW4iF3c57xUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=yRyKjFTC;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F622606A33F;
	Mon,  7 Dec 2026 09:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F622606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=yRyKjFTC
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jjcNp6hKszNl8D;
	Mon, 07 Dec 2026 10:33:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636026;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MotraIBWnOt2RjCWytXAr1Qvur5Z2IZ61SNgVbA2LB0=;
	b=yRyKjFTC8NBRleTotEA/uPaeLKHdoKH/jBiUfoHrbiT5UbViEgYGIfT1sIA0o7g3bXTnSZ
	soQ94NcYpI8s3dHeC6Y3C0xVe+fvTnez8yK0iQg395N8w+GLnBLtK4qe6UPbC0JxXtTNep
	Gsf+E6vrD9VZQDtfq5zM7fM47zCI9R17kf/mIf6nkwz+t2ydFsDU0uOUegJ4spf+NVo/7b
	idpJWp8pmIrjb6h/9X3i5jZ9tidhUsMCMcjJhGZET15UESS2bKcSecRfIJ/RzE/phPWdLT
	4L/GPYdwO00HdbSc3DU7hz8YykN69dDrnMfm5qsmEG2Fs7xDFw3yXniWB49uNg==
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
Subject: [RFC net-next v3 09/15] net: ipxlat: add translation preparation and dispatch
Date: Mon,  7 Dec 2026 10:33:15 +0100
Message-ID: <d6edabe92830c9a26b642e7eacf7fd2582c6daa0.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNp6hKszNl8D

Expose a two-stage engine interface which validates and caches packet
metadata before rewriting.

Preparation tells packets with an unmapped address apart from those
ipxlat does not handle; both may continue unchanged in their original
family. A packet with an unmapped address is handed back even when it
fails validation, so only packets of the translation domain are dropped
as untranslatable and native traffic selected by a broad rule is left to
the stack.

Mark translated DF-clear IPv4 packets so IPv6 output owns any required
fragmentation or refragmentation.

Validation can record the ICMP error RFC 7915 prescribes for a packet it
drops without emitting it. A helper sends that pending error to the
sender while the original headers and the ingress device are still
available.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/ipxlat.h |  58 +++++++++++++
 net/ipxlat/core.c    | 188 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 246 insertions(+)

diff --git a/include/net/ipxlat.h b/include/net/ipxlat.h
index 3932bddb7799..6241e759cc86 100644
--- a/include/net/ipxlat.h
+++ b/include/net/ipxlat.h
@@ -16,6 +16,7 @@
 
 #include <linux/in6.h>
 #include <linux/types.h>
+#include <net/ip.h>
 
 struct ipxlat_prefix4 {
 	__be32 addr;
@@ -157,4 +158,61 @@ struct ipxlat_pktinfo {
 	} pending_icmp_err;
 };
 
+/* ipxlat_prepare result: a GSO aggregate translation cannot keep as one */
+#define IPXLAT_SEGMENT	1
+
+/**
+ * ipxlat_prepare - validate a packet and record its translation metadata
+ * @cfg: validated, immutable translation configuration
+ * @skb: packet to prepare
+ * @pi: parser state to fill in
+ *
+ * The caller must own @skb exclusively. Preparation does not rewrite packet
+ * bytes and leaves @skb->cb alone. On success it sets the transport header
+ * offset. %-ENOENT means an address has no mapping, even if ipxlat could
+ * not have translated the packet, and %-EOPNOTSUPP that ipxlat does not
+ * handle it; either way it may continue unchanged in its original family.
+ * Any other error means the packet must be dropped.
+ *
+ * Return: 0 when @skb is ready for ipxlat_translate, %IPXLAT_SEGMENT when it
+ * is a GSO aggregate without a cross-family GSO mapping, which the caller
+ * must segment and prepare one segment at a time, or a negative errno.
+ */
+int ipxlat_prepare(const struct ipxlat_config *cfg, struct sk_buff *skb,
+		   struct ipxlat_pktinfo *pi);
+
+/**
+ * ipxlat_translate - translate one prepared skb without consuming it
+ * @net: namespace in which translation runs and whose IPv4 ID state is used
+ * @skb: prepared packet to translate
+ * @pi: parser state filled in by ipxlat_prepare
+ *
+ * The caller must provide a non-NULL @net and must not change @skb or @pi
+ * between preparation and translation. Successful translation of a
+ * DF-clear IPv4 packet sets @skb->ignore_df and marks the resulting IPv6
+ * packet as locally owned for target-family fragmentation. A harness which
+ * scrubs the skb must preserve both properties.
+ *
+ * Return: 0 with @skb in the translated representation, or a negative errno
+ * with the packet representation unspecified, in which case the caller must
+ * discard it.
+ */
+int ipxlat_translate(struct net *net, struct sk_buff *skb,
+		     struct ipxlat_pktinfo *pi);
+
+/**
+ * ipxlat_emit_icmp_error - send the error recorded for a dropped packet
+ * @dev: device the packet was received on, NULL if locally originated
+ * @skb: packet with its original-family headers, dropped by the caller after
+ *	this call
+ * @pi: parser state filled in by ipxlat_prepare
+ *
+ * Sends the ICMP or ICMPv6 error preparation recorded, if any, to the remote
+ * sender of @skb. Locally originated packets get no error, their sender
+ * learns about the failure from the failed send instead. IPv6 takes the
+ * ingress interface from @skb->dev, which this helper points at @dev.
+ */
+void ipxlat_emit_icmp_error(struct net_device *dev, struct sk_buff *skb,
+			    const struct ipxlat_pktinfo *pi);
+
 #endif /* _NET_IPXLAT_H_ */
diff --git a/net/ipxlat/core.c b/net/ipxlat/core.c
index 85037446291e..6355893b4b9b 100644
--- a/net/ipxlat/core.c
+++ b/net/ipxlat/core.c
@@ -11,7 +11,195 @@
  *		Ralf Lici <ralf@mandelbit.com>
  */
 
+#include <linux/icmp.h>
+#include <linux/icmpv6.h>
 #include <linux/module.h>
+#include <net/icmp.h>
+#include <net/ip.h>
+#include <net/route.h>
+#include <net/ipv6.h>
+
+#include <net/ipxlat.h>
+#include "address.h"
+#include "packet.h"
+#include "translate_46.h"
+#include "translate_64.h"
+
+#define IPXLAT_GSO_TYPES \
+	(SKB_GSO_TCPV4 | SKB_GSO_TCPV6 | SKB_GSO_DODGY | SKB_GSO_TCP_ECN | \
+	 SKB_GSO_TCP_ACCECN | SKB_GSO_TCP_FIXEDID | SKB_GSO_UDP | \
+	 SKB_GSO_UDP_L4)
+
+int ipxlat_prepare(const struct ipxlat_config *cfg, struct sk_buff *skb,
+		   struct ipxlat_pktinfo *pi)
+{
+	int ret, err;
+
+	DEBUG_NET_WARN_ON_ONCE(skb_shared(skb));
+	memset(pi, 0, sizeof(*pi));
+
+	switch (ntohs(skb->protocol)) {
+	case ETH_P_IP:
+		ret = ipxlat_v4_validate_skb(skb, pi);
+		if (unlikely(ret == -EOPNOTSUPP))
+			return ret;
+
+		/* Only packets whose addresses are mapped belong to the
+		 * translation domain. The others might be native traffic and
+		 * are handed back unchanged, even those ipxlat could not
+		 * translate, so a validation error only drops packets of the
+		 * domain.
+		 */
+		err = ipxlat_46_convert_endpoints(cfg, ip_hdr(skb),
+						  pi->is_icmp_err, &pi->saddr6,
+						  &pi->daddr6);
+		/* endpoints can't be converted: hand it back to the caller */
+		if (unlikely(err == -ENOENT))
+			return err;
+		/* ours but couldn't be validated: drop */
+		if (unlikely(ret))
+			return ret;
+		/* ours but forbidden by RFC 6052, or the translated address is
+		 * one no node may use: drop
+		 */
+		if (unlikely(err)) {
+			ipxlat_mark_icmp_drop(pi, ICMP_DEST_UNREACH,
+					      ICMP_PKT_FILTERED, 0);
+			return err;
+		}
+
+		if (unlikely(pi->l4_proto == IPPROTO_ICMP))
+			return -EOPNOTSUPP;
+		break;
+	case ETH_P_IPV6:
+		ret = ipxlat_v6_validate_skb(skb, pi);
+		if (unlikely(ret == -EOPNOTSUPP))
+			return ret;
+
+		/* as above; native traffic includes Neighbor Discovery */
+		err = ipxlat_64_convert_endpoints(cfg, ipv6_hdr(skb),
+						  pi->is_icmp_err, &pi->saddr4,
+						  &pi->daddr4);
+		if (unlikely(err == -ENOENT))
+			return err;
+		if (unlikely(ret))
+			return ret;
+		if (unlikely(err)) {
+			ipxlat_mark_icmp_drop(pi, ICMPV6_DEST_UNREACH,
+					      ICMPV6_ADM_PROHIBITED, 0);
+			return err;
+		}
+
+		if (unlikely(pi->l4_proto == NEXTHDR_ICMP))
+			return -EOPNOTSUPP;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	skb_set_transport_header(skb, pi->l4_off);
+
+	/* only plain TCP and UDP aggregates have a cross-family GSO mapping;
+	 * tunnel and fraglist ones keep headers translation cannot reach, so
+	 * they are translated one segment at a time
+	 */
+	if (unlikely(skb_is_gso(skb) &&
+		     (skb_shinfo(skb)->gso_type & ~IPXLAT_GSO_TYPES)))
+		return IPXLAT_SEGMENT;
+	return 0;
+}
+EXPORT_SYMBOL_GPL(ipxlat_prepare);
+
+int ipxlat_translate(struct net *net, struct sk_buff *skb,
+		     struct ipxlat_pktinfo *pi)
+{
+	bool frag_source;
+	int ret;
+
+	/* preparation leaves such aggregates to the caller to segment */
+	DEBUG_NET_WARN_ON_ONCE(skb_is_gso(skb) &&
+			       (skb_shinfo(skb)->gso_type & ~IPXLAT_GSO_TYPES));
+
+	switch (ntohs(skb->protocol)) {
+	case ETH_P_IP:
+		frag_source = !(ip_hdr(skb)->frag_off & htons(IP_DF));
+
+		if (pi->l4_proto == IPPROTO_UDP) {
+			/* calculate the csum of a csumless UDP packet */
+			ret = ipxlat_46_prepare_udp_csum(skb, pi);
+			if (unlikely(ret))
+				return ret;
+		}
+
+		ret = ipxlat_46_translate(skb, pi);
+		if (unlikely(ret))
+			return ret;
+
+		/* Record IPv6 fragmentation ownership in the control block.
+		 * DF-clear IPv4 packets may be fragmented by the target route,
+		 * while IP6SKB_FRAG_SOURCE lets reassembly and ip6_fragment
+		 * preserve an existing translated Fragment Header.
+		 */
+		memset(IP6CB(skb), 0, sizeof(*IP6CB(skb)));
+		skb->ignore_df = frag_source;
+		if (frag_source)
+			IP6CB(skb)->flags |= IP6SKB_FRAG_SOURCE;
+		return 0;
+	case ETH_P_IPV6:
+		return ipxlat_64_translate(net, skb, pi);
+	default:
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
+}
+EXPORT_SYMBOL_GPL(ipxlat_translate);
+
+void ipxlat_emit_icmp_error(struct net_device *dev, struct sk_buff *skb,
+			    const struct ipxlat_pktinfo *pi)
+{
+	if (!dev || !pi->emit_icmp_err)
+		return;
+
+	/* A harness may run after NAT, so the offending packet can carry a
+	 * translated source with no route back. The ndo variants address the
+	 * error to the pre-NAT source; conntrack then treats the error as
+	 * related and also restores the quoted packet.
+	 */
+
+	switch (ntohs(skb->protocol)) {
+	case ETH_P_IP:
+		/* __icmp_send requires an input route on the offending packet.
+		 * Rebuild it if the original route was dropped.
+		 */
+		if (!skb_dst(skb)) {
+			const struct iphdr *iph = ip_hdr(skb);
+
+			if (ip_route_input_noref(skb, iph->daddr, iph->saddr,
+						 ip4h_dscp(iph), dev))
+				return;
+		}
+		icmp_ndo_send(skb, pi->pending_icmp_err.type,
+			      pi->pending_icmp_err.code,
+			      htonl(pi->pending_icmp_err.info));
+		break;
+	case ETH_P_IPV6:
+		/* icmp6_send takes the offending packet's ingress interface
+		 * from skb->dev: its namespace, the check whether the packet
+		 * was addressed to us, link-local scope, l3mdev and the
+		 * per-device counters. After routing skb->dev is the egress
+		 * device, and the caller drops the packet right after.
+		 */
+		skb->dev = dev;
+		icmpv6_ndo_send(skb, pi->pending_icmp_err.type,
+				pi->pending_icmp_err.code,
+				pi->pending_icmp_err.info);
+		break;
+	default:
+		DEBUG_NET_WARN_ON_ONCE(1);
+		break;
+	}
+}
+EXPORT_SYMBOL_GPL(ipxlat_emit_icmp_error);
 
 MODULE_DESCRIPTION("IPv6<>IPv4 stateless translation engine (SIIT)");
 MODULE_LICENSE("GPL");
-- 
2.56.1

