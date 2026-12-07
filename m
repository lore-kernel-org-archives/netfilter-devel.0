Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636023;
	b=rzmsvc3LmmE1w9XpnYyByk8hO6RqvtnlcSiF7PcpwmeB7XoACOdfSyNCkt+JRPHWc3oc
	 boyzGdGpYgvTYhwNuv2rHFAkBtJj/U7mGekn1TnF0nb+hY2p8XRQsO5/cglDh+bHtZYAS
	 27aYyI0XjuAuHvB7/tv8rntZdxf44pnrp03s/xKErby9fqDfd49fORao727c8qhu2VNW8
	 +jlGZ+AQ66/QvkmpqmJLiGbgUt9DHycQjTOg1NmUKT7Vz2fAAsbo2kWnniWFpWzarzEKU
	 4NrwuGMexPE/dsEmgq6+y+v6aOZikMgvS/CaVl68mwL6swHT7n6hCH6V8M5TgON5EXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636023;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=zJS4uythL47WGbZRUGtgICwcdBvckjcKgc5AFVvxF10=;
	b=yjRk5nIW1f3v0VWi1FenIfRvm+xMLLee7TBYlwEG2Ns0Zf4rK7ahMfxo7dTahBUfpQ4f
	 QvMlZbiKbymYgAmUeMoG1XX5eIYeOTY2LaqOjyjd+gD4IZAbO1dA7dDhyG95RTwC7kva/
	 SuikmK0dYpqEnQwVB6t76YqJjcOaeQCdTB67yQ0jduLGMl3TNS0BR6vZ7rhSXFVRQW/ZD
	 TIbiLC/fcwCn2KASpQH6E7bnndye68C49Kq7R/P0uIKksvbZkFicmJAEdvFR03faCxJmf
	 Jufz8Q2zKNBPc0rOT/Iw6n5ZvzEnTwhGxJqJpNdHzGuWZO98xrYJIkGPONiNuRXodJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hcq+MmWr;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E13606A68A;
	Mon,  7 Dec 2026 09:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E13606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=hcq+MmWr
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jjcNf6mw7zFpYL;
	Mon, 07 Dec 2026 10:33:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zJS4uythL47WGbZRUGtgICwcdBvckjcKgc5AFVvxF10=;
	b=hcq+MmWre6WwImxV66xUbH7nZeGmwiOU7WSnYBJN1o51YWFBuNOxo2M/6S1V63mw6OKyoj
	vjTr83qvt5UDM9cnKJsDbdrWnRjVkYkJbH27Rbywxkma85JdYnOUUm/jarck+ViOUYjmvx
	xU6kS+neyC+NqbHPtGqaKfQt4iJu5CgZy5IGb7y71IAeB4uAGzzXCZWz+8uj5Q1dSd5Ghp
	zEjjVxAfQV/al+wG+f+TX3qmxLtxYZT1Km3QBoMBpiO5aqs/GbNnEAsZx3gCGHLf1R4Uzt
	ysK6eWj1tlDxARR+JBiGe3gOyMgwNuE5jgAvrc/19WLi80aI786V89AplSf7zw==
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
Subject: [RFC net-next v3 04/15] net: ipxlat: add configuration model and address translation
Date: Mon,  7 Dec 2026 10:33:10 +0100
Message-ID: <803539d66ef224943f95ded188464a46cb64510f.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNf6mw7zFpYL

Add the reusable ipxlat module and its immutable configuration: an
optional RFC 6052 prefix and a table of RFC 7757 explicit address
mappings, allocated and freed by the engine, with a validation helper.
Attachment-specific configuration is intentionally left for a later
patch.

The engine has no Kconfig prompt of its own. Attachment points that
drive it select it.

Translate each endpoint through the matching EAM with the longest
prefix, falling back to the RFC 6052 prefix if there is one. Permit the
RFC 7915 dummy IPv4 source only for otherwise unmappable ICMPv6 errors.

