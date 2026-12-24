Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099163;
	b=ThTQ4mZucAj38T8QL1pG4EpBguJNgAYRUwB3CRZJRdlSuzGXhIMCrv2A6UUW/Y5EEm04
	 5W/VDeOrN1/IprI/menAzVrpjheqJQ99fTayPYRr0lflnAAvUy99ZpVXp2fwyQiCiX3ZY
	 AvtivfSeyQk+CfFNbMqSn8fO+F7W9MSBzwGsKC4Ncvgf7cTkzVjkEymU3sq3FiQF2vNBh
	 59WSpEgTxl7BACLPcFs/zhS3ybn0SjA4b06Nu6mpb5eau3U4nOxmxjMeOf/4e/Xacq5Nv
	 qhn0TlGDZcR4bBgVakeva+AdKGHhXoo+GfcZWmaHNvLq1uylz/ZNTMVlZP8ySjRY92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099163;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k2SHpTdqbpU3xHAAAZBMXxaIyEFRf8rt7n51jlLXXb0=;
	b=E7VwHSbCI3E/xqoQOO+/eVuTr0YC3oM0CZJlTIR6nI2HiMJOM+5HcPEmeH0OcL8RlH4g
	 r1G4Vx3D84bJwp8H4LFphdsoEHRWXIZ2g8s/UraDQyUrPfvffNmq5Dak49yCecVegucEO
	 y9cYetvoMVi65/C8lI3wM3PlllHxojsJCI3mqBS0hIShDIi/ZIlu2dL5UzLokWTzdXUVx
	 M4Zfvy0IiS0YmHrJI/j1Het5cnIH4HA9xxr0kaeC7ALUUGKogIXxa2PUWi7me868SV3SV
	 PJBsd2UHFEaMZoFsHmrI2LyvaVtQx0042NYS/D6CPC25nozhuE8PfMTeBAmBp98U8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jFrMpvAN;
	arc=none smtp.remote-ip=91.218.175.200
