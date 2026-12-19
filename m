Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642301;
	b=pbhvYQk4kMTHeFsaNl8yWNzTxWkhEIilEz4NRcoCdmTwIt0t7dGratu/xyePKNWGL3Qy
	 KXXUF/eNdZFKusn2I7mEuv5UvAQLGcB0134mL94aFdSoI/tyy2MWnmCZfaGx7o4GyNIHC
	 2kNfq0Nuumt952pLfefXjSua8WgVNxRKhxqtYwLWAfdtWIHbAAJ9dXPqh3Tu8CqBGWY5+
	 2QZwpiEDfc7VSRHX6QSiCh6WQTe5LxGd0erwHdJ2BkYk1fagWHkd04lx+D7uVQbOa0H+U
	 3kVd8tIHv6oiJzoq2kZO/9ffhAgQlAQ6Pxsdk+XFgtYj2Sqbl6CFpmGY3mrbeHvXK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642301;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=s6dZ/rw1wGopxhR4ixKeI7i+o8WB8Us8N/fZ6vU+EGc=;
	b=mhc+Sb6yBt6F+nFWJQC9quDf4YwO+sVmHMN+vHF2HLHA3ZyUzvEupMxFWWyZni6uGqtv
	 1DpR5dmLw/ilIufidE6bT9qitDkZD+oyi5Jo62UB0bTp35yqTO3FtU2KunjmuovRk+MJu
	 e2CV5MO84TiK3bgFVbt/nj1eaNioW12yvfkYuxe96cxT9DA/h+BlusPDAhnjEwSy7KAoZ
	 iKjkm16Cwc/VF5vgP1sCIdgH7KE8xqCKtck6cJLirYiY/VvYzNwx5sqMXE3ath7WqCoXS
	 TWIWkQe9ZI0Vi9vDKJwyY/TNhXQ9JWWyz35a4YWkBq54QI+KM8+f9th0UKKQeT0VGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RC9vucmi;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4C1606A6A6;
	Sat, 19 Dec 2026 01:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4C1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=RC9vucmi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642299;
	bh=s6dZ/rw1wGopxhR4ixKeI7i+o8WB8Us8N/fZ6vU+EGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RC9vucmiIyox2V0N+P93ui1Bv2fF+r4k67FSnsSFsg1QDyHL0jsyaNn/NfaDGXBoQ
	 p+Ku4A1wWljeWHA1KM8A8+OEMBfGemOJl/tE640SJaE/AiUlvUcyso0AAEX9B6ufL9
	 WAKcrQocZSkwSLzJPtdrWsWmOoxa2ZsCCBcCSuZpgHW3HnnsAmojYtS3IMXogv+hi7
	 eRuNNp3wPnxOKmgjcX4JA5B0iWoMVWdYopFEZb7Jo7143FxSLs+05rZaW0dS7mfJ+1
	 kGFMy7pLUpv0jLhQ9WYXsEgy7uUA0a79jxACCUU7W4Pv4eHEhPhqPoiqvy02bHAxgF
	 b10o/GqPytnkg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 054EC603AE;
	Sat, 19 Dec 2026 02:04:58 +0100 (CET)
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
Subject: [PATCH net-next 10/14] netfilter: nf_tables: take chain priority into account for validation cache
Date: Sat, 19 Dec 2026 02:04:36 +0100
Message-ID: <20261219010440.3670534-11-pablo@netfilter.org>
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

From: Florian Westphal <fw@strlen.de>

Since 8e1a1bc4f5a4, a chain already validated for a hook and call depth
is not validated again when reached from another base chain on that hook.
That is wrong for validators that depend on the base chain priority, such
as the NF_IP_PRI_RAW check in nft_compat: the check is bypassed when the
chain is reached from a base chain at a different priority.

Track the min/max priority a chain was validated for and skip validation
only if the calling base chain's priority is within that range.  This
assumes a validator's accepted priorities form one contiguous range.

Fixes: ac364eb4d6d7 ("netfilter: nft_compat: restrict raw table targets/matches")
Signed-off-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 include/net/netfilter/nf_tables.h |  4 +++
 net/netfilter/nf_tables_api.c     | 51 ++++++++++++++++++++++++++++---
 2 files changed, 51 insertions(+), 4 deletions(-)

