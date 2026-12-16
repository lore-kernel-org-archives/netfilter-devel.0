Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421728;
	b=TBUcJ6s4epYWg9AJQ4zOE95WNxM/nh6O6OulrrpSgJpzsl4G+ofxla46VzHWUz03mvcu
	 cGMOW2WRROSsUO+GjPT+qbmGsXsfhdgbnR1ZILwzEiSXbcLLu8WsVGgdqXw2EfjRtwEYQ
	 M8PpPl64ZXXeA2e7z4RfUB0TRKYX3tZUVfcYP3xMkIovxsuH78427DSBVER8/Dl1lNMHS
	 q//+IykSrXdKvzt2D6TMG7cYTInIJrHD7aOUiLfU0aVAxLZXGRKs14kb479ZvDQtscM/W
	 x1DOBJcPT+xVBB4uJBc/HKldDscJjQRkCnncmPQuBUAx+d/0PJeU69K/ygxgSQ9L/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421728;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=oJ0cJn3K2SPO7bUok3Yl88euKa/oJVGm3YF9c/B9tWw=;
	b=K81QcDx3zRXZTCb7MSnWdscl2SjFhkrGRJVakIOtMZw8KUQ8lYqJGzOJSAKwCB/S3EbA
	 TK9igTiAApExj4J/Hr+RdbrD1E0x2obYlFao2lqpRcMQ4tqshTFAxKIwgSCYKO5mBcDKC
	 /T+EpmZ/t1C/Vy/MJnZQ7HaGopeKMxkJd8xjlG5DdUr2XzhYFuSOBZkl5vPJhH5b0E39d
	 xu19GDeJ1cpt7pZ0t12gEoK+nOL2lHVps4t1YLV/jGxd5aVFHVzsGv1FfXXvc84gDlqCd
	 8nydR6dlPfapYwO8+iljzjPjUNMJ6cw+8RJxsiNur9VzgiMtrqbBLi9JCfXqqCbgsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="D2JMpSy/";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6905C606A31D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6905C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=D2JMpSy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421721;
	bh=oJ0cJn3K2SPO7bUok3Yl88euKa/oJVGm3YF9c/B9tWw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=D2JMpSy/HEZYqnCkk2nNwJ3GngY9Ob0KDbDt6+KJ2PQAFM2m9TdBAOKCokX0Zx9vl
	 hvyHEcPwT+8DyBZTAi6Zz2zT8TmJRNYkIY+MgTEt6F0K7h8zfYhYMV+D/UdSphXnN+
	 MmEA7R8SGeFJ+BJ7GCFZ3hhiv+HYHVLlhyFjizWCsXS8pkOM1pyj6pazsXQzcLVQ/o
	 +KxNdwypT3s6DElpq9jRl+Fl2MD9qAPJ7F2hQiXudh3t3620V6/1loVueI6m6xl5WW
	 45urCEm6D9OoE78G+D8/uehTB89UJTn+GDkaQiYGYHhXjK1K3skGWvx6L0gujRnCDN
	 QTQcvJwhV0vsw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id D18EF6005C
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:40 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v14 1/4] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Wed, 16 Dec 2026 12:48:25 +0100
Message-ID: <20261216114830.3256632-2-pablo@netfilter.org>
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

The XMIT_NEIGH and XMIT_DIRECT types use an output ifidx field to
determine the destination netdevice. Remove the redundant ifidx field in
the flow_offload_tuple union that represents the output path, use the
existing struct.

No functional change, this is just a preparation patch.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v14: no changes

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

