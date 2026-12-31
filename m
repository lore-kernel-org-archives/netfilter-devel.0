Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743858;
	b=Hj/g50nGzR/8xcQVJcM4GYqw9840Rt1Q4YO5LBsKFoCbJthcYGIloHCRSbJ2uyr03t4E
	 E+t3BjRDUHKcRtc2hO4yndB8RWMJh/4CcfNxWjuiWSolBC9siZrONnI/71/XgsfLhU4QD
	 WU6QUOquGAAJSXAPcNCAAu0bhPsBdS95/Xnk0Cql0KGgzUozYPc0bApwn/4mh7l0z9GV2
	 3Ik4Qa2wxyF6uOfFOkCXGJb/jtJiQWcT3HY1Lqbx5ZoQQONkhAAiiqUrTCsk0KDYrRGIY
	 3wtt10VFnMES0lrrIy73TxS0NdFprlP8SCBcGXCQgFdkvnbQldpFkkuWfB2rOMtXeMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vt9R5d30iKZnMSIqdG2/xBOAQ6ObiogCEqzf6stC310=;
	b=nqIn4GujRbF78gQxdtQnvPEwZXt1fw9glqUUf22TD13XaS5S+skmeetj0jLknrGciexP
	 HlxgX6/YFeCJDroiFH28CmJHRoPsFd7O6CPnRhZEvi4UdXhfeDsCvoUpuqwfgawzXHNjJ
	 J5P33oDrpS7YuIkpANTCfL6+UcgNup/UqcLwK+Mtp0uKU8raELo60AWFTMSILUm93+cQq
	 RlsYvpyasGq+kkMwthy5O9joXJXBj3E08E6Bbg9BXRTtqtWsZ5kqBIx64LFqP1AkCt7uc
	 GLj6Ethn+QFMS5P5u87o14OT2CeDHaVMx1+qr/H3zl48RzONOnWe4c9gripLNzAKVnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0HclLBY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC43B606A695;
	Thu, 31 Dec 2026 19:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0HclLBY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743858;
	b=KLv0+26uPnqMzvAX6IUFNrY2n47zCYQCK8HHsfe/GVfpz9puwtLsp3adABeHXNi8i45T
	 Bu2ChW6gA9ZrHzACt0mM8afbK4dlqB1bFm/3mwkQ9eRuR1W3rEXql2AVZaabRbDyP9b3h
	 ffZU+qz1Kerd32vmyWETsHVBUfIKBi3F/taHaNeFTQV8YEhq4AeYQ5CB6C4WpvmvKOvJv
	 zCyrjzowewFWSkEPFMFzKQhfRJlAk4oqVbQ7FRSmDuTZF/7waL/e/wOESZs7NiNj8hnAs
	 hZ3Maf1KDxxxt69DVeC6R+ljvUGeCJ/frt2ud6HgzTsZeGQOQKvtdBDpQ9z6zoBOyYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vt9R5d30iKZnMSIqdG2/xBOAQ6ObiogCEqzf6stC310=;
	b=Tl2OyVapF24y03Gjx3FXlDh0+9FknWu6Px7gZEMPWuPE8B9g5i5FTb8qJBkc82lvsvZP
	 yRwvWKxGqOByMJNAV2C1RKmXfk09aIqeUxww72UKftNtob13nc/+u2lcoZvASEnaRlNge
	 /wM8z5GX9WDntyzyXHHQntbCOgkXzIL2SR1y1rgEbQN5zvkMFqz0OO3xEgM8W1lztQiz2
	 JCoIzVt3xHvBAiiXhAHwHNfpUhw85WC8sG8vXxURbswwqZeDjoGWDD2/9ul2FI5F4DwIg
	 a1fE5WAqMTU7sXygYAO8XSKbcMRkVaVbsziecr8/w1O9PMkWQ2XbcUATIBS08m9u04w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E6061F000D3;
	Thu, 31 Dec 2026 19:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743858;
	bh=vt9R5d30iKZnMSIqdG2/xBOAQ6ObiogCEqzf6stC310=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N0HclLBYxdIiaSSJwx7Bix0nGSqA8dWXvgv9fKQwmxSJhgmE7jL6p6B5/PBYEgJSW
	 IyvtD5qk0IrWDGxdLvnMDLAuhyN2eO7a+GYu95VW/F1s0cHhQRbTKHOZ+bnj1sOZhV
	 f/bBDZ/v553gGHGpCnf76ilinE0YaG3jNpbG9VDRZex++ST+4d//G6oEUxg0DxfCWn
	 lryeGE+YyPYZDwDyrcqr0uJ9FXX7jUpVjFxQ3ASzPc3MqtN9Y7CcgzMCpfeqQrmwv/
	 60Ra9Ov9IlTBS0UXPbAW+1e8QT/wUVbtsIMkcfSs+pGLGEJTBLNLb5ucsRHg00BJpV
	 l3RNKUt2bwkAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D74D54E5B;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 19:04:16 +0000
