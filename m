Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636038;
	b=ppgSnp/Ww9WgQcCWSiekVGOT5nicD3daXJl8RTdxRYIh/3DG7x69UhH38ToxPuFW/Sbm
	 Z6SsCuFhqxSwBwAq5QnJM+Jk/w5TJ5Ts8DjSFyG3/uYatMiwyApiH4UjHjfjGSH3gyXwu
	 mCHVH0Lqi+acQ32C9vy0It0zS+9SY8t1kyxU47uN8rq4PjDGV/7CZPdZVCzFahKpC7s80
	 1o0t8M63mUUpY67PspN7aOMZtQyig3fjS+7k3i5P78RUSZiTwoZLVrgn6nq6MqTSx8NKF
	 F2/y5aMspnOD+wLGm4qapQSEHqOKLmN5gwp48g3XjfCyFpfQSZsaxg36FqBOcbG6Vlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636038;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Z69gCE/m8D2eRH88NvRM0W0rUhqrVFX/8B4QIIQzX7k=;
	b=ndbNypqIu0QAqIfqZVWk80hGbVYWeszXCkhQYuVJI1J6HNAw4IfPr87bxDnPTYMrvlHU
	 gkIrwhpJAvYQKSOddTBTmryb1Ked+1TeGuDpxOI7hF74nxZxVREKq5S6iVY9Uj9erGelR
	 AIDo/kULYwixZuN/yB8722GiVKISiGAsB7x1EXMtUJJZpfCWRfj2W8mffjE60YZw2RGs1
	 6wpV13/RTGcNBPCocE9XVbYlRG3gFi/Rh9UpbZcfyWK1HzbnwkJGAEGnDX4NIdb11D0s+
	 vQQcHRcV4j4VcWUJNr3COxfShyqm+KDguHRI24f4iCmoDiDJzAwAsQIw29+B3KomMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="wH/WHehs";
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4688D60A2618;
	Mon,  7 Dec 2026 09:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4688D60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wH/WHehs
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jjcNr3SzlzNldj;
	Mon, 07 Dec 2026 10:33:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z69gCE/m8D2eRH88NvRM0W0rUhqrVFX/8B4QIIQzX7k=;
	b=wH/WHehsd/4TeE3nwq5MNjdOtGaR69rh9fZ3BSo3CkDfPFGAcJdiKzJGaLOSiyIHZSjOsV
	Pm4OZzXyA2ENmMErNGtpQbJGG+OtUfANEy78a5kmbiluqQGNDUaCRaxAWrg4BbFCSnKNVk
	zMUKDttRaF8t3e1wDuzyGEKMCvfpgZVmF73Rk4hxHBTIdnQ8m3Q56NKV48Z9v+oFnZ1sve
	F/gh5nBFXKQzDydMaJjJyKJRrktmCHXlHPj9wZ+9reW/jmmMkdcCnmXjoz5LaJdRX+bsi9
	oCPGXNxuAcBw9+kSUbhoDKsf5zSSCfQfKP6C1O/aBtvlK0ylH3o+Z6B07Lw9/g==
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
Subject: [RFC net-next v3 10/15] net: ipxlat: add ICMP informational translation
Date: Mon,  7 Dec 2026 10:33:16 +0100
Message-ID: <41d757b10d861b0c9a9d6dc3e85e50c63d71c66e.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNr3SzlzNldj

Translate ICMP echo requests and replies in both directions, including
incremental conversion of complete checksums and reseeding of partial
checksums.

Decline ICMP errors until quoted-packet translation is available.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/ipxlat/Makefile       |   2 +
 net/ipxlat/core.c         |  15 +++--
 net/ipxlat/icmp.h         |  76 +++++++++++++++++++++++++
 net/ipxlat/icmp_46.c      | 110 ++++++++++++++++++++++++++++++++++++
 net/ipxlat/icmp_64.c      | 116 ++++++++++++++++++++++++++++++++++++++
 net/ipxlat/translate_46.c |   4 ++
 net/ipxlat/translate_64.c |   4 ++
 7 files changed, 323 insertions(+), 4 deletions(-)
 create mode 100644 net/ipxlat/icmp.h
 create mode 100644 net/ipxlat/icmp_46.c
 create mode 100644 net/ipxlat/icmp_64.c