diff --git a/include/net/netfilter/nf_tables.h b/include/net/netfilter/nf_tables.h
index 9d597482363d..a1ab2701bc4a 100644
--- a/include/net/netfilter/nf_tables.h
+++ b/include/net/netfilter/nf_tables.h
@@ -1106,10 +1106,14 @@ enum nft_chain_types {
  *
  *	@hook_mask: the hook numbers and locations the chain is linked to
  *	@depth: the deepest call chain level the chain is linked to
+ *	@prio_min: lowest priority the chain was validated with
+ *	@prio_max: highest priority the chain was validated with
  */
 struct nft_chain_validate_state {
 	u8			hook_mask[NFT_CHAIN_T_MAX];
 	u8			depth;
+	s32			prio_min;
+	s32			prio_max;
 };
 
 /**
diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index b184c739cb67..bdf9d494e4e5 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -123,6 +123,12 @@ static void nft_validate_state_update(struct nft_table *table, u8 new_validate_s
 	table->validate_state = new_validate_state;
 }
 
+static bool nft_chain_vstate_valid_prio(const struct nft_chain_validate_state *v,
+					s32 priority)
+{
+	return v->prio_min <= priority && priority <= v->prio_max;
+}
+
 static bool nft_chain_vstate_valid(const struct nft_ctx *ctx,
 				   const struct nft_chain *chain)
 {
@@ -137,9 +143,10 @@ static bool nft_chain_vstate_valid(const struct nft_ctx *ctx,
 	hooknum = base_chain->ops.hooknum;
 	type = base_chain->type->type;
 
-	/* chain is already validated for this call depth */
+	/* chain is already validated for this call depth and priority */
 	if (chain->vstate.depth >= ctx->level &&
-	    chain->vstate.hook_mask[type] & BIT(hooknum))
+	    chain->vstate.hook_mask[type] & BIT(hooknum) &&
+	    nft_chain_vstate_valid_prio(&chain->vstate, base_chain->ops.priority))
 		return true;
 
 	return false;
@@ -2782,6 +2789,29 @@ int nft_chain_add(struct nft_table *table, struct nft_chain *chain)
 
 static u64 chain_id;
 
+static void nft_chain_vstate_init(struct nft_chain_validate_state *v)
+{
+	memset(v, 0, sizeof(*v));
+
+	/* Inverted.  A chain at priority P can skip validation
+	 * if min <= P <= max.
+	 *
+	 * The inverted start fails the test for all values of P.
+	 * nft_chain_vstate_update() will shrink prio_min to P
+	 * and grow prio_max to P, so that after first run:
+	 * prio_min == prio_max == P.  A subsequent validation
+	 * request will only skip if P1 == P2 and revalidate
+	 * otherwise, including an update of either prio_min or
+	 * prio_max.
+	 *
+	 * This assumes that the priorities accepted by a validator form
+	 * one contiguous range that depends neither on hook nor chain type.
+	 * This holds for ct zone set and the nft_compat NF_IP_PRI_RAW check.
+	 */
+	v->prio_min = INT_MAX;
+	v->prio_max = INT_MIN;
+}
+
 static int nf_tables_addchain(struct nft_ctx *ctx, u8 family, u8 policy,
 			      u32 flags, struct netlink_ext_ack *extack)
 {
@@ -2850,6 +2880,7 @@ static int nf_tables_addchain(struct nft_ctx *ctx, u8 family, u8 policy,
 	}
 	ctx->chain = chain;
 
+	nft_chain_vstate_init(&chain->vstate);
 	INIT_LIST_HEAD(&chain->rules);
 	chain->handle = nf_tables_alloc_handle(table);
 	chain->table = table;
@@ -4181,15 +4212,21 @@ static void nf_tables_rule_release(const struct nft_ctx *ctx, struct nft_rule *r
 	nf_tables_rule_destroy(ctx, rule);
 }
 
+static void nft_chain_vstate_reinit(struct nft_chain_validate_state *v)
+{
+	nft_chain_vstate_init(v);
+}
+
 static void nft_chain_vstate_update(const struct nft_ctx *ctx, struct nft_chain *chain)
 {
 	const struct nft_base_chain *base_chain;
 	enum nft_chain_types type;
 	u8 hooknum;
+	s32 prio;
 
 	/* ctx->chain must hold the calling base chain. */
 	if (WARN_ON_ONCE(!nft_is_base_chain(ctx->chain))) {
-		memset(&chain->vstate, 0, sizeof(chain->vstate));
+		nft_chain_vstate_reinit(&chain->vstate);
 		return;
 	}
 
@@ -4202,6 +4239,12 @@ static void nft_chain_vstate_update(const struct nft_ctx *ctx, struct nft_chain
 	chain->vstate.hook_mask[type] |= BIT(hooknum);
 	if (chain->vstate.depth < ctx->level)
 		chain->vstate.depth = ctx->level;
+
+	prio = base_chain->ops.priority;
+	if (prio < chain->vstate.prio_min)
+		chain->vstate.prio_min = prio;
+	if (prio > chain->vstate.prio_max)
+		chain->vstate.prio_max = prio;
 }
 
 /** nft_chain_validate - loop detection and hook validation
@@ -4280,7 +4323,7 @@ static int nft_table_validate(struct net *net, const struct nft_table *table)
 
 err:
 	list_for_each_entry(chain, &table->chains, list)
-		memset(&chain->vstate, 0, sizeof(chain->vstate));
+		nft_chain_vstate_reinit(&chain->vstate);
 
 	return err;
 }
-- 
2.47.3

