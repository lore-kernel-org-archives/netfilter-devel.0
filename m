Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642296;
	b=oJJUM/lz8aVMbnmIR4IpwWdsWRqEVTd98oo5Bm+OAuv/eUr7GZLCwgvpQvUl+mLS/c72
	 FSXR+k+Rbpah4HySmE216fioLZowqobctHAKOjnZBTYGdgs7aPWEsCzxKM4jxpaJqiPyM
	 cXwe2HZdOm8Mn2mvz04kxj1Av3YoP3tIYQGZp98T0Xcj+5NUuXqtYjLZL2XapG9jc93L6
	 eCWMhQruEUJlnpgXfDioWUF6kdA4u8N7+eB+T/ULQWOYkFelmBinAxHy1R6ONBllZO7aV
	 z47LqzFRHm5AJnOXnGWT4GTmDcazNAu2BuSazGc6u3+4cQsfoZGy/0KAwQOsHyo2vEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642296;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=q3dbzMbdhSSYBCff/C9BF1QqTfxP7vB36cL/D2nQ9tU=;
	b=EK90xBV9uoAlTyEsZd4jb5ov82FNuCUufJ6nTHVz6rN60N65OlNUTNz6l4TN7aiXJ5Uo
	 4RStOynd5QOLj32thuMoXwWxG6TlaVQXJaCWqsqHHRT66yF41xSzitmWxkyhfpNNNTeZi
	 8vOfgQO2g0UTp9k6xBO4RY3fyBcuJp/Wjk/+yS1q7RRQLHkoBuAPYIiJG6Z7j6tDIFuqr
	 O/gMWjhUUievLazD/sKs0v+s9T/qHME/6L8if1UsOjZiRmXV7x9UYa3IKkBuvGucMMA9E
	 o/iegnilU5brmLfFljwdptyslRm9PIGMelfYobScpLq+MtexwaOl3B/uPSxs8ZG1P6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="EovTcv/f";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F98606A696;
	Sat, 19 Dec 2026 01:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F98606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=EovTcv/f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642292;
	bh=q3dbzMbdhSSYBCff/C9BF1QqTfxP7vB36cL/D2nQ9tU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EovTcv/fzgmhJrFfe4YMHhmOAphKushZa25dgRm5vmfrgkJ/YanK0rg0tl40Wdk0r
	 /wKCWRCWPbqKjCXBgtB2FNBpRYOGxkNTBMc2cpFR/kObFhJiDrZjhEnsNiRiixz5+F
	 Uy8P1Cl5dr0AUoX6FCsvJWNcYY9mxdS5guEa73FUewjGs6uROECDzalIa3QIAA1Hzf
	 zpMeZATRqTZyvEMQa2vF8dTrq8U4tTp71ofR+Ehsu3btBUyybbto7RQFNy+ZeE1Mfs
	 CfAdi3T1KPy6oZNc+Fosw5LvEDo0IooszqrMfvhsXI/MebKVRGe32VXgdLG0eogiqC
	 FZgjlZQTTmURw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 0155B603B3;
	Sat, 19 Dec 2026 02:04:51 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 05/14] netfilter: flowtable: unify hardware offload handling in GC worker
Date: Sat, 19 Dec 2026 02:04:31 +0100
Message-ID: <20261219010440.3670534-6-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219010440.3670534-1-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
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

If flow is in hardware and not in teardown state, check if flow needs to
be removed due to closing, otherwise request for stats updates.

This also stops polling stats on closing flows once NF_FLOW_HW_DYING is
set, since flow_offload_work_del() already collects final stats.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_flow_table_core.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index e9284141acef..7bf7ba588b7e 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -605,12 +605,12 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 		} else {
 			flow_offload_del(flow_table, flow);
 		}
-	} else if (test_bit(NF_FLOW_CLOSING, &flow->flags) &&
-		   test_bit(NF_FLOW_HW, &flow->flags) &&
+	} else if (test_bit(NF_FLOW_HW, &flow->flags) &&
 		   !test_bit(NF_FLOW_HW_DYING, &flow->flags)) {
-		nf_flow_offload_del(flow_table, flow);
-	} else if (test_bit(NF_FLOW_HW, &flow->flags)) {
-		nf_flow_offload_stats(flow_table, flow);
+		if (test_bit(NF_FLOW_CLOSING, &flow->flags))
+			nf_flow_offload_del(flow_table, flow);
+		else
+			nf_flow_offload_stats(flow_table, flow);
 	}
 }
 
-- 
2.47.3

