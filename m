Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953383;
	b=L+MNWgMS82Dz1lHhqukDm8kLrQb9AG70AcWpJhpVpQM9HN6axSp8ufm7bw6kqXk1Rnqj
	 qwu6GjO1e34oCZ5pq3kg++dVkznb57i2DT9N//weBnTsbWV91shkNeTeONQWWNibOhbYh
	 dRM0egQTQG5ZN8dYf5IFFPfk76E4MvJmJ+Vrm9Lj1c5QeywBZ7apvmfpZcHJzdYkfnEsT
	 MqkNwHNtmzd61jChM+gTNBP/Z9M+lBXf+PdodDfWVhP/EU0AGJdPiiRQR6SowzoRD675g
	 4FUyL3JgD4rxOeBT6yream1VuWbKvNA8usaExuCyj/HOHYRIj71WrQoTf16Z9QR8IiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=CqQHY1ve2X3H02ST1GQuou+Oa+u0i47pBEoDUj+4s/o=;
	b=HISQIIZShNHYUJ1e7Kzp407iPSN8iYTj7/48KkZsl17uwvNvxgp7eVcupcz3pefyEAkM
	 7poGa+KK/PD0p1DR1dSozjXcBCkkNmcOTqDLIvjccejjXSDtqLWjRAm9K+oPemS6N/8Qe
	 bnube+tmmQjrdejcpICQuVeLtXhqjETbKtmhVAKmVWCXKRCUIJhiVVMk03/MmnXfyF4qD
	 DML5ms88WwtbmUvavfdQawy0v7Aq4W4zAnklcBnS3Wbz0KOmyqisZuvSY1EoCvvHXHIrU
	 Oj6fgCKDDXdx5U4QAoCkiCfl88Ry6mNRexgZ6bNxYoyIJHazNNo23esFIGJ2B7gqTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Ab7IDYDK;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA97F606A327
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA97F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Ab7IDYDK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796953381;
	bh=CqQHY1ve2X3H02ST1GQuou+Oa+u0i47pBEoDUj+4s/o=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Ab7IDYDKk3aJRY2O9m5qGBQE5X6IcUvcOYOI+9mlvxEbmWnd+zz7+L9sRXI9IkJSY
	 qqFaGpcaoG4sbl+7tKLdCau+v2cXsmFkOwDZRqtUKZ1HgWFypLvNT1sTmKzGMaH1fY
	 sz1arBX5bSoPkPsko1WUbV8nDmEQ+NBiDQfAJPP+LjK8tqnq+IjgCG56SpaXN2Y9Bl
	 95QqxCbMTE0i/4aQjU6ijjgvUHkaE6tSfmzqRRKvFw+IOJl2YIsd/FY4v1cK+phmSU
	 IlmZSiCWT6iEuV8pTyZIF+DQTu+KTULEIyfeLz03/7epbITHqAYZdGWLtk/7pLGbOE
	 AuKUDxJGzvmEg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2B5C46005E
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 02:43:01 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v11 2/4] netfilter: flowtable: GC skips dst check for flows in teardown state
Date: Fri, 11 Dec 2026 02:42:54 +0100
Message-ID: <20261211014256.2850970-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211014256.2850970-1-pablo@netfilter.org>
References: <20261211014256.2850970-1-pablo@netfilter.org>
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
v11: new in this series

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

