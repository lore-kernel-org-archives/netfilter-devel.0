Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693497;
	b=ZDSLywOmoHD9lwNgnDhJtijvaV1dsDuvN5r7SHVxp/36bHhNKyJBzXe1abuHAZ4oBe9M
	 eSwem74bcHu8mwRIxGB22Up8boQXXF/2hij6DhKhT+eX6BYNHQ7TkJnfzPMejQFRsDy3R
	 N5LEbN/cb2h0gluzdNZH/Wht8XC8oBsGT1nW4O1qrfFmqDWGM4CpLpsnZna2fpALeSBQW
	 RIRNZMbSf39Ew7WcUXqgZESxhayrwtW4v8ZqTvm8rYzQQJrH1/5ubbTeU+FPKVJbg/mh7
	 cAI23kT4Y2Xklq/mBQ/G9kX+md5kHU6e+ZdTYXjo/BHEc7X2onIBXEhlLfP1IWkq4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693497;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=MwiIthTdmtv5u475YLy1XmqQhjLAJ0IAab0qXNYcEZM=;
	b=4aLztQKYN+hlLL/SWRIrASJmK6G6ez4Zzeil3ycmdACzkknqKs4rq2PHZf+q34QXCbV9
	 TTlDIq77B6ern4L5JCle4YQPPfoJYl4erc+AddydopiwvltLZMUuBrOulFWKadfmE6YeQ
	 xazg09SyG8g6iR4pinWqfZemnhZJ8wYhBecmGBaBZpCYdp7es5FpACqSfaU5jm9QgkRYD
	 Hi33R3gXI37Yrc+X9VE1rZU4y/P+O79TNbdoZVNg5lWFKTA59HUKf+N8o6cmqEpq6T/ml
	 VLnVR7NrBzlvI36aBFC4Bolj5F1LZgT7S4doScUojLXTu9Dra0VZ8lNDua7Unq5Y6EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=F5aIRrdo;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CBE606A31D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 01:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=F5aIRrdo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796693494;
	bh=MwiIthTdmtv5u475YLy1XmqQhjLAJ0IAab0qXNYcEZM=;
	h=From:To:Subject:Date:From;
	b=F5aIRrdoK17MNWcSmhnvZJxT4VJWtbLu8Tx0h1cnLEcIJXXLoFUhdiWq6DvescZRV
	 0C4gHuVrYwGG6TFEFmh6ilczWo4WzBkM+m4WEPSB0Mwo/c80rZA6yy4xltNkUI2QTx
	 H6/eyWx8uxdy0iPtX/wUjhWtOloCUr6TZY3ZExuy1BJg4pueDnBskw6cStYTfxnfQ9
	 5AHB/EBkvAOgPZSNxIn828DfbKFr3Ynh0J8FKT5kAL2u+Wcb2PKUfzeIvrFLIoDSjG
	 dt7JuUg9xX0ZprheP4lcNrhdkTyGQAAry8FnAyLrHs1Vl2aig7iTMgrFZY9s8+fq2O
	 GGgAwIiX71eHA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 7BC2E6005E
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 02:31:34 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v2 1/2] netfilter: nft_meta: do not set pkt->ethertype if validation fails
Date: Tue,  8 Dec 2026 02:31:29 +0100
Message-ID: <20261208013130.2183800-1-pablo@netfilter.org>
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

If PPPoE and Q-in-Q inspection fails, then do not override
pkt->ethertype which is set to skb->protocol by nft_set_pktinfo_unspec().

Fixes: 3785091c6c16 ("netfilter: nft_meta: add double-tagged vlan and pppoe support")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v2: set valid to false in default: case too

 net/netfilter/nft_meta.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nft_meta.c b/net/netfilter/nft_meta.c
index 01cfbaa36525..c313f4359a05 100644
--- a/net/netfilter/nft_meta.c
+++ b/net/netfilter/nft_meta.c
@@ -317,6 +317,7 @@ static void nft_meta_pktinfo_may_update(struct nft_pktinfo *pkt)
 {
 	struct sk_buff *skb = pkt->skb;
 	struct vlan_ethhdr *veth;
+	bool valid = true;
 	__be16 ethertype;
 	int nhoff;
 
@@ -347,18 +348,24 @@ static void nft_meta_pktinfo_may_update(struct nft_pktinfo *pkt)
 	nhoff += skb_network_offset(skb);
 	switch (ethertype) {
 	case htons(ETH_P_IP):
-		if (__nft_set_pktinfo_ipv4_validate(pkt, nhoff))
+		if (__nft_set_pktinfo_ipv4_validate(pkt, nhoff)) {
 			nft_set_pktinfo_unspec(pkt);
+			valid = false;
+		}
 		break;
 	case htons(ETH_P_IPV6):
-		if (__nft_set_pktinfo_ipv6_validate(pkt, nhoff))
+		if (__nft_set_pktinfo_ipv6_validate(pkt, nhoff)) {
 			nft_set_pktinfo_unspec(pkt);
+			valid = false;
+		}
 		break;
 	default:
+		valid = false;
 		break;
 	}
 
-	pkt->ethertype = ethertype;
+	if (valid)
+		pkt->ethertype = ethertype;
 }
 
 void nft_meta_get_eval(const struct nft_expr *expr,
-- 
2.47.3