Refuse non-global IPv4 addresses with the Well-Known Prefix, as RFC 6052
Section 3.1 requires, with a distinct error so that callers drop such
packets instead of handing them back to the stack. The same error
refuses a mapping that would produce an address no node may use as a
unicast endpoint, such as a loopback or multicast address, which packet
validation refuses on input too. An endpoint without a mapping takes
precedence, since such a packet is not translated at all.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/ipxlat.h |  94 ++++++++++++
 net/Kconfig          |   1 +
 net/Makefile         |   1 +
 net/ipxlat/Kconfig   |  12 ++
 net/ipxlat/Makefile  |   9 ++
 net/ipxlat/address.c | 335 +++++++++++++++++++++++++++++++++++++++++++
 net/ipxlat/address.h |  98 +++++++++++++
 net/ipxlat/config.c  | 145 +++++++++++++++++++
 net/ipxlat/core.c    |  17 +++
 9 files changed, 712 insertions(+)
 create mode 100644 include/net/ipxlat.h
 create mode 100644 net/ipxlat/Kconfig
 create mode 100644 net/ipxlat/Makefile
 create mode 100644 net/ipxlat/address.c
 create mode 100644 net/ipxlat/address.h
 create mode 100644 net/ipxlat/config.c
 create mode 100644 net/ipxlat/core.c

diff --git a/include/net/ipxlat.h b/include/net/ipxlat.h
new file mode 100644
index 000000000000..8f0dade6b061
--- /dev/null
+++ b/include/net/ipxlat.h
@@ -0,0 +1,94 @@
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
+#ifndef _NET_IPXLAT_H_
+#define _NET_IPXLAT_H_
+
+#include <linux/in6.h>
+#include <linux/types.h>
+
+struct ipxlat_prefix4 {
+	__be32 addr;
+	u8 len;
+};
+
+struct ipxlat_prefix6 {
+	struct in6_addr addr;
+	u8 len;
+};
+
+struct ipxlat_eam {
+	struct ipxlat_prefix4 prefix4;
+	struct ipxlat_prefix6 prefix6;
+};
+
+/**
+ * struct ipxlat_config - immutable translation configuration
+ * @rcu: frees a configuration a harness replaced once its readers are done
+ * @has_pref64: whether @pref64 is present
+ * @pref64: RFC 6052 prefix for addresses not covered by an EAM
+ * @eam_count: number of entries in @eams
+ * @eams: RFC 7757 explicit address mappings
+ *
+ * An address matching several EAMs uses the one with the longest prefix in
+ * the address's family. An address matching no EAM uses the RFC 6052 prefix,
+ * or cannot be translated when there is none.
+ */
+struct ipxlat_config {
+	struct rcu_head rcu;
+	bool has_pref64;
+	struct ipxlat_prefix6 pref64;
+	u32 eam_count;
+	struct ipxlat_eam eams[] __counted_by(eam_count);
+};
+
+/**
+ * ipxlat_config_alloc - allocate a configuration
+ * @eam_count: number of EAM entries to make room for
+ * @gfp: allocation flags
+ *
+ * The caller fills in the configuration, validates it with
+ * ipxlat_config_validate and releases it with ipxlat_config_free.
+ *
+ * Return: a zeroed configuration with @eam_count set, or NULL.
+ */
+struct ipxlat_config *ipxlat_config_alloc(u32 eam_count, gfp_t gfp);
+
+/**
+ * ipxlat_config_free - release a configuration
+ * @cfg: configuration from ipxlat_config_alloc, or NULL
+ */
+void ipxlat_config_free(struct ipxlat_config *cfg);
+
+/**
+ * ipxlat_config_free_rcu - release a configuration once its readers are done
+ * @cfg: configuration from ipxlat_config_alloc, or NULL
+ *
+ * For a configuration a harness has replaced while packets may still be
+ * translated with it.
+ */
+void ipxlat_config_free_rcu(struct ipxlat_config *cfg);
+
+/**
+ * ipxlat_config_validate - validate a complete translation configuration
+ * @cfg: configuration to validate
+ *
+ * At least one mapping must be present. Prefixes must be canonical, each
+ * EAM's IPv6 prefix must provide enough host bits for its IPv4 prefix, and no
+ * two EAMs may share an IPv4 or an IPv6 prefix.
+ *
+ * Return: 0 when valid, otherwise a negative errno.
+ */
+int ipxlat_config_validate(const struct ipxlat_config *cfg);
+
+#endif /* _NET_IPXLAT_H_ */
diff --git a/net/Kconfig b/net/Kconfig
index 102c7daeb9fc..4650150df822 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -135,6 +135,7 @@ config INET
 if INET
 source "net/ipv4/Kconfig"
 source "net/ipv6/Kconfig"
