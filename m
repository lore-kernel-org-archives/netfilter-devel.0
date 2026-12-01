Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131591;
	b=WZ6NCCb0X2PmGt3Dg0BkvCrBsjHKGf1GJ6DxtC9y36xLUnTLdcRoIq+EpLmfbXeLBMAN
	 bqxiFBCYemXq5mAPWci0JTgIV/at1s/v6ScqziGh8IG6jGkTjgITX9doIO2NZOe3B1uIA
	 6USr/r8J3kktMzRhU/fNi4/tPYSF2SikSb9UtjWK6aYfg8u8+YwfJ5Owno7uhMpLiAEL1
	 5280qdBs57R8uBkVJMtySaznJSDLDRHqYsM1lUpsk38h6ztOJwp2y1Xt3tTqN0aEe0Wo/
	 dGNIKMXUh0jjltm2rt3cgnJvEI1LhmDTFwXGH3tS8bmLWKeemjMpXzwf4MIAqcc3mUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131591;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=ZYBwLeZuHAqyeuIjN1qbZphnqc/HQLNlmHW5vtd2YVQ=;
	b=tbyS+l/NkPsRq9j7fTTECBRkbKdLckwqO3kmmWbzLEHtkqrnQRbpIrjFkHdDKwq6cEBC
	 iD/dHSaBuT1cQw/CEUjSUiXzuNIwQNkdyfE1Pb+oWSm/0jRM6Y90f7EYO4wlN6axg9yte
	 LXUPupeHHoe2pwC5VAuflDGCMQj3tiDM8UolkHxX18Xi/ZZg678QyZ6vof773tyEmNzJ/
	 3UvrnI/iukoG7LEJqwUXGi9nwgolt/KEjV8nV+7n2fIsUgYOXEP5Set/3rurX47Cqyt0Q
	 qz4OwEiyKKnl+QVLUQGnMeAEd8F6MWnYjkMRoKmTlg5Cb+X+freXUtnbLGxnxa1WA8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Lrzg+vk7;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F298606A320
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 13:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F298606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Lrzg+vk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796131583;
	bh=ZYBwLeZuHAqyeuIjN1qbZphnqc/HQLNlmHW5vtd2YVQ=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Lrzg+vk73B2ApXsGg5YlkNw0J999c7m/sNu6RTSXmEIp1Ex5WZXGPWcCp/aV8xwlu
	 ZguHER1BVfwly3ywOrIfg90/jtuL5cKOXvuaWbtISFiMYuHfmY+2t2mMzz8q9w5pHT
	 grFLCDgY4ic5p30nRkZ4t1U1RT6vbCPFtSaw4E00S5h9d2OMQMvirP9ezUrwfhV4md
	 zXDz8KHyUfZKQbLtuGhnHA3wFbLFpKAMKRlgz7PQxVjnLKGHUxTxa/N0menPzfv7xi
	 lCHyOFxBxqR5dQ/lyk38EkQseOeNyTOWgA3koBKV+raAnEOhckhzcMRfiGUU3soOJ6
	 dmpQBhrMQueaw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 92C0460082
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 14:26:23 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v6 5/5] netfilter: nf_tables: flush pending destroy work for flowtable hardware offload
Date: Tue,  1 Dec 2026 14:26:16 +0100
Message-ID: <20261201132616.1131793-5-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201132616.1131793-1-pablo@netfilter.org>
References: <20261201132616.1131793-1-pablo@netfilter.org>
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

If userspace deletes a hardware offloaded flowtable and then adds a new
one on the same device in the next transaction (classic ruleset reload).
The flow_block BIND command from nf_tables_newflowtable() can reach the
driver while the old block_cb is pending to be unregistered via destroy
worker. Similarly scenario can happen with updates. Force a flush of pending
work in this case.

Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v6: no changes

 net/netfilter/nf_tables_api.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 4e995c6f81ef..0d9d0a2437d8 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -9343,6 +9343,9 @@ static int nf_tables_newflowtable(struct sk_buff *skb,
 		}
 	}
 
+	if (flowtable->data.flags & NFT_FLOWTABLE_HW_OFFLOAD)
+		nf_tables_trans_destroy_flush_work(net);
+
 	write_pnet(&flowtable->data.net, net);
 	flowtable->data.type = type;
 	err = type->init(&flowtable->data);
-- 
2.47.3

