Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642298;
	b=fhPeJ9G0TiJ1vSHDf/sXvmFdxoKYSCVm9dpqOmuCkeTNEwp5mkd8+F8rHCJNspTYLiUo
	 pMM9svS/KZB39AU6c9PZfzALATVBk+fX0z3rioXXWqd4tffzwIFwU+H+F71VyxJVIlnvL
	 Qs/EOtCu/9nJav9jkOlSicrvJ/vfr4zuIDSbNTSraFm80Ux6uFcgoiF04hO46p5MjzgT/
	 mHa7SJMWkjaA2fi0Jb8ziQDY4RcYKdazsr0rKvM+a6npmelKGpjFm4h7BuCq4YTWwUmqz
	 BAOL72IN3uK0llzpwqLkpEk2yre3PXRlGTsCn2yK6+DlkhWtC5VaoEIf8ts1hUqTKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642298;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=hu0xaV2pwHng4g2akFNVgDsi/ZBd9QXOdj1u2PoU+Vs=;
	b=uEUymnz7sYPGwLxlXFYEoIPXhiE4dRy1T5xZiaIedeLteRLg3032aYKVte3AAFlhg5RG
	 0l4BpBmUUOSmIq9hI5+R73cQRE7tJiqSDJuCpTjXB/bbru29V2OOtNRjATkGUeUeIJtOM
	 B1HmMceloh7gF0CQLOikvixPp5jmeCuBmKC7yYK9smX09PJ6OCR8VvXqUD/je8vbaNLx4
	 SeFY6IeZXnlvOKdCVoAwId3FINWotoMZvaIVLOnx3Ctb93vHeT1LfIJrrVaHjTLuxOncB
	 Ed7B3kg6JUQsb2vc6qIaY1NrmTmuQANTeIrBU6TpJIXOYSdIIXhesHnFaTEV712Qylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HNQupQQW;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4CB60A2603;
	Sat, 19 Dec 2026 01:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4CB60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HNQupQQW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642296;
	bh=hu0xaV2pwHng4g2akFNVgDsi/ZBd9QXOdj1u2PoU+Vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HNQupQQWXk2m2Hg8PPoi/caOdU8D+BSiZ7ERyUD3wjkuZEGI+vyEavg4RJN1PLNXs
	 5U2r+sNLfpyod+Ji00UCjCGIYzIH91SqnniDoEOxTepvEIx3TwnhyP/jBOJ4dDUPp/
	 +ssPysfGd2MoMM+hfF4Uaei6WbkJi3zmZCNi1GzZE23RzejgDBsTzXGKh90t41Y8ZK
	 2+AymgYo5+k60RqxTKD1auI4w62SoPGEr+wbg/thbG6iwUwx2D2gew1o0SqUckcxr7
	 MyR9MB6reUU+mF+fWHDYyJPxGkpaNkFOejzK1hFhIuzV3dQrrnEY8GH7dq7HPVjllV
	 79jTS+r/mqZSQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2D79B603AC;
	Sat, 19 Dec 2026 02:04:56 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 08/14] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Sat, 19 Dec 2026 02:04:34 +0100
Message-ID: <20261219010440.3670534-9-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219010440.3670534-1-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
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
 include/net/netfilter/nf_flow_table.h | 3 ---
 net/netfilter/nf_flow_table_core.c    | 2 +-
 net/netfilter/nf_flow_table_ip.c      | 4 ++--
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index eaaf8e06c158..7cdd8f7256ba 100644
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
index f67e22489191..5992cf9687f3 100644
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
index 78bba416dd5b..b265b5bd356b 100644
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

