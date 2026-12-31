Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743858;
	b=iQNsO5rEa3VkT3K6y6YVhEO1TpUNLU8YdBMVqse08/EGQpth3WXETo4EvsGZvSA/Dzbf
	 LlEr/jnAfMfX6xbhGMDR7d8XfwMS/Jd0Wn4bXKdSD+5pzNZgRKxZkodQC8rapwA5B8IvR
	 EZmZXoxfe/T9EqV4O0qjltc9aRMPWWKYVF+RzIVEhUSFw5v1M3TEPs8UUDZsuJ++3dQDY
	 FbpEshcruyfKuQEu5h+6gUa8AmKlXoCwaSrjaLn6fXeKbKutP6PniwvWDP1My0YX2AF5Z
	 l60uQEzrO9LaTbMWwurIymO3ct8G5TXCymdnMMKVxaW+Fb2xkD1clFuGqU+3+1vbVBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743858;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4rx2JLfnXd8QgYuzrl9ZB+DEnEUdYgv0eiwUswZRLTg=;
	b=1yfaxIfcHiVwOBgAcssThWluMotOw/AeEzoBo3XGI9Mt3BZjdfXGry6QNKP/QK7G0UGl
	 ty0yDFbM+qqQQn345nzaRd+4uP30n9VoUGoTOdkpZ3M1dysJKj3pZlIes/SmJtZZ+3SwZ
	 HH8v1NzsgJV27aKtTnF8mWz5HHGBoLNH7xHS6aybNTFuylLHxDgDIKcA3iE+a7ZrnICTb
	 SO6mze+8CRSNfbel4iEkL+avGxTtc3kyTpsjxk2PC7+97R1KEX2apUr3Ob6KsAaU6AlUS
	 xkrRI9cKQhL528KuF/nyPmAMT0OX+kI2VKGBysRxlxLf41MFjpMbtfYyruuD3Mrao6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKApaY0m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3E6606A31F;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKApaY0m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743857;
	b=Zk/goKJoQiDPoTK3nYhwX348VpbRiEbp4g64ecBvOTdyyNPWvZUo+/tYwBH6it/LVzrp
	 hSrsERqmdUNwoZ1/E+hMRCRsLqbB7GFgXjPj2OAlOeSnL0vOLc8wbIuvQYW+LJgaqU19Z
	 +mcJQgBWmdcmpTnfJNdbiT5QM81YYPyXP1Gy00OoLABkLMlDNPqkE8Rs4ktwmk/0h2+d4
	 bhANJ4rI6B+UXumn9eF12baQ919uIXg3LsnPvm8xyo5X1zD6WQRAOgeyVJi2HcPIoitr8
	 hDUn+mI6BfSFtVZHMJGdDxPY1jZ/YV3B0B0vmyiS7MRIJBzGze7QPcDlYQWHKzv7aVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743857;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4rx2JLfnXd8QgYuzrl9ZB+DEnEUdYgv0eiwUswZRLTg=;
	b=ZoAB5HPU4UtjeYMzzK/BktARTbKf/UqmQxocY2P1ivZmLnZ8bVbhEUn4nz8Wcm1eDnxm
	 37U0EbPO93mkFzM0/MSs8bvb5TKQLQjPOR0uTekoYDOoCvj4E2BDcP9oMcGA5FPA9rSv2
	 C1QfzUg3G7BmcmPKHqDgwKgsDcOvmty2/OstIQ212imSzPgUXaQuvL4d9yj00r1SSthMQ
	 JV11Ifvnuwjqk6dVHp4rFBW041zk19HtVFofgX2G7D9S66M6vMz9jvZLvRfkBXu4B+ow+
	 VfvGEgVuTKAP7I4AwqhMEbmEPzzWYZA0sAWoyFl30nsB7GDIao1rB+BxovCj4UyjPyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F97C1F000C4;
	Thu, 31 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743857;
	bh=4rx2JLfnXd8QgYuzrl9ZB+DEnEUdYgv0eiwUswZRLTg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jKApaY0mQc3IE8/x+/zibENw4iyRmQFSAD0ORCXZbrin1aur9pWyZjwfsBaIBJ+D1
	 EbnF+BnJLs5XeP6bMZebkoglVtNd+Hw9AGcblCBFNUpmYIgavvnpkrtqjX5JrHEw8e
	 RmisCWzh6Zc0w2dKRr7xMIYKMbHPkl/BRn5JJ+12qQYcybMHnH5vv420Eg+rzRCpsU
	 tGDnOV73Iqw5PQTnIygLPAUstw1YzVnvBw1gQabpG9P7GdFCfEkdGYgTNEF5Ed/B4X
	 HvJluOoOVXO+jpQ2FwHVE8bvuRm1rAx4O0DILQgCQq7f3H+9mHhVEHWWP3a+kUCIn4
	 4E3vewjMrmFUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEBCD54E53;
	Thu, 31 Dec 2026 19:04:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound
 offloaded flows
