Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848483;
	b=dcD5uZNvth0x0yo9bGwnw2GMhBRUkHLmaYyT/87rHeHGYm1HkPlpQSWfrGiUPWl9yDWJ
	 B6FQTBVYz4l3hcFILca6hvBDGgPlmTkQyMehR+TH4zXZgqNtcI/v9EzFY8meYSK3ph38M
	 Hkkhygb9GnA0GwGi3eV32pAsypgYLxaOXoCISqzW7mxjNuABBoKYmzyYMuNU0MU5MTB4G
	 nXIDyf+6szKQZtgKPaQB5o+Z/sYsrhCJ3HaJ+LSvNtIsHYLvpLc9AzmXZlaHcWVCqfxq+
	 dHnILEIxiV0Z7bGDOsUV2I5XFcxpaCzEOC/ROstIJcTyTAOYu8Ds3ufv+yY9DkRWDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=bSqqy8y9iCcey9nu3ILyM7fbpXGhJuxksNox5msiRns=;
	b=Tsam0OkaPv4mW7q7ypSPL1tXEFt28DMmuXemb61hLGAvNiN/9wcTISE1MMdWFVbSTxZX
	 EU81OBQjv0P/MYJqGBAs8TpXyWmeZPantTkAIySbc0EPwaZc8Oa6N4hyk4KvFPT7/sJuN
	 YtXggiO0mEWG2gwX3um/csVRX6nWeY0wituzjNQpbODK9qR2jysJQQ3efIzkttJ2YvazL
	 pOLfU3p+BMolj30YBK67SekRZr1uR4eVydg2UgHqKVT6cvnSqW4TcdX2b2nrPk54tSQUI
	 2aTnU9ha4eKAr6Zler/i2thnmyyclen2x03uGXVh3cVezIaC5Sd/lp0Ug+s2KOMl3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aIK4JcPA;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA505606A6BB
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 20:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA505606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aIK4JcPA
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f045b921caso9134255ad.3
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848478; x=1797453278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSqqy8y9iCcey9nu3ILyM7fbpXGhJuxksNox5msiRns=;
        b=v+E8Yp2bCGE0k4lNbyZvWV1F/2eN4rp+0jRyYVuPkpgbpPSqiD3lxGFqW2jcUvFQqi
         FAmmTTz7AghIsPTdWiahmqaV22hLadsd+wRDdiI5Boa3QADE754GAo++aPNfK/fJ58Z4
         Xh8LQ1O2nciMWV4DwlGPMRlVm9F55zf1LEiLvYPg1TSzSmR+fyYWeu+pbx5I92RNUJZZ
         2c6D3fSwzKXf1qq0JfJ9ET+1+B2T473JcIn7vsBLPDQe+f3xVBlkh0hDlrAlD6BRoif9
         luTS03kSNqUqESrahtmW+oD3ahzB9Ns+/UFdRBlNyDmtmgmSE/Ji0ThqVBKWiZV7ppaF
         zFJw==
X-Forwarded-Encrypted: i=1; AL+hErHWodL985W9xdlvB52L8/IwT8mWxrL9UAhNH3LCA/XiHvCC9QT0uJA97xpoRgUjeJoFYeiUt4MuuJYLXQ19AYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5FFXe7PoCe+TxWhrCoAsNMGfWKAbitTI5XF5zdK30jaPP9UQU
	jvdGvdpXOGmrBp00sniZmzp2qS8oh75cE6PcGCYcAtSVoGsVcZE+IYrLghDOxkrQUgBRHFUZHIy
	2Bp1wepmt7Dli6wUYNChWWbq6lenJzgSb+PaMWb+jDPMPgT+WaSWtgk7lawsxyIesV+pNCNU0Fd
	tlLQfk/83NLhbXsI/BxUEI8bPchFEF+y7QYLh6fDjg2gij8/CzCDTYpEpbq0Vz6WZZe+N6/LF/0
	Ec/DufDU7PcrFnq0aD34Rbp+UDj
