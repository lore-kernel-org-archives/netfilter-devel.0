Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468140;
	b=zRV+2cC2a2VtZZ4uvuTKy5BQ5/sO/iJ8iDAy917m6Moh1LdSY3GHFwee2HCzfPARHCg1
	 eYD151pBjXsmdu5LFcoCRvZAOoACl9C3LDsAwO2n3ArQb2zD7l+kO+PVmgmCernPCkbeR
	 VpviJFWsihlO5Cz61U09t+SdSTeXMsVP0PA0Fml8R1rSTQAmLKRKLRYCkuCsYfLIceJPk
	 etn9e2p0o1AxLcgny1IHM1erbZK83BoZVWxiz9sIy2etTvCN5fc1UVqz4oNKCL72WITs1
	 betgNLSqjEvb2cQrzn+1DrSbtukaLFsoBOxT3umY7KhPTGNw7IlDgRQEpw8Q5nPi9Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468140;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=mfhxjXGmbu0FEjQjarxTQhEUxKklGsIKLIA/2u0yofw=;
	b=yQAA9NOAbNEdYdK+N6EbYzEZIo6VbFH+jVwBiqqLVYKt4iKV7VO1+wTACPEbzOqfY6jX
	 mXB57dbnvXt8IdsCTSxzB7vZX10jLAwpdEl6ATi23O8AJClsX7Qn5bz/OIUrQNbagSP+v
	 BnH9EBvapOkvgco9tUC0b5m22r4FxVbowOXHJSeI3uMfqH1fssvXTD1BH264tSEiuVccQ
	 GvMf8CoxKCNX6qhveyPavHvE/Ash4/Uwb2IRskffMnTd7bhaj1n68MJdydWjdA0hie+L2
	 Oq5bh9aXm8PE6c8eo6l4nC001rnbl4v+vvHrz/+Je6BtKOqCdbPkIatFIGygpm2Nskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=IrCll9k1;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CA0606A320
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CA0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=IrCll9k1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797468138;
	bh=mfhxjXGmbu0FEjQjarxTQhEUxKklGsIKLIA/2u0yofw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=IrCll9k1Soy3n9dq8P0+GxM6CluNFtsIDmm/KydjwalRrUvwRegtbKJfW6h8VNS7K
	 +XAsLjFmyNOx9l9U3TM3AKkN1A3csdyPHHTielRgmPTaooJjEf9Ixa8LNjkXk8Sez/
	 leGLMkvba5U406EASnyw+17pLWQ+VpgvHnGxLWZKaDIyh/xNkLKocCwn9brV21AdLd
	 Q4JpoIZxKY8UBEvuCMLDuv1BPC5BS1SLJzuiezSs+cP2l0Ird9mYXZrlAi5whiMDKH
	 /295rHFm1quJbmrkxE0cwNZZK0xhkqbJZRhH/TMtOGgZYO22lzeDTW/v/1Y8Vh9VNp
	 +pLxPdYQc8IFA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 739376042B
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:42:18 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v15 2/4] netfilter: flowtable: GC skips dst check for flows in teardown state
Date: Thu, 17 Dec 2026 01:42:12 +0100
Message-ID: <20261217004214.3393410-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217004214.3393410-1-pablo@netfilter.org>
References: <20261217004214.3393410-1-pablo@netfilter.org>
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

If the flow is already in teardown state, skip unnecessary checks since
this flow is already going away.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v15: no changes

 net/netfilter/nf_flow_table_core.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index a7b4fc5766a9..141ab0a7769c 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -582,16 +582,17 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 		return;
 
 	teardown = test_bit(NF_FLOW_TEARDOWN, &flow->flags);
-
-	if (nf_flow_has_expired(flow) ||
-	    nf_ct_is_dying(flow->ct) ||
-	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
-	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
-	    nf_flow_custom_gc(flow_table, flow)) {
-		flow_offload_teardown(flow);
-		teardown = true;
-	} else if (!teardown) {
-		nf_flow_table_extend_ct_timeout(flow->ct);
+	if (!teardown) {
+		if (nf_flow_has_expired(flow) ||
+		    nf_ct_is_dying(flow->ct) ||
+		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
+		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
+		    nf_flow_custom_gc(flow_table, flow)) {
+			flow_offload_teardown(flow);
+			teardown = true;
+		} else {
+			nf_flow_table_extend_ct_timeout(flow->ct);
+		}
 	}
 
 	if (teardown) {
-- 
2.47.3

