Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743858;
	b=MwHtXS1588FjjI63Y7QFBp3EKQdp+e7xZi09yBQF8iv21N3DM5ieR5cPS6l8OOC9BpxO
	 ZuFqLPzg5gZG6UeYO2Tk4i43ZU2GO58hmWNrmT5UMI+8Mj4x8fyNvcBz2l94MenNPocef
	 Jybc4s03t3ZTiHX+1s/jcEyypvhq/7l9liQU5hH74dotHIqT+lzlIyhlEjLf91K8enxHj
	 GnwXApgTSqlIZScQXsELYEhjngaOnWmRv/0qP1BAbDAZI4nLjkiwNVOdrIH7nP6McqVgm
	 V6vkGuv9LR8JKDuquqvISJl676e+eUiFBlwCsdoLhNmYHUh03Hsys8Yv1K/uynsFS3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJYjILYoqpZrVsiOZ1q2ZF1WCNFTDn90or+Q8yJ/A4Y=;
	b=mSlQ05GaW1/DZIlnf0rW+qkc+T886aN5/3drzhxkg4EmPoMspW+XLwftl+mkEBgVXOn3
	 x4+Y5tJC5ntqcStQ9OdVJb24ilHgQSR3GKll2tDU3Caib4QYJ3gDZPeZ7jbii2halmoJy
	 Up6BzAj4NEk4yoPK/P779hRC05HgAloGQvI/ufP497BfIF9Kn04kV6fyMatOBM2JEcv54
	 TESq8wbZiK2M9dCbHkXvfHpMcx4VPo+CaGaaH+AJy9bolyj7qqV6ChMCl+R4illa4QdDq
	 Kwi19PDiy3nvKO5SNpB9u/LPVO5S/KeESKdw2oD+rANbeacN0NJbI5eEW2AVJ+LFW9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg8qZvbS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B337606A689;
	Thu, 31 Dec 2026 19:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg8qZvbS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743858;
	b=EqKBZ0iJVdZdUnX6bzL3XIjaLtj8bf09jN3XNs3SZFEJobpYwGAjPtcOgluDNxApM/kr
	 UT47riteehG1qXUO1mUNdlcqdD1VP30JmmMO6vmaLHXgWt5/VzsEBcPOtG/OzSF5F2QXA
	 ZIvCqnqnl4135UvOrr2C2fyhm5f5N3OqE+1UzN/aNwg8zrGMYujWu43ANbHWZsZ8vyM78
	 +v6HAuaiTZpoTclz4JL9j4z+h9AGXlezWCaIqiJVXQ49/ejo8xT6aanv7qoJ1wudOFz9x
	 ZtfabY08LCNJux9yts4XXk0yQ4G7p1dCYEhOdPYPuHFOK4UTmJGLAgOUnSXGHSyBFJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EJYjILYoqpZrVsiOZ1q2ZF1WCNFTDn90or+Q8yJ/A4Y=;
	b=wLBl9Vr9gv4rxFqGHHWufD2o7bE7wL6qGFMTYAaKmIp4WFS62c8/sOIj78249qoXvB/n
	 oKlI1JxMDaaAVaxfpvRWXGW9U7obvHEL5mkicZhN+1mZcnbI7HEpZcdLw6UfI9crw7Tuf
	 ZAQ9LjUoyatYWz3y/ASMZ5kZ2ZGon3GplNwt6dC6WTH0S7XvE6jvRRiMKH7edvZwwaOE6
	 87Op3FS9lfo9Kz7UwttZlNGU24YlMFOHsbQ4Lqov9pzvBh22Ts6eY89mc6vJgr4DuWfJA
	 g2m8/iHCnF/MF0LXqfOlgVD+8cR/x+eu3Pc70/GJl2b3wMW6t2Ghlah+T0GUybMh8Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78D701F000CA;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743858;
	bh=EJYjILYoqpZrVsiOZ1q2ZF1WCNFTDn90or+Q8yJ/A4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hg8qZvbSWsGosxYr4IUj0ExaizNUQJgbSoWeB2Dpp9MM/3w72WuBSDhrkuUCagZK0
	 ZCEuYnN205sQAlA/wCDjm8R9YiLQj4fWjtIX5992W7Pp8sf4FROii7RWbI+f1weie2
	 CdumDVSk2E42Ey0VVEZp8IlVH6eXTtckqr5Xd1TnBmlWrpPWWTrlWLlL4IcPU0OyQQ
	 ji0cziHPHPkKEMhF2iT+XrULVXRQrZBJfqcJ98eoY0qMTCs/v0a+wFkFJ4RQWE0ajn
	 8ea5rdwqU6i3nposTgUTCwR92fmvgcQv1bltuci3CoXuFs3Z8BXJI/F4tFjQXt1t3O
	 VLyCVUq848CHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0521954E4A;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 19:04:14 +0000