+source "net/ipxlat/Kconfig"
 source "net/netlabel/Kconfig"
 source "net/mptcp/Kconfig"
 
diff --git a/net/Makefile b/net/Makefile
index e2b25ede017d..1dcca422905f 100644
--- a/net/Makefile
+++ b/net/Makefile
@@ -20,6 +20,7 @@ obj-$(CONFIG_XFRM)		+= xfrm/
 obj-$(CONFIG_UNIX)		+= unix/
 obj-$(CONFIG_INET_PSP)		+= psp/
 obj-y				+= ipv6/
+obj-$(CONFIG_NET_IPXLAT)	+= ipxlat/
 obj-$(CONFIG_PACKET)		+= packet/
 obj-$(CONFIG_NET_KEY)		+= key/
 obj-$(CONFIG_BRIDGE)		+= bridge/
diff --git a/net/ipxlat/Kconfig b/net/ipxlat/Kconfig
new file mode 100644
index 000000000000..6c891efaec33
--- /dev/null
+++ b/net/ipxlat/Kconfig
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# IPXLAT - Stateless IP/ICMP Translation (SIIT)
+#
+
+# Reusable stateless IP/ICMP packet translation engine implementing RFC 7915,
+# a building block for IPv6-only and IPv6-mostly networks such as NAT64,
+# SIIT-DC and 464XLAT deployments. It has no prompt: attachment points that
+# drive it select it.
+config NET_IPXLAT
+	tristate
+	depends on IPV6
diff --git a/net/ipxlat/Makefile b/net/ipxlat/Makefile
new file mode 100644
index 000000000000..013c338a2576
--- /dev/null
+++ b/net/ipxlat/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# IPXLAT - Stateless IP/ICMP Translation (SIIT) engine
+
+obj-$(CONFIG_NET_IPXLAT) += ipxlat.o
+
+ipxlat-objs += config.o
+ipxlat-objs += core.o
+ipxlat-objs += address.o
diff --git a/net/ipxlat/address.c b/net/ipxlat/address.c
new file mode 100644
index 000000000000..711a7edb1137
--- /dev/null
+++ b/net/ipxlat/address.c
@@ -0,0 +1,335 @@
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
+#include <linux/errno.h>
+#include <linux/inetdevice.h>
+#include <linux/kernel.h>
+
+#include "address.h"
+
+static bool ipxlat_prefix4_contains(const struct ipxlat_prefix4 *prefix,
+				    __be32 addr)
+{
+	return (addr & inet_make_mask(prefix->len)) == prefix->addr;
+}
+
+static bool ipxlat_prefix6_contains(const struct ipxlat_prefix6 *prefix,
+				    const struct in6_addr *addr)
+{
+	return ipv6_prefix_equal(&prefix->addr, addr, prefix->len);
+}
+
+/* IPv4 addresses which are not global, as RFC 6052 Section 3.1 requires for
+ * the Well-Known Prefix, following the IANA IPv4 Special-Purpose Address
+ * Registry. 192.0.0.0/24 is deliberately not listed: it holds the RFC 7600
+ * dummy address other translators source ICMP errors from and the RFC 7335
+ * block CLATs use.
+ */
+static bool ipxlat_v4_is_global(__be32 addr4)
+{
+	return !(ipv4_is_zeronet(addr4) || ipv4_is_private_10(addr4) ||
+		 /* RFC 6598 shared address space, 100.64.0.0/10 */
+		 (addr4 & htonl(0xffc00000)) == htonl(0x64400000) ||
+		 ipv4_is_loopback(addr4) || ipv4_is_linklocal_169(addr4) ||
+		 ipv4_is_private_172(addr4) || ipv4_is_test_192(addr4) ||
+		 ipv4_is_private_192(addr4) || ipv4_is_test_198(addr4) ||
+		 /* RFC 5737 TEST-NET-2 and TEST-NET-3 */
+		 (addr4 & htonl(0xffffff00)) == htonl(0xc6336400) ||
+		 (addr4 & htonl(0xffffff00)) == htonl(0xcb007100) ||
+		 ipv4_is_multicast(addr4) ||
+		 /* reserved 240.0.0.0/4, limited broadcast included */
+		 (addr4 & htonl(0xf0000000)) == htonl(0xf0000000));
+}
+
+/* RFC 6052 Section 2.1 Well-Known Prefix, 64:ff9b::/96 */
+static const struct in6_addr ipxlat_wkp = {
+	.s6_addr = { 0x00, 0x64, 0xff, 0x9b },
+};
+
+/* RFC 6052 Section 3.1: the Well-Known Prefix must only represent global
+ * IPv4 addresses, and translators must drop packets which use it for others
+ */
+static bool ipxlat_rfc6052_allowed(const struct ipxlat_prefix6 *prefix,
+				   __be32 addr4)
+{
+	return prefix->len != 96 ||
+	       !ipv6_addr_equal(&prefix->addr, &ipxlat_wkp) ||
+	       ipxlat_v4_is_global(addr4);
+}
+
+static void ipxlat_rfc6052_46_embed(__be32 addr4, struct in6_addr *dst,
+				    unsigned int q1, unsigned int q2,
+				    unsigned int q3, unsigned int q4)
+{
+	const u32 src = ntohl(addr4);
+
+	dst->s6_addr[q1] = src >> 24;
+	dst->s6_addr[q2] = src >> 16;
+	dst->s6_addr[q3] = src >> 8;
+	dst->s6_addr[q4] = src;
+}
+
+/* RFC 6052 Section 2.2 embeds the IPv4 address right after the prefix, around
+ * the reserved "u" octet, and leaves the remaining suffix zero
+ */
+static int ipxlat_rfc6052_46(const struct ipxlat_prefix6 *pref64,
+			     __be32 addr4, struct in6_addr *addr6)
+{
+	if (!ipxlat_rfc6052_allowed(pref64, addr4))
+		return -EPERM;
+
+	*addr6 = pref64->addr;
+
+	/* always skip the 9th (idx 8) byte which is the reserved "u" octet */
+	switch (pref64->len) {
+	case 96:
+		addr6->s6_addr32[3] = addr4;
+		break;
+	case 64:
+		ipxlat_rfc6052_46_embed(addr4, addr6, 9, 10, 11, 12);
+		break;
+	case 56:
+		ipxlat_rfc6052_46_embed(addr4, addr6, 7, 9, 10, 11);
+		break;
+	case 48:
+		ipxlat_rfc6052_46_embed(addr4, addr6, 6, 7, 9, 10);
+		break;
+	case 40:
+		ipxlat_rfc6052_46_embed(addr4, addr6, 5, 6, 7, 9);
+		break;
+	case 32:
+		addr6->s6_addr32[1] = addr4;
+		break;
+	default:
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
+	return 0;
+}
+
+static __be32 ipxlat_rfc6052_64_extract(const struct in6_addr *src,
+					unsigned int q1, unsigned int q2,
+					unsigned int q3, unsigned int q4)
+{
+	const u32 a = src->s6_addr[q1];
+	const u32 b = src->s6_addr[q2];
+	const u32 c = src->s6_addr[q3];
+	const u32 d = src->s6_addr[q4];
+
+	return htonl((a << 24) | (b << 16) | (c << 8) | d);
+}
+
+/* extract the IPv4 address embedded by ipxlat_rfc6052_46 */
+static int ipxlat_rfc6052_64(const struct ipxlat_prefix6 *pref64,
+			     const struct in6_addr *addr6, __be32 *addr4)
+{
+	/* only addresses under the prefix, with a zero "u" octet, embed one */
+	if (!ipxlat_prefix6_contains(pref64, addr6) ||
+	    addr6->s6_addr[8])
+		return -ENOENT;
+
+	/* always skip the 9th (idx 8) byte which is the reserved "u" octet */
+	switch (pref64->len) {
+	case 96:
+		*addr4 = addr6->s6_addr32[3];
+		break;
+	case 64:
+		*addr4 = ipxlat_rfc6052_64_extract(addr6, 9, 10, 11, 12);
+		break;
+	case 56:
+		*addr4 = ipxlat_rfc6052_64_extract(addr6, 7, 9, 10, 11);
+		break;
+	case 48:
+		*addr4 = ipxlat_rfc6052_64_extract(addr6, 6, 7, 9, 10);
+		break;
+	case 40:
+		*addr4 = ipxlat_rfc6052_64_extract(addr6, 5, 6, 7, 9);
+		break;
+	case 32:
+		*addr4 = addr6->s6_addr32[1];
+		break;
+	default:
+		DEBUG_NET_WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
+
+	if (!ipxlat_rfc6052_allowed(pref64, *addr4))
+		return -EPERM;
+	return 0;
+}
+
+static void ipxlat_set_bit(struct in6_addr *addr, unsigned int bit, bool value)
+{
+	/* IPv6 prefix bits are numbered from the most significant bit */
+	u8 *p = &addr->s6_addr[bit >> 3];
+	u8 mask = BIT(7 - (bit & 7));
+
+	if (value)
+		*p |= mask;
+	else
+		*p &= ~mask;
+}
+
+static bool ipxlat_get_bit(const struct in6_addr *addr, unsigned int bit)
+{
+	return addr->s6_addr[bit >> 3] & BIT(7 - (bit & 7));
+}
+
+static void ipxlat_eam_46(__be32 addr4, const struct ipxlat_eam *eam,
+			  struct in6_addr *addr6)
+{
+	const u8 host_bits = 32 - eam->prefix4.len;
+	const u32 host = ntohl(addr4);
+	unsigned int i;
+
+	/* append the IPv4 suffix to EAM6 and leave the unused tail zero */
+	*addr6 = eam->prefix6.addr;
+	for (i = 0; i < host_bits; ++i)
+		ipxlat_set_bit(addr6, eam->prefix6.len + i,
+			       host & BIT(host_bits - 1 - i));
+}
+
+static void ipxlat_eam_64(const struct in6_addr *addr6,
+			  const struct ipxlat_eam *eam, __be32 *addr4)
+{
+	const u8 host_bits = 32 - eam->prefix4.len;
+	unsigned int i;
+	u32 host = 0;
+
+	/* RFC 7757 discards IPv6 suffix bits which do not fit in IPv4 */
+	for (i = 0; i < host_bits; ++i)
+		host = (host << 1) |
+		       ipxlat_get_bit(addr6, eam->prefix6.len + i);
+
+	*addr4 = eam->prefix4.addr | htonl(host);
+}
+
+/* RFC 7757 resolves overlapping entries by longest prefix match. The table
+ * is searched linearly.
+ */
+static const struct ipxlat_eam *
+ipxlat_eam_lookup4(const struct ipxlat_config *cfg, __be32 addr4)
+{
+	const struct ipxlat_eam *best = NULL;
+	u32 i;
+
+	for (i = 0; i < cfg->eam_count; i++) {
+		const struct ipxlat_eam *eam = &cfg->eams[i];
+
+		if (ipxlat_prefix4_contains(&eam->prefix4, addr4) &&
+		    (!best || eam->prefix4.len > best->prefix4.len))
+			best = eam;
+	}
+	return best;
+}
+
+static const struct ipxlat_eam *
+ipxlat_eam_lookup6(const struct ipxlat_config *cfg,
+		   const struct in6_addr *addr6)
+{
+	const struct ipxlat_eam *best = NULL;
+	u32 i;
+
+	for (i = 0; i < cfg->eam_count; i++) {
+		const struct ipxlat_eam *eam = &cfg->eams[i];
+
+		if (ipxlat_prefix6_contains(&eam->prefix6, addr6) &&
+		    (!best || eam->prefix6.len > best->prefix6.len))
+			best = eam;
+	}
+	return best;
+}
+
+static int ipxlat_46_convert_addr(const struct ipxlat_config *cfg,
+				  __be32 addr4, struct in6_addr *addr6)
+{
+	const struct ipxlat_eam *eam = ipxlat_eam_lookup4(cfg, addr4);
+	int err;
+
+	/* explicit mappings take precedence over the RFC 6052 prefix */
+	if (eam) {
+		ipxlat_eam_46(addr4, eam, addr6);
+	} else {
+		if (!cfg->has_pref64)
+			return -ENOENT;
+		err = ipxlat_rfc6052_46(&cfg->pref64, addr4, addr6);
+		if (err)
+			return err;
+	}
+
+	return ipxlat_v6_validate_addr(addr6) ? 0 : -EPERM;
+}
+
+static int ipxlat_64_convert_addr(const struct ipxlat_config *cfg,
+				  const struct in6_addr *addr6, __be32 *addr4)
+{
+	const struct ipxlat_eam *eam = ipxlat_eam_lookup6(cfg, addr6);
+	int err;
+
+	/* explicit mappings take precedence over the RFC 6052 prefix */
+	if (eam) {
+		ipxlat_eam_64(addr6, eam, addr4);
+	} else {
+		if (!cfg->has_pref64)
+			return -ENOENT;
+		err = ipxlat_rfc6052_64(&cfg->pref64, addr6, addr4);
+		if (err)
+			return err;
+	}
+
+	return ipxlat_v4_validate_addr(*addr4) ? 0 : -EPERM;
+}
+
+int ipxlat_46_convert_endpoints(const struct ipxlat_config *cfg,
+				const struct iphdr *iph4, bool allow_dummy_src,
+				struct in6_addr *src, struct in6_addr *dst)
+{
+	int serr, derr;
+
+	/* ICMPv4 errors may come from a router whose source address cannot
+	 * be embedded
+	 */
+	serr = ipxlat_46_convert_addr(cfg, iph4->saddr, src);
+	if (serr && allow_dummy_src)
+		serr = ipxlat_46_convert_addr(cfg, htonl(INADDR_DUMMY), src);
+	derr = ipxlat_46_convert_addr(cfg, iph4->daddr, dst);
+
+	/* without a mapping for both endpoints the packet is not translated,
+	 * whether or not RFC 6052 forbids translating one of them
+	 */
+	if (serr == -ENOENT || derr == -ENOENT)
+		return -ENOENT;
+	return serr ?: derr;
+}
+
+int ipxlat_64_convert_endpoints(const struct ipxlat_config *cfg,
+				const struct ipv6hdr *iph6,
+				bool allow_dummy_src, __be32 *src, __be32 *dst)
+{
+	int serr, derr;
+
+	/* ICMPv6 errors may come from a router whose source address has no
+	 * IPv4 mapping
+	 */
+	serr = ipxlat_64_convert_addr(cfg, &iph6->saddr, src);
+	if (serr && allow_dummy_src) {
+		*src = htonl(INADDR_DUMMY);
+		serr = 0;
+	}
+	derr = ipxlat_64_convert_addr(cfg, &iph6->daddr, dst);
+
+	/* as for IPv4, a missing mapping takes precedence */
+	if (serr == -ENOENT || derr == -ENOENT)
+		return -ENOENT;
+	return serr ?: derr;
+}
diff --git a/net/ipxlat/address.h b/net/ipxlat/address.h
new file mode 100644
index 000000000000..fa5ba50f48ec
--- /dev/null
+++ b/net/ipxlat/address.h
@@ -0,0 +1,98 @@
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
+#ifndef _NET_IPXLAT_ADDRESS_H_
+#define _NET_IPXLAT_ADDRESS_H_
+
+#include <linux/ip.h>
+#include <net/ipv6.h>
+
+#include <net/ipxlat.h>
+
+/**
+ * ipxlat_v4_validate_addr - check that an IPv4 address may be translated
+ * @addr4: address to check
+ *
+ * Addresses no node may use as a unicast endpoint are never translated,
+ * whatever the mapping: neither accepted in a packet nor produced by a
+ * mapping. RFC 6052 adds its own limits for the Well-Known Prefix.
+ *
+ * Return: false for unspecified, loopback, multicast and limited broadcast
+ * addresses, true otherwise.
+ */
+static inline bool ipxlat_v4_validate_addr(__be32 addr4)
+{
+	return !(ipv4_is_zeronet(addr4) || ipv4_is_loopback(addr4) ||
+		 ipv4_is_multicast(addr4) || ipv4_is_lbcast(addr4));
+}
+
+/**
+ * ipxlat_v6_validate_addr - check that an IPv6 address may be translated
+ * @addr6: address to check
+ *
+ * The IPv6 counterpart of ipxlat_v4_validate_addr.
+ *
+ * Return: false for unspecified, loopback and multicast addresses, true
+ * otherwise.
+ */
+static inline bool ipxlat_v6_validate_addr(const struct in6_addr *addr6)
+{
+	return !(ipv6_addr_any(addr6) || ipv6_addr_loopback(addr6) ||
+		 ipv6_addr_is_multicast(addr6));
+}
+
+/**
+ * ipxlat_46_convert_endpoints - convert both endpoints of an IPv4 header
+ * @cfg: validated translation configuration
+ * @iph4: original IPv4 header
+ * @allow_dummy_src: permit the RFC 7600 dummy IPv4 source (for an ICMP error)
+ * @src: translated IPv6 source
+ * @dst: translated IPv6 destination
+ *
+ * A matching RFC 7757 EAM takes precedence for each endpoint. Endpoints not
+ * covered by an EAM are converted with the RFC 6052 prefix, if there is one.
+ *
+ * If the source address cannot be converted and @allow_dummy_src is true,
+ * INADDR_DUMMY is converted in its place.
+ *
+ * Return: zero on success, %-ENOENT when an endpoint has no mapping, or
+ * %-EPERM when both have one but RFC 6052 forbids the translation or a
+ * mapping yields an address no node may use, which the caller must drop.
+ */
+int ipxlat_46_convert_endpoints(const struct ipxlat_config *cfg,
+				const struct iphdr *iph4, bool allow_dummy_src,
+				struct in6_addr *src, struct in6_addr *dst);
+
+/**
+ * ipxlat_64_convert_endpoints - convert both endpoints of an IPv6 header
+ * @cfg: validated translation configuration
+ * @iph6: original IPv6 header
+ * @allow_dummy_src: permit the RFC 7600 dummy IPv4 source (for an ICMP error)
+ * @src: translated IPv4 source
+ * @dst: translated IPv4 destination
+ *
+ * A matching RFC 7757 EAM takes precedence for each endpoint. Endpoints not
+ * covered by an EAM are converted with the RFC 6052 prefix, if there is one.
+ *
+ * If the source address cannot be converted and @allow_dummy_src is true,
+ * INADDR_DUMMY is used in its place.
+ *
+ * Return: zero on success, %-ENOENT when an endpoint has no mapping, or
+ * %-EPERM when both have one but RFC 6052 forbids the translation or a
+ * mapping yields an address no node may use, which the caller must drop.
+ */
+int ipxlat_64_convert_endpoints(const struct ipxlat_config *cfg,
+				const struct ipv6hdr *iph6,
+				bool allow_dummy_src, __be32 *src, __be32 *dst);
+
+#endif /* _NET_IPXLAT_ADDRESS_H_ */
diff --git a/net/ipxlat/config.c b/net/ipxlat/config.c
new file mode 100644
index 000000000000..8cc2412f6ae7
--- /dev/null
+++ b/net/ipxlat/config.c
@@ -0,0 +1,145 @@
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
+#include <linux/errno.h>
+#include <linux/inetdevice.h>
+#include <linux/module.h>
+#include <linux/overflow.h>
+#include <linux/slab.h>
+#include <net/ipv6.h>
+
+#include <net/ipxlat.h>
+
+/* RFC 6052 Section 2.2 defines exactly these IPv4-embedded prefix lengths */
+static bool ipxlat_prefix6_len_valid(u8 len)
+{
+	switch (len) {
+	case 32:
+	case 40:
+	case 48:
+	case 56:
+	case 64:
+	case 96:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool ipxlat_v4_prefix_canonical(const struct ipxlat_prefix4 *prefix)
+{
+	__be32 mask = inet_make_mask(prefix->len);
+
+	return (prefix->addr & mask) == prefix->addr;
+}
+
+static bool ipxlat_v6_prefix_canonical(const struct ipxlat_prefix6 *prefix)
+{
+	struct in6_addr masked = prefix->addr;
+
+	ipv6_addr_prefix(&masked, &prefix->addr, prefix->len);
+	return ipv6_addr_equal(&masked, &prefix->addr);
+}
+
+struct ipxlat_config *ipxlat_config_alloc(u32 eam_count, gfp_t gfp)
+{
+	struct ipxlat_config *cfg;
+
+	cfg = kzalloc(struct_size(cfg, eams, eam_count), gfp);
+	if (cfg)
+		cfg->eam_count = eam_count;
+	return cfg;
+}
+EXPORT_SYMBOL_GPL(ipxlat_config_alloc);
+
+void ipxlat_config_free(struct ipxlat_config *cfg)
+{
+	kfree(cfg);
+}
+EXPORT_SYMBOL_GPL(ipxlat_config_free);
+
+void ipxlat_config_free_rcu(struct ipxlat_config *cfg)
+{
+	if (cfg)
+		kfree_rcu(cfg, rcu);
+}
+EXPORT_SYMBOL_GPL(ipxlat_config_free_rcu);
+
+static int ipxlat_eam_validate(const struct ipxlat_eam *eam)
+{
+	u8 host4, host6;
+
+	/* both prefixes must be well formed, without host bits set */
+	if (eam->prefix4.len > 32 || eam->prefix6.len > 128)
+		return -EINVAL;
+	if (!ipxlat_v4_prefix_canonical(&eam->prefix4) ||
+	    !ipxlat_v6_prefix_canonical(&eam->prefix6))
+		return -EINVAL;
+
+	host4 = 32 - eam->prefix4.len;
+	host6 = 128 - eam->prefix6.len;
+	/* every IPv4 host bit must fit into the mapped IPv6 host space */
+	if (host4 > host6)
+		return -EINVAL;
+
+	return 0;
+}
+
+static bool ipxlat_eams_collide(const struct ipxlat_eam *a,
+				const struct ipxlat_eam *b)
+{
+	return (a->prefix4.len == b->prefix4.len &&
+		a->prefix4.addr == b->prefix4.addr) ||
+	       (a->prefix6.len == b->prefix6.len &&
+		ipv6_addr_equal(&a->prefix6.addr, &b->prefix6.addr));
+}
+
+int ipxlat_config_validate(const struct ipxlat_config *cfg)
+{
+	u32 i, j;
+	int err;
+
+	/* a configuration must be able to translate something */
+	if (!cfg->has_pref64 && !cfg->eam_count)
+		return -EINVAL;
+
+	if (cfg->has_pref64) {
+		if (!ipxlat_prefix6_len_valid(cfg->pref64.len))
+			return -EINVAL;
+		if (!ipxlat_v6_prefix_canonical(&cfg->pref64))
+			return -EINVAL;
+		/* RFC 6052 requires bits 64 to 71 (the "u" octet) to be zero.
+		 * Shorter prefixes leave them to translation, which keeps them
+		 * zero, but a /96 prefix contains them and must not set them.
+		 */
+		if (cfg->pref64.addr.s6_addr[8])
+			return -EINVAL;
+	}
+
+	for (i = 0; i < cfg->eam_count; i++) {
+		err = ipxlat_eam_validate(&cfg->eams[i]);
+		if (err)
+			return err;
+
+		/* two entries with the same prefix on either side would make
+		 * the mapping ambiguous, while nested prefixes are resolved by
+		 * longest prefix match
+		 */
+		for (j = 0; j < i; j++)
+			if (ipxlat_eams_collide(&cfg->eams[i], &cfg->eams[j]))
+				return -EEXIST;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(ipxlat_config_validate);
diff --git a/net/ipxlat/core.c b/net/ipxlat/core.c
new file mode 100644
index 000000000000..85037446291e
--- /dev/null
+++ b/net/ipxlat/core.c
@@ -0,0 +1,17 @@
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
+#include <linux/module.h>
+
+MODULE_DESCRIPTION("IPv6<>IPv4 stateless translation engine (SIIT)");
+MODULE_LICENSE("GPL");
-- 
2.56.1

