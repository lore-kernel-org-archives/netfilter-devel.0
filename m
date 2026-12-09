Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848475;
	b=0F3BwRq9OQgdog+dZDw4Mbcybw3VD9GHd3EWNaSYWVjpsnQL27cRZW6J8hnDn0+oBBwy
	 QXjyvawpH9O21wkbVB+ZhXfdm12tusuopBtwi4K8tYeOY6qDX0uOOU070YDO1irXYvBSh
	 ruxx77u6ar2NoMsMcMigjxSnyokVamynxa48YBa6EpeDzXXDWyZIDEEC/VBns2BICP2od
	 qrQQFf0cZ3DLRUUaPfHZCNqBXl199jaGIjRqZ4/3S/7wHyEvpWMZWfqsUWFnG+mpAYDL5
	 q6QxcdgqjTtC6uR2/UuMg6rhFLAM2QYcAiSxm1kyswhxHby88b70wIwIcihm232nHBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848475;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=hQFY3xYQ0GzP5joGPEitkLvgCoLWAUvu5jTIiG+4vKs=;
	b=kUNuQounelh7kbHIh+6V/kWUgfn4oa3CK4rYQKpfLBVnrPPxQjyH1YzGULHiUi997zSR
	 jTPlFLKzgLI86uAPH/PDslfpBtBpx1lasCs5N2/WDdoYEKqhnuSsom4PkkJrkp1boiYHF
	 hKVJaXC/6/NUeD+aN0YanyZQ3Li/8Ic4CeMrEWlPYwq7jkG45q/knm+wEXEHqtI4Rn4PY
	 MLJIt4H/MWhwWRR0yu4RgH3EOrIffsRUnn+ZUaTQZDgkzBJZjSvxvTEdCxprcRaO3VDHG
	 vxQD9EitqZ1GX4UppzNIzQpEJj1eAvc9/pBxc0jJ02B+CSXADiB0nfNQTlWqbe3hfAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="fm/0AM5V";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6E2606A6BC
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 20:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6E2606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fm/0AM5V
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so667908a91.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848474; x=1797453274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hQFY3xYQ0GzP5joGPEitkLvgCoLWAUvu5jTIiG+4vKs=;
        b=dvTmjdXkHy8sc3dDjtdjkUBvSm249P8Eg2Ks2JZNiPNDuurNf6atOLzGNGUZqXfHME
         NcJ6mh0Sup+5HIWsWTN9j6CNwAU6MyI+qmLb8Xt91i2qbzv3R4HmdIqPMDocrcUMnC80
         NXRbRtmOSfgKoCDDJtOR9LX1BYWh9pszxKX+5XGf/SJyySijAKrSL35mrpFBzsGRlFKZ
         ijzlbXmZrMf12PQjJ+pJ2qE8Uc1nfK1dJ/1ZvzPDvIlfeuMBwXBzgljaPa7BCCvMxlBF
         CamDqgq3Dxfxac+XOAK2/61KKXL+ix25weOwppN1Qj0oJC/jShe3YQy13LuvlHpRQ/kN
         RSxA==
X-Forwarded-Encrypted: i=1; AL+hErFYpLtOAr6eaTZ/ut/2i74N+qO00Jg+zL5/vN1GdUQ7EyuY9tGwUoN1vndEhaBsWWaF9H33/TgFfN/WmUJwZO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWpS2TQtkNPP4F22q/ML/vXECF80y8OWGU7vYE97eQZocB1Ona
	CYmG/8lrqK3H3NX+8H5Jff8sB8BkeDIYAZQjhApW5NmqBMoJTsWDSUzwJOjtmDw3mf8PmiGGW38
	fPdvJblpMb9zryfv7zIIYWYEYucD6pySFfSGogiR2NrF64+v9SCnSm6EvWXLkBOfi4syFGmzWy9
	vkX2u9H46RciseNYsZRnXr19l4Bt3CM5p3+f3EKbr6n6CfpDqG+Kn8tJdSVa3JCXcQf767MCXvc
	QNW1bOC5Sdaqct4kbe11B+zqaHO