diff --git a/net/ipxlat/Makefile b/net/ipxlat/Makefile
index b0fab158c7b3..2190cad37c7f 100644
--- a/net/ipxlat/Makefile
+++ b/net/ipxlat/Makefile
@@ -12,3 +12,5 @@ ipxlat-objs += packet6.o
 ipxlat-objs += transport.o
 ipxlat-objs += translate_46.o
 ipxlat-objs += translate_64.o
+ipxlat-objs += icmp_46.o
+ipxlat-objs += icmp_64.o
diff --git a/net/ipxlat/core.c b/net/ipxlat/core.c
index 6355893b4b9b..e16f878abfb9 100644
--- a/net/ipxlat/core.c
+++ b/net/ipxlat/core.c
@@ -22,6 +22,7 @@
 #include <net/ipxlat.h>
 #include "address.h"
 #include "packet.h"
+#include "icmp.h"
 #include "translate_46.h"
 #include "translate_64.h"
 
@@ -68,8 +69,11 @@ int ipxlat_prepare(const struct ipxlat_config *cfg, struct sk_buff *skb,
 			return err;
 		}
 
-		if (unlikely(pi->l4_proto == IPPROTO_ICMP))
-			return -EOPNOTSUPP;
+		if (unlikely(pi->l4_proto == IPPROTO_ICMP)) {
+			ret = ipxlat_46_icmp_preflight(cfg, skb, pi);
+			if (ret)
+				return ret;
+		}
 		break;
 	case ETH_P_IPV6:
 		ret = ipxlat_v6_validate_skb(skb, pi);
@@ -90,8 +94,11 @@ int ipxlat_prepare(const struct ipxlat_config *cfg, struct sk_buff *skb,
 			return err;
 		}
 
-		if (unlikely(pi->l4_proto == NEXTHDR_ICMP))
-			return -EOPNOTSUPP;
+		if (unlikely(pi->l4_proto == NEXTHDR_ICMP)) {
+			ret = ipxlat_64_icmp_preflight(cfg, skb, pi);
+			if (ret)
+				return ret;
+		}
 		break;
 	default:
 		return -EOPNOTSUPP;