Subject: [PATCH net 1/3] net: ethernet: mtk_eth_soc: remove offloaded flows
 when their block is unbound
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
Message-Id: <20261231-mtk-ppe-flow-fixes-v1-1-4db1d50e6e8e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743855; l=9212;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=8F+zvNriAjrc5RXn0NqhUfQBjPHgrXB6wp+Xi++F8SQ=;
 b=Z+q1xstXQ8cLrE1ERbmdFO4wDTEYIKlHMOfHRAXuyYWak394KOyehGRszbQTUero6HteHKrnm
 sBqHKoU3a5zDx+giRk03YXo5prNOrUJs0NsER1YL9aSF/hHdUJGB6Z9
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

When a netfilter flowtable with hardware offload is deleted, or the
ruleset is flushed, the flow block is unbound from the device before
the flows are torn down. Once the callback is gone the driver is never
asked to destroy them, so the PPE keeps forwarding the flows from its
own table and the entries stay in the driver's cookie table.

The cookie is the address of the flow tuple, which the allocator hands
out again. A new flow that gets the cookie of a stale entry is rejected
with -EEXIST and stays on the software path.

On a Zbtlink Z8102AX (MT7981) with a TCP stream running, deleting the
flowtable leaves 4 bound entries in the PPE. After re-creating the
flowtable repeatedly under 16 bidirectional flows, 20 to 32 entries
remain bound with no flowtable present and the cookie table holds 146
to 172 entries. New flows are then rejected: 32 of 57 in one round and
427 of 427 in another, and a WAN to LAN TCP stream on a gigabit link
drops from 934 to 172 Mbit/s. The same is seen on MT7620 with an
out-of-tree PPE port of this driver.

Give each block callback its own private data, record it in the flows
it installs, and remove those flows when the last reference to the
callback is dropped. Mark the private data dead under the offload mutex
first, because the callback stays on the block's list until the core
removes it and could otherwise add a flow after the purge.

The flows are unlinked in a single walk and freed afterwards: releasing
the WED reference can sleep, and stopping the walk after a removal
makes it skip entries that share a bucket.

With the change no bound entries and no cookie entries are left in any
of the above tests, no new flow is left without a hardware rule because
of a stale cookie and the stream stays at 934 Mbit/s. Flows that
netfilter tries to offload right after the unbind, when there is no
callback any more, still stay in software (27 in one run). lockdep and
kmemleak report nothing new.

Flows added through the WED path have no block of their own and are
left alone. If a flowtable keeps some of this driver's devices and
drops the one whose callback installed the flows, those flows are
removed too and fall back to software.

This change was written with Claude (claude-fable-5-2) and tested on
the boards named above.

