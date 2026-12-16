Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421729;
	b=hjPXPln65oTkuwDnycdM0YveR+HeWqVeUhmuvs2c3SnRFQy1tPs/DdA1Bk5YIFRiMo7a
	 cPJxuVS9Fremku/NbtFE9ubOt8nNtBDbmrkef4fuwc45/RWNZWBUv2ThPBqmn6lIt0zkd
	 /OxE4k10TlxPB3fNT1vkt9MM6P16sS3Dg0c49/hQdcQqWaKSNyA5uqJe2xJAu+Ewi7rib
	 LqgakguGfu8SxGps9ReLsQwtPWm6X9IK52a7GKh1Wle8JxZOGR4YFGcFhvg01DzykKE9H
	 j1u3sgHdaBot+L1syVy8XWAoIVy4mWucq6NrLbM1tE7Wr1vJc5BBkm+UF10iV2GRJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=cUpp6IB4UxiEfS/HWhiMpKSRNxMdFlYVzLymJ3x60mw=;
	b=oZrPOYOnDBIwXECvmwi6I2YOGoIFQpeGSFduMbdpc6rkYmtPEhtm0hJZq6X68olbRTm0
	 n+caNUjPxlIk0/V/8LkH6pUqPTeYj10SeGQVgZnCehPXz8nz7yP9sTQQABF+b6BcKKgjR
	 ur6AO1Frdhd3A/DJi2VtFN9c05n+mVgN01R8AL5syfOE1ep/j6Wq1/pQVBlRJOAhf1oiS
	 2st+6EU82B/Ku7+QjPS6Rmzr1D6leJSD1ab1CovTCpduQuT/NpBo3e3RSuDao/853U0XB
	 WgeijIg/RorquzF76EJop3A6lE9fWpkEsZC/JmISqNVKFESPKVhlKmYZ5OvQHrdt1OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=gNa5nZPP;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79CD606A321
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=gNa5nZPP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421727;
	bh=cUpp6IB4UxiEfS/HWhiMpKSRNxMdFlYVzLymJ3x60mw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=gNa5nZPPES3ivX/J4dOMiMee2z9N+YSz+45i7ktzTAZHG4oLTCQWUoZQCSohsDuDD
	 hBENq6i5g6agV4UTReV7x9oFjUNA0gkzji0E1BktfyMuC9nKrGd0ET52mMuV+yn0ub
	 wj/huwhvNJnfdwk+YA5Mi41E4DZQPVVg6hpsjDIPooFTvd7ovaZC8CvgsIyNwOK057
	 RM7BlY1Cw//xpPWLiXcRR5iGZY3K4sPjnF5ng2TMOzWeuhG4qX1FVhnGBxfAuDaRR8
	 0DQPAQEnh5dQf+DhS83cr5upYwjH/BtSewPS1tqGdV7DBTzeoI36gnxfu6Qar8psX1
	 66T2FEKrk15xw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 01C5960060
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:46 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v14 2/4] netfilter: flowtable: GC skips dst check for flows in teardown state
Date: Wed, 16 Dec 2026 12:48:28 +0100
Message-ID: <20261216114830.3256632-5-pablo@netfilter.org>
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

If the flow is already in teardown state, skip unnecessary checks since
this flow is already going away.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v14: no changes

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