X-Gm-Gg: AZFdTZfbXJNrG+Tk87Z97fGngm2p0E14vXJb7GEI6jnpvRGiwmHxrC5/Zusx2/3Fx/I
	Q8RVrGMioDVgSldr6qHKUXJZ1eGiOc4ap+6tw3+SramDLqriLVmdHLkSAe3SLb3lsdiTXByyltM
	C/nlqvZsC84nEFSHx+H7irGlxAmw/NDLPMMk6kAEpVntN18F2bXp7afH7Q1h/3LAk5rBQ11WvXO
	+1ZbhYk7dP+Gw7+1I5xWho/d0mC9Ba3buuqvzCGrikGsPs2hQiTJ9qgzaSLMtZKJqulMdajNXjy
	N/kgOkwjDpAUO9p9JYtjRUKpm4f9rUgrryxgM8Jp925qTyXHxKWpwLq7w5liEfTvwXv8Yycm8hM
	6bw+mSN4OB9ERYctPIYpufadhALgvGcurN6S5tkLXjMBB8dIxXP6i/5oO6Rb4jljS9D6NzOaeEx
	+nx1/ssJX8f5j3r0Cw02IxPDMT9WMA5tr6SQm0ykRvzow=
X-Received: by 2002:a17:90b:3950:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3b86f72721fmr4256763a91.39.1796848478212;
        Wed, 09 Dec 2026 12:34:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f9465d8sm58359a91.5.2026.12.09.12.34.37
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so23896961cf.3
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848477; x=1797453277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSqqy8y9iCcey9nu3ILyM7fbpXGhJuxksNox5msiRns=;
        b=aIK4JcPAfeEK+lhZlI1bDUsfs36B91FQxbTMUH5aKPKDMaN0wvXZ478N2fq7HOZPbS
         v0bGzkbAuh4b53Mih356/KGtwcrXJP14yqHZOAVDgo8N4fcOKlxQakuGHmBMQ40QRp5S
         RvblRMU5VCvv234O0/Z8UmfOV3sdHPnsD8eN0=
X-Forwarded-Encrypted: i=1; AL+hErEjeQGWlWX46pNsdJBCIQAcDcLT+TMSaCHjFHJAg3PqufajHvtF4dCOm7nAR1hORaS/Q+6Hmps2TsqMiWJ6hVE=@vger.kernel.org
X-Received: by 2002:ac8:5f0f:0:b0:532:9282:ea51 with SMTP id d75a77b69052e-55e7da31c62mr57506931cf.38.1796848476801;
        Wed, 09 Dec 2026 12:34:36 -0800 (PST)
X-Received: by 2002:ac8:5f0f:0:b0:532:9282:ea51 with SMTP id d75a77b69052e-55e7da31c62mr57506411cf.38.1796848476280;
        Wed, 09 Dec 2026 12:34:36 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:35 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	olteanv@gmail.com,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 4/8] netfilter: flowtable: revalidate cached bridge destinations during GC
Date: Wed,  9 Dec 2026 12:34:07 -0800
Message-ID: <20261209203411.1103378-5-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
index 99cb087ff0b2b..d5e1c3713d642 100644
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
index 43dacdcdd5979..2d3a3670cc9b1 100644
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
@@ -597,6 +606,7 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 
 	if (nf_flow_has_expired(flow) ||
 	    nf_ct_is_dying(flow->ct) ||
+	    nf_flow_bridge_stale(flow) ||
 	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
 	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
 	    nf_flow_custom_gc(flow_table, flow)) {
diff --git a/net/netfilter/nf_flow_table_core_test.c b/net/netfilter/nf_flow_table_core_test.c
index 9bc7338add82d..4659462c319a4 100644
--- a/net/netfilter/nf_flow_table_core_test.c
+++ b/net/netfilter/nf_flow_table_core_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <kunit/test.h>
+#include <linux/etherdevice.h>
 
 static void nf_flow_test_teardown_repeat(struct kunit *test)
 {
@@ -110,10 +111,191 @@ static void nf_flow_test_extend_after_teardown(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, refcount_read(&ct->ct_general.use), 2);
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
+	KUNIT_CASE(nf_flow_test_bridge_cache),
+	KUNIT_CASE(nf_flow_test_bridge_construction_race),
+	KUNIT_CASE(nf_flow_test_bridge_validation_scope),
 	{}
 };
 
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 7e36a037eb891..b931d23eb54e7 100644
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
index 841f099434d98..e28f110686067 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -96,6 +96,7 @@ struct nft_forward_info {
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
+	bool uses_bridge;
 	enum flow_offload_xmit_type xmit_type;
 };
 
@@ -157,6 +158,7 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			}
 			break;
 		case DEV_PATH_BRIDGE:
+			info->uses_bridge = true;
 			if (is_zero_ether_addr(info->h_source))
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
@@ -265,6 +267,7 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 		route->tuple[dir].xmit_type = info.xmit_type;
 	}
 	route->tuple[dir].out.needs_gso_segment = info.needs_gso_segment;
+	route->uses_bridge |= info.uses_bridge;
 
 	return 0;
 }
