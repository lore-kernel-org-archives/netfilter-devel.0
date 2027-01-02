Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798883990;
	b=nDXU+mrxWZSELbeWP9NSSQsXF8pSva7pEaXopR4gfQPulOWMAYjYNBmtfX6wGI6JD+rK
	 zCXQbGwh7PO33K2I8Na3Saqd+gZlrfsT5EoeWv1S8yD5zWqcp0OnPECsyiBFftYFepSFt
	 HmDzG+xjGGamfiW/aVAnoIWeo7FZ3+I+5K71WXtGt2GexHYNME69V9F4Fyx9GEABqZ2hM
	 1AA9lMXzrgOo8RIDIKxr5dS5JRokYsl/MI9tGi90XZPXPK4OTyUk8iIDN44TPE8LUb84M
	 48/FfRgY9npEHFyRGLbP3pi8UYBjb2SBDQiCrEUaca/+5h7tEXTGP1Dx080N7Oq4EKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883990;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q6n9VQ6fXXkr1iZR1QPDO27PRsEZL9XrhMrDJYRVvHY=;
	b=OP1nz5xkdWbZujZgkIn/H4d6yKfqHBbzUZP6aopKsLsM3WjCgkyqb+v3HeRytrO7Q67B
	 tUIQln8vNf2JtLX8Bd1kEETK1VQXZsz6niSM4NA2oXx5CP81EDtGUxGISxjQTt2l5Ih/3
	 4hPZ2vipkdC/dzosatdiiEktVs2VxBJy2/aU+hfEsujDxVIPmYBIYSC9AmA/SMhsNNqXQ
	 7udH7vqNTIBR/zHZFGkX6E6M6vJb4Z79CFR43oFrm9tAsl7I4D4PWvOXbJbNIUY7CV+hm
	 LAAhdfx0/ZpicammpKpQYpjPSL09fGvBfTqbJvSmMuORGGHK2iynhl9jDFSIihDeXBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rsb9k3Yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE7C606A68B;
	Sat,  2 Jan 2027 09:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rsb9k3Yr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883990;
	b=jemjRa8cwP6y7XRogRlnRvFSpBaJbIbH7qPnWXFYQ5xwcdw+e2DkRIG2+VBxqlRTvyyT
	 oIwxgoZ0P3GT5nXkFQophwPGAzZnG3QBY/Zl7EgsUbYR2tFozVGv1h3/4uwnFQJSHIgw7
	 SRyNX+uvhjcKd3QY35l30C5HccP/DcWu2QK+HaNs7RiSN9UacnhctzUyJjZna+bUPMdAT
	 Cou1A+uHcnqu8230MnXP7S2eNYOuYtsV1+tuPPoffhZ/fN7ccRNhMwwWKF+u+u9kc4ZB1
	 nUV4zpTLB96Dhq3l4A8Ctfe9U7qcMH/JP7ucwYEZzHrH68POg8DApTCLANy698EKoIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883990;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q6n9VQ6fXXkr1iZR1QPDO27PRsEZL9XrhMrDJYRVvHY=;
	b=exmEYQua+69Zia5Ua4LB9fB9v5toG/qoAb/eWA7+glVjj/ihj01zi+FPXsWKaw4Fk4eG
	 GsEq4j/3tD1JdJm3WUS5m7MHqWFICgDXjxgrZpDJMtOkNwTi6KIbqXv80Tdju/EzU7j9U
	 9j88w5c8GeHu1YOH5+g23DHPTK6LMqvkn627w+/Uxm8lEzSUo+65pryAag0gTN1KcjH4Z
	 loIMBPSS0C+cKKr7Yp7J+t/ziVP3WNwRyXbf89ht7YX5CB3FrR/abuQZ8muoR4IkgdGw0
	 iBpmGhfZWf4nxvPfY5MUrLUdOtEtVMeD1e3nMs0flcuBl4UCsSrPCxKWz4I+4fou46A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D50831F000D0;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883990;
	bh=q6n9VQ6fXXkr1iZR1QPDO27PRsEZL9XrhMrDJYRVvHY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rsb9k3YrdIyq4GiAzq12EG57wauGPxm3r3Oz00XJyEK7oNJohHcFsGh3aY8XVr1ii
	 jEshQwu51hO9Cq6uYmHCDTzETKfIflOh+hqXQFV7ldAkzlZGhL0P95QNYxSUnojwhP
	 uolvXPL2r7RmjDTbsODTSqlFaNNmP3T5z4ElxmIQESHh8edfWoMxiBK0ccKg8n8+Gt
	 4xCMzAlv3uWk5tEN1Od9hP+bSYvr1BCbADKD6SZy2IMhx0KHf7q7F1Um23pJj9tRU3
	 zXPrC2pN7ZkvhvAQoDmzd4BzTArWHE0iAddFDZB6ayPkGtLXqkljAtdKqoNVeqmrWW
	 f02CJU5OAtmfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61EAE59527;
	Sat,  2 Jan 2027 09:59:49 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 09:59:47 +0000
Subject: [PATCH net v2 3/3] net: ethernet: mtk_eth_soc: do not copy ib1
 from an unbound FOE entry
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
Message-Id: <20270102-mtk-ppe-flow-fixes-v2-3-f1dba0cd65bf@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883987; l=2288;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=zUjrg29auRkcfmkomitxpUL21KtFJH5mKs7vWZM6l9c=;
 b=02EOQTZSGSi4E+XyN1wGXlTF/lTkUJ1EfSNyeqTf51ZQC8ocg3t2uYUSER+urE1fm63GSphmP
 +0rR0EInAl1Bl3v+30nVnAxZOQXLVZ0GTPjWuowDBFnpcoLs2uOi3i0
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

Take ib1 from the hardware only while the entry is bound, so that the
next commit binds the flow again. Keep entry->hash, as the slot still
has the counters that were not read yet.

On a Zbtlink Z8102AX (MT7981), a 300 Mbit/s UDP stream that is stopped
for 18 seconds and started again with the same ports is not bound in
four of four cases and loses 1.3 to 8.1% of the datagrams. With the
change four of four are bound and lose 0.1 to 0.3%.

The same is seen on a WE826-T2 (MT7620A) with an out-of-tree port of the
PPE code to that SoC: four of four restarted 90 Mbit/s streams were not
bound and lost 20 to 21% of the datagrams, and with the change six of
six were bound and lost none.

This change was written with Claude (claude-fable-5-2, claude-opus-5-6).

Fixes: c4f033d9e03e ("net: ethernet: mtk_eth_soc: rework hardware flow table management")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 37478b5a53b1..90797e75dc61 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -612,6 +612,13 @@ mtk_flow_entry_update(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)
 		return false;
 	}
 
+	/* The hardware unbinds an entry that aged out but keeps its tuple and
+	 * counters. Keep the slot, but not ib1: the next commit would write an
+	 * unbound entry.
+	 */
+	if (FIELD_GET(MTK_FOE_IB1_STATE, foe.ib1) != MTK_FOE_STATE_BIND)
+		return false;
+
 	entry->data.ib1 = foe.ib1;
 
 	return true;

-- 
2.53.0


