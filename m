Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687598;
	b=Oz6Y0OpvAFk4gS3SFuAzFDIZbPw2WwrKmUGEk4txQamMrNhkU/GJiTQCHgraPONW8G0R
	 LURoVRv88P3MZ0ESxtOyf40pSftRKfqn0C8bT0FrOI7qsAV2MAg9/zrJ9aD6JcLmjYi0T
	 O81rfY0YqsfrklyflYaoHPKhvDLe50TDcL55P3lqL9TYpTBxEJHgwyrEUj4F440oFmmtS
	 KXWLyIHGH+ei+ODCbKrrI1j1l1ukMvoT/BbPee5mywUdQxOQrsdb4tVKQlpfORIZIHMxE
	 hySj2/zNpwHZo94U0QqxKVL6LLXUPaj9e0RIehhY704wmREUrMyoIcLLmoYrw/DI3KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687598;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=N6cCpXFBXPrbPFgGtFyGzQBrkB1OIjOpgOHesDxS4+I=;
	b=ttIog4A0jrGDQP9U8ME3dSUFILftlct7jnWyjfpAMhVEUcheHYIi72vIwdugqVCQWLdJ
	 529rTwerjkKG6qPAxDllGvgCeHKBhPKvm9DdJ/8a7GUsienBNy8IrJhuRpQi/9G1VrKAw
	 dGaJ/CflH3waNyzlIB9iy6SzhecY6ugWMahS/ztP0qxM+jvxWE363RKizdEV8VEhbafS6
	 TlysSJRPb2008aZmFYBgsTN8MHEfd1LxWfuwNg1YHFo+lkI8qYpiGE5phQV1YalZfLdBJ
	 2xaxJJ7kHa+zZZh63+vfinQCnIKOqiwmoPK9NE/RD2NXOk1MkX6NWxJhDm3ug4dOCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="dv/u/Mmp";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32752606A32F
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32752606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dv/u/Mmp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796687596;
	bh=N6cCpXFBXPrbPFgGtFyGzQBrkB1OIjOpgOHesDxS4+I=;
	h=From:To:Subject:Date:From;
	b=dv/u/MmpSUXOsUmbb5y8gY9UOpEElJt6AakCiHpjfV3Zr/vaxx1YDtY5Z58KnUhij
	 LoWxCTDwvUAXVmWswb1ixBdKpPV3Lan+gywwIN75LZ2W8/e8Jdydym/gv7KldpDqhm
	 PKUrMkod66Jx2RljgaoMkBV/V7L1cOUNkz0R+8o5XPj61eJLnQafDkZJ2AXRuhLBni
	 mD8WnE0zvYq41m3tCDDKXYOR1RuU7nw796zlKcUM5aIK8d2mLi1wTAXtJz7pivzU0w
	 bHh3Jj9LeIyCE4JrxuHtI/hu8FzCva2Ksp5GdrmNJJh8G9VltxogxjeCOreJDdynQE
	 4d35VTMGORN0A==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 1529A6007B
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 00:53:15 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf 1/2] netfilter: nft_meta: do not set pkt->ethertype if validation fails
Date: Tue,  8 Dec 2026 00:53:11 +0100
Message-ID: <20261207235312.2135875-1-pablo@netfilter.org>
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
 net/netfilter/nft_meta.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nft_meta.c b/net/netfilter/nft_meta.c
index 01cfbaa36525..ead3a28eb90a 100644
--- a/net/netfilter/nft_meta.c
+++ b/net/netfilter/nft_meta.c
@@ -317,6 +317,7 @@ static void nft_meta_pktinfo_may_update(struct nft_pktinfo *pkt)
 {
 	struct sk_buff *skb = pkt->skb;
 	struct vlan_ethhdr *veth;
+	bool valid = true;
 	__be16 ethertype;
 	int nhoff;
 
@@ -347,18 +348,23 @@ static void nft_meta_pktinfo_may_update(struct nft_pktinfo *pkt)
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
 		break;
 	}
 
-	pkt->ethertype = ethertype;
+	if (valid)
+		pkt->ethertype = ethertype;
 }
 
 void nft_meta_get_eval(const struct nft_expr *expr,
-- 
2.47.3