Date: Thu, 31 Dec 2026 19:04:13 +0000
Message-Id: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yVN2Q7CIBD8lWaf3WhprMevGB+ADhYPSlg8kqb/L
 ujb3DOTIHkIHZuZEl5e/BQKaVcN2VGHC9gPhZPaqL5VXcuPfOMYwe4+vdn5D4T77W5/MK7TbnB
 UijHhZ5TeiQIynf+iPM0VNte5GjNawCbpYMcqGRSwlqxTrgd1n5blC1dMgGyhAAAA
X-Change-ID: 20261231-mtk-ppe-flow-fixes-65789bf3afdf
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743855; l=1890;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=AFDTl+c319T0rIOs13obBb0kxAZeLVJEFMp+jezd0Ds=;
 b=FnbhcI78k+08nxq9NK/80Grc3uFz34frxfoAMGDdwXdyVRDDXBdIS6DmUfhwqKPkGSGiqgVsW
 R9lnJujBAzKCBYa/udiL/xbt4op/AIgd0ihEZ6UKs3kpW1YvB7rIQ+j
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

Three fixes for the flowtable offload of mtk_eth_soc. They apply
independently of each other.

Patch 1: flows that are still offloaded when the flowtable is deleted
stay in the PPE and in the driver's table, and new flows that reuse
their cookie are rejected.

Patch 2: lastused is computed from a timestamp that was never written
for a flow direction the PPE has not bound. On 32-bit kernels one-way
UDP flows are then removed and added again every few seconds.

Patch 3: a flow that the PPE has aged out is written back as unbound
when its traffic resumes, and stays in software.

Patches 1 and 3 were compared with and without the change on a
Zbtlink Z8102AX (MT7981), and all three patches were run together
there on net/main. The bug of patch 2 needs a 32-bit kernel; it was
seen and tested on a WE826-T2 (MT7620A) with an out-of-tree port of
the PPE code to that SoC. The numbers are in the changelogs.

Patch 1 works around the flow block being unbound before the flows are
destroyed. Other drivers that keep per-flow state may see the same, so
a fix in the flowtable core might be preferable. Comments welcome.

The patches were written with Claude (claude-fable-5-2).

---
Gleb Pesin (3):
      net: ethernet: mtk_eth_soc: remove offloaded flows when their block is unbound
      net: ethernet: mtk_eth_soc: report lastused only for bound flows
      net: ethernet: mtk_eth_soc: do not copy ib1 from an unbound FOE entry

 drivers/net/ethernet/mediatek/mtk_ppe.c         |  12 ++-
 drivers/net/ethernet/mediatek/mtk_ppe.h         |   2 +
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 118 ++++++++++++++++++++++--
 3 files changed, 121 insertions(+), 11 deletions(-)
---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261231-mtk-ppe-flow-fixes-65789bf3afdf

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


