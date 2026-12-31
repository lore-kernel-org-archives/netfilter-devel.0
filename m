Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743858;
	b=Wfmix4WLQcp/JIYNPHpecGolHKh0ZjInQWlkAzfptpgtoV8XorzyisGYkBV5Dh/BJhOe
	 vOQnAPkvyXugdV8l7zIOMxALmLrzEJMxKjfQcgdAoHJjUV5rTe17xjf2Io2Kb32Vk1b1d
	 4wtu0+zFZjBZF6IQFFIclFlLhZA76HsDsxBmJOSKn2PtMMPXhIlJZLldFefK01Zg0ZAFE
	 rydfU8Ou9BfKI7y2hHTFf5uHBgJzY/nJDQ03AYo4YxPij4twV4xyKlkGM/UclrDq0KXlg
	 bsu1VC3gbcZALxzoQqU0QxbVDmzSyOm/4YeyXdRx0dat/BVXjst25RVWUm0/8385HfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GwRt6YyaOfvj3cvnpgedsjTxSz+AXA0Z/yXTsAsP4WM=;
	b=gZOx+/T5pKUZg5sBcJKzeVtPFOY5GYCpIVXTRSP1/Qt4KuLbVjzpRX4D05PSq26HyhaL
	 /VPaX/S66D41GQUx9LuA+s+NFcsFoGSAoAZniXLdb1oMidL6gEIu7Ee3eKy7RVxAVD3DO
	 dzgy891w7dHxnraJhySFFGVqvYb+Ch/tWum5nkU826Ogdl7EDN0UpprW9wvl0dqaB+GzP
	 m+tiq8qorUKO7odPr5qLDgQzRvZWLEeT9dN5iX4yWfzDwhbUxdmQnsBUw21quyt8Ke+kz
	 2OEiJdpAeUT15ZayckwwCE41OddEUBCLqS9n1PRKqP7VKHGsYgYzB0iglRWeIenClYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U8zQfm/Y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8565F606A68A;
	Thu, 31 Dec 2026 19:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8zQfm/Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743858;
	b=ZkgwTeuVikXIiiiocNQnss7urOe8JqnduPlSRjQRRdrHfQbPuhOOWrn+TH1hAEEEJw4v
	 udf76uMFMu/LBg5Eyjndy02b270K+SW0AvOcLlV9dIzD5VtT+k5234AdBhTGHNNIkn1q5
	 Rft+CpSHaBGPDXFrrfGhdlV1C7p8fetAqB3ve6guEgYUT7lj7jnYFgHg1RHN4JutHSR/q
	 b+0bnmGdSzWBCj0CHocxAhRVY9KUJEX4zosqJvjzvPmoJ832OJv+QATkGuMdJNeuf8iVa
	 psmtoz5PPn190igLPkq0DHFg0tYKHuacZ/Z/3Ie08b0AdNrrIonwDdVjGA5JSsfPhWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GwRt6YyaOfvj3cvnpgedsjTxSz+AXA0Z/yXTsAsP4WM=;
	b=lE2yzKeXy82/xT9H7VWPxpd49RpXzYuQcBggnnS9Ifb5AbIBZ0yuN23tYN8yYsFDOJZS
	 LywHWYHplnmWvwi9XvAEHsKub8JCAXncZQyfKBYwPt7XzABRYPdKky45hmePHIJiWPEFO
	 u40nUsdgGzmjIwfiajp79Rk6yoKQz5V4G/qhpIfWWXJxneFPqbElv9W5dYiOxwv6q4OqC
	 GILW3Bm/3Ajdaf62xpJcqx7cj94ETPeVhstdetHkKE9xPPUpy7L+CkzdaQgV/GrK0ESHp
	 8P0kEl/1G0zVHo8XSUP0HBmV51OoPqr0Xyeh5E6kEOzMw2Fnnx7IHpl5K0WDzKVqQZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA29E1F000D0;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743858;
	bh=GwRt6YyaOfvj3cvnpgedsjTxSz+AXA0Z/yXTsAsP4WM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U8zQfm/YKHIZXIvvqJIIJo1lYpQA9uP2Q1+VwdQrQYw5D33qUzg9xp29mmubNcPEB
	 q/D1ZIoq+BHiFiEuOdPMPRmH8XBV/rrNWXKndBNld2WIpm+RcLwKhHZ+wBzOkCx2x7
	 S3oRSxuV/Zo3zXWDoaIG+0oZp25yXQkcIAJvI0SLNHg0Bb9LWY0QqE+kodSXxMrKVf
	 A+iRM1LBmtpoWQM/tTyIqxeE7oJiGHkbaia1zSp2ND8lIKesvjfG5rivj1bwORJKFz
	 fIZxG0R6rzSMYU81SFPPF2tyWrqBzrwnbKwZ9yD0dUBOk3eWhgNUZIeyUZV4dCia2/
	 AFdZ+Fur0uIwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45CBA54E57;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 19:04:15 +0000
Subject: [PATCH net 2/3] net: ethernet: mtk_eth_soc: report lastused only
 for bound flows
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
Message-Id: <20261231-mtk-ppe-flow-fixes-v1-2-4db1d50e6e8e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743855; l=3108;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=kK6bXwi1iMRc6z+sxcaiBQOHZIExSSH27IskWmmVDCo=;
 b=snhldxV8dMmPMvJzls4FBC95JkkFPRVP9WsuwrjUMRghaFjVb1V9pEjSpDMhAV2/59K2of7vP
 JNvhTZFGUwQDQrj/yn4iCaNHN3Sdy1ZCLvEsolpk3/cOtaofZZz0Th/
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
unset otherwise.

Seen on a WE826-T2 (MT7620A, 32-bit MIPS) with an out-of-tree MT7620
PPE port of this driver: from 300 seconds of uptime on, every one-way
UDP flow was removed and added again every 4 seconds. TCP flows, which
bind both directions, were not affected. With the change four UDP flows
of 40 seconds each, started after 370 seconds of uptime, were offloaded
once each. The problem does not show on a 64-bit kernel; an MT7981
board runs with the change without regressions.

This change was written with Claude (claude-fable-5-2).

Fixes: 502e84e2382d ("net: ethernet: mtk_eth_soc: add flow offloading support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c         | 5 +++++
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 5 +++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index c60aac7fcf03..1519ab498052 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -818,6 +818,11 @@ int mtk_foe_entry_idle_time(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 {
 	mtk_flow_entry_update(ppe, entry);
 
+	/* The timestamp is only valid while the hardware has the flow bound. */
+	if (entry->type == MTK_FLOW_TYPE_L2 ? hlist_empty(&entry->l2_flows) :
+					      entry->hash == 0xffff)
+		return -ENOENT;
+
 	return __mtk_foe_entry_idle_time(ppe, entry->data.ib1);
 }
 
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
index a947c354a75f..1b9a964a6a71 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
@@ -532,10 +532,11 @@ mtk_flow_offload_update_stats(struct mtk_eth *eth, struct flow_cls_offload *f,
 			      struct mtk_flow_entry *entry)
 {
 	struct mtk_foe_accounting diff;
-	u32 idle;
+	int idle;
 
 	idle = mtk_foe_entry_idle_time(eth->ppe[entry->ppe_index], entry);
-	f->stats.lastused = jiffies - idle * HZ;
+	if (idle >= 0)
+		f->stats.lastused = jiffies - idle * HZ;
 
 	if (entry->hash != 0xFFFF &&
 	    mtk_foe_entry_get_mib(eth->ppe[entry->ppe_index], entry->hash,

-- 
2.53.0