diff --git a/net/ipxlat/icmp.h b/net/ipxlat/icmp.h
new file mode 100644
index 000000000000..d28dc4dee479
--- /dev/null
+++ b/net/ipxlat/icmp.h
@@ -0,0 +1,76 @@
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
+#ifndef _NET_IPXLAT_ICMP_H_
+#define _NET_IPXLAT_ICMP_H_
+
+#include <linux/ipv6.h>
+
+#include <net/ipxlat.h>
+
+/**
+ * ipxlat_46_icmp_preflight - check whether an ICMPv4 packet is translatable
+ * @cfg: immutable translation configuration
+ * @skb: validated packet carrying ICMPv4
+ * @pi: parser state of @skb
+ *
+ * This check includes quoted endpoints and runs before any packet bytes are
+ * rewritten.
+ *
+ * Return: 0 when translatable or %-EOPNOTSUPP when the packet should be left
+ * in its original representation.
+ */
+int ipxlat_46_icmp_preflight(const struct ipxlat_config *cfg,
+			     struct sk_buff *skb, struct ipxlat_pktinfo *pi);
+
+/**
+ * ipxlat_46_icmp - translate ICMP payload after outer 4->6 L3 rewrite
+ * @skb: packet carrying ICMPv4 transport payload
+ * @pi: parser state of @skb
+ *
+ * Handles both ICMP info translation and ICMP error quoted-inner rewriting.
+ *
+ * Return: 0 on success, negative errno on translation failure.
+ */
+int ipxlat_46_icmp(struct sk_buff *skb, const struct ipxlat_pktinfo *pi);
+
+/**
+ * ipxlat_64_icmp_preflight - check whether an ICMPv6 packet is translatable
+ * @cfg: immutable translation configuration
+ * @skb: validated packet carrying ICMPv6
+ * @pi: parser state of @skb
+ *
+ * This check includes quoted endpoints and runs before any packet bytes are
+ * rewritten.
+ *
+ * Return: 0 when translatable, %-EOPNOTSUPP when the packet should be left in
+ * its original representation, or another negative errno for invalid input.
+ */
+int ipxlat_64_icmp_preflight(const struct ipxlat_config *cfg,
+			     struct sk_buff *skb, struct ipxlat_pktinfo *pi);
+
+/**
+ * ipxlat_64_icmp - translate ICMP payload after outer 6->4 L3 rewrite
+ * @net: namespace owning the IPv4 identification state
+ * @skb: packet carrying ICMPv6 transport payload
+ * @pi: parser state of @skb
+ * @in6: snapshot of original outer IPv6 header
+ *
+ * Handles both ICMP info translation and ICMP error quoted-inner rewriting.
+ *
+ * Return: 0 on success, negative errno on translation failure.
+ */
+int ipxlat_64_icmp(struct net *net, struct sk_buff *skb,
+		   const struct ipxlat_pktinfo *pi, const struct ipv6hdr *in6);
+
+#endif /* _NET_IPXLAT_ICMP_H_ */
diff --git a/net/ipxlat/icmp_46.c b/net/ipxlat/icmp_46.c
new file mode 100644
index 000000000000..8950262756fa
--- /dev/null
+++ b/net/ipxlat/icmp_46.c
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: GPL-2.0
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
+#include <net/ip6_checksum.h>
+
+#include "icmp.h"
+#include "packet.h"
+#include "transport.h"
+
+/* RFC 7915 Section 4.2: only echo request and reply are translated, other
+ * informational messages stay in their original family
+ */
+static int ipxlat_46_icmp_map_info_type_code(const struct icmphdr *in,
+					     struct icmp6hdr *out)
+{
+	switch (in->type) {
+	case ICMP_ECHO:
+		out->icmp6_type = ICMPV6_ECHO_REQUEST;
+		out->icmp6_code = 0;
+		out->icmp6_identifier = in->un.echo.id;
+		out->icmp6_sequence = in->un.echo.sequence;
+		return 0;
+	case ICMP_ECHOREPLY:
+		out->icmp6_type = ICMPV6_ECHO_REPLY;
+		out->icmp6_code = 0;
+		out->icmp6_identifier = in->un.echo.id;
+		out->icmp6_sequence = in->un.echo.sequence;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+int ipxlat_46_icmp_preflight(const struct ipxlat_config *cfg,
+			     struct sk_buff *skb, struct ipxlat_pktinfo *pi)
+{
+	const struct icmphdr *icmp4;
+	struct icmp6hdr mapped = {};
+	int err;
+
+	if (pi->is_icmp_err)
+		return -EOPNOTSUPP;
+
+	icmp4 = (const struct icmphdr *)(skb->data + pi->l4_off);
+	err = ipxlat_46_icmp_map_info_type_code(icmp4, &mapped);
+	return err ? -EOPNOTSUPP : 0;
+}
+
+static __sum16 ipxlat_46_icmp_info_csum(const struct icmphdr *in,
+					const struct icmp6hdr *out,
+					const struct ipv6hdr *out_ip6,
+					unsigned int l4_len)
+{
+	struct icmp6hdr icmp6_zero = *out;
+	struct icmphdr icmp4_zero = *in;
+	__wsum csum;
+
+	icmp4_zero.checksum = 0;
+	icmp6_zero.icmp6_cksum = 0;
+	csum = ~csum_unfold(in->checksum);
+	csum = csum_sub(csum, csum_partial(&icmp4_zero, sizeof(icmp4_zero), 0));
+	csum = csum_add(csum, csum_partial(&icmp6_zero, sizeof(icmp6_zero), 0));
+	return csum_ipv6_magic(&out_ip6->saddr, &out_ip6->daddr, l4_len,
+			       IPPROTO_ICMPV6, csum);
+}
+
+static int ipxlat_46_icmp_info_outer(struct sk_buff *skb)
+{
+	const struct icmphdr icmp4 = *icmp_hdr(skb);
+	const struct ipv6hdr *ip6 = ipv6_hdr(skb);
+	struct icmp6hdr *icmp6 = icmp6_hdr(skb);
+	unsigned int l4_len;
+	int err;
+
+	err = ipxlat_46_icmp_map_info_type_code(&icmp4, icmp6);
+	if (unlikely(err))
+		return err;
+
+	l4_len = ipxlat_skb_l4_len(skb);
+	if (skb->ip_summed == CHECKSUM_PARTIAL) {
+		icmp6->icmp6_cksum = ~csum_ipv6_magic(&ip6->saddr, &ip6->daddr,
+						      l4_len, IPPROTO_ICMPV6,
+						      0);
+		return ipxlat_set_partial_csum(skb, offsetof(struct icmp6hdr,
+							     icmp6_cksum));
+	}
+
+	icmp6->icmp6_cksum = ipxlat_46_icmp_info_csum(&icmp4, icmp6, ip6,
+						      l4_len);
+	skb->ip_summed = CHECKSUM_NONE;
+	return 0;
+}
+
+int ipxlat_46_icmp(struct sk_buff *skb, const struct ipxlat_pktinfo *pi)
+{
+	if (unlikely(pi->is_icmp_err))
+		return -EINVAL;
+
+	return ipxlat_46_icmp_info_outer(skb);
+}
diff --git a/net/ipxlat/icmp_64.c b/net/ipxlat/icmp_64.c
new file mode 100644
index 000000000000..27334ffd16d1
--- /dev/null
+++ b/net/ipxlat/icmp_64.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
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
+#include <net/ip6_checksum.h>
+
+#include "icmp.h"
+#include "packet.h"
+#include "transport.h"
+
+/* RFC 7915 Section 5.2: only echo request and reply are translated, other
+ * informational messages such as Neighbor Discovery stay in IPv6
+ */
+static int ipxlat_64_icmp_map_info_type_code(const struct icmp6hdr *in,
+					     struct icmphdr *out)
+{
+	switch (in->icmp6_type) {
+	case ICMPV6_ECHO_REQUEST:
+		out->type = ICMP_ECHO;
+		out->code = 0;
+		out->un.echo.id = in->icmp6_identifier;
+		out->un.echo.sequence = in->icmp6_sequence;
+		return 0;
+	case ICMPV6_ECHO_REPLY:
+		out->type = ICMP_ECHOREPLY;
+		out->code = 0;
+		out->un.echo.id = in->icmp6_identifier;
+		out->un.echo.sequence = in->icmp6_sequence;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static __sum16 ipxlat_64_icmp_info_csum(const struct icmp6hdr *in,
+					const struct icmphdr *out,
+					const struct ipv6hdr *in_ip6,
+					unsigned int l4_len)
+{
+	struct icmp6hdr icmp6_zero = *in;
+	struct icmphdr icmp4_zero = *out;
+	__wsum csum, pseudo_csum;
+
+	icmp6_zero.icmp6_cksum = 0;
+	icmp4_zero.checksum = 0;
+
+	csum = ~csum_unfold(in->icmp6_cksum);
+	pseudo_csum = ~csum_unfold(csum_ipv6_magic(&in_ip6->saddr,
+						   &in_ip6->daddr, l4_len,
+						   NEXTHDR_ICMP, 0));
+	csum = csum_sub(csum, pseudo_csum);
+	csum = csum_sub(csum, csum_partial(&icmp6_zero, sizeof(icmp6_zero), 0));
+	csum = csum_add(csum, csum_partial(&icmp4_zero, sizeof(icmp4_zero), 0));
+	return csum_fold(csum);
+}
+
+static int ipxlat_64_icmp_info_outer(struct sk_buff *skb,
+				     const struct ipv6hdr *in_ip6)
+{
+	const struct icmp6hdr icmp6 = *icmp6_hdr(skb);
+	struct icmphdr *icmp4 = icmp_hdr(skb);
+	unsigned int l4_len;
+	int err;
+
+	err = ipxlat_64_icmp_map_info_type_code(&icmp6, icmp4);
+	if (unlikely(err))
+		return err;
+
+	if (skb->ip_summed == CHECKSUM_PARTIAL) {
+		/* ICMPv4 has no pseudo-header so discard the IPv6 seed and let
+		 * checksum completion cover the translated ICMPv4 message
+		 */
+		icmp4->checksum = 0;
+		return ipxlat_set_partial_csum(skb, offsetof(struct icmphdr,
+							     checksum));
+	}
+
+	l4_len = ipxlat_skb_l4_len(skb);
+	icmp4->checksum = ipxlat_64_icmp_info_csum(&icmp6, icmp4, in_ip6,
+						   l4_len);
+	skb->ip_summed = CHECKSUM_NONE;
+	return 0;
+}
+
+int ipxlat_64_icmp_preflight(const struct ipxlat_config *cfg,
+			     struct sk_buff *skb, struct ipxlat_pktinfo *pi)
+{
+	const struct icmp6hdr *icmp6;
+	struct icmphdr mapped = {};
+	int err;
+
+	if (pi->is_icmp_err)
+		return -EOPNOTSUPP;
+
+	icmp6 = (const struct icmp6hdr *)(skb->data + pi->l4_off);
+	err = ipxlat_64_icmp_map_info_type_code(icmp6, &mapped);
+	return err ? -EOPNOTSUPP : 0;
+}
+
+int ipxlat_64_icmp(struct net *net, struct sk_buff *skb,
+		   const struct ipxlat_pktinfo *pi, const struct ipv6hdr *in6)
+{
+	if (unlikely(pi->is_icmp_err))
+		return -EINVAL;
+
+	return ipxlat_64_icmp_info_outer(skb, in6);
+}
diff --git a/net/ipxlat/translate_46.c b/net/ipxlat/translate_46.c
index 59310507a2ab..20c371788006 100644
--- a/net/ipxlat/translate_46.c
+++ b/net/ipxlat/translate_46.c
@@ -18,6 +18,7 @@
 #include <net/ipxlat.h>
 
 #include "address.h"
+#include "icmp.h"
 #include "packet.h"
 #include "transport.h"
 #include "translate_46.h"
@@ -196,6 +197,9 @@ int ipxlat_46_translate(struct sk_buff *skb, struct ipxlat_pktinfo *pi)
 	case IPPROTO_UDP:
 		err = ipxlat_46_translate_udp_csum(skb, &outer4);
 		break;
+	case IPPROTO_ICMP:
+		err = ipxlat_46_icmp(skb, pi);
+		break;
 	default:
 		err = 0;
 		break;
diff --git a/net/ipxlat/translate_64.c b/net/ipxlat/translate_64.c
index d3ba724b571e..a3bd1efd08aa 100644
--- a/net/ipxlat/translate_64.c
+++ b/net/ipxlat/translate_64.c
@@ -17,6 +17,7 @@
 #include <net/udp.h>
 
 #include "translate_64.h"
+#include "icmp.h"
 #include "packet.h"
 #include "transport.h"
 
@@ -213,6 +214,9 @@ int ipxlat_64_translate(struct net *net, struct sk_buff *skb,
 	case IPPROTO_UDP:
 		err = ipxlat_64_translate_udp_csum(skb, &outer6);
 		break;
+	case IPPROTO_ICMP:
+		err = ipxlat_64_icmp(net, skb, pi, &outer6);
+		break;
 	default:
 		err = 0;
 		break;
-- 
2.56.1

