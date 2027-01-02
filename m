Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798883991;
	b=etyDPNrIZBv+xh8WhvrInsFwSy04+v5B+K6nIo0qBF8UiMIEqVGHpTueOmb8VyvMekqy
	 c54roR8nXq3FEu+jWJwNrCRwYKdicWwSHwXSfxrDouYBCOHh3D902CA4kJ5Jbvpaq9TUf
	 7B6TEOuAd4RZomqgNfVOMqyH6qs5+QgmwUwGuU8etQP6wnAI4MMK//g8ddyjR5iMlr8mS
	 zBvRc1Nvjfe9L2YHu8zrlNkEzfJ0wfTjVVCBja+y4ptERkXx2DTt6PrEuA8cBqUKx+lJj
	 VdaPKRMp/nL8Y0FJPpMt1VU6B+9Hkwl34z3wL8jTwKHxsugwBdCTCeC+R3Ym77LRXFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883991;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=enVoVkUhNgMlOhyVTvL4XVRhzVG6ys+ZIdYrSc56F3k=;
	b=YBjnDaEWbApKmrbdEs0K7bf2QceAqwlL8/6y3l4aG2t9SnSKsgChQmCOiw5aKlIOV3pl
	 C0wQw+09ZK/3RKIMlRnOz7SEs+StfUtbxnF13+xQtitxl2k3+N/K9O5K8mZ0jSA5FwE0r
	 AAz6t19LvxptqnDtXDWypAyw+c1bdmKWbnFtPAN08nzwJJxtKNqipEjeFgAFmbNuCDK4r
	 2LeDRFGU+1SOzXqN6p7Tyl5TaYk8lLeDHd9Bn/yDL3B588rP6adsY1FjIqheaAGF5XHAt
	 PoZv+jN6PXAUX/yMOrclF7Csgqv2a8CxajWy0HReSCe2FfVy7y9J6Wd0wLhZiYLkiBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSd7xpSH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2DC606A696;
	Sat,  2 Jan 2027 09:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSd7xpSH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883990;
	b=uQfUc4+s8lmVJItNbWxiLjRua9UpqQGQWFocFbrnv2UQbpXsn+HpWhkWNJ481pN90YKV
	 hbtL/gLmJGF+W//+NNaCCDn5oUkgQVfDQOQ66Yb7Seq/r8/YuGi+unxfNQLmWG0QivfpO
	 cT3QaUqHzeuyo7z6R4FDxXVqxFMPyn4DzbSTSGFT1ce2NzBua+9A8wSDJJrOEiBIp3/wm
	 IOyEbkCNZrInnQqTTEaWRcP7X8Z9JoLox2vywr+xoWQp3mbx3nL9qJL6CUZ6Q4fTu4nQD
	 1jEyZoy3zec6cUg9yLIa+TsqLWzzWZfYgWDnlQcN2rfrri1KBQg15fdaG1FqmI1VTcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883990;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=enVoVkUhNgMlOhyVTvL4XVRhzVG6ys+ZIdYrSc56F3k=;
	b=1uSeOXjAa0EFMoNL7eXCU47vdg55O24Fqmy0Lm9EvmRYOlSTnr+C6VDbMwYQ6e/MXTq1
	 bGHxtJIfKgjFVcbN4x4qYheX2TgH5YIpF3ZRKqwngGlMQSBIEh3+5XSRE6786x4cU9m+w
	 cnI2z+f4eRipsUchuFI9vhkGjwhpC+1iQgcxlLfI/SfO4lpCAtDWOG+nnpV50c8cReXau
	 dQNzWEGN+/jwhzO8GlFiAfANCbClfTximGZrpnhqAF2mi2IqxpXM3q1lfiSRKILiBp9bI
	 K0DnPqX1h7h7A9n3AhUppvJTQ9a2/mt+fDwcHf7Ut0i0uoO/paxKOGwcJopBeMB5zRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96BCD1F000C4;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883990;
	bh=enVoVkUhNgMlOhyVTvL4XVRhzVG6ys+ZIdYrSc56F3k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GSd7xpSH/+EJ4uUIpamtu8E8xVRZnsB0yadcwlX0WQOiYbU5yAHW+FXSi8ujeXdJ3
	 ekMnl+VvmwwVl3u6ztJ7ezmm0Qh1GI3+NSvCUwFZssRtHseqQioLwM45VgwnCxlLun
	 L507hNLrt6SxHUS1oY6X5Vq1IKqyfolK3/r5fE3sRhN1zXoM+/dj6k3GjzvfQl2Ssm
	 5rrWWv8hq4Grwr3m/8QjTwRFDZ4jTY1AAZ2Wipl3Hm29u6+M0/39mOhTnFnIFfObBD
	 LRCeEtSCeYulIuB0/3kplj6JhEa+eW1cTVpxKflMwSDWXLJw3ppLjU9yZNK1GcFwHE
	 Uy/ltgM+wjVpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 269E759524;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 09:59:46 +0000
