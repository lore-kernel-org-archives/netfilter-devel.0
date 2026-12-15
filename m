Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357039;
	b=pCq5ukRSKZoxc7GH+zNAz8Kkg0LlwmRqLvtT7bVkkUhnTymGAO7sxBh1L+9Eru3u8AZi
	 1QPNDeuska428UFoNA3eo+rNJ/ORUNppGih3VyAv6KDRl9entMmMio3HuSikNnuf0HJ2X
	 s7YDJ04YQ6BiPPxpwtku2om4BOFolw//DqjEh7Befaj//U4VziE2LROvk0R3fnIe5roO7
	 GaetmxLTi2Tq8IaVs3GLUHYW3XBiPzFlsPENTzHLXSqw/LfFdJAVTRPazkFv2NMvWHX0c
	 Fze5MzaISmIyYQPLiph7hLjzH52NfHLVLaz0uXTucqZf30v/6LrAZXA2dkMlQNnbgZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357039;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=dBBZqbk9+mAITd7TOi513TEcFws+KmiBG7+u73ssfIo=;
	b=ef636ZnrG9lVRegM6+Kj84eFMxT2NYB8ivX57VT9DogIBg+IyYdcuyK5w8Is8+B4aH9q
	 LjYVRmrLIYKjXpcELtVwvIMY9lXIcYD5yFi5rgfucEimPGmO0rpGJe3O2oQ9XXhbLyBgp
	 zwDmh7kACU1GpOnaoBN1Epfm1MO0bakrcyqd9dXmXw5n8kO0NC4nuMf7YpWgGT/bTfFzO
	 mcTE/C74kOVIOORlsrqwlYWwig3tD5qk/w7B8OT+jR3nU9PaVaAvn/0AzTs+LOpiRUyre
	 +PbGN5hJ6WQndc9ffKXibBux86Q564FzE0cum7Wv/RX69I1TF5eHBot/rftx9KwGivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HLIF0XCD;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F67606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HLIF0XCD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797357036;
	bh=dBBZqbk9+mAITd7TOi513TEcFws+KmiBG7+u73ssfIo=;
	h=From:To:Subject:Date:From;
	b=HLIF0XCDPg7jJnxs9T8vVcyaZq8vH02nMFlj/hb5nF6VqsX7EZNfDxAKumI1EHm0c
	 LEKyYo98+yIzn6cUCjBqsKUbTQVtlrXlo0P79l8RbBwBCOatgJNnlffcH1fAqBxrPE
	 BS5SxcAiUD3SlPs7aXYtS60twflffJQQCvFlXgXZgx3BFFaV7tpdtBZB7vFT0W6PaN
	 o2octpjcJbKgYLGvwga8hNT8TEJiKDVX+eMzrKKw0iaMT7HmoyrXfaz/eZvAm3klPF
	 xoxPGHS2t3PEtP8XbMslC8G3YcQ+izqbwTcxFR4z9wZzAaF4t72vmR4sAXv17/A6qU
	 5doBNi7QFvhcA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 0E4826008C
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:50:35 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v12 1/4] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Tue, 15 Dec 2026 18:50:29 +0100
Message-ID: <20261215175032.3054656-1-pablo@netfilter.org>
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
v12: no changes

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

