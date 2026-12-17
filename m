Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535531;
	b=daSEVDSt6E2tftJGPWAB1pqrJYte2AAu/16uf0Sp+STHcrnIKqSoMEbNyX3HXXaQkkRu
	 KbIptMa8rqovn9wh49KEYSQeNPjcFRe5Tyq7nRTf0vZgzhg+oWq8+qtDrQ9OEZn3LEFJ9
	 Ti/nfjTu8Yq/+I5P526HiQcRdKhpeaEtBjLIfM8Mj+F3fx2CfDE3vaQ6iGtmLx8tsEUlD
	 JzMf+2tUK1Cl5obBpC374+uzrWc5meIvVW/hO6cvbPbJC6A6wsTPIMQJ9JJQgnTD+pZY/
	 qKjnQ6BKD4ellUbHUqRoKbBOlqvuX51hfx0UgUrcjvzUfahLztuKQSfF8mZN4lxFa8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dvbmkq4V9URXDYre/QFKpn9cehwSsM9yNbI5W70/IBg=;
	b=hQ7Jq5SdLFyh3zULhv4ijvkFkoC0rRvcxIsK80wngFF7ocFbX+8wQZ+fibMZXiTr5twJ
	 5isJ5E84onUUN9j6I+aDga4s1VFWaw1SbKqrP4xn1n+QL1jTfNhYMR5xgiF4hRI+uyJSl
	 251CeZLMOzLm/zgXPuadfYMvy5/t1uIj2LDeAXO3gyU72ub0rTyPsuYRFv+/oVghK9w+q
	 g/P5tUruRaaUXEofAQrHNcZvNy9tP/lqOwZJFzWB3M1p2+0CqyYhyADIoLPP7NQR+jVty
	 0hCGcpNdAHvipMjnTzyjZ9/WxUjNIK/81DmQw/A4l+t0zHHAMK5SoTRzvh8l0ARH0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CtZ8xAJs;
	arc=none smtp.remote-ip=209.85.219.100
