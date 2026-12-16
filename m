Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421731;
	b=VsxMA2GY4A1FLKbLfpyufVryZrG7pmtke2+g2PIhl40reyz2PB590iwfxxlgQrnLBHbb
	 oRh+bUKZuXaoXyaDPTAykZvT7xDl8hTjpBQrQ63VgXjNvh2N2SXQxt2b8vaHM6LTSEJq1
	 h1Fpkmoi54LzQvxL/jVukTpdubGDfgaDw3VVaCcrlbM4VSlqfHEshI3GmDA7bzcLEM2YR
	 OWbZJ+wI+IxqaapDt8DjpcFuwSHXDDFycONf3T+fC49MWwvbYnEz6v46nNbcqldzU1NpH
	 KWj9Y3KWFWWqEeEBUnJwqvXsvlE/3t3TnGjcEAE2cyG7NjdbDsMN4lwfXVE5u33ffQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=0PnVpEwjhCzYnI+XT8/A0RTpGeHNXE1omBsqEkyS9Vw=;
	b=uh3g/JurbTJCqfd9lLG4XaUAy46nDwmM3hRZMEBg+scxSxuVD29ytYcZ8fLPsfMub2ay
	 3qF3fnZYTCHp17IMv+NJV6cfZGaNFKBqMQ3BjcQpS6LNJOYq9CLMWpsUE5w+KahPnj2sM
	 SgjBpAakSa1imnoU/wJ0hHGi1rs215LFppt8ayZ2UViFzoHi/RSj5ekXahbnwomjBQ+8+
	 ZyjmX2PEIAeCXTa/a2FpSpCwMHEuCfrALVptYN4YOd5YrKZHJ/AdlmeoP/xkaksxQGKwv
	 197Cimm+hNLmC06Jo68KGr/dTEhhUeShC6WyL1g86TJn+UUPRmIUjTiEDVjyGdf6GXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=UZPBI2nh;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D487606A320
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D487606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=UZPBI2nh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421729;
	bh=0PnVpEwjhCzYnI+XT8/A0RTpGeHNXE1omBsqEkyS9Vw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=UZPBI2nhDGxq6445u8gHvTd6W3R8UMXgh/sMY0rgVHir0ldWNtaH8cIl4uJFY4Nn4
	 htGJoMUTSundbQWacuGZyuBgcLbsQbolW75s1cnrVDv9sUlcz1eTIhiRDkS17Mn4hL
	 r7q+ekmIMVdJ2VoqPpZmxDu2CQCVz+iUbqiyRtomRGCJIXzZ4b3YwFjukO+oSMsLW5
	 Z3lFGU1fD41MrLhZDXd1wxG5U2p8iOCApwVO2N6w85hj9msMnphjnJc2Aw2wdaR2gf
	 FrzF+zfzoWppUiUJzZ14GPJGm7CWMPPD1LYsc4jK7RCm7OCMo11XRnmbGXVn/piKsa
	 qrCaUofJrkM2Q==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 777C46005C
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:49 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v14 4/4] netfilter: flowtable: consolidate device lookup in xmit path
Date: Wed, 16 Dec 2026 12:48:30 +0100
Message-ID: <20261216114830.3256632-7-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216114830.3256632-1-pablo@netfilter.org>
References: <20261216114830.3256632-1-pablo@netfilter.org>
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
v4: no changes

 net/netfilter/nf_flow_table_ip.c | 40 +++++++++++++-------------------
 1 file changed, 16 insertions(+), 24 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 6cbbf58a3b5e..fa7add8f406d 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -854,31 +854,27 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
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
 		if (tuplehash->tuple.needs_dest)
 			xmit.dest = tuplehash->tuple.out.h_dest;
 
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
@@ -1177,31 +1173,27 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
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
 		if (tuplehash->tuple.needs_dest)
 			xmit.dest = tuplehash->tuple.out.h_dest;
 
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

