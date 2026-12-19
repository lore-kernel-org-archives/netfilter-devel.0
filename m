Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642307;
	b=gCNZhS3rMXLoeMiCn9NrCbTg7gpVnW0UiwU3WV+dUExzRCFfsqplBCpdK3+Hu80to6fi
	 5GDjkNXsnT+mkpREX7sXchaBOT9K4XqV69Nb2/RThdaRH+N7WxkUaT6gxNtBojexA05QE
	 tUWfmgyoxB5L1DgCFPewz8rX22WUT3ArUcQsLJeSPwvrAJeeQ1T63fRv+HLjOElPtWesy
	 mZMCDdpA6j7myY2r27O/ZKY6SvcqQf7ORNwGZm9iMilgrKw+/Z+zf0SQvN8O6FSqWual0
	 AiUL0qBoPtkfea94IiSezvMmBcMaXneUnDsivolOctqJH7ooX9fxQxEc4MOAgdqET9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642307;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=vgVcobB65I3RaVBBmrRMd44okQxquUPQ1wNKqnBjI/E=;
	b=L7NUg7Sely4IgBY1HKPU3R3ej4lFNqrzeZBBzrEMJNFq3mEEs9YK8aBedHStSngKNXIB
	 5vIndj2BZSg9FvFj7DgM3iJPP1VcAE7/rAvCEv7puqderStbkY6bAf4187nNZhpb4CgoV
	 j38uJEN8nT18vmu9mBL/phu5NnM5EeZyQNphYmDEg0UI/K7v2ttD6pSrHC6GMiXrCxzuS
	 FkvMpu1I7AZYzAiqZKw+g16+oHHk+Jb8nYgomwdFeQqbRcaJU82r93gdW5CcO7kMaB3XA
	 uCS8mCUseKoTrqVmonQ8C+3qwwy6eHHB2fh+mkFjnSA5raZ0WcEJ0+e64DCVBEfsuGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=EhhILfVP;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32D5606A338;
	Sat, 19 Dec 2026 01:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=EhhILfVP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642304;
	bh=vgVcobB65I3RaVBBmrRMd44okQxquUPQ1wNKqnBjI/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EhhILfVPf+EYr4wAjOwasN2ZW5pMQAQJUy3KkxXpE+ORHi+Tubh/y3IXIe5W3d+eK
	 SzO6BQcezw9mWIcf0pfdf+6IIZuZ0JjIj5UOdhdRwflt7ajahSQKfWSASPnnf7OuIS
	 C6WOyZ1/1lZMVs0LcUOjLdT4i3PgrdfFeI5vL9hsB+oecholV/fT6/053kOgKKb+ab
	 c3bJWO/6X1/I/HNKC1vhR6KcWTr+HfTYYl74eJvDdUgQK1Aacv7IJ5sp2PQZXehY7S
	 E+0K+myKpzUYzs86fWEosMcZr6V7d7cscDNoYgYq06pIeuVYSsqnQhz37RNM+wh/DN
	 Q7yXqEH+f99Zg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 7AC26603AC;
	Sat, 19 Dec 2026 02:05:04 +0100 (CET)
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
Subject: [PATCH net-next 14/14] netfilter: flowtable: consolidate device lookup in xmit path
Date: Sat, 19 Dec 2026 02:04:40 +0100
Message-ID: <20261219010440.3670534-15-pablo@netfilter.org>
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

Consolidate device lookup in the xmit path which is common to the neigh
and the direct modes.

While at this, replace WARN_ON_ONCE by DEBUG_NET_WARN_ON_ONCE.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_flow_table_ip.c | 36 +++++++++++++-------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index b265b5bd356b..f120de02e6f5 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -864,14 +864,15 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 				tuplehash->tuple.dst_cache, &ip_addr) < 0)
 		return NF_DROP;
 
+	xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
+	if (!xmit.outdev) {
+		flow_offload_teardown(flow);
+		return NF_DROP;
+	}
+
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		rt = dst_rtable(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
 		neigh = ip_neigh_gw4(rt->dst.dev, rt_nexthop(rt, ip_addr->ip));
 		if (IS_ERR(neigh)) {
 			flow_offload_teardown(flow);
@@ -882,16 +883,11 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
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
@@ -1193,14 +1189,15 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 				tuplehash->tuple.dst_cache, &ip_addr) < 0)
 		return NF_DROP;
 
+	xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
+	if (!xmit.outdev) {
+		flow_offload_teardown(flow);
+		return NF_DROP;
+	}
+
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
-		if (!xmit.outdev) {
-			flow_offload_teardown(flow);
-			return NF_DROP;
-		}
 		neigh = ip_neigh_gw6(rt->dst.dev, rt6_nexthop(rt, &ip_addr->in6));
 		if (IS_ERR(neigh)) {
 			flow_offload_teardown(flow);
@@ -1211,16 +1208,11 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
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

