Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364198;
	b=MrnxWdhwD+BEKd1mqFV7QpnMtC/Vu/7bLUIlBnDLScKNvdZ/nZL565te8nH1rAFTt984
	 4xSlpipEcQw9yQCtnabwb4H5CZwvFU+ynn/YkH57bOe6A2sUGqE/fcPqCuhVNeqivwjbo
	 Pt5HQfCKWA8Dayfx3bpoJxQ6+oJaHPbz7bDBTMQtlecNGIP3e6QtU+7+c/00whBcEwgh5
	 upKTYoza9nLWN8HJ8AYYmehSPfGKoV6tUYiBn0P2NIhA0iW9rSuW4yPAs1UQOZgMMGLyo
	 09cE9UKsuJSA6Tac3PTm/c/m0q6+d99HufU5PdWemRSzLQtjdB+H4m7xvzdkc9snwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364198;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=O2Nrnqckw/lwamCVZKRCAx5ekL3+njGIIU9XB7+8lfo=;
	b=dr7fl4/8fDOh1Qov3sDp1HHcp1iRi1iYERFIzWDeRnO0kE7b1FNVZ2SHww2LFHlOntUW
	 HpnBvNP1jrrWLpCe4eiWS+GNgkTt+bGkof/LpA3Fl6NDFsnPzn8ExLyspCnTbEnjdrOMm
	 V2QRrG/wr+4ELIsW+sJKCse5KEJuqZn6PNFUjPHbn6llUuylanMeyogPiAP0fEuy5u0Hm
	 vNkMebQcdxB2CHtfukJVsVoApieLAUNqCbZ3/ECDPdaky6fQhgkeLHY0KVBkRZCZZHNdK
	 VmFIzJ4Syf2qSX2k4sSvmabCVJ3VMungGOB+O4leHBDD5jTNK3aBgiA1QpyQ09DukDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=V1XImJyP;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2DB606A321
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=V1XImJyP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797364195;
	bh=O2Nrnqckw/lwamCVZKRCAx5ekL3+njGIIU9XB7+8lfo=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=V1XImJyPsxlQ/Bv/viyAmXwVzXy1ovS8fjkRpP4yqrNIZyg0dzuUAZf2aHuJNPCGU
	 9D0KjnG+I8D6zlGmSPd2JOj2pSt01x09Ur8eMuhF5+k1xlREwDUxu9/p4uaecS1VKG
	 XfLWOoCTIsXQq/HJwWGGDFO2LZzpeDrMS9stpTR7ufpbIpbOHkyw945sT3O4DT+aRZ
	 NWFsD9aozpoBzQZ/tBgUxMyFl9tDtYSPDfCGaevycuClqgL47qFUnLPZmgr+hKHaZI
	 flCDPdenqhMoAHa4De3kve8PsAV2cGtLkC3RjXBFbZKVTdV/txBQEEKuqKyjsLL7gj
	 IV6DDOHwxixvA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id B36ED600A0
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 20:49:55 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v13 2/4] netfilter: flowtable: GC skips dst check for flows in teardown state
Date: Tue, 15 Dec 2026 20:49:49 +0100
Message-ID: <20261215194951.3116937-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215194951.3116937-1-pablo@netfilter.org>
References: <20261215194951.3116937-1-pablo@netfilter.org>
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
v13: no changes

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