Fixes: 502e84e2382d ("net: ethernet: mtk_eth_soc: add flow offloading support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.h         |   2 +
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 113 ++++++++++++++++++++++--
 2 files changed, 107 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.h b/drivers/net/ethernet/mediatek/mtk_ppe.h
index ba85e39a155b..423660d17d74 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.h
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.h
@@ -305,6 +305,8 @@ struct mtk_flow_entry {
 	};
 	struct rhash_head node;
 	unsigned long cookie;
+	const void *owner;
+	struct hlist_node purge_node;
 };
 
 struct mtk_mib_entry {
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
index 816fd1cfdc1e..a947c354a75f 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
@@ -274,7 +274,7 @@ mtk_flow_is_valid_idev(const struct mtk_eth *eth, const struct net_device *idev)
 
 static int
 mtk_flow_offload_replace(struct mtk_eth *eth, struct flow_cls_offload *f,
-			 int ppe_index)
+			 int ppe_index, const void *owner)
 {
 	struct flow_rule *rule = flow_cls_offload_flow_rule(f);
 	struct net_device *idev = NULL, *odev = NULL;
@@ -505,6 +505,7 @@ mtk_flow_offload_replace(struct mtk_eth *eth, struct flow_cls_offload *f,
 	memcpy(&entry->data, &foe, sizeof(entry->data));
 	entry->wed_index = wed_index;
 	entry->ppe_index = ppe_index;
+	entry->owner = owner;
 
 	err = mtk_foe_entry_commit(eth->ppe[entry->ppe_index], entry);
 	if (err < 0)
@@ -583,15 +584,32 @@ mtk_flow_offload_stats(struct mtk_eth *eth, struct flow_cls_offload *f)
 
 static DEFINE_MUTEX(mtk_flow_offload_mutex);
 
-int mtk_flow_offload_cmd(struct mtk_eth *eth, struct flow_cls_offload *cls,
-			 int ppe_index)
+/* One per flow block callback, so that the flows a block installed can be
+ * found when the block goes away. @dead is protected by
+ * mtk_flow_offload_mutex.
+ */
+struct mtk_flow_block_priv {
+	struct net_device *dev;
+	bool dead;
+};
+
+static int __mtk_flow_offload_cmd(struct mtk_eth *eth,
+				  struct flow_cls_offload *cls, int ppe_index,
+				  const struct mtk_flow_block_priv *owner)
 {
 	int err;
 
 	mutex_lock(&mtk_flow_offload_mutex);
 	switch (cls->command) {
 	case FLOW_CLS_REPLACE:
-		err = mtk_flow_offload_replace(eth, cls, ppe_index);
+		/* The callback stays on the block's list for a moment after
+		 * its flows were purged. Do not let it add new ones.
+		 */
+		if (owner && owner->dead) {
+			err = -ENODEV;
+			break;
+		}
+		err = mtk_flow_offload_replace(eth, cls, ppe_index, owner);
 		break;
 	case FLOW_CLS_DESTROY:
 		err = mtk_flow_offload_destroy(eth, cls);
@@ -608,11 +626,80 @@ int mtk_flow_offload_cmd(struct mtk_eth *eth, struct flow_cls_offload *cls,
 	return err;
 }
 
+int mtk_flow_offload_cmd(struct mtk_eth *eth, struct flow_cls_offload *cls,
+			 int ppe_index)
+{
+	return __mtk_flow_offload_cmd(eth, cls, ppe_index, NULL);
+}
+
+static void mtk_flow_block_release(void *cb_priv)
+{
+	kfree(cb_priv);
+}
+
+/* The core stops calling a block callback when it is unbound. Flows that are
+ * still offloaded at that point never get a FLOW_CLS_DESTROY, so remove them
+ * here. Otherwise the hardware keeps forwarding them and a new flow that
+ * reuses the cookie is rejected.
+ */
+static void mtk_flow_block_purge(struct mtk_eth *eth,
+				 struct mtk_flow_block_priv *owner)
+{
+	struct mtk_flow_entry *entry;
+	struct rhashtable_iter iter;
+	struct hlist_node *tmp;
+	HLIST_HEAD(purge);
+	bool removed;
+
+	mutex_lock(&mtk_flow_offload_mutex);
+	owner->dead = true;
+
+	/* Unlink the flows in an uninterrupted walk. Stopping the walk after
+	 * a removal makes it skip entries of the same bucket. Dropping the
+	 * WED reference can sleep, so free them after the walk. A walk can
+	 * miss entries while the table is being resized, so repeat it until
+	 * it finds nothing. Nothing is added meanwhile: the mutex is held.
+	 */
+	do {
+		removed = false;
+		rhashtable_walk_enter(&eth->flow_table, &iter);
+		rhashtable_walk_start(&iter);
+		while ((entry = rhashtable_walk_next(&iter))) {
+			if (IS_ERR(entry)) {
+				if (PTR_ERR(entry) == -EAGAIN)
+					continue;
+				break;
+			}
+			if (entry->owner != owner)
+				continue;
+
+			if (rhashtable_remove_fast(&eth->flow_table,
+						   &entry->node,
+						   mtk_flow_ht_params))
+				continue;
+
+			hlist_add_head(&entry->purge_node, &purge);
+			removed = true;
+		}
+		rhashtable_walk_stop(&iter);
+		rhashtable_walk_exit(&iter);
+	} while (removed);
+
+	hlist_for_each_entry_safe(entry, tmp, &purge, purge_node) {
+		mtk_foe_entry_clear(eth->ppe[entry->ppe_index], entry);
+		if (entry->wed_index >= 0)
+			mtk_wed_flow_remove(entry->wed_index);
+		kfree(entry);
+	}
+	mutex_unlock(&mtk_flow_offload_mutex);
+}
+
 static int
 mtk_eth_setup_tc_block_cb(enum tc_setup_type type, void *type_data, void *cb_priv)
 {
+	struct mtk_flow_block_priv *priv = cb_priv;
 	struct flow_cls_offload *cls = type_data;
-	struct net_device *dev = cb_priv;
+	struct net_device *dev = priv->dev;
 	struct mtk_mac *mac;
 	struct mtk_eth *eth;
 
@@ -625,7 +712,7 @@ mtk_eth_setup_tc_block_cb(enum tc_setup_type type, void *type_data, void *cb_pri
 	if (type != TC_SETUP_CLSFLOWER)
 		return -EOPNOTSUPP;
 
-	return mtk_flow_offload_cmd(eth, cls, 0);
+	return __mtk_flow_offload_cmd(eth, cls, 0, priv);
 }
 
 static int
@@ -634,6 +721,7 @@ mtk_eth_setup_tc_block(struct net_device *dev, struct flow_block_offload *f)
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	static LIST_HEAD(block_cb_list);
+	struct mtk_flow_block_priv *priv;
 	struct flow_block_cb *block_cb;
 	flow_setup_cb_t *cb;
 
@@ -653,9 +741,17 @@ mtk_eth_setup_tc_block(struct net_device *dev, struct flow_block_offload *f)
 			flow_block_cb_incref(block_cb);
 			return 0;
 		}
-		block_cb = flow_block_cb_alloc(cb, dev, dev, NULL);
-		if (IS_ERR(block_cb))
+		priv = kzalloc_obj(*priv);
+		if (!priv)
+			return -ENOMEM;
+
+		priv->dev = dev;
+		block_cb = flow_block_cb_alloc(cb, dev, priv,
+					       mtk_flow_block_release);
+		if (IS_ERR(block_cb)) {
+			kfree(priv);
 			return PTR_ERR(block_cb);
+		}
 
 		flow_block_cb_incref(block_cb);
 		flow_block_cb_add(block_cb, f);
@@ -667,6 +763,7 @@ mtk_eth_setup_tc_block(struct net_device *dev, struct flow_block_offload *f)
 			return -ENOENT;
 
 		if (!flow_block_cb_decref(block_cb)) {
+			mtk_flow_block_purge(eth, block_cb->cb_priv);
 			flow_block_cb_remove(block_cb, f);
 			list_del(&block_cb->driver_list);
 		}

-- 
2.53.0


