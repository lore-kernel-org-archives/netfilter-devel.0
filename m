Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468143;
	b=VDYDcVtuXgLVVR8gptVi53dI1c6FNF2KnKikg0HwxS3twZjOqyOGaE/qm6gOWoJtKRsG
	 rgAFrj0wE/ZukI0Qfefk/LSWQYet2kyBm5X1UKEzipI4pro+l1pg1n6olx7HhXyNrcL/o
	 WpkhfrUE2DCx0KgV9QcJL3xn28GiS0ziJObIqFHqreTOxR7BXoHgzPsm1InsfCO21eRlS
	 vkCzTSymjry4Q3bkRT9mIDO00Q1JW1HnKIxGoU00liuoa/K0F+tqoNxeK5FHEvHV54Alo
	 myJX02cdkGgahksF8kbGvKfxjGUujeujpVmMrj3J3Fx3m/Vp25pK/OegPnQvR0W86fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468143;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=nrpRcDW09/cEs7lrUyLmwAwGqUI+XFAsDHPcdSdCZt0=;
	b=tn5Ij73wGWVisMICgte8g3YyKY/a6btGXPSvTcV2z91M0+jFxH1DK/b+c1MWfInOidTt
	 grUOU7J+A/IhOOF+33kHW1TYs8NP+WMbbRUc/8PBtatYBD10FfPAWXBXbf/fX92wnymWw
	 h10e4H0OP+KDZcLBzbeHk4l0UAtU6X8pVP5E4JvPDEO0FDESjWAAirWYxHejEqNamdcVH
	 G78LEqVGkA5oxWqGzQtSR9op631VyHXnxFmWLTbLdCCVz027SB2i6BbZ1Z37aPylRN6Ct
	 G293N3vfOxNSrqaB/yYW3Dy8OEvYU9QjRR1YANGpJpSi6v4CtX57ehaUo6YpFR8NR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=M6NhoTNm;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87E4606A321
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=M6NhoTNm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797468141;
	bh=nrpRcDW09/cEs7lrUyLmwAwGqUI+XFAsDHPcdSdCZt0=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=M6NhoTNmEwUeiROeETT6t6m03f5+KiUNf/tJGNGQlAlireLriFDduzyccx+2g2009
	 sQgfrrSlmszsIRQPz0JCPCCdS4nPz6yNkUf3pf69CBt+vHETJW4Qmkzr/v4zLUIRIX
	 FR6dWWEFEqhtJSXCCkgvZZQty1pomfE4beDCvA3Vh9Ec75hwHnaD2F6YO00zPeSYWl
	 vQOW9xj7dBjdSCg+YP6aJV4jyltkTJYmLPIgxEuIT6alcIjTEI0S0syucgYw1CAvhS
	 IVgU1JYGSbEzTKwMmUTeG1GIlLZ6xNbTArn6rw5hWmFiwVtDRjhIKVquO2iYykjEk3
	 qsxOGTXrIMfPQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 0294F6007C
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:42:20 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v15 4/4] netfilter: flowtable: consolidate device lookup in xmit path
Date: Thu, 17 Dec 2026 01:42:14 +0100
Message-ID: <20261217004214.3393410-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217004214.3393410-1-pablo@netfilter.org>
References: <20261217004214.3393410-1-pablo@netfilter.org>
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

Consolidate device lookup in the xmit path which is common to the neigh
and the direct modes.

While at this, replace WARN_ON_ONCE by DEBUG_NET_WARN_ON_ONCE.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v15: no changes

 net/netfilter/nf_flow_table_ip.c | 42 ++++++++++++--------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 39c0e5a1b78b..ed7a89be6993 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -854,30 +854,25 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 				tuplehash->tuple.dst_cache) < 0)
 		return NF_DROP;
 
+	xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
+	if (!xmit.outdev) {
+		flow_offload_teardown(flow);
+		return NF_DROP;
+	}
+
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rtable(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
 		xmit.dest = tuplehash->tuple.out.h_dest;
-
+		rt = dst_rtable(tuplehash->tuple.dst_cache);
 		skb_dst_drop(skb);
 		skb_dst_set_noref(skb, &rt->dst);
 		break;
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
 		xmit.dest = tuplehash->tuple.out.h_dest;
 		xmit.source = tuplehash->tuple.out.h_source;
 		break;
 	default:
-		WARN_ON_ONCE(1);
+		DEBUG_NET_WARN_ON_ONCE(1);
 		return NF_DROP;
 	}
 	xmit.tuple = other_tuple;
@@ -1176,30 +1171,25 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 				tuplehash->tuple.dst_cache) < 0)
 		return NF_DROP;
 
+	xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
+	if (!xmit.outdev) {
+		flow_offload_teardown(flow);
+		return NF_DROP;
+	}
+
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
 		xmit.dest = tuplehash->tuple.out.h_dest;
-
+		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
 		skb_dst_drop(skb);
 		skb_dst_set_noref(skb, &rt->dst);
 		break;
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
 		xmit.dest = tuplehash->tuple.out.h_dest;
 		xmit.source = tuplehash->tuple.out.h_source;
 		break;
 	default:
-		WARN_ON_ONCE(1);
+		DEBUG_NET_WARN_ON_ONCE(1);
 		return NF_DROP;
 	}
 	xmit.tuple = other_tuple;
-- 
2.47.3