X-Gm-Gg: AZFdTZcSUFLeqoGqBYn1nZxGFODSZhxHrimv0hxbIxs6+uinPQKSMxEXQ9El7yJ0uQx
	GGYUo6yxf2d1TT61k68VstbnKuGkIbAIDOxgIlwtTzcTrU50UtLSO7+y8IPW0hEhUZjf5+R2sAu
	KBqr7vfG4SX0lYPhcXiggNQhUXj1K8RgkzVn5JRBoCbo6tivC9yawb4qKdlRN7xq1JkaI8FdA/Z
	N3xvus2x9KesBjVhVq5fV+4tI0A8WNXJYY4m2I0Seg7uM2bPEPoW6cOFwvfdchaX5YVPQ8agY/c
	RpMAdnaqO5ztm58qu+p+YcCDwrxQVMOjBV82Ndhzq92ycM56CNzn2DlsstO0oj4nutKiMMEfnZL
	awQv0vbJjXWuIClqBjwT8v9eVPJZPlzsNdHGKpBlPIfZQ8lIGwfruQ+nQys6upb1I/CO2pq/QJh
	4TdhVMG4TDtiHt8SIAMDvEnO7j1mvqaTWShB3+b0DeNfk=
X-Received: by 2002:a17:90b:4a83:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b86f6badd3mr3480962a91.33.1796848474329;
        Wed, 09 Dec 2026 12:34:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f94549bsm48531a91.2.2026.12.09.12.34.33
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c13273dso24632971cf.1
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848473; x=1797453273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQFY3xYQ0GzP5joGPEitkLvgCoLWAUvu5jTIiG+4vKs=;
        b=fm/0AM5VDAO+0A0CLOoxX1WLP2Y+JXbBQIzLFBzP6yZH3U2fuOQWSZaDvVhsAqcNtV
         gRHyQuOW3CSjOgQHYuJvnAGZcQk11aJEilZSNBhxW6QwrUW3SyI4eIHj3egOdX09JrC5
         x7hmhvTNuYPlsdr2ClurwAXp+L8jicOZj0NYs=
X-Forwarded-Encrypted: i=1; AL+hErENuKTuO+lOaZgwA6kwmI3YNA4sUlqpKIMWBQwOjP4K1DveBnYQa0WguW+Q13ebjEcIrK+SI3sIg0d/O1s7LAc=@vger.kernel.org
X-Received: by 2002:a05:622a:228a:b0:536:699d:9a1c with SMTP id d75a77b69052e-55e7d91100amr62204641cf.2.1796848472802;
        Wed, 09 Dec 2026 12:34:32 -0800 (PST)
X-Received: by 2002:a05:622a:228a:b0:536:699d:9a1c with SMTP id d75a77b69052e-55e7d91100amr62204191cf.2.1796848472314;
        Wed, 09 Dec 2026 12:34:32 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:31 -0800 (PST)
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
Subject: [PATCH net-next v3 3/8] net: flow_offload: allow drivers to validate and invalidate cached paths
Date: Wed,  9 Dec 2026 12:34:06 -0800
Message-ID: <20261209203411.1103378-4-florian.fainelli@broadcom.com>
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

A classifier can lack the mark, DSCP and output-interface context used
to select its forwarding path. Provide optional owner validation and
invalidation callbacks so an accelerator can validate the actual cached
routes and Ethernet peers without mistaking a partial FIB lookup for
proof that a software path is stale.

Retain direct-path dst references for hardware consumers and mark those
held only for driver validation. Keep the existing automatic route-check
policy for direct, neighbour, tunnel and XFRM paths. Validate without
creating a neighbour; missing or unsupported context is unavailable
validation rather than a stale software owner. Optionally return the
authoritative peer MAC from the reverse direct Ethernet path.