Received: from mail-qv1-f100.google.com (mail-qv1-f100.google.com [209.85.219.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E246606A33F
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E246606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CtZ8xAJs
Received: by mail-qv1-f100.google.com with SMTP id 6a1803df08f44-923b32790c6so10332956d6.3
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535530; x=1798140330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dvbmkq4V9URXDYre/QFKpn9cehwSsM9yNbI5W70/IBg=;
        b=u22EH0iYYumB9lBm/MB9DYn7teYk3reTplH70tthlByHBfoFyKPQ4t7s+rYqeGoNr/
         /UohUsaNh9jxoYI4PM21v/sT2wR+O4FmwIbOmT7itY9X71gZYpqDILnZoGuFB0XGZCKl
         9qFT/rz66XDkdJ8p0Lae6nxctDzNX+DGOH17cYNyRwDkPYo3tpQi0fmwZN0ttpAHS973
         hvlYNGtgjop8lgJDkOEHkvhYUFSJ23Tlynno+2Mm0rCPa++9w0AleBqGkmDqt6qKxZDU
         E/16Vd6Zt1vCmGEJacXzdvosFgU35hdiii53kkMDoFaIl0BkltXoxS50EItiRraVRTqp
         bu8Q==
X-Forwarded-Encrypted: i=1; AL+hErHsmdY7rDLfCL7cbbTJER9u5GgfmyR5lttQ5PpDJA8tgci7wM0N8vpwN5rBwuv/sUDlQsRsaUTd6b5kEZ58F2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXNdJ342dvLpHloFtZT8mtSEVwBoitmB4eeSwRuTsC1ts7iQx8
	CJKgN90NSwTwbbUU03h6R9/OOTqEI3yo8F7xXMZ2TYIcnt5oGjEHm8/stFDWUR1rKHyx9VcNhSA
	mfHRESjp5njBfhv91kxwrvTQhKpRhmnTu0fYPSmQOGMWxYlHAeWuGzfWUZ/XWlNYR0MSk75AjJ8
	KbdbsA/slltZRzCQlgrtXEU6XMxgwjw5/hwcuZqqjuyZz5TdAtaFaxEZBTlm/U6UkzJ1MG8TvQG
	+r3/309+xvyXW832p3urhgRmfqo
X-Gm-Gg: AZFdTZcgZhEj1WZy+Ya0NjLpZMYIxI2bwXi37WRrU95pnj2mjsBxGnApoJW5uonCL8b
	YXXkyqhjNLP8d3wuj65vi5PC/XoQruLiqKkpsFlVKMqTlKboUrSrblT+RGHRq8qJyHJEa6GN1Bs
	O7vgP7wnjQmFQ7ACU93ysjk90Ez9DRjOrbj7FeawhPLxOnZvIw+/H78hhGHIM4hGFx9Iitana1D
	Oguw6RZEputUoNH14Y9YM/G3aCpafN41Wvt9KIVu+zR9GXeDEfr+1kDlijukODv4W3ZaDqSfgFH
	o0TSjsnhGvC+9AXwJoqiQdNggOZ7krn42sxDIYuZWJLhVigjA2W9+WjtttS75E/+u4+3LsRfqEh
	OoVpSYU5NDw9w5m7MtiLRGmqEqd1P+t5plDncAhrCUrkZuyO4HsOuj8fgQGi0voJ+Agx6Rz50xv
	edOuCRccHJqXlmJMiiv3jL7FD09Ip3CQyuK9j///mbOx8vnm1n
X-Received: by 2002:a05:6214:3101:b0:91e:9d18:6a61 with SMTP id 6a1803df08f44-924532bba54mr55550756d6.5.1797535529624;
        Thu, 17 Dec 2026 11:25:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-924357e0191sm693366d6.11.2026.12.17.11.25.29
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so221624785a.2
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535529; x=1798140329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dvbmkq4V9URXDYre/QFKpn9cehwSsM9yNbI5W70/IBg=;
        b=CtZ8xAJsqVn+F551ZV+manP5+Se9kVZeEJTIJuh9hAxDpfBZbif+eO6yySln5Py+N2
         ZRHsRgE0+hzOzBs1Z3UPci4ettiID0JDUqqnnc+lEGms2stABoxSmvx8C8PHNHtr9ZcY
         +ciNw594XdGNfFwXjnW2ex10K/Tq++aiEGPQc=
X-Forwarded-Encrypted: i=1; AL+hErFDmR72mHE0HLpm1HWUv8L/N7yU2flzWdENZk3+lU3UEiQfxExEZ4acRiCukpaD9RHE7IZ00Q63ESnGr9QGHkI=@vger.kernel.org
X-Received: by 2002:a05:620a:450f:b0:94a:d07c:c4a with SMTP id af79cd13be357-94f11d0e7a2mr546067585a.20.1797535528335;
        Thu, 17 Dec 2026 11:25:28 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:94a:d07c:c4a with SMTP id af79cd13be357-94f11d0e7a2mr546060385a.20.1797535527664;
        Thu, 17 Dec 2026 11:25:27 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	fw@strlen.de,
	netfilter-devel@vger.kernel.org,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	f.fainelli@gmail.com,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	olteanv@gmail.com,
	pabeni@redhat.com,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	willemb@google.com
Subject: [PATCH net-next v4 4/8] netfilter: flowtable: revalidate cached bridge destinations during GC
Date: Thu, 17 Dec 2026 11:24:53 -0800
Message-ID: <20261217192457.2164510-5-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A direct flowtable cache keeps using its resolved bridge port after a
client moves or its FDB entry disappears. Software-only and hardware-
capacity fallback owners also need to retire; walking only a driver's
installed hardware entries cannot fix them.

Retain route references for software bridge caches and reuse the cached
bridge-neighbour MAC to resolve the current untagged FDB path under RCU.
Revalidate each connection during GC and before admission. Retire only
flows whose cached egress moved, disappeared or changed its router MAC.
Other MACs and bridges do not affect the cache. Do not add a bridge
notification, namespace generation, or per-packet FDB lookup.

Recovery is asynchronous, normally one GC interval plus queued hardware
deletion. Recheck construction and pending hardware admission; changes
which race publication are caught by GC. Preserve unsupported stacked
paths and non-bridge cache semantics. Keep retained direct-route
references validation-only so unrelated route-generation changes do not
enable new packet or GC dst checks.

Exercise real GC removal and conntrack ownership release, unaffected
bridges and MACs, construction races, IPv6 lookup context, unsupported
paths and balanced route references in the standalone flowtable suite.

Fixes: 7a27f6ab4135 ("netfilter: flowtable: use dev_fill_forward_path() to obtain egress device")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase the per-flow bridge validation and retain its tests alongside
    the new synchronous-purge ownership regression in the prerequisite.

Changes in v3:
  - Replace v2's global bridge-FDB notification and namespace-wide
    generation with per-flow cached FDB revalidation during GC and
    admission, as suggested by Nikolay Aleksandrov. Do not modify bridge
    learning or packet lookup.
  - Retain validation-only routes for software bridge caches. Leave other
    MACs and bridges undisturbed and preserve unsupported-path semantics.
    Document asynchronous convergence through GC and hardware deletion.
  - Include standalone tests for actual GC removal, ownership and reference
    release, unaffected paths, construction races and unsupported context.

 include/net/netfilter/nf_flow_table.h   |   3 +
 net/netfilter/nf_flow_table_core.c      |  10 ++
 net/netfilter/nf_flow_table_core_test.c | 182 ++++++++++++++++++++++++
 net/netfilter/nf_flow_table_offload.c   |  77 +++++++++-
 net/netfilter/nf_flow_table_path.c      |   3 +
 5 files changed, 273 insertions(+), 2 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index e2889918ceaa9..77256ff986174 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -191,6 +191,7 @@ enum nf_flow_flags {
 	NF_FLOW_HW_DEAD,
 	NF_FLOW_HW_BIDIRECTIONAL,
 	NF_FLOW_HW_ESTABLISHED,
+	NF_FLOW_BRIDGE,
 };
 
 enum flow_offload_type {
@@ -211,6 +212,7 @@ struct flow_offload {
 #define nf_flowtable_time_stamp	(u32)jiffies
 
 unsigned long flow_offload_get_timeout(struct flow_offload *flow);
+bool nf_flow_bridge_stale(const struct flow_offload *flow);
 
 static inline __s32 nf_flow_timeout_delta(unsigned int timeout)
 {
@@ -218,6 +220,7 @@ static inline __s32 nf_flow_timeout_delta(unsigned int timeout)
 }
 
 struct nf_flow_route {
+	bool uses_bridge;
 	struct {
 		struct dst_entry		*dst;
 		struct {
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index adc6b38c06639..8cb64b0bd721e 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -166,9 +166,15 @@ static void nft_flow_dst_release(struct flow_offload *flow,
 void flow_offload_route_init(struct flow_offload *flow,
 			     struct nf_flow_route *route, bool keep_dst)
 {
+	/* Software bridge caches also need their L3 device for FDB validation.
+	 * Retaining these references must not change direct-route checks.
+	 */
+	keep_dst |= route->uses_bridge;
 	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL, keep_dst);
 	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY, keep_dst);
 	flow->type = NF_FLOW_OFFLOAD_ROUTE;
+	if (route->uses_bridge)
+		__set_bit(NF_FLOW_BRIDGE, &flow->flags);
 }
 EXPORT_SYMBOL_GPL(flow_offload_route_init);
 
@@ -338,6 +344,9 @@ int flow_offload_add(struct nf_flowtable *flow_table, struct flow_offload *flow)
 {
 	int err;
 
+	if (nf_flow_bridge_stale(flow))
+		return -ESTALE;
+
 	flow->timeout = nf_flowtable_time_stamp + flow_offload_get_timeout(flow);
 
 	err = rhashtable_insert_fast(&flow_table->rhashtable,
@@ -599,6 +608,7 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 
 	if (nf_flow_has_expired(flow) ||
 	    nf_ct_is_dying(flow->ct) ||
+	    nf_flow_bridge_stale(flow) ||
 	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
 	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
 	    nf_flow_custom_gc(flow_table, flow)) {
diff --git a/net/netfilter/nf_flow_table_core_test.c b/net/netfilter/nf_flow_table_core_test.c
index 0944b94cee62a..8366ee59b89d4 100644
--- a/net/netfilter/nf_flow_table_core_test.c
+++ b/net/netfilter/nf_flow_table_core_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <kunit/test.h>
+#include <linux/etherdevice.h>
 
 static void nf_flow_test_teardown_repeat(struct kunit *test)
 {
@@ -149,11 +150,192 @@ static void nf_flow_test_table_purge(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, refcount_read(&ct->ct_general.use), 1);
 }
 
+struct nf_flow_test_fdb {
+	struct net_device bridge;
+	struct net_device port[2];
+	struct net_device *destination[2];
+	struct nf_conn ct;
+	struct rtable route[FLOW_OFFLOAD_DIR_MAX];
+	struct flow_offload *flow;
+	u8 address[ETH_ALEN];
+	unsigned int lookups;
+	__be16 ether_type;
+	bool vlan;
+};
+
+static int nf_flow_test_fdb_path(struct net_device_path_ctx *ctx,
+				 struct net_device_path *path)
+{
+	struct nf_flow_test_fdb *fdb = container_of(ctx->dev, struct nf_flow_test_fdb, bridge);
+	struct net_device *port = fdb->destination[ctx->daddr[5] & 1];
+
+	fdb->lookups++;
+	fdb->ether_type = ctx->ether_type;
+	if (!port)
+		return -ENOENT;
+	path->type = DEV_PATH_BRIDGE;
+	path->dev = ctx->dev;
+	path->bridge.vlan_id = fdb->vlan;
+	path->bridge.vlan_mode = DEV_PATH_BR_VLAN_KEEP;
+	ctx->dev = port;
+	return 0;
+}
+
+static struct nf_flow_test_fdb *nf_flow_test_fdb_alloc(struct kunit *test)
+{
+	static const struct net_device_ops bridge_ops = {
+		.ndo_fill_forward_path = nf_flow_test_fdb_path,
+	};
+	static const struct net_device_ops port_ops;
+	static struct dst_ops dst_ops = { .family = AF_INET };
+	struct nf_flow_route route = { .uses_bridge = true };
+	const u8 address[ETH_ALEN] = { 2, 0, 0, 0, 0, 1 };
+	struct nf_flow_test_fdb *fdb;
+	unsigned int dir;
+
+	fdb = kunit_kzalloc(test, sizeof(*fdb), GFP_KERNEL);
+	if (!fdb)
+		return NULL;
+	fdb->flow = kzalloc_obj(*fdb->flow);
+	if (!fdb->flow)
+		return NULL;
+	ether_addr_copy(fdb->address, address);
+	fdb->bridge.dev_addr = fdb->address;
+	fdb->bridge.priv_flags = IFF_EBRIDGE;
+	fdb->bridge.netdev_ops = &bridge_ops;
+	fdb->bridge.mtu = 1500;
+	dev_net_set(&fdb->bridge, &init_net);
+	write_pnet(&fdb->ct.ct_net, &init_net);
+	fdb->ct.tuplehash[0].tuple.dst.protonum = IPPROTO_ICMP;
+	refcount_set(&fdb->ct.ct_general.use, 2);
+	set_bit(IPS_OFFLOAD_BIT, &fdb->ct.status);
+	fdb->flow->ct = &fdb->ct;
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		struct flow_offload_tuple *tuple = &fdb->flow->tuplehash[dir].tuple;
+		struct dst_entry *dst = &fdb->route[dir].dst;
+
+		fdb->port[dir].ifindex = 10 + dir;
+		fdb->port[dir].mtu = 1500;
+		fdb->port[dir].netdev_ops = &port_ops;
+		dev_net_set(&fdb->port[dir], &init_net);
+		fdb->destination[dir] = &fdb->port[0];
+		dst->dev = dir ? &fdb->port[0] : &fdb->bridge;
+		dst->ops = &dst_ops;
+		dst_init_metrics(dst, dst_default_metrics.metrics, true);
+		/* One fixture reference and one transferred route reference. */
+		rcuref_init(&dst->__rcuref, 2);
+		route.tuple[dir].dst = dst;
+		route.tuple[dir].xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
+		route.tuple[dir].out.ifindex = fdb->port[0].ifindex;
+		ether_addr_copy(route.tuple[dir].out.h_source, address);
+		eth_zero_addr(route.tuple[dir].out.h_dest);
+		tuple->dir = dir;
+		tuple->src_port = htons(10000 + dir);
+		tuple->l3proto = NFPROTO_IPV4;
+	}
+	flow_offload_route_init(fdb->flow, &route, false);
+	return fdb;
+}
+
+static void nf_flow_test_bridge_cache(struct kunit *test)
+{
+	static struct nf_flowtable_type type;
+	unsigned int i;
+
+	for (i = 0; i < 3; i++) {
+		struct nf_flowtable table = { .type = &type };
+		struct nf_flow_test_fdb *fdb, *other;
+		struct flow_offload *flow;
+		int err;
+
+		fdb = nf_flow_test_fdb_alloc(test);
+		other = nf_flow_test_fdb_alloc(test);
+		KUNIT_ASSERT_NOT_NULL(test, fdb);
+		KUNIT_ASSERT_NOT_NULL(test, other);
+		flow = fdb->flow;
+		KUNIT_EXPECT_TRUE(test, test_bit(NF_FLOW_BRIDGE, &flow->flags));
+		KUNIT_EXPECT_PTR_EQ(test, flow->tuplehash[0].tuple.dst_cache, &fdb->route[0].dst);
+		err = rhashtable_init(&table.rhashtable, &nf_flow_offload_rhash_params);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		KUNIT_ASSERT_EQ(test, flow_offload_add(&table, flow), 0);
+		/* A different bridge and a different MAC on this bridge can change
+		 * without retiring this cached connection or walking global listeners.
+		 */
+		other->destination[0] = NULL;
+		fdb->destination[1] = NULL;
+		rcu_read_lock();
+		nf_flow_offload_gc_step(&table, flow, NULL);
+		KUNIT_EXPECT_FALSE(test, test_bit(NF_FLOW_TEARDOWN, &flow->flags));
+		KUNIT_EXPECT_NOT_NULL(test, flow_offload_lookup(&table, &flow->tuplehash[1].tuple));
+		KUNIT_EXPECT_EQ(test, other->lookups, 0);
+		/* Move, delete or change the router MAC of this cached path. */
+		if (i == 0)
+			fdb->destination[0] = &fdb->port[1];
+		else if (i == 1)
+			fdb->destination[0] = NULL;
+		else
+			fdb->address[5]++;
+		KUNIT_EXPECT_TRUE(test, nf_flow_bridge_stale(flow));
+		/* Packet lookup does not repeat FDB resolution; GC bounds recovery. */
+		KUNIT_EXPECT_NOT_NULL(test, flow_offload_lookup(&table, &flow->tuplehash[1].tuple));
+		nf_flow_offload_gc_step(&table, flow, NULL);
+		KUNIT_EXPECT_FALSE(test, test_bit(IPS_OFFLOAD_BIT, &fdb->ct.status));
+		KUNIT_EXPECT_PTR_EQ(test,
+				    flow_offload_lookup(&table, &flow->tuplehash[1].tuple), NULL);
+		rcu_read_unlock();
+		flow_offload_free(other->flow);
+		rcu_barrier();
+		KUNIT_EXPECT_EQ(test, refcount_read(&fdb->ct.ct_general.use), 1);
+		KUNIT_EXPECT_EQ(test, rcuref_read(&fdb->route[0].dst.__rcuref), 1);
+		KUNIT_EXPECT_EQ(test, rcuref_read(&fdb->route[1].dst.__rcuref), 1);
+		rhashtable_destroy(&table.rhashtable);
+	}
+}
+
+static void nf_flow_test_bridge_construction_race(struct kunit *test)
+{
+	struct nf_flowtable table = {};
+	struct nf_flow_test_fdb *fdb;
+
+	fdb = nf_flow_test_fdb_alloc(test);
+	KUNIT_ASSERT_NOT_NULL(test, fdb);
+	fdb->destination[0] = &fdb->port[1];
+	/* Recheck a resolved path before publishing either cached direction. */
+	KUNIT_EXPECT_EQ(test, flow_offload_add(&table, fdb->flow), -ESTALE);
+	flow_offload_free(fdb->flow);
+	rcu_barrier();
+	KUNIT_EXPECT_EQ(test, rcuref_read(&fdb->route[0].dst.__rcuref), 1);
+}
+
+static void nf_flow_test_bridge_validation_scope(struct kunit *test)
+{
+	struct nf_flow_test_fdb *fdb;
+
+	fdb = nf_flow_test_fdb_alloc(test);
+	KUNIT_ASSERT_NOT_NULL(test, fdb);
+	fdb->flow->tuplehash[0].tuple.l3proto = NFPROTO_IPV6;
+	KUNIT_EXPECT_FALSE(test, nf_flow_bridge_stale(fdb->flow));
+	KUNIT_EXPECT_EQ(test, fdb->ether_type, htons(ETH_P_IPV6));
+	/* Do not mistake unsupported VLAN context for a proven client move. */
+	fdb->vlan = true;
+	KUNIT_EXPECT_FALSE(test, nf_flow_bridge_stale(fdb->flow));
+	clear_bit(NF_FLOW_BRIDGE, &fdb->flow->flags);
+	fdb->destination[0] = NULL;
+	fdb->lookups = 0;
+	KUNIT_EXPECT_FALSE(test, nf_flow_bridge_stale(fdb->flow));
+	KUNIT_EXPECT_EQ(test, fdb->lookups, 0);
+	flow_offload_free(fdb->flow);
+	rcu_barrier();
+}
+
 static struct kunit_case nf_flow_lifetime_cases[] = {
 	KUNIT_CASE(nf_flow_test_teardown_repeat),
 	KUNIT_CASE(nf_flow_test_hardware_retirement),
 	KUNIT_CASE(nf_flow_test_extend_after_teardown),
 	KUNIT_CASE(nf_flow_test_table_purge),
+	KUNIT_CASE(nf_flow_test_bridge_cache),
+	KUNIT_CASE(nf_flow_test_bridge_construction_race),
+	KUNIT_CASE(nf_flow_test_bridge_validation_scope),
 	{}
 };
 
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index f814f599d19d2..d55b83b80daa5 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -918,11 +918,80 @@ static struct neighbour *nf_flow_offload_neigh(const struct dst_entry *dst,
 								 other->src_v4.s_addr));
 }
 
+/* A bridge route retains its L3 neighbour on the bridge, while the direct
+ * transmit cache names a bridge port. Resolve that same neighbour through the
+ * current FDB instead of treating the different devices as unavailable context.
+ */
+static int nf_flow_offload_bridge_path(const struct flow_offload_tuple *tuple,
+				       struct net_device *dev, const u8 *mac)
+{
+	struct net_device_path_ctx ctx = {
+		.dev = dev,
+		.ether_type = htons(tuple->l3proto == NFPROTO_IPV4 ? ETH_P_IP : ETH_P_IPV6),
+		.ieee80211 = true,
+	};
+	struct net_device_path_stack stack;
+	const struct net_device_path *path;
+	int err;
+
+	if (!netif_is_bridge_master(dev))
+		return -EOPNOTSUPP;
+	ether_addr_copy(ctx.daddr, mac);
+	if (dev_fill_forward_path(&ctx, &stack) < 0)
+		return -ESTALE;
+	err = -EOPNOTSUPP;
+	path = &stack.path[0];
+	if (stack.num_paths != 2 || path->type != DEV_PATH_BRIDGE ||
+	    path->bridge.vlan_mode != DEV_PATH_BR_VLAN_KEEP || path->bridge.vlan_id)
+		goto out;
+	path = &stack.path[1];
+	if (path->type != DEV_PATH_ETHERNET && path->type != DEV_PATH_DSA &&
+	    path->type != DEV_PATH_IEEE80211)
+		goto out;
+	err = path->dev->ifindex == tuple->out.ifidx &&
+	      ether_addr_equal(dev->dev_addr, tuple->out.h_source) ? 0 : -ESTALE;
+out:
+	dev_fill_forward_path_release(&stack);
+	return err;
+}
+
+/* Revalidate only this flow's bridge paths, once per GC pass rather than
+ * every packet or on unrelated FDB activity. Unsupported stacked paths keep
+ * their existing cache semantics; hardware admission validates them separately.
+ */
+bool nf_flow_bridge_stale(const struct flow_offload *flow)
+{
+	bool stale = false;
+	unsigned int dir;
+
+	if (!test_bit(NF_FLOW_BRIDGE, &flow->flags))
+		return false;
+
+	rcu_read_lock();
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		const struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+		struct net_device *dev;
+
+		if (!tuple->dst_cache || tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+		dev = dst_dev_rcu(tuple->dst_cache);
+		if (nf_flow_offload_bridge_path(tuple, dev, tuple->out.h_dest) == -ESTALE) {
+			stale = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return stale;
+}
+
 static int __nf_flow_offload_validate(unsigned long cookie)
 {
 	struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
 	unsigned int dir;
 
+	if (nf_flow_bridge_stale(flow))
+		return -ESTALE;
+
 	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
 		struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
 		struct flow_offload_tuple *other = &flow->tuplehash[!dir].tuple;
@@ -954,8 +1023,12 @@ static int __nf_flow_offload_validate(unsigned long cookie)
 		if (!(READ_ONCE(neigh->nud_state) & NUD_VALID) ||
 		    !ether_addr_equal(mac, tuple->out.h_dest))
 			return -ESTALE;
-		if (dev->ifindex != tuple->out.ifidx)
-			return -EOPNOTSUPP;
+		if (dev->ifindex != tuple->out.ifidx) {
+			int err = nf_flow_offload_bridge_path(tuple, dev, mac);
+
+			if (err)
+				return err;
+		}
 	}
 	return 0;
 }
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 4ca6e09c7f8e8..0de7e465f9786 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -96,6 +96,7 @@ struct nft_forward_info {
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
+	bool uses_bridge;
 	enum flow_offload_xmit_type xmit_type;
 };
 
@@ -162,6 +163,7 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			}
 			break;
 		case DEV_PATH_BRIDGE:
+			info->uses_bridge = true;
 			if (is_zero_ether_addr(info->h_source))
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
@@ -270,6 +272,7 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 		route->tuple[dir].xmit_type = info.xmit_type;
 	}
 	route->tuple[dir].out.needs_gso_segment = info.needs_gso_segment;
+	route->uses_bridge |= info.uses_bridge;
 
 	return 0;
 }
