Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364200;
	b=Nd4/AFl9ZvQ6stXU6n18qtq3WTrNqcf3fa8f7u1GuoRmtXPMKM783mTJ+vc3aoGq5mro
	 4yXSeAsNR/h5KWv6dvKGzfbhVV+KTr1/dhMXucJ1v09s7BueO5yyUwgZ7iIT+3uenXSmQ
	 2jg8/8rAbcPnShTQ+/stVPmA2m/h9cBxAa7pTIosZFKz7r0rQoC/TcRkWp549+ObDtEkr
	 J58joMjEVsPN0eVlAalHT1rlNcUuKQE35W038zh156H2RGgEvnGBVystHLg7RxpkR6t37
	 RFDrBvQhX4QbUP5qlCr3OJvbaO/Q/ptCBhADPXhy9JuijGa7Gb3F5UEeb71StJRel0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364200;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=vhtyevvu6SYP/XEHuMmLk9lZpm+IYIAXqOOEYkzWQSY=;
	b=TK/5n+b3szewrpuvRQwkqOwPQT/jOgNz4PTQo0i9po2pE5+KJHphnMJf6VNPa9v/EciT
	 b+wvwS+TTzsbN5ROofKXifArQxfvZFh5eeDlY0gO3TpDrXQtFd+wCRuBid7c8Lf5CqzSZ
	 PfsBCy85YhpOnSHX2VGW66lV1n/E/gnex3dn4yDxqaMQ6ydvKsp9Q+NpBinNkDI9NugMj
	 l9f8ODgBILTK9KcKXmeA6N3YYj1ffnxdYDa1Pu0sQF+6Y7Qx+FgT4S2MscPoo89zQ77S3
	 u5Bur1ZCT5B5MrLgJD6dTv9etwfoGb6ePco5Vi0EOfw+EaHwbZGElSxJ05tUBAQvJoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=kc4IywFs;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E34606A322
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=kc4IywFs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797364198;
	bh=vhtyevvu6SYP/XEHuMmLk9lZpm+IYIAXqOOEYkzWQSY=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=kc4IywFsAUPwEer0sH+XUkwjx4S7gYKh089KmAHJfrzRiD0+sW27wMJwgTGNskWGK
	 AhQOG/hI2dbFpAGHay1I4FvMwRceRcFFGiqBjd6SRYKIIZPiqERAii5O1+otNZn29j
	 m0fPgGJH3y4pWfxixybTD2FvGcIjbW4nH5XwCiozs8+Tv8VaWudNk5GqjgOCPdSt8S
	 g+7FsD9SYq+LuloXyaOOk6XO5VV9LwfbLsjJJDHzaDqSnoxQ9MqbZ0Sf6dhkWfYAol
	 phMPo00dVtYjc2Vhnvk2yp8HJ/cqHNQdDu6ufjd+we3wSKZ58zRFtteKMd8Q4ymW8K
	 WC5wmR2gIdLGw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 50C676009E
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 20:49:58 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v13 4/4] netfilter: flowtable: consolidate device lookup in xmit path
Date: Tue, 15 Dec 2026 20:49:51 +0100
Message-ID: <20261215194951.3116937-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215194951.3116937-1-pablo@netfilter.org>
References: <20261215194951.3116937-1-pablo@netfilter.org>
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
v13: no changes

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