Invalidation marks the owning connection for teardown. Owners retain
cookies through an RCU grace period after DESTROY and drivers stop new
callbacks when rules are destroyed. Keep conntrack ownership until the
asynchronous deletion completes.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
    cache validation, and bridge STP accessor preparation. Keep this patch
    independent of bridge, netevent and network-namespace changes.

 include/net/flow_offload.h            | 14 ++++
 include/net/netfilter/nf_flow_table.h |  8 ++-
 net/netfilter/nf_flow_table_core.c    | 12 ++--
 net/netfilter/nf_flow_table_offload.c | 97 +++++++++++++++++++++++++++
 net/netfilter/nft_flow_offload.c      |  6 +-
 5 files changed, 128 insertions(+), 9 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee143080..ab5c0677debb4 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -697,6 +697,20 @@ struct flow_cls_offload {
 	bool use_act_stats;
 	unsigned long cookie;
 	struct flow_rule *rule;
+	/* Optional owner notification when a rule no longer represents the path.
+	 * Call under RCU; the owner retains the cookie and callback until a
+	 * grace period after DESTROY. Drivers must stop new calls at DESTROY.
+	 * The callback must not sleep or call back into the offload driver.
+	 */
+	void (*invalidate)(unsigned long cookie);
+	/* Optional cached-path validation, called under RCU during REPLACE.
+	 * Return 0 for a valid path, -ESTALE for a demonstrably stale path,
+	 * or -EOPNOTSUPP when validation is unavailable. Do not sleep or
+	 * call back into the driver. The callback does not invalidate its owner.
+	 * If ingress_mac is non-NULL, also return the peer MAC from the cached
+	 * reverse Ethernet path, or -EOPNOTSUPP if it is unavailable.
+	 */
+	int (*validate)(unsigned long cookie, u8 *ingress_mac);
 	struct flow_stats stats;
 	u32 classid;
 };
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb1407..99cb087ff0b2b 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -154,7 +154,8 @@ struct flow_offload_tuple {
 					encap_num:2,
 					needs_gso_segment:1,
 					tun_num:2,
-					in_vlan_ingress:2;
+					in_vlan_ingress:2,
+					dst_validation_only:1;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -305,7 +306,7 @@ nf_flow_table_offload_del_cb(struct nf_flowtable *flow_table,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route);
+			     struct nf_flow_route *route, bool keep_dst);
 
 int flow_offload_add(struct nf_flowtable *flow_table, struct flow_offload *flow);
 void flow_offload_refresh(struct nf_flowtable *flow_table,
@@ -313,7 +314,8 @@ void flow_offload_refresh(struct nf_flowtable *flow_table,
 
 static inline bool nf_flow_dst_check(struct flow_offload_tuple *tuple)
 {
-	if (!tuple->dst_cache)
+	/* A driver-only reference must not change direct-path/GC semantics. */
+	if (!tuple->dst_cache || tuple->dst_validation_only)
 		return true;
 
 	return dst_check(tuple->dst_cache, tuple->dst_cookie);
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 0efa55de878ee..43dacdcdd5979 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -96,7 +96,7 @@ static struct dst_entry *nft_route_dst_fetch(struct nf_flow_route *route,
 
 static int flow_offload_fill_route(struct flow_offload *flow,
 				   struct nf_flow_route *route,
-				   enum flow_offload_tuple_dir dir)
+				   enum flow_offload_tuple_dir dir, bool keep_dst)
 {
 	struct flow_offload_tuple *flow_tuple = &flow->tuplehash[dir].tuple;
 	struct dst_entry *dst = nft_route_dst_fetch(route, dir);
@@ -127,7 +127,9 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 
 	switch (route->tuple[dir].xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		if (route->tuple[!dir].in.num_tuns) {
+		flow_tuple->dst_validation_only = keep_dst &&
+			!route->tuple[!dir].in.num_tuns;
+		if (keep_dst || route->tuple[!dir].in.num_tuns) {
 			flow_tuple->dst_cache = dst;
 			flow_tuple->dst_cookie =
 				flow_offload_dst_cookie(flow_tuple);
@@ -162,10 +164,10 @@ static void nft_flow_dst_release(struct flow_offload *flow,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route)
+			     struct nf_flow_route *route, bool keep_dst)
 {
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL);
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL, keep_dst);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY, keep_dst);
 	flow->type = NF_FLOW_OFFLOAD_ROUTE;
 }
 EXPORT_SYMBOL_GPL(flow_offload_route_init);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6a..7e36a037eb891 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -7,7 +7,10 @@
 #include <linux/netdevice.h>
 #include <linux/tc_act/tc_csum.h>
 #include <net/flow_offload.h>
+#include <kunit/static_stub.h>
+#include <net/arp.h>
 #include <net/ip_tunnels.h>
+#include <net/route.h>
 #include <net/netfilter/nf_flow_table.h>
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_conntrack.h>
@@ -885,6 +888,98 @@ static int nf_flow_offload_alloc(const struct flow_offload_work *offload,
 	return 0;
 }
 
+static struct flow_offload *nf_flow_offload_cookie_flow(unsigned long cookie)
+{
+	struct flow_offload_tuple *tuple = (struct flow_offload_tuple *)cookie;
+	struct flow_offload_tuple_rhash *tuplehash;
+	struct flow_offload *flow;
+
+	tuplehash = container_of(tuple, struct flow_offload_tuple_rhash, tuple);
+	flow = container_of(tuplehash, struct flow_offload, tuplehash[tuple->dir]);
+	return flow;
+}
+
+static void nf_flow_offload_invalidate(unsigned long cookie)
+{
+	flow_offload_teardown(nf_flow_offload_cookie_flow(cookie));
+}
+
+/* Look up the next hop of a cached IPv4 route without creating an entry:
+ * a neighbour which was garbage collected does not make the path stale.
+ * Must be called under RCU.
+ */
+static struct neighbour *nf_flow_offload_neigh(const struct dst_entry *dst,
+					       struct net_device *dev,
+					       const struct flow_offload_tuple *other)
+{
+	KUNIT_STATIC_STUB_REDIRECT(nf_flow_offload_neigh, dst, dev, other);
+	return __ipv4_neigh_lookup_noref(dev,
+					 (__force u32)rt_nexthop(dst_rtable(dst),
+								 other->src_v4.s_addr));
+}
+
+static int __nf_flow_offload_validate(unsigned long cookie)
+{
+	struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+	unsigned int dir;
+
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+		struct flow_offload_tuple *other = &flow->tuplehash[!dir].tuple;
+		struct dst_entry *dst = tuple->dst_cache;
+		struct net_device *dev;
+		struct neighbour *neigh;
+		u8 mac[ETH_ALEN];
+
+		if (!dst)
+			return -EOPNOTSUPP;
+		/* This is the actual route selected with the packet's policy
+		 * context, including mark, DSCP and the reverse lookup's oif.
+		 */
+		if (!dst_check(dst, tuple->dst_cookie))
+			return -ESTALE;
+		if (tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+		/* A stacked path may have a different final Ethernet neighbour.
+		 * Do not mistake that unsupported context for a stale owner.
+		 */
+		dev = dst_dev_rcu(dst);
+		if (tuple->l3proto != NFPROTO_IPV4)
+			return -EOPNOTSUPP;
+		/* Without an entry the path is not proven stale. */
+		neigh = nf_flow_offload_neigh(dst, dev, other);
+		if (!neigh)
+			return -EOPNOTSUPP;
+		neigh_ha_snapshot(mac, neigh, dev);
+		if (!(READ_ONCE(neigh->nud_state) & NUD_VALID) ||
+		    !ether_addr_equal(mac, tuple->out.h_dest))
+			return -ESTALE;
+		if (dev->ifindex != tuple->out.ifidx)
+			return -EOPNOTSUPP;
+	}
+	return 0;
+}
+
+static int nf_flow_offload_validate(unsigned long cookie, u8 *ingress_mac)
+{
+	int err;
+
+	rcu_read_lock();
+	err = __nf_flow_offload_validate(cookie);
+	if (!err && ingress_mac) {
+		const struct flow_offload_tuple *tuple = (void *)cookie;
+		struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+		const struct flow_offload_tuple *other = &flow->tuplehash[!tuple->dir].tuple;
+
+		if (other->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			err = -EOPNOTSUPP;
+		else
+			ether_addr_copy(ingress_mac, other->out.h_dest);
+	}
+	rcu_read_unlock();
+	return err;
+}
+
 static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 				 __be16 proto, int priority,
 				 enum flow_cls_command cmd,
@@ -896,6 +991,8 @@ static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 	cls_flow->common.extack = extack;
 	cls_flow->command = cmd;
 	cls_flow->cookie = (unsigned long)tuple;
+	cls_flow->invalidate = nf_flow_offload_invalidate;
+	cls_flow->validate = nf_flow_offload_validate;
 }
 
 static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index d3c5651dd6997..05207ca808ee7 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -113,7 +113,11 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (!flow)
 		goto err_flow_alloc;
 
-	flow_offload_route_init(flow, &route);
+	/* Hardware admission may validate the route used to build a direct path.
+	 * Keep its reference and cookie instead of reconstructing a lookup with
+	 * incomplete policy-routing inputs in the driver.
+	 */
+	flow_offload_route_init(flow, &route, nf_flowtable_hw_offload(flowtable));
 	if (tcph)
 		flow_offload_ct_tcp(ct);
 
