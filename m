Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953382;
	b=QZL2RU7NL1LVgax370RLG5wFu/Z1qVPmHttxYt61kGVXR0g918PG13LrndJVsoKmQIZd
	 0+fcLoEjzUP89FPZp4V5ZBPI11gJJxUHYWz2RFKuwMs9OA3ldPJ46AmFFKj2SUS7Mu7cR
	 a3dqwzHGTGyBD02nWJDs3gCKIm5HjtsRzh7ltYfoRiydaqjF1EXl2Rslkya4XzCh9xuoM
	 Mxj93pbZHNTrJqqj8kcYfW9zBYunx20iKScVWS2JiRJvAPCLVMjkDs2LsOj1vueK8WhXh
	 WHKxpY/uJQAk3zFVZFlNQGQRBrBB8YFAvyILvFOcrrk2pr8ZFPhC0kgRX2b7loGHzkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953382;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=Ihb2Cv32BoHkcB/C+v7T8ks0NQCkgjeOtXYDS2S8DLI=;
	b=f6AAC8vRCV2QXZMvhCA8AdU/OjxpSdpqi+he+vUIJDVmm1W+eT95X7OgroIHCRPbSdHH
	 mO5bwo2+skNTqQYzeAclx9IChHJEB0hygnZY5a25jepG6z5RelQJoeU4TDnETnaz9FX1m
	 8xEIbtbpMN0XOjKMsJHhywSPvqHuSFClQAjoi/UkObwbspqUbtrADgOO8PunWONrpHXgl
	 4wmqDXYaqSlSGGLxxktAAg8Dga76LcL+Bri1A0GwqrZtw5NbFCqLbY5zU1paac79yFbd5
	 BoQgKLaMtKnXXwOEc2cO0+dVunxrvrxo7vB45pvp+RGYDagZ+9eFdfmSoqu4u9sdgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="Us/wDbZs";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC196606A31A
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Us/wDbZs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796953379;
	bh=Ihb2Cv32BoHkcB/C+v7T8ks0NQCkgjeOtXYDS2S8DLI=;
	h=From:To:Subject:Date:From;
	b=Us/wDbZsyozlM5Di4WAgTnQ726x0xyDmUwn/BROiUX8oLumvVeuGoAetiRtrBDZTU
	 /m1OR9bbaQgELiqqDMdZZuNww2lSRrot469tz/vPGppMuGC0KcEn2kN8uWhHCx4ko3
	 30APt3W1jXKKH4dtF2x91mIiHl//12zd54y71uxSeQvwd/GfJ/DuovAJG6Nc4akitR
	 sPo9zdfAO1ZUhwx3Z9cUywdD1zKrjbZkUyZnBVlb3oiHHxU4WKajgRGhasEave7FZ3
	 WskPrzsI8VXQ4qA3HFvI4xQ7OkK5FBdC4m06Dy6nFEyHeEae422VkvtM7XgSTWxKEK
	 DDHjxIXjHQzGA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id A3D316005A
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:42:59 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v11 1/4] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Fri, 11 Dec 2026 02:42:53 +0100
Message-ID: <20261211014256.2850970-1-pablo@netfilter.org>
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
v11: no changes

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

