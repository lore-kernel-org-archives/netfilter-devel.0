Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953386;
	b=fx1fTceGVeWynS2+O2QIH7I9OJl7/dwRB5hRyEdUt3vUE6R8f/Us8rSuDnjBW+nyVII0
	 IPHmH4NgNZKjghxayiFkHG81ATJEqKbr2/xN+X8RFXEUcTi8K+t/OLhKsyMfAHPwukcU1
	 pW1Xu9Fy+fVqyhYV42+TN6rFCkI0w0PAUIRWO7w/+9bPp1tGBPF4f6KCFdruENzsjIQgg
	 1Jpy+oZSLRHqn/cFwLP/PUZL5nq9EWwd5mHbUm6qfGrrJLaaJUPdsgrawI1Ibw2w95nj2
	 dtbvbo+mf7FDOpiVqccjQgy0KEheetIljULloC1cTLkia7XUXH1SnYRm9NOJvolRWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953386;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=J0Z6Bn4aZgQ78x0puxxiKkUrSv8f44dmNGX6gzipzDw=;
	b=x/m5qEe95MLgF6kLiUlOsShMie9+IJQvpbFLHkoVHIZIX3ZKorS7eVnHCipXn9ru8F5q
	 LuAK5qba/cNnXnvCeKAun53RKa5ZXLomP2KuSCVJlrQQpnZcwCjuXY4YpUOVIt5v2uKpv
	 kGBpccBGG/apM/izoSXtP02u7oHY47v2vVjiuPKIMmuThZB+fpObsi+M5f6IHGaK3Qd9z
	 NFuqiusIgn0cGR9sKqQq5ukNIoLQ1gkohEdb83aHUI03r0AvnrpjgAz7M9Ns/ya1MlD1+
	 cin+hWo/xWCPHeVo3eMWHn7Nt/3XGLHGrCoNrVUPw+IwuV2Tj6mO8Z+9g12XxQ6IDUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=shgaQPab;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4714606A329
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4714606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=shgaQPab
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796953383;
	bh=J0Z6Bn4aZgQ78x0puxxiKkUrSv8f44dmNGX6gzipzDw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=shgaQPabO8k1+RKHJ1Qrj/+YHGSNNPAbczl5XxIbrEME/glb7BLTQqf9VT8fQTCiD
	 BRWU3/Cx/PGwtW+Pz1myOKuebIAWC/1Tey+YZqzcwr/QiaG3F3gBw67+GCuvlI0zEC
	 IpGvo+nLBrUGj0nKxsJ2lphdg3ATG65qrv3+w0Er0VERvbaIzRKRL1SecOsF+R7Jkm
	 hbYCkzcd4KtRPrhh5mp1xgI2VWeSVp3M8mZJtISJTTYalKE4Dfxn5Svn170gRXQLEi
	 da9lOy48vr++Vn2j2oV4zxSXBsJeXcSjDXyosBiQkhX4WM5/x3JdxAOtw3sQVcwSod
	 IH35N5oeG5yKw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id D06AC6005A
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:43:03 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v11 4/4] netfilter: flowtable: consolidate device lookup in xmit path
Date: Fri, 11 Dec 2026 02:42:56 +0100
Message-ID: <20261211014256.2850970-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211014256.2850970-1-pablo@netfilter.org>
References: <20261211014256.2850970-1-pablo@netfilter.org>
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

Since commit ("netfilter: flowtable: cache destination hw address for
XMIT_NEIGH type"), it is possible to possible to consolidate xmit path
further since the caching of the neighbour entry. To make it happen, do
not attach the cached dst to the skbuff, let's just transmit it via
dev_queue_xmit() without it.

While at this, replace WARN_ON_ONCE by DEBUG_NET_WARN_ON_ONCE.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v11: - change patch name, formerly "netfilter: flowtable: unify direct and neigh xmit path"
     - replace WARN_ON_ONCE by DEBUG_NET_WARN_ON_ONCE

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

