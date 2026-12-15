Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357039;
	b=bWtfongZCm1rrSRbOmYin76Cn8TefAYCLg1VfJdBXmunJTS/POyb0mHHgqvCmCaXzXkM
	 QWaApTRX5RTwyg7pEpYETQuNsBTvgSnjpgYoo+DBehtcOBXNogh3+XwdL1DcuCjpWPBHs
	 C5vPzKa+LobTqWgkgWahW1yo8kpqfJO2muMSvn74E6e2HdXdLmm0NhzA6z52jMZaovXjz
	 EzYBlyhYfIU0w+J74rEXSbiao8+H9nX5Ce6kyv+wUYTmd81LEmKJdKqWToB31ck+oUL+Y
	 iMyqSqFLbMTZgPr2MNFK5zhCAZ5RppXXDaGdIaZxLYCFk4PBYvfU/CZwhJVOrPt7aUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357039;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=gWxTIWzkRR2dA5s5ij+7Q6tsosbAlp1tYLsmvguklkc=;
	b=iESin+Pr2OHUK94BnX2ZuB0W6W6vJ6/LEloOu7XOxBrfg00b8V5BqSB2Gxd91wpIywCY
	 xXCRyC+Z3jDH/siUT+qLgIV3QSh/J5P9SrLiCCYGeqoZcci0vYuTqWWfjmG3vBC4oSw7v
	 SKGmQA60gPRteSPWhwracMdtFGGdsNr7KR/nsXbdll9L8tzI46U7HTDNVL/JES8pI1Kzb
	 OVmxYVV+0zfbp+96fbOYkpGf4/vnEUUDs9CuuAmDdTwA6GO7C7CycDX1B5bUg3bYWfjo1
	 5ZsRQ2IGgkGbJe7XDT619ND3G3UUL30SmD9a4gD40pRpo8wmVtVGwRRblDTg2EBdONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=JcMAzPMx;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456D2606A31F
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=JcMAzPMx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797357037;
	bh=gWxTIWzkRR2dA5s5ij+7Q6tsosbAlp1tYLsmvguklkc=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=JcMAzPMxnpDvi89eNJnUumBoqnBPBXfd1utMpgYRNJ/q+Hx8Yh6qiaZZopcaL7DLH
	 mpNA+tpKUbf9vHRVqEYsbkl8QZKjI2NkMsiylX7jsU4t9WXKIjr/Ep8OKQr0JTzaTk
	 sKmczIjXdCBkPtNG6TtNOu/zV1vM+RV8BZyaJtI+IU9ti6FiPO2KJAymOHKSLTWKAL
	 Fsjlzi8p+7HeqZ9t0y4SnEQFBJVw06p608h9R+ZEoc6jJv/ozs/+Nvse43+9ZVA1Jx
	 Kd1wvfVYHX4yv0xddoYk/39MlMgY9cjCenRdDIkTCQugDakab3LhjycgnjIAlotR5J
	 VmKXgTrJPyqcQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 5896560092
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:50:37 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v12 2/4] netfilter: flowtable: GC skips dst check for flows in teardown state
Date: Tue, 15 Dec 2026 18:50:30 +0100
Message-ID: <20261215175032.3054656-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215175032.3054656-1-pablo@netfilter.org>
References: <20261215175032.3054656-1-pablo@netfilter.org>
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
v12: no changes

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

