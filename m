Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642300;
	b=pe9cwobri7XBUGTrdp+5D6+TzD9O2wD+WBLPbJkiqKztabYQzS4b7o/dUXEkC6KfnqaH
	 O2b/9BdYzK5hTw57IMKwqlrrgljsZAia9KFRAMHrC/gg4ODNNpH4H1+Txr9wOMWjGhtkP
	 nhz3pp+7kmnASNVcpCZ8edaaegOhKkVkLEOZiYkA5IktYzMkuIzfVQcR918pwmXgCcE1y
	 cevwQ4YYDoTY+Ly1Wv1OIGUCqnUsr2PSNNR94/tLDX/bONIwogw48Ncal68KoqgUr/0S5
	 xUF02pFlLaQYCsapnxSCz39ZPCJKvuWS/nYNqxjZ1ndzDs5wb6d0QqWIgm824lF11uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642300;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=lnmMlvarTiOwLIe5iLvz+V9aZs3o4aWOAQYJ7ceKjCQ=;
	b=acmB4ZrDLLgnjX1Oe35h/kIorrqb+ChQG2fcajhuDlAGogLUcQXsCsl8fEcW6DMZ/Jm6
	 Sg1UGSQ1SY/Kwj2NJJtRRk9EnMYKVAyuVD5dFRGzWjpb27pW+Xd/OABECM0ibe6Ala5go
	 6vBM2hMfUX+EnudT7QFb1pZP1Gb71BQkPXr5Ot5lobcnACCW5NHZq3wvsvrBqAxBa4Djy
	 ODzttm+ohdAGETNShQvCZIX6JYYnV2ozYkZefbN4ZLdF6roBDr7QSSJSI01gEZY25SJ0J
	 60z2G3LwY2TyWi/DqSyabJ0A4LSYlDGuba5MUUTBNjZL7Qf6sk5yAFuAGs02B0/BMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="p/W3GDB4";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA81C606A6A0;
	Sat, 19 Dec 2026 01:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA81C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=p/W3GDB4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642298;
	bh=lnmMlvarTiOwLIe5iLvz+V9aZs3o4aWOAQYJ7ceKjCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=p/W3GDB4y/UFb6HESF/ALu4hHeF5DRlfWJYdnn6nhSCYsGOj02gZdMz/Rslowfnkt
	 uZa/3XZUoCGZRgJxYTSBUZM6xPs/QJzCdswMyzUqQFGuSWfqwMb2smilEX5VZBwanX
	 gBwq/LSh9tqdgEDJuo0vR/aYb9FknPzf40583Bxz0S06SbUglPqfGzZvbPQVD5tzSX
	 NyXLXamRECIUNf10yCF2uL4x6HVCAH2uOsoYP23hRm7QLddZarwExoMBC0UjqhXXpv
	 ow1/CMGPpZ+2X+PaOkhc6CeqVr1thcsb4+A/nzsfRMYb/zqkHl0FVKeS8LdfZ+LW6P
	 t87W9A/Ei0eJA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id CEE0F603AD;
	Sat, 19 Dec 2026 02:04:57 +0100 (CET)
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
Subject: [PATCH net-next 09/14] netfilter: flowtable: GC skips dst check for flows in teardown state
Date: Sat, 19 Dec 2026 02:04:35 +0100
Message-ID: <20261219010440.3670534-10-pablo@netfilter.org>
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

If the flow is already in teardown state, skip unnecessary checks since
this flow is already going away.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_flow_table_core.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 5992cf9687f3..6fe49199b2c2 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -584,16 +584,17 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 		return;
 
 	teardown = test_bit(NF_FLOW_TEARDOWN, &flow->flags);
-
-	if (nf_flow_has_expired(flow) ||
-	    nf_ct_is_dying(flow->ct) ||
-	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
-	    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
-	    nf_flow_custom_gc(flow_table, flow)) {
-		flow_offload_teardown(flow);
-		teardown = true;
-	} else if (!teardown) {
-		nf_flow_table_extend_ct_timeout(flow->ct);
+	if (!teardown) {
+		if (nf_flow_has_expired(flow) ||
+		    nf_ct_is_dying(flow->ct) ||
+		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_ORIGINAL].tuple) ||
+		    !nf_flow_dst_check(&flow->tuplehash[FLOW_OFFLOAD_DIR_REPLY].tuple) ||
+		    nf_flow_custom_gc(flow_table, flow)) {
+			flow_offload_teardown(flow);
+			teardown = true;
+		} else {
+			nf_flow_table_extend_ct_timeout(flow->ct);
+		}
 	}
 
 	if (teardown) {
-- 
2.47.3

