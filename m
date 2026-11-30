Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073955;
	b=xiESlNzdjZpD6cG3FuyVWSQCUVUWA0MDHqC7X3bGbNcdBfT1jfiiVMllmJuJA66CfBsA
	 CYfO0O0wIhkeF+97MG/+kSJDEwXMTbWW2b8QuSCinagHyQiM+fjauH2aZEWGRSZlLQD2V
	 iZHjpEgJZt7HQEpg0DQ9yGFl/RtQJSNm87PAmgXH12Za13XZnUsJkt+zGjbGqZja1BdpW
	 EXHBoRiKhbeyskOXjiq7yF067yvqTgHOSWdhzcZhfR4/TiouYm+8qxZ9eHiNjF+QmgpNA
	 pGOKGQzK3JUfpfm5xhLcAb491qetoeNcg9CpkAw7t40D5MWttdWqDptWxQGXpJy/i5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073955;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=AYL28BNW7iH9hny4NymuR97cTHok0NqqM5Z8O5cSQbo=;
	b=xtPUIFQ3WG9ZiaMcr27beLl+XeturWbiUQ21ZBg5n1mbw6AmjxrACsel0U3A87c4w6os
	 WaDfkM3OTxbAt7UmFeq6OhUhMaU1puNjzGSh7SHwgD/MPsZ1NEhr8E+b95HlWmyLa2QTQ
	 ZSSN9utYUHvl5QejvG2JlHOhh0VW4XRCSjjNYPM2NbQW6gLzMG6XlJPHgifjHQyObCiwH
	 S4Ccqolwkvwih16ol/jLaMi1Qnh38dE78DL6LCS76KN3xTjJQ4ZEYn5/lxRZrphnXwkqq
	 JqwDwTOUIKIQviWvzKWZKupm3FfBayLFxnUEI/Iz+MIEKLA3vKQpAXrQEPtEDavr7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=OA127EwE;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32DC606A31A
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 21:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=OA127EwE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796073953;
	bh=AYL28BNW7iH9hny4NymuR97cTHok0NqqM5Z8O5cSQbo=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=OA127EwEQCmhUs7quZYjSNLe0u2HiGlOjdTA1/le76iiabqLtXkc6x24/30D/WP03
	 EhKAzTvCXIF+xuFsYWAmDXAvJaNjzgKyJBA1h1g4eypb9G3eOiJ3D4pfuLlSJS8Kcm
	 1+Z9cQ5r4rBmWCbqlDhrpV20TOkGwLMP73qkIbOoBBX0UkZ7qdjUIdPFt5abynXoti
	 WqpvqBuvh3zgZpVh9oks93cmFrBo+J6oQL+U3NXmSzWc2ahI5mmrigvuKWYILc3c+d
	 bGEpqkoRMSXNYV22X3jw3IxR0Q5PyYfxVo727q5EJhcVRgg00H3bsZSrTDk2Uut4m5
	 hqhtAyhcoDXRg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2930760088
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 22:25:53 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 10/10] netfilter: nf_tables: only disable tables on a dormant transition
Date: Mon, 30 Nov 2026 22:25:39 +0100
Message-ID: <20261130212539.992130-11-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130212539.992130-1-pablo@netfilter.org>
References: <20261130212539.992130-1-pablo@netfilter.org>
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

From: Ma Xinmeng <1564938642@qq.com>

nf_tables_commit() calls nf_tables_table_disable() for every NEWTABLE
transaction that has NFT_TABLE_F_DORMANT set and __NFT_TABLE_F_UPDATE.
Since table adoption introduced __NFT_TABLE_F_WAS_ORPHAN, UPDATE no
longer implies a dormant state change: re-owning an already dormant
PERSIST orphan sets UPDATE because of the adoption, even though the
table never left the dormant state. The commit then clears DORMANT,
walks the basechains, and unregisters a hook that was never registered,
which triggers WARN_ONCE("hook not found") in __nf_unregister_net_hook().

Note that NAT hook refcount corruption is also possible along with
WARN_ON(users == 0) since NAT hook unregistration follows a different
path.

Use __NFT_TABLE_F_WAS_AWAKEN, which records an awake-to-dormant
transition, instead of the current DORMANT flag. This skips the disable
for an already dormant adopted table while preserving the genuine
awake-to-dormant path.

Fixes: 31bf508be656 ("netfilter: nf_tables: Implement table adoption support")
Signed-off-by: Ma Xinmeng <1564938642@qq.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_tables_api.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 8b94b5e7dbdb..b184c739cb67 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -11078,7 +11078,7 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 					nft_trans_destroy(trans);
 					break;
 				}
-				if (table->flags & NFT_TABLE_F_DORMANT)
+				if (table->flags & __NFT_TABLE_F_WAS_AWAKEN)
 					nf_tables_table_disable(net, table);
 
 				table->flags &= ~__NFT_TABLE_F_UPDATE;
-- 
2.47.3

