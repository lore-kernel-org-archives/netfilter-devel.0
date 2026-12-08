Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699566;
	b=hEMuenG9n1zCwetDezUgh3rSZ+MeSW1zy86dEbsbDjBEKkEBM8ffQP2JJrer7y8633uF
	 oBFYmppO9WNDo6gUssjAXzgx5FNyY3LGaTFiAa4pGnANiPODJ3lQRhxV7LM24adN77YGZ
	 dOk5XjjHjYnUg+1z9Rh/yhcjN0ZSPMONhDwBTN7Sm0/Tv5znmyQo6Gx9drNPrDbuJBiQ4
	 xlIsP+3icjXydCuYlebolqbY8pJL/GB7ODO3v3THoXNwrPEeWjNZQKkqTkwccQ6Camb7I
	 ZmjldSlNWYJdsE3wdgFl74apbGd3keEodgQgMqs/h9QZrbZwi44WZamuJaF/e3txv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699566;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xhLrFE4GUTsDQv3BHUXf+RRIf6oGE/N5MD1WpiMlMA8=;
	b=tHhE85Rb+uQytr4Y1Fw+mlNq6wvp+bvKS1BGbsw5UKvFIwJSBfF3/BvbQJBoBn8LSrlm
	 Sc8R3glPgffXJcSQQHMfivteeLJF6/6c2b3BKQ2x32Gt66T/xpRkV6yOkzGdQfsBgT3VM
	 JAbhjVg0JFMuoq8pMQbewQeCiCa05Owvc/R6mazNoUq1O2oGZvdbJNNnBaxPSyYhR1wGf
	 Pkf+nVVuMRdtTJUHJEE+Vx4mDa1XYgjixQ4uibfmvpLvGeYu7jTdEe/HAREI0p44sgDsR
	 KOAjvwy9OCxb/WtZ7pPwkqs5HP6SYEgsnktLeTCQAhop9dbRSNIAF8YWa4Hj5VKXmzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F098606A31D;
	Tue,  8 Dec 2026 03:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F098606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3722ee80f2b511f19a56ed5b684f684d-20261208
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a496cb06-1bfe-45fd-b14a-c07e3978ea1a,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:a496cb06-1bfe-45fd-b14a-c07e3978ea1a,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:04211f0465eba0bd46827edd762279f0,BulkI
	D:261208111238BL0W4EN5,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3722ee80f2b511f19a56ed5b684f684d-20261208
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.176)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1955157621; Tue, 08 Dec 2026 11:12:35 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH nf] netfilter: nft_set_rbtree: do not cross interval start during GC
Date: Tue,  8 Dec 2026 11:12:32 +0800
Message-ID: <20261208031232.1638568-1-maguicai@kylinos.cn>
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

Both nft_rbtree_gc_elem() and nft_rbtree_gc_scan() pair an expired start
element with its preceding end element, relying on priv->root storing
nodes from highest to lowest key.

Neither stops when crossing an unrelated start element in between.
nft_rbtree_gc_elem() keeps walking backward with rb_prev() past inactive
end nodes and intervening start nodes until it reaches and deletes the
active end node of a higher live interval. Likewise, nft_rbtree_gc_scan()
leaves rbe_end set when skipping an inactive or non-expired start node,
so a later expired start node without its own active end steals that
earlier end node. Once the live interval loses its end element,
nft_rbtree_commit() rebuilds priv->array with an open-ended [start, +inf)
range or overwrites it with the next higher interval.

Stop the rb_prev() search in nft_rbtree_gc_elem() when an interval start
element is encountered, and reset rbe_end in nft_rbtree_gc_scan() on any
inactive or non-expired start element.

Fixes: 8d8540c4f5e0 ("netfilter: nft_set_rbtree: add timeout support")
Fixes: f718863aca46 ("netfilter: nft_set_rbtree: fix overlap expiration walk")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
 net/netfilter/nft_set_rbtree.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
index 9d685899da701..ffa632be94175 100644
--- a/net/netfilter/nft_set_rbtree.c
+++ b/net/netfilter/nft_set_rbtree.c
@@ -223,6 +223,10 @@ nft_rbtree_gc_elem(const struct nft_set *__set, struct nft_rbtree *priv,
 	 */
 	while (prev) {
 		rbe_prev = rb_entry(prev, struct nft_rbtree_elem, node);
+		if (nft_rbtree_interval_start(rbe_prev)) {
+			prev = NULL;
+			break;
+		}
 		if (nft_rbtree_interval_end(rbe_prev) &&
 		    nft_set_elem_active(&rbe_prev->ext, NFT_GENMASK_ANY))
 			break;
@@ -900,19 +904,20 @@ static void nft_rbtree_gc_scan(struct nft_set *set)
 		next = rb_next(node);
 
 		rbe = rb_entry(node, struct nft_rbtree_elem, node);
-		if (!nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY))
-			continue;
-
 		/* elements are reversed in the rbtree for historical reasons,
 		 * from highest to lowest value, that is why end element is
 		 * always visited before the start element.
 		 */
 		if (nft_rbtree_interval_end(rbe)) {
-			rbe_end = rbe;
+			if (nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY))
+				rbe_end = rbe;
 			continue;
 		}
-		if (!__nft_set_elem_expired(&rbe->ext, tstamp))
+		if (!nft_set_elem_active(&rbe->ext, NFT_GENMASK_ANY) ||
+		    !__nft_set_elem_expired(&rbe->ext, tstamp)) {
+			rbe_end = NULL;
 			continue;
+		}
 
 		/* end element needs to be removed first, it has
 		 * no timeout extension.
-- 
2.47.3

