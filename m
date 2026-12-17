Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468140;
	b=zN1w/zh027dNxanwQng5n4vLVwfLxIiyVjFLPSojTxgmBReWvQ/AOgGIQWAsqD8Br7Un
	 0OXv20GpltSa+pscWopScnTy+dOqoiR8mlt2c4I8Dc+rQqKaiBRqmamlQgOxpE6Gkwe7v
	 Da+Zbx4zH80ZdFECM2wrqgqUlKZ3jPZoa7kJ4RxiKsJZv4hChsVmaRvYSltnzueMMsUuk
	 y0NYIzzW1am6n0KTEkCv4T/yS6jZUBnEVoCTZ9zSWfBfKk+tIueX/ojpC4DrqoR8YXH5N
	 n0H4jMZ1kK/EEFCXZ1eeEAtgZYLlUNUA0lJ+RdGfNJ7/b1IIn/xc/IUlkUygnb8lwkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468140;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=2fu+Gp2a7lruFlTHTIPU3uOoSlLdQZkJwl9Rodxnlsw=;
	b=j8sNz4lFFBHQQSTbOZInrjaFfhfirFipAPotyotSGl0QwoTo12F84yqxc9buoNQ+Pe01
	 pES64wagjES6Grxhq5dWiUxptRGQNmbbJjIvfcntiAC4BsQqTXXRX3bi7X4+x6d31RY3v
	 DiqwUW9yuFndVNtWhrDyTuI3huP+6ofqcqLBEhnJued343ldlWXFcIjVxp4Bfe9+o9njU
	 uuHmxUjIqFxXNDymeMcZa7qI0xESONuxlofakogLFyUUJCIc7OA2XnqcP2BhOlHlRZ5nu
	 F2JT0eKdF9dWyDNKat0uCZBsEwR8rhdQxx7RJlK3OvVJ+ChsWlZgYjV97xYTFHK5pww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=eJ3hUECw;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63FC606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=eJ3hUECw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797468137;
	bh=2fu+Gp2a7lruFlTHTIPU3uOoSlLdQZkJwl9Rodxnlsw=;
	h=From:To:Subject:Date:From;
	b=eJ3hUECwP4e5xh8RIMRY6U2uTzFD1mRoGPohyXBbi/YGfV40MS/YxBe27FP/Aqw70
	 lkqsxICgLRIvOr1weJWSF4Qb+BvfHcKXiY7o3ZM7GkRqjTcOJ8vWrvVe/YYh/y/uEN
	 DsXHcG+RTtibtyKpXpLX0kdVs7ry8yFoT3F4H5f7VxEi+isJWl1QDva369boqu18U3
	 vSUAyQX7eGa/wkauYDAilPLWlroKOGjm+rIe7HfFy+nivhLu9MME2u4WKUcnCYFEp5
	 46ZAHoPgVPugWwZ5HUQzMQ4u5Q2SBsnuSJDzZeeiq3lNnRWSbfLxKZAErATJ8nGGbK
	 r4Yk0bodQVcaA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2D5DF6007C
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:42:17 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v15 1/4] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Thu, 17 Dec 2026 01:42:11 +0100
Message-ID: <20261217004214.3393410-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

The XMIT_NEIGH and XMIT_DIRECT types use an output ifidx field to
determine the destination netdevice. Remove the redundant ifidx field in
the flow_offload_tuple union that represents the output path, use the
existing struct.

No functional change, this is just a preparation patch.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v15: no changes

 include/net/netfilter/nf_flow_table.h | 3 ---
 net/netfilter/nf_flow_table_core.c    | 2 +-
 net/netfilter/nf_flow_table_ip.c      | 4 ++--
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb140..61ac43b17dc9 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -160,9 +160,6 @@ struct flow_offload_tuple {
 	struct dst_entry		*dst_cache;
 
 	union {
-		struct {
-			u32		ifidx;
-		};
 		struct {
 			u32		ifidx;
 			u8		h_source[ETH_ALEN];
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..a7b4fc5766a9 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -142,7 +142,7 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		break;
 	case FLOW_OFFLOAD_XMIT_XFRM:
 	case FLOW_OFFLOAD_XMIT_NEIGH:
-		flow_tuple->ifidx = route->tuple[dir].out.ifindex;
+		flow_tuple->out.ifidx = route->tuple[dir].out.ifindex;
 		flow_tuple->dst_cache = dst;
 		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
 		break;
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..115c54ad4633 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -867,7 +867,7 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		rt = dst_rtable(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
+		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
@@ -1196,7 +1196,7 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
+		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
-- 
2.47.3

