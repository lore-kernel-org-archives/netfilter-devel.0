Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636037;
	b=d1PKaJ6oAADu7VujkN35slklLF9Huov2K1QVH0EtuocD1zMYT8fXlV1+NRKjoJ9XubHS
	 QlumigM5xUZF39/J8h1IWnP1UgrQdzkQOQ8CRcqvTbi8MRJTHN6qqV3vebCdYoyJeBY7T
	 I6TYrHJNqdjBkdO6a7sxi+BIFKHRXHUOKkaUseyvg/gZMGMqGCgWfXsB1H3yvH6yr+lEs
	 gPVfb+ya+UGu4eml9Z3wy3DfA9Rfdoys4LAG2LWYp0hhFTg4AVbsu8JyYDs3eQlgW1zP/
	 3hKNHnh0k217N9BEJUQ9kWC9OPEpb/0XWQH5gacKBq1hdqtn1C6ALaDpVZEq9Far8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636037;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=BiZhCSh5zKUHDOGB+cmd6iIjS6U8OeDDImPJHyS/bRY=;
	b=ASwhGO7sYCDd+3H9lnGx0hR8O+b1OS5MBa1r8mWhHulDam4ncXiuhQU2S325Q4JWrEpX
	 AaGe4H5h8uMSKEKF63M29vt41xGjQTdXPQnFFd1a6My1NAmEpjVq4FYE8jZK9ZSlQW5ns
	 LY7uDgGKDSrfGjzNfkxzckFGGNSeecWg1tZvkMuixgZ3tLnDW/FZ1BYtCIByTzUQns2Rc
	 fViuZ60aI86LQvnFDJ0T4m4stxCqFq3iqp9vBnvZkO3u69/C6jO4LLO80lbzMWWu8Lgup
	 hHRWkq/lk5pdSF7gtG4HATkOXdfVpGtVjgZ+OxDRrq0WU4JimsF7TQAwleautssb3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="Q4VE/SdK";
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E2B60A3839;
	Mon,  7 Dec 2026 09:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E2B60A3839
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Q4VE/SdK
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jjcNx1VpgzLlsv;
	Mon, 07 Dec 2026 10:33:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636033;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BiZhCSh5zKUHDOGB+cmd6iIjS6U8OeDDImPJHyS/bRY=;
	b=Q4VE/SdKNOlF6Q7s7ia4bdbSWG4vrXjHdaUhNsy3tQXB6nQZfkc/zbZ/sS9kvMXpkE6l+u
	hwt1bx8u3N/JvD2Fg0na54XCZ6GYi+UfDm9mwN2r/ylqi+ytfn+yiCkIwf61As8JRZuOSb
	CtrQgnSEBWAmd3gkqKlkR7EkX4LgyNsPlLZTqnEYcIMk+ABiQySCnM04fmq0uGMOM5vb4Q
	tstxS64njSYpsy8NNnbhGnciOLBXBc5j8LaPvaCDjBIG0LziJQHAx8AmwkVLGWnFnp29Im
	eJskDWQjlxnlIjKog2A/5rag0kJzCZgdq2togHTjXf7GZTjlEQPsGyii3baBBw==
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
Subject: [RFC net-next v3 13/15] netfilter: nf_tables: add ipxlat object
Date: Mon,  7 Dec 2026 10:33:19 +0100
Message-ID: <e8cdfad122bc8c02ceda79a48c68abd8cef5eb5e.1796635693.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jjcNx1VpgzLlsv

Add an nf_tables object that drives the ipxlat stateless translation
engine. Rules reference it through the generic objref expression, so a
single object serves both directions and objref maps can select a
translation domain per packet.

The object holds an optional RFC 6052 prefix and a list of typed
explicit mappings, currently RFC 7757 EAMs. References are restricted to
filter chains at prerouting and postrouting. The hook selects the
continuation: prerouting hands the translated packet to the target
family's PRE_ROUTING, postrouting originates it with a fresh route
lookup. When the packet leaves, the original family's conntrack entry is
confirmed, so replies translated back find it established and NAT done
before translation can be reversed. conntrack helpers are not supported
on translated flows. At postrouting the translated packet is routed
before it is taken, so a local sender sees a failure as an error from
its send. Packets the engine does not translate continue unchanged.

The object also counts the packets and bytes it translates and drops,
per original family, as counter does. Packets it leaves untranslated
continue to the next statement, where a counter can count them. The
statistics can be reset, survive updates and are restored when an object
is created with them.

An object holds at most 48 mappings, so that it fits in the single
netlink message of notifications and single-object requests. An existing
object can be updated in place.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/uapi/linux/netfilter/nf_tables.h |  87 ++-
 net/netfilter/Kconfig                    |  12 +
 net/netfilter/Makefile                   |   1 +
 net/netfilter/nft_ipxlat.c               | 762 +++++++++++++++++++++++
 net/netfilter/nft_objref.c               |  17 +
 5 files changed, 878 insertions(+), 1 deletion(-)
 create mode 100644 net/netfilter/nft_ipxlat.c

