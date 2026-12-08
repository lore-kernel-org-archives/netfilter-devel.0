Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688195;
	b=1aVAXW0mUo+zsUnCGcsa88rSVpJJ+86HXQKT7VD66VpTMo+aSEgbo3oSZHklICRuFjjL
	 zV/yzHSBbDQQS0LP8f0Uph1r7Fsjzq9nDKZqfX6CkjG9d3GMSTVWeBbJmQyZdN8HdGW9V
	 0tLRuj6mvjmPqxjXW4zhzJTJAyuTJqs+Qmj0b1btsTWKuvHk4Ao99P7hgtetzf4+RiiO8
	 Bbct5++nRUna7oEtL26ijgLJPDa9r7/7U+XopnuRtIT1XvFYWJpdIVpIZM/CkdeDfVirv
	 CpZC7jZITAZ/PECatLFq+UlfwyY+7p0dS49f91Y3qv1mn4kDKXfLRYXEZgVQoxTAh3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688195;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=8dlYMV2yptP7Mshkx2bxUS/QEvyjff36YcGrY124DK0=;
	b=tDQF3aIupYTPtKFC3co5eFGaMMcYlCBxA2Ddl3lDXV8yGYM7Vsce6hWKnjZf8CJaI9cC
	 R6HzV+EE9t4eIjw9Xr5bQaC1OKlUM6YsfgvdHK/wiwKN/s31Zfi1K2G4t1zPpXYjtkBsW
	 AsksXfCb9t0rvQPHd2hmYhATdvJPese2Hg4XHR5YEq0fuQ/FHuk8Tp3uWA/dXuQiInSDh
	 JyovKfJivi1UMHsVBX3qOCPqVJahQt0xAyplv6l88sblHkj5gMYBzkKceE8/0iptwBkAQ
	 cgGIbaY0/ntK9UHOs4OAxAcV4U+WEoBwUjX5zWNmA3qgANuCo27xRVNRQnQnTU39N0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=BL45LRNT;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE6D606A31D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=BL45LRNT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796688193;
	bh=8dlYMV2yptP7Mshkx2bxUS/QEvyjff36YcGrY124DK0=;
	h=From:To:Subject:Date:From;
	b=BL45LRNTeLLynVeIR1GAq5hncGPV/z4RiZbh51S3yF6+OpkBeTRDX0ggbwz/lHErQ
	 ecGU5F7HJDWL+rofWpE2qtOQ2Jitoy6Soo6EMRJaoj2oPGeOqyDg6TAOYHkXFRoGlw
	 J5SQFGxBu21ftCgyRulkWEbaTuyvlXRNMYabaN7/qiuwmMnnu8V4/n2aB/XZsoOibn
	 2dOQUk8AcE8X6DHdQGgvtMsqKunaBxSvzvWh7pifn2XpU9TpF0Nryq8EAkgdN2R0OF
	 0jNkmYk03FJ7i7ITh00g8MxeWWnt7vOKb8cVIhDfIbqr37c08VUvCj9yiFCtbUoa9f
	 +Uu1ZmJnTlR+w==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id DD12F60076
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 01:03:12 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v10 1/3] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Tue,  8 Dec 2026 01:03:06 +0100
Message-ID: <20261208000308.2146430-1-pablo@netfilter.org>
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
v10: no changes

 include/net/netfilter/nf_flow_table.h | 3 ---
 net/netfilter/nf_flow_table_core.c    | 2 +-
 net/netfilter/nf_flow_table_ip.c      | 4 ++--
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 55ce6a32be7d..6f721daa12cd 100644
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
index 658a95558a4e..cf51729dadd4 100644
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

