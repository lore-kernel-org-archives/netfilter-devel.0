Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688199;
	b=lpYYJ3SrAsuriT4ovclCxiMLpTvnaxAJh7ueVSlcQiH8nmOn9Q+4UDQkTQwSji6c8kmA
	 9K1B3axVP9nkJqYvE0aze8zMvqwHRNzTytL4gtiS1t5pOmfHuLzWZvltW/ehhMRg+v4ec
	 puWeVZiekKB4rUljgbsDoZD7XzIjKhewm1RRUd87j7edLp4jy90roGQ8vc1oI5/6vmKpf
	 L18FNus4yEBtEdDzHwXYTralAGDAbDKO55bybz/sCQ8HDjmO8wjLzD94THDqQyJQKrX3q
	 VZwN3FcV7GHYYW7XdpmQU9p4IH2l03TKhS5aLeaipJrlvb9Mag/AaeUoWmZ+2fnJOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688199;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=3NKrC69lBkTXW6BIJcyenLOLpWCSg3nqQ42HxXtQXvU=;
	b=c50bPN+DOpvCNWhQokR89ISu9g4APVJrht1yWwuwZO2p5uYBFABDGEVFXbvOMpNk9qLJ
	 8FfjER+8ReNY7z8SVkqjZkU8W3gFLAVjBK3YOCkivdehdh9PfLYFPi0+BgUDyLpi+ZcGQ
	 KJK8VwsorMBe/vcqro9BKRO58ecJpersqnuJVnwK2sR8l7ZE766LyB2Wvtv0KXay9eiqX
	 Iqj1PkcOYEVvGBuQ/rygInHT3viCQrFi7WuuCDZr7KaeFOYWv62/v5ApmvpubvfVZ92V0
	 ZwT7CD99Nk4Xy5EWAB8Fn6Nu0MockUkBQhKb/kwCVdmnG0ae71WE0MgiTJmOilJqxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=podbTe39;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2705606A31D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 00:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2705606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=podbTe39
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796688196;
	bh=3NKrC69lBkTXW6BIJcyenLOLpWCSg3nqQ42HxXtQXvU=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=podbTe39+DNs8Vs0wHTQZNkoe0bc7ltH+ztJhD2QLacQ1FBZLImfc7z+eA0/voZL9
	 kZbJBElyCHpNZFhBiU9D2wDjXAURImV7kcJwnVQJ/3ATRY/DBV4WrphxjLaKlPFuUS
	 Ko9iKPg0jrDo1pZYQ+u/IhcSgT0FmInEbiYmzBIsEMnKjx/rGCPIUqaKXAt1lky28L
	 H+ZBNeog2zPzUUXqTxGdspyE4Zr1+7nr7krJZiScHJEwYGjYK8J+UBO3Lfkl8Of4jf
	 O08EwGh0rLlJSrRv/t6s52BfrzBD0dJyuSEQfsza8OswO8mCrJTsGJX8Rz9tYEpqK+
	 Sh5aFtfMAWgMw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 93AA160076
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 01:03:16 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v10 3/3] netfilter: flowtable: unify direct and neigh xmit path
Date: Tue,  8 Dec 2026 01:03:08 +0100
Message-ID: <20261208000308.2146430-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208000308.2146430-1-pablo@netfilter.org>
References: <20261208000308.2146430-1-pablo@netfilter.org>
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

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v10: no changes

 net/netfilter/nf_flow_table_ip.c | 72 ++++++++++----------------------
 1 file changed, 22 insertions(+), 50 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 5f0772b7b63c..cdaa14264aef 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -854,33 +854,19 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 				tuplehash->tuple.dst_cache) < 0)
 		return NF_DROP;
 
-	switch (tuplehash->tuple.xmit_type) {
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rtable(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
-		if (!is_zero_ether_addr(tuplehash->tuple.out.h_dest))
-			xmit.dest = tuplehash->tuple.out.h_dest;
-
-		skb_dst_drop(skb);
-		skb_dst_set_noref(skb, &rt->dst);
-		break;
-	case FLOW_OFFLOAD_XMIT_DIRECT:
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
-		xmit.dest = tuplehash->tuple.out.h_dest;
-		xmit.source = tuplehash->tuple.out.h_source;
-		break;
-	default:
-		WARN_ON_ONCE(1);
+	xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
+	if (!xmit.outdev) {
+		flow_offload_teardown(flow);
 		return NF_DROP;
 	}
+	if (!is_zero_ether_addr(tuplehash->tuple.out.h_dest))
+		xmit.dest = tuplehash->tuple.out.h_dest;
+
+	if (tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT)
+		xmit.source = tuplehash->tuple.out.h_source;
+
+	skb_dst_drop(skb);
+
 	xmit.tuple = other_tuple;
 	xmit.needs_gso_segment = tuplehash->tuple.needs_gso_segment;
 
@@ -1177,33 +1163,19 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 				tuplehash->tuple.dst_cache) < 0)
 		return NF_DROP;
 
-	switch (tuplehash->tuple.xmit_type) {
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
-		if (!is_zero_ether_addr(tuplehash->tuple.out.h_dest))
-			xmit.dest = tuplehash->tuple.out.h_dest;
-
-		skb_dst_drop(skb);
-		skb_dst_set_noref(skb, &rt->dst);
-		break;
-	case FLOW_OFFLOAD_XMIT_DIRECT:
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
-		xmit.dest = tuplehash->tuple.out.h_dest;
-		xmit.source = tuplehash->tuple.out.h_source;
-		break;
-	default:
-		WARN_ON_ONCE(1);
+	xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
+	if (!xmit.outdev) {
+		flow_offload_teardown(flow);
 		return NF_DROP;
 	}
+	if (!is_zero_ether_addr(tuplehash->tuple.out.h_dest))
+		xmit.dest = tuplehash->tuple.out.h_dest;
+
+	if (tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT)
+		xmit.source = tuplehash->tuple.out.h_source;
+
+	skb_dst_drop(skb);
+
 	xmit.tuple = other_tuple;
 	xmit.needs_gso_segment = tuplehash->tuple.needs_gso_segment;
 
-- 
2.47.3

