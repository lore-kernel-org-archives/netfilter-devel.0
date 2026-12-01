Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131590;
	b=BjqKCFSWMSyZrtwGQAbWtMWJJenOYpZeDsn6mqoe7jwWvEsSQOr9CqJ5hQxNW4e9tmAt
	 AMHfLLUnCYBer+qv8G5kJ+KzWVKlrvqGq8VFDe22rhCX7+V92uzxb/Qt2LPdFO1VuaHkk
	 SstWhUgTZVAc8SFPP6EdPVIHr3HHnsWwft++4JqBhY3EfYCXfMzrepJcMXlkvob5d9FiC
	 fJA+MjFhYXSkEXZD0HGxp6p00ykye9nnLUp2pwrX+vN/lOZKnFm4FF5hNCCIVY9L7FTM/
	 vYdx3El9BCT3GJO4dPhpIWd87acWLilMnhVp3sLt62kV89ez1H0gne+NpsKS+ujfVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131590;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=PQ5CY30UDGQDyLD0D18BhXELJ4VSKTjJIcwTDOJaw8Q=;
	b=QlSAzFkgYCN4dofcXpyJQLIMgTL/VCnWonFMcN5CAQt9jcz9vtswOMbd2vL9rbNITF0Q
	 WToBEH4ZLATPFVmYqyaijnYqvdylB1AfCpHRRuilljs+6Fug2eHhprEeay5g4u0c+DnlF
	 6b/HnpmCPY6MQJWu70DTmvvZIxAM6vI9RsKh6parx9YQaU4qVLVNRcMsDiQcetlXQCOob
	 d2ukeBl0jVmL/OYCvOnr5fnvFmQgtUISGte2K/aCF9uvTCmklx6TjiahFao3q33At+Z2p
	 ZkcPd40medrIdIpjh+XQjsLdhXjgsWJeK08BMLt1YxUtoBbe1xBe/vim95MyJUpTZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="DpxBg2M/";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE109606A333
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 13:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE109606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=DpxBg2M/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796131582;
	bh=PQ5CY30UDGQDyLD0D18BhXELJ4VSKTjJIcwTDOJaw8Q=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=DpxBg2M/qSWDe8aNak8JesZEdDGfQyrI9gkpJThcTmDoVc00YDDDSncfLVdy4JKx4
	 uLV4RIEhEnNv4Xjs13tmyNMugcxVhfe4IWdemu5u0TKBdpTqvdFjbBTUp5BpcgLv6p
	 H27yUM3O2EkhxQxp8DBP7dunCxokof4X0k9PPtkpJj+WetHiSVuG5pXfq2jacV+S59
	 r6mlwL9LFK3cE51SE0Pt0+FrPLaPXnPQ/5FhkaOdugjKw5WSN6DK8G6yo8TC1pDVch
	 SiSHyyEe3ik1QAByTxmeNBLKUsoNZopdNNrVf+oS81Z28x5FR71r9IDR6hXWiu1Mgj
	 qkPB825f9Gypw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id B161E6007D
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 14:26:22 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v6 4/5] netfilter: nf_tables: disallow flowtables updates with hardware offload
Date: Tue,  1 Dec 2026 14:26:15 +0100
Message-ID: <20261201132616.1131793-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201132616.1131793-1-pablo@netfilter.org>
References: <20261201132616.1131793-1-pablo@netfilter.org>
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

Incrementally adding/deleting devices is not fully covered in hardware,
restrict this until this is fully implemented.

Fixes: 78d9f48f7f44 ("netfilter: nf_tables: add devices to existing flowtable")
Fixes: abadb2f865d7 ("netfilter: nf_tables: delete devices from flowtable")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v6: replace the previous patch that was adding full support for this,
    let's revisit this in nf-next

 net/netfilter/nf_tables_api.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 4f48a11aeb9f..4e995c6f81ef 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -9299,6 +9299,9 @@ static int nf_tables_newflowtable(struct sk_buff *skb,
 			return -EEXIST;
 		}
 
+		if (flowtable->data.flags & NFT_FLOWTABLE_HW_OFFLOAD)
+			return -EOPNOTSUPP;
+
 		nft_ctx_init(&ctx, net, skb, info->nlh, family, table, NULL, nla);
 
 		return nft_flowtable_update(&ctx, info->nlh, flowtable, extack);
@@ -9497,8 +9500,12 @@ static int nf_tables_delflowtable(struct sk_buff *skb,
 
 	nft_ctx_init(&ctx, net, skb, info->nlh, family, table, NULL, nla);
 
-	if (nla[NFTA_FLOWTABLE_HOOK])
+	if (nla[NFTA_FLOWTABLE_HOOK]) {
+		if (flowtable->data.flags & NFT_FLOWTABLE_HW_OFFLOAD)
+			return -EOPNOTSUPP;
+
 		return nft_delflowtable_hook(&ctx, flowtable, extack);
+	}
 
 	if (flowtable->use > 0) {
 		NL_SET_BAD_ATTR(extack, attr);
-- 
2.47.3