Subject: [PATCH net v2 2/3] net: ethernet: mtk_eth_soc: report lastused
 only for bound flows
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
Message-Id: <20270102-mtk-ppe-flow-fixes-v2-2-f1dba0cd65bf@gmail.com>
References: <20270102-mtk-ppe-flow-fixes-v2-0-f1dba0cd65bf@gmail.com>
In-Reply-To: <20270102-mtk-ppe-flow-fixes-v2-0-f1dba0cd65bf@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883987; l=4544;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=sl79104EJwe67Gwwx0kzTdl/12D4LG1TtGwS9qyH3J0=;
 b=xaavCGv8kEUsV9nVig28kfpzZ9E5tGHw4yGzSxXa9S2kgL+dtIeqfXvERbFL0QdTzu0ln2ew7
 K4HjUQgVJCbDYvg2X4KvKF5p+b+PDcpRRLIXhSJ5i5AMARJtLt86xuE
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_flow_offload_update_stats() derives lastused from the timestamp in
the driver's copy of the FOE entry. That copy only gets a timestamp when
the entry is written to the hardware. For a flow direction that the PPE
never bound, such as the reply direction of a one-way UDP stream, the
timestamp is zero and the idle time is the whole PPE uptime.

lastused then is jiffies minus the uptime, which is a constant near
INITIAL_JIFFIES. On a 32-bit kernel, once jiffies has wrapped five
minutes after boot, this value is larger than the lastused of the bound
direction when the flowtable compares them as u64. The flow timeout is
then set from it and lies in the past, so the flow is torn down and
offloaded again every few seconds.

Report lastused only while the hardware has the flow bound, and leave it
unset otherwise. Check that and read the timestamp under ppe_lock, as
the receive path can bind the flow at any time.

Seen on a WE826-T2 (MT7620A, 32-bit MIPS) with an out-of-tree MT7620
PPE port of this driver: from 300 seconds of uptime on, every one-way
UDP flow was removed and added again every 4 seconds. TCP flows, which
bind both directions, were not affected. With the change four one-way
UDP flows of 40 seconds each, started after 1284 seconds of uptime, were
offloaded once each. The problem does not show on a 64-bit kernel; an
MT7981 board runs with the change without regressions.

This change was written with Claude (claude-fable-5-2, claude-opus-5-6).

Fixes: c4f033d9e03e ("net: ethernet: mtk_eth_soc: rework hardware flow table management")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c         | 24 +++++++++++++++---------
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c |  5 +++--
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 59814a22bd66..37478b5a53b1 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -588,33 +588,33 @@ mtk_flow_entry_update_l2(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 	}
 }
 
-static void
+/* Returns true if the hardware has the flow bound. */
+static bool
 mtk_flow_entry_update(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 {
 	struct mtk_foe_entry foe = {};
 	struct mtk_foe_entry *hwe;
 
-	spin_lock_bh(&ppe_lock);
+	lockdep_assert_held(&ppe_lock);
 
 	if (entry->type == MTK_FLOW_TYPE_L2) {
 		mtk_flow_entry_update_l2(ppe, entry);
-		goto out;
+		return !hlist_empty(&entry->l2_flows);
 	}
 
 	if (entry->hash == 0xffff)
-		goto out;
+		return false;
 
 	hwe = mtk_foe_get_entry(ppe, entry->hash);
 	memcpy(&foe, hwe, ppe->eth->soc->foe_entry_size);
 	if (!mtk_flow_entry_match(ppe->eth, entry, &foe)) {
 		entry->hash = 0xffff;
-		goto out;
+		return false;
 	}
 
 	entry->data.ib1 = foe.ib1;
 
-out:
-	spin_unlock_bh(&ppe_lock);
+	return true;
 }
 
 static void
@@ -820,9 +820,15 @@ void __mtk_ppe_check_skb(struct mtk_ppe *ppe, struct sk_buff *skb, u16 hash)
 
 int mtk_foe_entry_idle_time(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 {
-	mtk_flow_entry_update(ppe, entry);
+	int idle = -ENOENT;
+
+	spin_lock_bh(&ppe_lock);
+	/* The timestamp is only valid while the hardware has the flow bound. */
+	if (mtk_flow_entry_update(ppe, entry))
+		idle = __mtk_foe_entry_idle_time(ppe, entry->data.ib1);
+	spin_unlock_bh(&ppe_lock);
 
-	return __mtk_foe_entry_idle_time(ppe, entry->data.ib1);
+	return idle;
 }
 
 int mtk_ppe_prepare_reset(struct mtk_ppe *ppe)
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
index 2afc59251f49..86def0073984 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
@@ -534,14 +534,15 @@ mtk_flow_offload_update_stats(struct mtk_eth *eth, struct flow_stats *stats,
 			      struct mtk_flow_entry *entry)
 {
 	struct mtk_foe_accounting diff;
-	u32 idle;
+	int idle;
 
 	/* On driver removal the clocks go off before the flows are gone. */
 	if (!test_bit(MTK_HW_INIT, &eth->state))
 		return;
 
 	idle = mtk_foe_entry_idle_time(eth->ppe[entry->ppe_index], entry);
-	stats->lastused = jiffies - idle * HZ;
+	if (idle >= 0)
+		stats->lastused = jiffies - idle * HZ;
 
 	if (entry->hash != 0xFFFF &&
 	    mtk_foe_entry_get_mib(eth->ppe[entry->ppe_index], entry->hash,

-- 
2.53.0