Subject: [PATCH net 3/3] net: ethernet: mtk_eth_soc: do not copy ib1 from
 an unbound FOE entry
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-mtk-ppe-flow-fixes-v1-3-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743855; l=2568;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=cl28LIWMEXRwkdiXu5Sego/2/j1Rv4AWqqavTM3rNEc=;
 b=+1nv1eF3ffWl6i4m8kDVdO0sYrFUskuOPM7ZGmhzsYANDZPlCoYX3N7fPdpe3XK1/wKCSlpvO
 glP2pp//lmWBQQODwqj/LG4jBph3mxqR8hcjpzJxkgCTrtJ0SqT+ZeH
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_flow_entry_update() refreshes the driver's copy of ib1 from the
hardware entry whenever the tuple still matches. When the PPE ages a
flow out it clears the bind state but leaves the tuple in place, so the
driver's copy gets a state other than BIND while entry->hash still
points at the slot.

If the same flow shows up again while netfilter still has it,
__mtk_ppe_check_skb() finds the entry and commits that copy, writing an
unbound entry to the hardware. This repeats for every packet the PPE
reports, and the flow stays on the software path until netfilter drops
it.

Treat an entry that is no longer bound like one whose tuple changed:
forget the slot and keep the driver's ib1, so that the next commit
binds the flow again.

On a Zbtlink Z8102AX (MT7981), a 300 Mbit/s UDP stream that is stopped
for longer than the PPE UDP age and started again with the same ports
ran at 225 and 261 Mbit/s in two runs and lost 24% and 12% of the
datagrams; a trace of the first run shows a commit with state 0 every
100 ms. With the change the second stream is bound by a single commit
and ran at 299 and 300 Mbit/s with 0.26% and 0.11% loss.

The same is seen on a WE826-T2 (MT7620A) with an out-of-tree port of the
PPE code to that SoC: four of four restarted 90 Mbit/s streams were not
bound and lost 20 to 21% of the datagrams, and with the change four of
four were bound and lost none.

This change was written with Claude (claude-fable-5-2).

Fixes: c4f033d9e03e ("net: ethernet: mtk_eth_soc: rework hardware flow table management")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 1519ab498052..2c4600106940 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -602,7 +602,12 @@ mtk_flow_entry_update(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 
 	hwe = mtk_foe_get_entry(ppe, entry->hash);
 	memcpy(&foe, hwe, ppe->eth->soc->foe_entry_size);
-	if (!mtk_flow_entry_match(ppe->eth, entry, &foe)) {
+	/* The hardware unbinds an entry that aged out but keeps its tuple.
+	 * Taking ib1 from such an entry would make the next commit write an
+	 * unbound entry.
+	 */
+	if (!mtk_flow_entry_match(ppe->eth, entry, &foe) ||
+	    FIELD_GET(MTK_FOE_IB1_STATE, foe.ib1) != MTK_FOE_STATE_BIND) {
 		entry->hash = 0xffff;
 		goto out;
 	}

-- 
2.53.0