diff --git a/include/uapi/linux/netfilter/nf_tables.h b/include/uapi/linux/netfilter/nf_tables.h
index 0b708153469c..cd909d142ba9 100644
--- a/include/uapi/linux/netfilter/nf_tables.h
+++ b/include/uapi/linux/netfilter/nf_tables.h
@@ -1670,7 +1670,8 @@ enum nft_ct_expectation_attributes {
 #define NFT_OBJECT_SECMARK	8
 #define NFT_OBJECT_CT_EXPECT	9
 #define NFT_OBJECT_SYNPROXY	10
-#define __NFT_OBJECT_MAX	11
+#define NFT_OBJECT_IPXLAT	11
+#define __NFT_OBJECT_MAX	12
 #define NFT_OBJECT_MAX		(__NFT_OBJECT_MAX - 1)
 
 /**
@@ -1786,6 +1787,90 @@ enum nft_synproxy_attributes {
 };
 #define NFTA_SYNPROXY_MAX (__NFTA_SYNPROXY_MAX - 1)
 
+/**
+ * enum nft_ipxlat_attributes - nf_tables ipxlat object netlink attributes
+ *
+ * @NFTA_IPXLAT_UNSPEC: unspecified attribute
+ * @NFTA_IPXLAT_PREF64_ADDR: RFC 6052 prefix (Pref64) address
+ *	(NLA_BINARY: struct in6_addr)
+ * @NFTA_IPXLAT_PREF64_LEN: RFC 6052 prefix (Pref64) length (NLA_U32)
+ * @NFTA_IPXLAT_MAPPINGS: address mappings
+ *	(NLA_NESTED: nft_ipxlat_mapping_attributes)
+ * @NFTA_IPXLAT_STATS_4TO6: statistics of IPv4 packets
+ *	(NLA_NESTED: nft_ipxlat_stats_attributes)
+ * @NFTA_IPXLAT_STATS_6TO4: statistics of IPv6 packets
+ *	(NLA_NESTED: nft_ipxlat_stats_attributes)
+ */
+enum nft_ipxlat_attributes {
+	NFTA_IPXLAT_UNSPEC,
+	NFTA_IPXLAT_PREF64_ADDR,
+	NFTA_IPXLAT_PREF64_LEN,
+	NFTA_IPXLAT_MAPPINGS,
+	NFTA_IPXLAT_STATS_4TO6,
+	NFTA_IPXLAT_STATS_6TO4,
+	/* private: */
+	__NFTA_IPXLAT_MAX,
+};
+#define NFTA_IPXLAT_MAX (__NFTA_IPXLAT_MAX - 1)
+
+/**
+ * enum nft_ipxlat_stats_attributes - nf_tables ipxlat statistics attributes
+ *
+ * Packets of one original family the object took, by outcome. Packets it
+ * leaves untranslated continue to the next statement.
+ *
+ * @NFTA_IPXLAT_STATS_UNSPEC: unspecified attribute
+ * @NFTA_IPXLAT_STATS_TRANSLATED_PACKETS: packets translated (NLA_U64)
+ * @NFTA_IPXLAT_STATS_TRANSLATED_BYTES: bytes of those packets (NLA_U64)
+ * @NFTA_IPXLAT_STATS_DROPPED_PACKETS: packets dropped (NLA_U64)
+ * @NFTA_IPXLAT_STATS_DROPPED_BYTES: bytes of those packets (NLA_U64)
+ * @NFTA_IPXLAT_STATS_PAD: padding for 64-bit attributes
+ */
+enum nft_ipxlat_stats_attributes {
+	NFTA_IPXLAT_STATS_UNSPEC,
+	NFTA_IPXLAT_STATS_TRANSLATED_PACKETS,
+	NFTA_IPXLAT_STATS_TRANSLATED_BYTES,
+	NFTA_IPXLAT_STATS_DROPPED_PACKETS,
+	NFTA_IPXLAT_STATS_DROPPED_BYTES,
+	NFTA_IPXLAT_STATS_PAD,
+	/* private: */
+	__NFTA_IPXLAT_STATS_MAX,
+};
+#define NFTA_IPXLAT_STATS_MAX (__NFTA_IPXLAT_STATS_MAX - 1)
+
+/**
+ * enum nft_ipxlat_mapping_types - nf_tables ipxlat explicit mapping types
+ *
+ * @NFT_IPXLAT_MAPPING_EAM: RFC 7757 explicit address mapping
+ */
+enum nft_ipxlat_mapping_types {
+	NFT_IPXLAT_MAPPING_EAM,
+};
+
+/**
+ * enum nft_ipxlat_mapping_attributes - nf_tables ipxlat mapping attributes
+ *
+ * @NFTA_IPXLAT_MAPPING_UNSPEC: unspecified attribute
+ * @NFTA_IPXLAT_MAPPING_TYPE: mapping type
+ *	(NLA_U32: enum nft_ipxlat_mapping_types)
+ * @NFTA_IPXLAT_MAPPING_ADDR4: IPv4 prefix address (NLA_U32: __be32)
+ * @NFTA_IPXLAT_MAPPING_LEN4: IPv4 prefix length (NLA_U32)
+ * @NFTA_IPXLAT_MAPPING_ADDR6: IPv6 prefix address
+ *	(NLA_BINARY: struct in6_addr)
+ * @NFTA_IPXLAT_MAPPING_LEN6: IPv6 prefix length (NLA_U32)
+ */
+enum nft_ipxlat_mapping_attributes {
+	NFTA_IPXLAT_MAPPING_UNSPEC,
+	NFTA_IPXLAT_MAPPING_TYPE,
+	NFTA_IPXLAT_MAPPING_ADDR4,
+	NFTA_IPXLAT_MAPPING_LEN4,
+	NFTA_IPXLAT_MAPPING_ADDR6,
+	NFTA_IPXLAT_MAPPING_LEN6,
+	/* private: */
+	__NFTA_IPXLAT_MAPPING_MAX,
+};
+#define NFTA_IPXLAT_MAPPING_MAX (__NFTA_IPXLAT_MAPPING_MAX - 1)
+
 /**
  * enum nft_devices_attributes - nf_tables device netlink attributes
  *
diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd13..f097bd28cc8e 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -646,6 +646,18 @@ config NFT_TPROXY
 	help
 	  This makes transparent proxy support available in nftables.
 
+config NFT_IPXLAT
+	tristate "Netfilter nf_tables stateless IPv4/IPv6 translation support"
+	depends on IPV6
+	select NET_IPXLAT
+	help
+	  This option adds the "ipxlat" object, a stateless IPv4/IPv6
+	  translator (SIIT, RFC 7915) using RFC 6052 address embedding and
+	  explicit address mappings (RFC 7757). Combined with nftables NAT it
+	  can serve as the customer-side (CLAT) or provider-side (PLAT)
+	  translator of 464XLAT (RFC 6877), or as an SIIT gateway between
+	  IPv4 and IPv6-only networks.
+
 config NFT_SYNPROXY
 	tristate "Netfilter nf_tables SYNPROXY expression support"
 	depends on NF_CONNTRACK && NETFILTER_ADVANCED
diff --git a/net/netfilter/Makefile b/net/netfilter/Makefile
index 6bf74d488a29..8af9d494d64e 100644
--- a/net/netfilter/Makefile
+++ b/net/netfilter/Makefile
@@ -131,6 +131,7 @@ obj-$(CONFIG_NFT_OSF)		+= nft_osf.o
 obj-$(CONFIG_NFT_TPROXY)	+= nft_tproxy.o
 obj-$(CONFIG_NFT_XFRM)		+= nft_xfrm.o
 obj-$(CONFIG_NFT_SYNPROXY)	+= nft_synproxy.o
+obj-$(CONFIG_NFT_IPXLAT)	+= nft_ipxlat.o
 
 obj-$(CONFIG_NFT_NAT)		+= nft_chain_nat.o
 
diff --git a/net/netfilter/nft_ipxlat.c b/net/netfilter/nft_ipxlat.c
new file mode 100644
index 000000000000..dda7b33e6e38
--- /dev/null
+++ b/net/netfilter/nft_ipxlat.c
@@ -0,0 +1,762 @@
+// SPDX-License-Identifier: GPL-2.0
+/* nf_tables object driving the IPXLAT stateless IP/ICMP translator
+ *
+ * Copyright (C) 2026- Mandelbit SRL
+ * Copyright (C) 2026- Daniel Gröber <dxld@darkboxed.org>
+ *
+ * Author: Ralf Lici <ralf@mandelbit.com>
+ */
+
+#include <linux/module.h>
+#include <linux/netdevice.h>
+#include <linux/netfilter.h>
+#include <linux/netfilter/nf_tables.h>
+#include <net/gso.h>
+#include <net/ipxlat.h>
+#include <net/l3mdev.h>
+#include <net/netfilter/nf_conntrack.h>
+#include <net/netfilter/nf_tables.h>
+
+/* An ipxlat object is one translation domain. Rules reference it through the
+ * generic objref expression, so a single object serves both directions and
+ * an objref map can select a domain per packet.
+ *
+ * The rule's hook decides how much of the original family has run and how
+ * the translated packet continues:
+ *
+ * - PRE_ROUTING: the packet has not been routed yet, so the translated packet
+ *   is received by the target family at its PRE_ROUTING hook;
+ * - POST_ROUTING: the original family has routed, forwarded and NATed the
+ *   packet, so the translated packet originates in the target family with a
+ *   fresh route lookup and LOCAL_OUT.
+ *
+ * Packets the engine does not translate, such as Neighbor Discovery or
+ * packets with addresses outside the domain, continue unchanged.
+ */
+
+/* An object, mappings included, must fit in one NLMSG_GOODSIZE netlink
+ * message, which single-object requests and notifications are limited to.
+ */
+#define NFT_IPXLAT_MAX_MAPPINGS	48
+
+/* Each translation nests a full hook traversal of the other family. A packet
+ * legitimately crosses at most two, for a CLAT and a PLAT on one host.
+ */
+#define NFT_IPXLAT_MAX_DEPTH	2
+
+/* an errno travels with NF_STOLEN to the sender of a local packet */
+#define NFT_IPXLAT_STOLEN_ERR(err) \
+	(((unsigned int)-(err) << NF_VERDICT_QBITS) | NF_STOLEN)
+
+/* statistics are kept per original family and outcome */
+enum nft_ipxlat_dir {
+	NFT_IPXLAT_DIR_4TO6,
+	NFT_IPXLAT_DIR_6TO4,
+	NFT_IPXLAT_DIR_NUM,
+};
+
+/* only the packets the object takes: the others reach the next statement */
+enum nft_ipxlat_stat {
+	NFT_IPXLAT_STAT_TRANSLATED,
+	NFT_IPXLAT_STAT_DROPPED,
+	NFT_IPXLAT_STAT_NUM,
+};
+
+struct nft_ipxlat_stats {
+	u64_stats_t packets[NFT_IPXLAT_DIR_NUM][NFT_IPXLAT_STAT_NUM];
+	u64_stats_t bytes[NFT_IPXLAT_DIR_NUM][NFT_IPXLAT_STAT_NUM];
+	struct u64_stats_sync syncp;
+};
+
+struct nft_ipxlat {
+	struct ipxlat_config __rcu *config;
+	struct nft_ipxlat_stats __percpu *stats;
+	/* resets subtract what they report, so they must not overlap */
+	spinlock_t reset_lock;
+};
+
+static DEFINE_PER_CPU(u8, nft_ipxlat_depth);
+
+static const struct nla_policy nft_ipxlat_policy[NFTA_IPXLAT_MAX + 1] = {
+	[NFTA_IPXLAT_PREF64_ADDR] =
+		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[NFTA_IPXLAT_PREF64_LEN] = NLA_POLICY_MAX(NLA_BE32, 128),
+	[NFTA_IPXLAT_MAPPINGS] = { .type = NLA_NESTED },
+	[NFTA_IPXLAT_STATS_4TO6] = { .type = NLA_NESTED },
+	[NFTA_IPXLAT_STATS_6TO4] = { .type = NLA_NESTED },
+};
+
+static const struct nla_policy
+nft_ipxlat_stats_policy[NFTA_IPXLAT_STATS_MAX + 1] = {
+	[NFTA_IPXLAT_STATS_TRANSLATED_PACKETS] = { .type = NLA_U64 },
+	[NFTA_IPXLAT_STATS_TRANSLATED_BYTES] = { .type = NLA_U64 },
+	[NFTA_IPXLAT_STATS_DROPPED_PACKETS] = { .type = NLA_U64 },
+	[NFTA_IPXLAT_STATS_DROPPED_BYTES] = { .type = NLA_U64 },
+};
+
+static const u16 nft_ipxlat_dir_attrs[NFT_IPXLAT_DIR_NUM] = {
+	[NFT_IPXLAT_DIR_4TO6] = NFTA_IPXLAT_STATS_4TO6,
+	[NFT_IPXLAT_DIR_6TO4] = NFTA_IPXLAT_STATS_6TO4,
+};
+
+static const struct {
+	u16 packets;
+	u16 bytes;
+} nft_ipxlat_stat_attrs[NFT_IPXLAT_STAT_NUM] = {
+	[NFT_IPXLAT_STAT_TRANSLATED] = {
+		NFTA_IPXLAT_STATS_TRANSLATED_PACKETS,
+		NFTA_IPXLAT_STATS_TRANSLATED_BYTES,
+	},
+	[NFT_IPXLAT_STAT_DROPPED] = {
+		NFTA_IPXLAT_STATS_DROPPED_PACKETS,
+		NFTA_IPXLAT_STATS_DROPPED_BYTES,
+	},
+};
+
+static void nft_ipxlat_count(const struct nft_ipxlat *priv, __be16 proto,
+			     enum nft_ipxlat_stat stat, unsigned int len)
+{
+	struct nft_ipxlat_stats *stats;
+	enum nft_ipxlat_dir dir;
+
+	/* like counter, one packet of len bytes per skb; statistics are kept
+	 * by the family a packet had before translation
+	 */
+	dir = proto == htons(ETH_P_IP) ? NFT_IPXLAT_DIR_4TO6 :
+					 NFT_IPXLAT_DIR_6TO4;
+
+	local_bh_disable();
+	stats = this_cpu_ptr(priv->stats);
+	u64_stats_update_begin(&stats->syncp);
+	u64_stats_inc(&stats->packets[dir][stat]);
+	u64_stats_add(&stats->bytes[dir][stat], len);
+	u64_stats_update_end(&stats->syncp);
+	local_bh_enable();
+}
+
+static void nft_ipxlat_stats_fold(struct nft_ipxlat_stats *totals,
+				  const struct nft_ipxlat_stats *stats)
+{
+	u64 packets, bytes;
+	unsigned int start;
+	int d, i;
+
+	for (d = 0; d < NFT_IPXLAT_DIR_NUM; d++) {
+		for (i = 0; i < NFT_IPXLAT_STAT_NUM; i++) {
+			do {
+				start = u64_stats_fetch_begin(&stats->syncp);
+				packets = u64_stats_read(&stats->packets[d][i]);
+				bytes = u64_stats_read(&stats->bytes[d][i]);
+			} while (u64_stats_fetch_retry(&stats->syncp, start));
+			u64_stats_add(&totals->packets[d][i], packets);
+			u64_stats_add(&totals->bytes[d][i], bytes);
+		}
+	}
+}
+
+static void nft_ipxlat_stats_fetch(const struct nft_ipxlat *priv,
+				   struct nft_ipxlat_stats *totals)
+{
+	int cpu;
+
+	/* the totals are private to the caller and need no syncp */
+	memset(totals, 0, sizeof(*totals));
+	for_each_possible_cpu(cpu)
+		nft_ipxlat_stats_fold(totals, per_cpu_ptr(priv->stats, cpu));
+}
+
+static void nft_ipxlat_stats_reset(const struct nft_ipxlat *priv,
+				   const struct nft_ipxlat_stats *totals)
+{
+	struct nft_ipxlat_stats *stats;
+	int d, i;
+
+	local_bh_disable();
+	stats = this_cpu_ptr(priv->stats);
+	u64_stats_update_begin(&stats->syncp);
+	/* subtract what was just reported, keeping what arrived since */
+	for (d = 0; d < NFT_IPXLAT_DIR_NUM; d++) {
+		for (i = 0; i < NFT_IPXLAT_STAT_NUM; i++) {
+			u64_stats_sub(&stats->packets[d][i],
+				      u64_stats_read(&totals->packets[d][i]));
+			u64_stats_sub(&stats->bytes[d][i],
+				      u64_stats_read(&totals->bytes[d][i]));
+		}
+	}
+	u64_stats_update_end(&stats->syncp);
+	local_bh_enable();
+}
+
+static int nft_ipxlat_stats_seed(struct nft_ipxlat_stats *stats,
+				 enum nft_ipxlat_dir dir,
+				 const struct nlattr *attr)
+{
+	struct nlattr *tb[NFTA_IPXLAT_STATS_MAX + 1];
+	int err, i;
+
+	if (!attr)
+		return 0;
+
+	err = nla_parse_nested(tb, NFTA_IPXLAT_STATS_MAX, attr,
+			       nft_ipxlat_stats_policy, NULL);
+	if (err < 0)
+		return err;
+
+	for (i = 0; i < NFT_IPXLAT_STAT_NUM; i++) {
+		attr = tb[nft_ipxlat_stat_attrs[i].packets];
+		if (attr)
+			u64_stats_set(&stats->packets[dir][i],
+				      be64_to_cpu(nla_get_be64(attr)));
+		attr = tb[nft_ipxlat_stat_attrs[i].bytes];
+		if (attr)
+			u64_stats_set(&stats->bytes[dir][i],
+				      be64_to_cpu(nla_get_be64(attr)));
+	}
+	return 0;
+}
+
+static int nft_ipxlat_stats_init(struct nft_ipxlat *priv,
+				 const struct nlattr * const tb[])
+{
+	struct nft_ipxlat_stats *stats;
+	int cpu, d, err;
+
+	priv->stats = alloc_percpu_gfp(struct nft_ipxlat_stats,
+				       GFP_KERNEL_ACCOUNT);
+	if (!priv->stats)
+		return -ENOMEM;
+	for_each_possible_cpu(cpu)
+		u64_stats_init(&per_cpu_ptr(priv->stats, cpu)->syncp);
+	spin_lock_init(&priv->reset_lock);
+
+	/* a saved ruleset restores its statistics when the object is created */
+	stats = raw_cpu_ptr(priv->stats);
+	for (d = 0; d < NFT_IPXLAT_DIR_NUM; d++) {
+		err = nft_ipxlat_stats_seed(stats, d,
+					    tb[nft_ipxlat_dir_attrs[d]]);
+		if (err) {
+			free_percpu(priv->stats);
+			return err;
+		}
+	}
+	return 0;
+}
+
+static const struct nla_policy
+nft_ipxlat_mapping_policy[NFTA_IPXLAT_MAPPING_MAX + 1] = {
+	[NFTA_IPXLAT_MAPPING_TYPE] = { .type = NLA_BE32 },
+	[NFTA_IPXLAT_MAPPING_ADDR4] = NLA_POLICY_EXACT_LEN(sizeof(__be32)),
+	[NFTA_IPXLAT_MAPPING_LEN4] = NLA_POLICY_MAX(NLA_BE32, 32),
+	[NFTA_IPXLAT_MAPPING_ADDR6] =
+		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[NFTA_IPXLAT_MAPPING_LEN6] = NLA_POLICY_MAX(NLA_BE32, 128),
+};
+
+static int nft_ipxlat_parse_mapping(const struct nlattr *attr,
+				    struct ipxlat_eam *eam)
+{
+	struct nlattr *tb[NFTA_IPXLAT_MAPPING_MAX + 1];
+	int err;
+
+	err = nla_parse_nested(tb, NFTA_IPXLAT_MAPPING_MAX, attr,
+			       nft_ipxlat_mapping_policy, NULL);
+	if (err < 0)
+		return err;
+
+	if (!tb[NFTA_IPXLAT_MAPPING_TYPE])
+		return -EINVAL;
+
+	switch (ntohl(nla_get_be32(tb[NFTA_IPXLAT_MAPPING_TYPE]))) {
+	case NFT_IPXLAT_MAPPING_EAM:
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	if (!tb[NFTA_IPXLAT_MAPPING_ADDR4] || !tb[NFTA_IPXLAT_MAPPING_LEN4] ||
+	    !tb[NFTA_IPXLAT_MAPPING_ADDR6] || !tb[NFTA_IPXLAT_MAPPING_LEN6])
+		return -EINVAL;
+
+	eam->prefix4.addr = nla_get_in_addr(tb[NFTA_IPXLAT_MAPPING_ADDR4]);
+	eam->prefix4.len = ntohl(nla_get_be32(tb[NFTA_IPXLAT_MAPPING_LEN4]));
+	eam->prefix6.addr = nla_get_in6_addr(tb[NFTA_IPXLAT_MAPPING_ADDR6]);
+	eam->prefix6.len = ntohl(nla_get_be32(tb[NFTA_IPXLAT_MAPPING_LEN6]));
+	return 0;
+}
+
+static int nft_ipxlat_obj_init(const struct nft_ctx *ctx,
+			       const struct nlattr * const tb[],
+			       struct nft_object *obj)
+{
+	struct nft_ipxlat *priv = nft_obj_data(obj);
+	const struct nlattr *attr;
+	struct ipxlat_config *cfg;
+	u32 count = 0;
+	int rem, err;
+
+	if (!tb[NFTA_IPXLAT_PREF64_ADDR] != !tb[NFTA_IPXLAT_PREF64_LEN])
+		return -EINVAL;
+
+	if (tb[NFTA_IPXLAT_MAPPINGS]) {
+		nla_for_each_nested(attr, tb[NFTA_IPXLAT_MAPPINGS], rem) {
+			if (nla_type(attr) != NFTA_LIST_ELEM)
+				return -EINVAL;
+			if (++count > NFT_IPXLAT_MAX_MAPPINGS)
+				return -E2BIG;
+		}
+	}
+
+	cfg = ipxlat_config_alloc(count, GFP_KERNEL_ACCOUNT);
+	if (!cfg)
+		return -ENOMEM;
+
+	if (tb[NFTA_IPXLAT_PREF64_ADDR]) {
+		cfg->has_pref64 = true;
+		cfg->pref64.addr =
+			nla_get_in6_addr(tb[NFTA_IPXLAT_PREF64_ADDR]);
+		cfg->pref64.len =
+			ntohl(nla_get_be32(tb[NFTA_IPXLAT_PREF64_LEN]));
+	}
+
+	count = 0;
+	if (tb[NFTA_IPXLAT_MAPPINGS]) {
+		nla_for_each_nested(attr, tb[NFTA_IPXLAT_MAPPINGS], rem) {
+			err = nft_ipxlat_parse_mapping(attr,
+						       &cfg->eams[count++]);
+			if (err)
+				goto err_free;
+		}
+	}
+
+	err = ipxlat_config_validate(cfg);
+	if (err)
+		goto err_free;
+
+	err = nft_ipxlat_stats_init(priv, tb);
+	if (err)
+		goto err_free;
+
+	RCU_INIT_POINTER(priv->config, cfg);
+	return 0;
+
+err_free:
+	ipxlat_config_free(cfg);
+	return err;
+}
+
+static int nft_ipxlat_dump_eam(struct sk_buff *skb,
+			       const struct ipxlat_eam *eam)
+{
+	struct nlattr *elem;
+
+	elem = nla_nest_start_noflag(skb, NFTA_LIST_ELEM);
+	if (!elem)
+		return -1;
+
+	if (nla_put_be32(skb, NFTA_IPXLAT_MAPPING_TYPE,
+			 htonl(NFT_IPXLAT_MAPPING_EAM)) ||
+	    nla_put_in_addr(skb, NFTA_IPXLAT_MAPPING_ADDR4,
+			    eam->prefix4.addr) ||
+	    nla_put_be32(skb, NFTA_IPXLAT_MAPPING_LEN4,
+			 htonl(eam->prefix4.len)) ||
+	    nla_put_in6_addr(skb, NFTA_IPXLAT_MAPPING_ADDR6,
+			     &eam->prefix6.addr) ||
+	    nla_put_be32(skb, NFTA_IPXLAT_MAPPING_LEN6,
+			 htonl(eam->prefix6.len)))
+		return -1;
+
+	nla_nest_end(skb, elem);
+	return 0;
+}
+
+static int nft_ipxlat_dump_config(struct sk_buff *skb,
+				  const struct ipxlat_config *cfg)
+{
+	struct nlattr *list;
+	u32 i;
+
+	if (cfg->has_pref64 &&
+	    (nla_put_in6_addr(skb, NFTA_IPXLAT_PREF64_ADDR,
+			      &cfg->pref64.addr) ||
+	     nla_put_be32(skb, NFTA_IPXLAT_PREF64_LEN,
+			  htonl(cfg->pref64.len))))
+		return -1;
+
+	if (!cfg->eam_count)
+		return 0;
+
+	list = nla_nest_start_noflag(skb, NFTA_IPXLAT_MAPPINGS);
+	if (!list)
+		return -1;
+	for (i = 0; i < cfg->eam_count; i++)
+		if (nft_ipxlat_dump_eam(skb, &cfg->eams[i]))
+			return -1;
+	nla_nest_end(skb, list);
+	return 0;
+}
+
+static int nft_ipxlat_dump_dir(struct sk_buff *skb, enum nft_ipxlat_dir dir,
+			       const struct nft_ipxlat_stats *totals)
+{
+	struct nlattr *nest;
+	u64 packets, bytes;
+	int i;
+
+	nest = nla_nest_start_noflag(skb, nft_ipxlat_dir_attrs[dir]);
+	if (!nest)
+		return -1;
+
+	for (i = 0; i < NFT_IPXLAT_STAT_NUM; i++) {
+		packets = u64_stats_read(&totals->packets[dir][i]);
+		bytes = u64_stats_read(&totals->bytes[dir][i]);
+		if (nla_put_be64(skb, nft_ipxlat_stat_attrs[i].packets,
+				 cpu_to_be64(packets), NFTA_IPXLAT_STATS_PAD) ||
+		    nla_put_be64(skb, nft_ipxlat_stat_attrs[i].bytes,
+				 cpu_to_be64(bytes), NFTA_IPXLAT_STATS_PAD))
+			return -1;
+	}
+	nla_nest_end(skb, nest);
+	return 0;
+}
+
+static int nft_ipxlat_dump_stats(struct sk_buff *skb, struct nft_ipxlat *priv,
+				 bool reset)
+{
+	struct nft_ipxlat_stats totals;
+	int d, err = 0;
+
+	if (reset)
+		spin_lock(&priv->reset_lock);
+
+	nft_ipxlat_stats_fetch(priv, &totals);
+	for (d = 0; d < NFT_IPXLAT_DIR_NUM; d++) {
+		err = nft_ipxlat_dump_dir(skb, d, &totals);
+		if (err)
+			goto out;
+	}
+
+	/* Reset only once the statistics are in the message. The core may
+	 * still fail to fit NFTA_OBJ_USERDATA after them and dump the object
+	 * again in the next message, losing what was reset, as it may for
+	 * counter.
+	 */
+	if (reset)
+		nft_ipxlat_stats_reset(priv, &totals);
+out:
+	if (reset)
+		spin_unlock(&priv->reset_lock);
+	return err;
+}
+
+static int nft_ipxlat_obj_dump(struct sk_buff *skb, struct nft_object *obj,
+			       bool reset)
+{
+	struct nft_ipxlat *priv = nft_obj_data(obj);
+	int err;
+
+	/* also called for commit notifications, outside an RCU read section */
+	rcu_read_lock();
+	err = nft_ipxlat_dump_config(skb, rcu_dereference(priv->config));
+	rcu_read_unlock();
+	if (err)
+		return err;
+
+	return nft_ipxlat_dump_stats(skb, priv, reset);
+}
+
+static void nft_ipxlat_obj_destroy(const struct nft_ctx *ctx,
+				   struct nft_object *obj)
+{
+	struct nft_ipxlat *priv = nft_obj_data(obj);
+
+	ipxlat_config_free(rcu_dereference_protected(priv->config, true));
+	free_percpu(priv->stats);
+}
+
+static void nft_ipxlat_obj_update(struct nft_object *obj,
+				  struct nft_object *newobj)
+{
+	struct nft_ipxlat *newpriv = nft_obj_data(newobj);
+	struct nft_ipxlat *priv = nft_obj_data(obj);
+	struct ipxlat_config *cfg, *old;
+
+	/* the new object is destroyed right after the swap, so it must not
+	 * free the configuration it hands over
+	 */
+	cfg = rcu_dereference_protected(newpriv->config, true);
+	RCU_INIT_POINTER(newpriv->config, NULL);
+
+	old = rcu_replace_pointer(priv->config, cfg, true);
+	/* packets being translated finish with the previous configuration,
+	 * which is freed once they are done
+	 */
+	ipxlat_config_free_rcu(old);
+}
+
+static int nft_ipxlat_confirm(struct sk_buff *skb)
+{
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	const struct nf_ct_hook *ct_hook;
+	enum ip_conntrack_info ctinfo;
+	struct nf_conn *ct;
+
+	/* The translated packet leaves the original family here, so commit
+	 * its conntrack entry as LOCAL_IN or POST_ROUTING would have done.
+	 * Replies translated back into this family then find an established
+	 * entry, and NAT done before translation can be reversed. Conntrack
+	 * helpers are not run: they belong at the end of the original
+	 * family's path, which a translated packet never reaches, and may
+	 * rewrite or queue the packet.
+	 */
+	ct = nf_ct_get(skb, &ctinfo);
+	if (!ct || nf_ct_is_confirmed(ct))
+		return NF_ACCEPT;
+
+	ct_hook = rcu_dereference(nf_ct_hook);
+	if (ct_hook)
+		return ct_hook->confirm(skb);
+#endif
+	return NF_ACCEPT;
+}
+
+static void nft_ipxlat_emit_error(const struct nft_pktinfo *pkt,
+				  struct sk_buff *skb,
+				  const struct ipxlat_pktinfo *pi)
+{
+	struct net_device *ingress_dev;
+
+	/* The error goes back through the ingress device: skb->dev before
+	 * routing, skb_iif after it. Locally originated packets have neither
+	 * and get no error, their sender sees the drop as a failed send.
+	 */
+	if (nft_hook(pkt) == NF_INET_PRE_ROUTING)
+		ingress_dev = skb->dev;
+	else
+		ingress_dev = dev_get_by_index_rcu(nft_net(pkt), skb->skb_iif);
+	ipxlat_emit_icmp_error(ingress_dev, skb, pi);
+}
+
+/**
+ * nft_ipxlat_translate - translate a prepared packet into the other family
+ * @priv: object the packet is accounted to
+ * @pkt: packet info of the hook the rule runs at
+ * @skb: packet ipxlat_prepare accepted, possibly a segment of @pkt's
+ * @pi: packet info ipxlat_prepare filled for @skb
+ *
+ * The translated packet is received by the other family at PRE_ROUTING, or
+ * originates there with LOCAL_OUT at POST_ROUTING. @skb is always taken,
+ * whether it was handed over or dropped.
+ *
+ * Return: NF_STOLEN, carrying an errno for a local sender when the packet
+ * was dropped or the translated output failed.
+ */
+static unsigned int nft_ipxlat_translate(const struct nft_ipxlat *priv,
+					 const struct nft_pktinfo *pkt,
+					 struct sk_buff *skb,
+					 struct ipxlat_pktinfo *pi)
+{
+	enum skb_drop_reason reason = SKB_DROP_REASON_NETFILTER_DROP;
+	struct net *net = nft_net(pkt);
+	__be16 proto = skb->protocol;
+	unsigned int len = skb->len;
+	int err, l3mdev, drop_err;
+	bool trace;
+
+	/* a local sender sees a drop as NF_DROP would report it */
+	drop_err = -EPERM;
+
+	if (unlikely(nft_ipxlat_confirm(skb) != NF_ACCEPT))
+		goto drop;
+
+	if (unlikely(ipxlat_translate(net, skb, pi)))
+		goto drop;
+
+	/* keep nft tracing across the family change */
+	trace = skb->nf_trace;
+	ipxlat_scrub(skb);
+	skb->nf_trace = trace;
+
+	/* route before taking the packet, so that a local sender sees a
+	 * failure as an error from its send rather than a silent loss
+	 */
+	if (nft_hook(pkt) == NF_INET_POST_ROUTING) {
+		l3mdev = l3mdev_master_ifindex_rcu(nft_out(pkt));
+		err = ipxlat_route_output(net, skb, l3mdev);
+		if (unlikely(err)) {
+			reason = SKB_DROP_REASON_IP_OUTNOROUTES;
+			drop_err = err;
+			goto drop;
+		}
+	}
+
+	/* bound translation loops between rules of both families; the depth
+	 * only counts nested calls, which run with bottom halves disabled
+	 */
+	local_bh_disable();
+	if (unlikely(__this_cpu_read(nft_ipxlat_depth) >=
+		     NFT_IPXLAT_MAX_DEPTH)) {
+		local_bh_enable();
+		net_crit_ratelimited("%s: recursion limit reached\n", __func__);
+		goto drop;
+	}
+	__this_cpu_inc(nft_ipxlat_depth);
+	if (nft_hook(pkt) == NF_INET_PRE_ROUTING)
+		err = ipxlat_receive(skb);
+	else
+		err = ipxlat_output(net, skb);
+	__this_cpu_dec(nft_ipxlat_depth);
+	local_bh_enable();
+
+	/* the packet was handed over translated, whatever became of it */
+	nft_ipxlat_count(priv, proto, NFT_IPXLAT_STAT_TRANSLATED, len);
+
+	/* a local sender learns about a failure of the translated output */
+	if (nft_hook(pkt) == NF_INET_POST_ROUTING && err < 0)
+		return NFT_IPXLAT_STOLEN_ERR(err);
+	return NF_STOLEN;
+
+drop:
+	nft_ipxlat_count(priv, proto, NFT_IPXLAT_STAT_DROPPED, len);
+	kfree_skb_reason(skb, reason);
+	return NFT_IPXLAT_STOLEN_ERR(drop_err);
+}
+
+/**
+ * nft_ipxlat_segment - translate an aggregate one segment at a time
+ * @priv: object the segments are accounted to
+ * @cfg: configuration @skb was prepared with, used for all of its segments
+ * @pkt: packet info of the hook the rule runs at
+ * @skb: aggregate ipxlat_prepare accepted for per-segment translation
+ * @pi: packet info ipxlat_prepare filled for @skb
+ *
+ * @skb is always taken, as are its segments.
+ *
+ * Return: NF_STOLEN, carrying for a local sender the first errno met by the
+ * aggregate or one of its segments.
+ */
+static unsigned int nft_ipxlat_segment(const struct nft_ipxlat *priv,
+				       const struct ipxlat_config *cfg,
+				       const struct nft_pktinfo *pkt,
+				       struct sk_buff *skb,
+				       const struct ipxlat_pktinfo *pi)
+{
+	bool tx_path = nft_hook(pkt) == NF_INET_POST_ROUTING;
+	struct sk_buff *segs, *seg, *next;
+	struct ipxlat_pktinfo seg_pi;
+	unsigned int verdict;
+	int ret, err = 0;
+
+	/* At PRE_ROUTING the aggregate comes from the receive path, so its
+	 * ip_summed records a checksum already verified rather than one to
+	 * be completed, as on the way out.
+	 */
+	segs = __skb_gso_segment(skb, NETIF_F_SG, tx_path, 0);
+	if (IS_ERR_OR_NULL(segs)) {
+		nft_ipxlat_count(priv, skb->protocol, NFT_IPXLAT_STAT_DROPPED,
+				 skb->len);
+		kfree_skb_reason(skb, SKB_DROP_REASON_NETFILTER_DROP);
+		return NFT_IPXLAT_STOLEN_ERR(segs ? PTR_ERR(segs) : -EINVAL);
+	}
+	/* segments are a list of newly created skbs */
+	consume_skb(skb);
+
+	/* translate an aggregate one segment at a time */
+	skb_list_walk_safe(segs, seg, next) {
+		skb_mark_not_on_list(seg);
+
+		/* the segment is taken whatever the outcome */
+		ret = ipxlat_prepare(cfg, seg, &seg_pi);
+		if (unlikely(ret)) {
+			nft_ipxlat_count(priv, seg->protocol,
+					 NFT_IPXLAT_STAT_DROPPED, seg->len);
+			nft_ipxlat_emit_error(pkt, seg, &seg_pi);
+			kfree_skb_reason(seg, SKB_DROP_REASON_NETFILTER_DROP);
+			if (!err)
+				err = ret < 0 ? ret : -EINVAL;
+			continue;
+		}
+
+		verdict = nft_ipxlat_translate(priv, pkt, seg, &seg_pi);
+		if (!err)
+			err = NF_DROP_GETERR(verdict);
+	}
+	return err ? NFT_IPXLAT_STOLEN_ERR(err) : NF_STOLEN;
+}
+
+static void nft_ipxlat_obj_eval(struct nft_object *obj, struct nft_regs *regs,
+				const struct nft_pktinfo *pkt)
+{
+	const struct nft_ipxlat *priv = nft_obj_data(obj);
+	const struct ipxlat_config *cfg;
+	struct sk_buff *skb = pkt->skb;
+	struct ipxlat_pktinfo pi;
+	int ret;
+
+	/* one configuration for the packet and all of its segments */
+	cfg = rcu_dereference(priv->config);
+	ret = ipxlat_prepare(cfg, skb, &pi);
+
+	/* packets the engine does not handle continue unchanged */
+	if (ret == -ENOENT || ret == -EOPNOTSUPP)
+		return;
+
+	/* like the drops after translation, take the packet so that a local
+	 * sender learns why it was dropped
+	 */
+	if (unlikely(ret < 0)) {
+		nft_ipxlat_count(priv, skb->protocol, NFT_IPXLAT_STAT_DROPPED,
+				 skb->len);
+		nft_ipxlat_emit_error(pkt, skb, &pi);
+		kfree_skb_reason(skb, SKB_DROP_REASON_NETFILTER_DROP);
+		regs->verdict.code = NFT_IPXLAT_STOLEN_ERR(ret);
+		return;
+	}
+
+	/* An aggregate without a cross-family GSO mapping is segmented and
+	 * translated one segment at a time. Preparation just established that
+	 * the packet is ours to take, so its segments are ours too.
+	 */
+	if (unlikely(ret == IPXLAT_SEGMENT))
+		regs->verdict.code = nft_ipxlat_segment(priv, cfg, pkt, skb,
+							&pi);
+	else
+		regs->verdict.code = nft_ipxlat_translate(priv, pkt, skb, &pi);
+}
+
+static struct nft_object_type nft_ipxlat_obj_type;
+
+static const struct nft_object_ops nft_ipxlat_obj_ops = {
+	.type		= &nft_ipxlat_obj_type,
+	.size		= sizeof(struct nft_ipxlat),
+	.init		= nft_ipxlat_obj_init,
+	.destroy	= nft_ipxlat_obj_destroy,
+	.dump		= nft_ipxlat_obj_dump,
+	.update		= nft_ipxlat_obj_update,
+	.eval		= nft_ipxlat_obj_eval,
+};
+
+static struct nft_object_type nft_ipxlat_obj_type __read_mostly = {
+	.type		= NFT_OBJECT_IPXLAT,
+	.ops		= &nft_ipxlat_obj_ops,
+	.maxattr	= NFTA_IPXLAT_MAX,
+	.policy		= nft_ipxlat_policy,
+	.owner		= THIS_MODULE,
+};
+
+static int __init nft_ipxlat_module_init(void)
+{
+	return nft_register_obj(&nft_ipxlat_obj_type);
+}
+
+static void __exit nft_ipxlat_module_exit(void)
+{
+	nft_unregister_obj(&nft_ipxlat_obj_type);
+}
+
+module_init(nft_ipxlat_module_init);
+module_exit(nft_ipxlat_module_exit);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Ralf Lici <ralf@mandelbit.com>");
+MODULE_ALIAS_NFT_OBJ(NFT_OBJECT_IPXLAT);
+MODULE_DESCRIPTION("nftables stateless IPv4/IPv6 translation (SIIT) support");
diff --git a/net/netfilter/nft_objref.c b/net/netfilter/nft_objref.c
index 249ded517446..9bf434f5f607 100644
--- a/net/netfilter/nft_objref.c
+++ b/net/netfilter/nft_objref.c
@@ -25,6 +25,7 @@ void nft_objref_eval(const struct nft_expr *expr,
 static int nft_objref_validate_obj_type(const struct nft_ctx *ctx, u32 type)
 {
 	unsigned int hooks;
+	int err;
 
 	switch (type) {
 	case NFT_OBJECT_SYNPROXY:
@@ -35,6 +36,22 @@ static int nft_objref_validate_obj_type(const struct nft_ctx *ctx, u32 type)
 
 		hooks = (1 << NF_INET_LOCAL_IN) | (1 << NF_INET_FORWARD);
 
+		return nft_chain_validate_hooks(ctx->chain, hooks);
+	case NFT_OBJECT_IPXLAT:
+		if (ctx->family != NFPROTO_IPV4 &&
+		    ctx->family != NFPROTO_IPV6 &&
+		    ctx->family != NFPROTO_INET)
+			return -EOPNOTSUPP;
+
+		/* nat chains only see the first packet of a connection */
+		err = nft_chain_validate_dependency(ctx->chain,
+						    NFT_CHAIN_T_DEFAULT);
+		if (err < 0)
+			return err;
+
+		hooks = (1 << NF_INET_PRE_ROUTING) |
+			(1 << NF_INET_POST_ROUTING);
+
 		return nft_chain_validate_hooks(ctx->chain, hooks);
 	default:
 		break;
-- 
2.56.1