Received: from out-200.mta0.migadu.com (out-200.mta0.migadu.com [91.218.175.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8004A606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 07:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8004A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jFrMpvAN
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dsJqNUaHZspnsrlufWuxxQWUYusOovQOkB/ycmmX05U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798099160; v=1; x=1798703960;
 b=jFrMpvANzsn2izjbSrAQUD2VLYLLRbRGUjZolw3Fdt/GYDKoRWQeSq/G+1gAhmON13Nb9r3r
 jm4FkF1XcQAfyA8OXoExAzqJj97EM2+KDOTPLR+v4VvIG6C/v0sAHdyNHdTTDenReYLswD3IUz7
 xV8ea8rx0/3G/pE590yLh3Lo=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a7a0dd9eb781cf05;
	Thu, 24 Dec 2026 07:59:19 +0000
X-Mizu-Trace-ID: a7a0dd9eb781cf05
X-Migadu-Flow: FLOW_OUT
From: Qingfang Deng <qingfang.deng@linux.dev>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Felix Fietkau <nbd@nbd.name>,
	Asim Viladi Oglu Manizada <manizada@pm.me>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Wang Zhan <wang.zhan@smartx.com>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Cc: Alexander Duyck <alexander.duyck@gmail.com>
Subject: [RFC net] pppoe: require explicit support for PPPoE GSO
Date: Thu, 24 Dec 2026 15:58:52 +0800
Message-ID: <20261224075858.110997-1-qingfang.deng@linux.dev>
X-Mailer: git-send-email 2.53.0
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

A bridge can forward a PPPoE GRO packet to a device that supports TSO
and hardware checksumming. The inner GSO type alone lets the packet
reach the driver, even though the network header points to PPPoE and
ordinary TSO cannot update the PPPoE payload length.

Mark PPPoE packets with SKB_GSO_PPPOE on GRO completion and channel
transmit. Clear the bit on decapsulation in PPPoE and the flowtable.
Require NETIF_F_GSO_PPPOE in addition to the inner protocol features
so devices opt in through the existing GSO feature check. Move the
FCoE CRC feature to unused bit 56 to keep the GSO bits contiguous.

Skip the PPPoE and PPP headers when checking the IPv4 DF bit. For
partial GSO, set the PPPoE length to the payload of one full segment
and let the stack split off any shorter final segment. Fully segment
injected packets that lack the PPPoE GSO bit.

Fixes: 55a5d8fca836 ("net: pppoe: implement GRO/GSO support")
Suggested-by: Alexander Duyck <alexander.duyck@gmail.com>
Link: https://lore.kernel.org/netdev/CAKgT0Ucx2USkWr2eVu0ASybWkpj2CtBrb1N5Vm3qdJQmCxnKJA@mail.gmail.com/
Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
---
Local KUnit tests in QEMU and Intel igc_tso() injection tests on real
hardware reproduced the problem. OpenAI Codex (GPT-6.3) assisted with
the implementation and tests.
---

 Documentation/networking/netdev-features.rst | 11 ++++
 drivers/net/ppp/pppoe.c                      | 54 ++++++++++++++++----
 include/linux/netdev_features.h              |  7 +--
 include/linux/netdevice.h                    |  1 +
 include/linux/skbuff.h                       |  2 +
 net/core/dev.c                               | 10 ++--
 net/ethtool/common.c                         |  1 +
 net/netfilter/nf_flow_table_ip.c             |  2 +
 8 files changed, 71 insertions(+), 17 deletions(-)

diff --git a/Documentation/networking/netdev-features.rst b/Documentation/networking/netdev-features.rst
index 39d20158b691..1342a828a011 100644
--- a/Documentation/networking/netdev-features.rst
+++ b/Documentation/networking/netdev-features.rst
@@ -150,6 +150,17 @@ gso_size. On segmentation, it segments the payload on gso_size boundaries and
 replicates the network and UDP headers (fixing up the last one if less than
 gso_size).
 
+ * Transmit PPPoE segmentation offload
+
+NETIF_F_GSO_PPPOE allows a device to segment PPPoE session packets marked
+with SKB_GSO_PPPOE. The device must also support segmentation of the
+encapsulated protocol. The IP header follows the PPPoE session header
+and the two-byte PPP protocol field.
+
+Devices that copy the PPPoE header unchanged must include NETIF_F_GSO_PPPOE
+in gso_partial_features. The stack sets the PPPoE payload length for a
+full-sized segment and splits off any shorter final segment.
+
  * Transmit DMA from high memory
 
 On platforms where this is relevant, NETIF_F_HIGHDMA signals that
diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index 71b278b67db3..2a684eb7acca 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -78,6 +78,7 @@
 #include <net/netns/generic.h>
 #include <net/sock.h>
 #include <net/gro.h>
+#include <net/gso.h>
 
 #include <linux/uaccess.h>
 
@@ -373,8 +374,13 @@ static int pppoe_rcv(struct sk_buff *skb, struct net_device *dev,
 	if (ppp_skb_is_compressed_proto(skb))
 		goto drop;
 
-	if (!skb_is_gso(skb) && pskb_trim_rcsum(skb, len))
+	if (skb_is_gso(skb)) {
+		if (skb_unclone(skb, GFP_ATOMIC))
+			goto drop;
+		skb_shinfo(skb)->gso_type &= ~SKB_GSO_PPPOE;
+	} else if (pskb_trim_rcsum(skb, len)) {
 		goto drop;
+	}
 
 	ph = pppoe_hdr(skb);
 	pn = pppoe_pernet(dev_net(dev));
@@ -818,6 +824,7 @@ static int pppoe_xmit(struct ppp_channel *chan, struct sk_buff *skb)
 	struct pppox_sock *po = pppox_sk(sk);
 	struct net_device *dev = po->pppoe_dev;
 	struct pppoe_hdr *ph;
+	unsigned int headroom;
 	int data_len = skb->len;
 
 	/* The higher-level PPP code (ppp_unregister_channel()) ensures the PPP
@@ -834,11 +841,15 @@ static int pppoe_xmit(struct ppp_channel *chan, struct sk_buff *skb)
 	if (!dev)
 		goto abort;
 
-	/* Copy the data if there is no space for the header or if it's
-	 * read-only.
-	 */
-	if (skb_cow_head(skb, LL_RESERVED_SPACE(dev) + sizeof(*ph)))
+	headroom = LL_RESERVED_SPACE(dev) + sizeof(*ph);
+	if (skb_is_gso(skb)) {
+		/* Even payload-only clones share gso_type. */
+		if (skb_cow(skb, headroom))
+			goto abort;
+		skb_shinfo(skb)->gso_type |= SKB_GSO_PPPOE;
+	} else if (skb_cow_head(skb, headroom)) {
 		goto abort;
+	}
 
 	__skb_push(skb, sizeof(*ph));
 	skb_reset_network_header(skb);
@@ -1152,6 +1163,7 @@ static int pppoe_gro_complete(struct sk_buff *skb, int nhoff)
 	__be16 type = pppoe_hdr_proto(phdr);
 	struct packet_offload *ptype;
 	unsigned int len;
+	int err;
 
 	ptype = gro_find_complete_by_type(type);
 	if (!ptype)
@@ -1161,9 +1173,14 @@ static int pppoe_gro_complete(struct sk_buff *skb, int nhoff)
 	len = min(len, 0xFFFFU);
 	phdr->length = cpu_to_be16(len);
 
-	return INDIRECT_CALL_INET(ptype->callbacks.gro_complete,
-				  ipv6_gro_complete, inet_gro_complete,
-				  skb, nhoff + PPPOE_SES_HLEN);
+	/* Inner GRO callbacks can overwrite gso_type. */
+	err = INDIRECT_CALL_INET(ptype->callbacks.gro_complete,
+				 ipv6_gro_complete, inet_gro_complete,
+				 skb, nhoff + PPPOE_SES_HLEN);
+	if (!err)
+		skb_shinfo(skb)->gso_type |= SKB_GSO_PPPOE;
+
+	return err;
 }
 
 static struct sk_buff *pppoe_gso_segment(struct sk_buff *skb,
@@ -1189,15 +1206,30 @@ static struct sk_buff *pppoe_gso_segment(struct sk_buff *skb,
 
 	orig_type = skb->protocol;
 	__skb_pull(skb, PPPOE_SES_HLEN);
-	features &= ~NETIF_F_GSO_SOFTWARE;
+
+	/* Injected packets without SKB_GSO_PPPOE were checked for inner
+	 * offloads only. Force full segmentation even for device limits.
+	 */
+	if (unlikely(!(skb_shinfo(skb)->gso_type & SKB_GSO_PPPOE))) {
+		features &= ~NETIF_F_GSO_MASK;
+		SKB_GSO_CB(skb)->max_segs = 0;
+	}
+
 	segs = ptype->callbacks.gso_segment(skb, features);
-	if (IS_ERR_OR_NULL(segs))
+	if (IS_ERR_OR_NULL(segs)) {
+		skb->network_header = skb->mac_header + nhoff;
 		goto out;
+	}
 
 	skb = segs;
 	do {
 		phdr = (struct pppoe_hdr *)(skb_mac_header(skb) + nhoff);
-		len = skb->len - (nhoff + sizeof(*phdr));
+		/* Hardware replicates this header for each full-sized segment. */
+		if (skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL)
+			len = skb->head + SKB_GSO_CB(skb)->data_offset -
+			      (u8 *)(phdr + 1) + skb_shinfo(skb)->gso_size;
+		else
+			len = skb->len - (nhoff + sizeof(*phdr));
 		phdr->length = cpu_to_be16(len);
 		skb->network_header = (u8 *)phdr - skb->head;
 		skb->protocol = orig_type;
diff --git a/include/linux/netdev_features.h b/include/linux/netdev_features.h
index 8eb6b8033606..4b1b0e437c7b 100644
--- a/include/linux/netdev_features.h
+++ b/include/linux/netdev_features.h
@@ -54,10 +54,10 @@ enum {
 	NETIF_F_GSO_UDP_L4_BIT,		/* ... UDP payload GSO (not UFO) */
 	NETIF_F_GSO_FRAGLIST_BIT,		/* ... Fraglist GSO */
 	NETIF_F_GSO_ACCECN_BIT,		/* TCP AccECN w/ TSO (no clear CWR) */
+	NETIF_F_GSO_PPPOE_BIT,		/* ... PPPoE segmentation */
 	/**/NETIF_F_GSO_LAST =		/* last bit, see GSO_MASK */
-		NETIF_F_GSO_ACCECN_BIT,
+		NETIF_F_GSO_PPPOE_BIT,
 
-	NETIF_F_FCOE_CRC_BIT,		/* FCoE CRC32 */
 	NETIF_F_SCTP_CRC_BIT,		/* SCTP checksum offload */
 	NETIF_F_NTUPLE_BIT,		/* N-tuple filters supported */
 	NETIF_F_RXHASH_BIT,		/* Receive hashing offload */
@@ -79,7 +79,7 @@ enum {
 	NETIF_F_HW_TLS_RX_BIT,		/* Hardware TLS RX offload */
 
 	NETIF_F_GRO_HW_BIT,		/* Hardware Generic receive offload */
-	__UNUSED_NETIF_F_56,
+	NETIF_F_FCOE_CRC_BIT,		/* FCoE CRC32 */
 	NETIF_F_GRO_FRAGLIST_BIT,	/* Fraglist GRO */
 
 	NETIF_F_HW_MACSEC_BIT,		/* Offload MACsec operations */
@@ -158,6 +158,7 @@ enum {
 #define NETIF_F_HW_TLS_RX	__NETIF_F(HW_TLS_RX)
 #define NETIF_F_GRO_FRAGLIST	__NETIF_F(GRO_FRAGLIST)
 #define NETIF_F_GSO_FRAGLIST	__NETIF_F(GSO_FRAGLIST)
+#define NETIF_F_GSO_PPPOE	__NETIF_F(GSO_PPPOE)
 #define NETIF_F_HW_MACSEC	__NETIF_F(HW_MACSEC)
 #define NETIF_F_GRO_UDP_FWD	__NETIF_F(GRO_UDP_FWD)
 #define NETIF_F_HW_HSR_TAG_INS	__NETIF_F(HW_HSR_TAG_INS)
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc0..0ad73bfbfa26 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5607,6 +5607,7 @@ static inline bool net_gso_ok(netdev_features_t features, int gso_type)
 	BUILD_BUG_ON(SKB_GSO_FRAGLIST != (NETIF_F_GSO_FRAGLIST >> NETIF_F_GSO_SHIFT));
 	BUILD_BUG_ON(SKB_GSO_TCP_ACCECN !=
 		     (NETIF_F_GSO_ACCECN >> NETIF_F_GSO_SHIFT));
+	BUILD_BUG_ON(SKB_GSO_PPPOE != (NETIF_F_GSO_PPPOE >> NETIF_F_GSO_SHIFT));
 
 	return (features & feature) == feature;
 }
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..09d0059a1f1c 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -722,6 +722,8 @@ enum {
 
 	SKB_GSO_TCP_ACCECN = 1 << 19,
 
+	SKB_GSO_PPPOE = 1 << 20,
+
 	/* These indirectly map onto the same netdev feature.
 	 * If NETIF_F_TSO_MANGLEID is set it may mangle both inner and outer IDs.
 	 */
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..41a6dee22c4d 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -125,6 +125,7 @@
 #include <linux/err.h>
 #include <linux/ctype.h>
 #include <linux/if_arp.h>
+#include <linux/if_pppox.h>
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <net/ip.h>
@@ -3962,11 +3963,14 @@ static netdev_features_t gso_features_check(const struct sk_buff *skb,
 	 * segmentation-offloads.rst).
 	 */
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_TCPV4) {
+		int nhoff = skb_network_offset(skb);
 		const struct iphdr *iph;
 		struct iphdr _iph;
-		int nhoff = skb->encapsulation ?
-			    skb_inner_network_offset(skb) :
-			    skb_network_offset(skb);
+
+		if (skb->encapsulation)
+			nhoff = skb_inner_network_offset(skb);
+		else if (skb_shinfo(skb)->gso_type & SKB_GSO_PPPOE)
+			nhoff += PPPOE_SES_HLEN;
 
 		iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);
 
diff --git a/net/ethtool/common.c b/net/ethtool/common.c
index eb3a4bc67654..c9b61b999a62 100644
--- a/net/ethtool/common.c
+++ b/net/ethtool/common.c
@@ -55,6 +55,7 @@ const char netdev_features_strings[NETDEV_FEATURE_COUNT][ETH_GSTRING_LEN] = {
 	[NETIF_F_GSO_ESP_BIT] =		 "tx-esp-segmentation",
 	[NETIF_F_GSO_UDP_L4_BIT] =	 "tx-udp-segmentation",
 	[NETIF_F_GSO_FRAGLIST_BIT] =	 "tx-gso-list",
+	[NETIF_F_GSO_PPPOE_BIT] =	 "tx-pppoe-segmentation",
 
 	[NETIF_F_FCOE_CRC_BIT] =         "tx-checksum-fcoe-crc",
 	[NETIF_F_SCTP_CRC_BIT] =        "tx-checksum-sctp",
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e6f5..d70aab7b0645 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -451,6 +451,8 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 			skb->protocol = __nf_flow_pppoe_proto(skb);
 			skb_pull_rcsum(skb, PPPOE_SES_HLEN);
 			skb_reset_network_header(skb);
+			if (skb_is_gso(skb))
+				skb_shinfo(skb)->gso_type &= ~SKB_GSO_PPPOE;
 			break;
 		}
 	}
-- 
2.53.0

