Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357042;
	b=3Mtr/AMRVPobJDgoJCWctSgY50+CDU9mIIqKToniyf6l3NMM9aOzdMJggn6tDa6NfF2M
	 XBlokjxHfw060EweKrT3/Npw4wKLzcEVxUrWhR4c1cLmwOAvLWgdHdqXZSQVFCmruXO9L
	 eZHWFXbqSkPYpi4MKVuNcY/iIB6qlSACOrppAMTtshoJSEJfycwfT+NJF/PzV1uhsyWwl
	 wgAHv3TijhhcFQvGKcT6xVSbdSEWHQ2nAWfez59jgGnJn2wdgJt81eu7Gf3IU0pfY41zI
	 iLTLaA4MIdDavNvdTuFtYDihnw0bOtDyNUcwioS9/YJmjvXKjQLmaKKrubWwOhiOn9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357042;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=RtzkR9S71hDeAvlPdHXalnFOMuhr4PbKcnTnOMBrMlo=;
	b=PrzFymy4skbrHh0WG0DfXcAm3OfXeW1Nx3MGM0vl/lSM0bPeCMsM4AGL5btYCy/GGOZ1
	 Al+QI0J1eoW2r63bG4iiwNI1551AzNjiQdcCGiS6ZIAgG+VNOqIsc1ZjnyyFgNbFBkC6p
	 bvb15a9ZANfOdK1cgHMnimpIrxLXaaLtazgzKNuSKgzNrwQwkdTFbyFIwCvDnD87eBT4V
	 42nK9PcpMv0zkcT1xE0iyQ9/to1ZCiH9OomnFCJZCMq6gY4f43qazAjXMP7oZUYNh4Bpx
	 wbOVXSIqg7QBTdOuc0sTdXverXQyKt+27VXe3sFzYogc7azhoOf5HNyDUIItzS1yyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=KEk3HV1d;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A412606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A412606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=KEk3HV1d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797357039;
	bh=RtzkR9S71hDeAvlPdHXalnFOMuhr4PbKcnTnOMBrMlo=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=KEk3HV1dR6bpWlSkdTxmlA2SJYv5V50vKKiFBE4Gcdy8SKX3II0IWDy5xWvjZsKRk
	 uUsPsddNpzzgx6FldMivp+39SWfF4ubVCm5iayr0GsXhbLOLBtpKPJNR5KI9Ryz7Kl
	 O+zL+r9LpUg77OcawAIwP3ZsomocCbUQEvis1tAgDRra6NJhLM/5mHE6NwIULbsh3B
	 7YwqDQUKKwItQ4IRiYS1e38wJfIuJSWZlJCrMTyEHOfIEce5n2S3K9rsENsnaqr7d9
	 1HtlqDYz1OTkYocG2GPVF14uODunQHbWqSTi3h44YX2aNoT1XsvDdMUMJlvMCfyh97
	 oPKtmS4iwz5iA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 9E41360094
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:50:39 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v12 4/4] netfilter: flowtable: consolidate device lookup in xmit path
Date: Tue, 15 Dec 2026 18:50:32 +0100
Message-ID: <20261215175032.3054656-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215175032.3054656-1-pablo@netfilter.org>
References: <20261215175032.3054656-1-pablo@netfilter.org>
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
v12: update patch title and description.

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

