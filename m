Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642303;
	b=0sGDsYXTkxFWC9C9KA1eT/6lpSShVsyx93G8G5NooF9l/jQW1eos+q9hTf0d9cWRZqL3
	 pfrNiHDpCJ0kesaRCWlYw8nXMBBOUH4UPq/fTPYC/QWbH+ygDcj0F4rfK1mBQbQc3Lhtt
	 4MPcJjCk29mXKi6QGnPGKkfmAqc/JlCfRR7+AUYmLAHGBXAPDRxgB/1DVvjJRPTreqHhu
	 FPbdfRdCvIz+/Kr2u8lqipaJfEY1/ZTZ0kePFzQule9lWLyj9wO0ZZ63rcyJI++f9wINz
	 PA81ZP9P5AVB6XA0o9bsQC4SahV6AH3xxfL1dOdxExf9JCWT+BhqJJpw3b0bnhp5koA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642303;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=vY7iBwQ615PQKFNo6uXMY4iUu6W/ikw0i2/rVUI8iGA=;
	b=DbSrWl59RwoEqpGD+0oBXC2Y05VfZ+6QqdPNLONxhaa2KSjOWR1iQf1jIVHUicT4vEwe
	 0V69Xo9gvLAmOcMgkoL+WlrJLbPJXNG2DM9IHrXaiQmL4pt8Rm+uRvNYrYqF4wTUQTcth
	 Hzt4nvn3rhApYSq1d3etMKU63087GfllcBnNmy2VdynjaqV8R1AfsTqcTAJrEM2S9vTY2
	 1+Dv0FFStPnH2D4t6r4txLhXT5cEYOyqULLO07XkLERZPoAhAh2cPQn3MThgjN5ooabrh
	 AAdZ89E+12LgwgDErISDL1U98zPW/J6CJPyCtlZ+KGPGSAoeYlFGCSJ15wdUfGhxQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=sxft96z2;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED7B606A33B;
	Sat, 19 Dec 2026 01:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED7B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=sxft96z2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642300;
	bh=vY7iBwQ615PQKFNo6uXMY4iUu6W/ikw0i2/rVUI8iGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sxft96z2G6YLAg3ocUqtCnZBJ2FNa6HV9RyBNnlXbRGYZdnKflnE4SemyYiUlFCCB
	 yb2ozl1qUs1UdvRPGJ3ETk2c7GlBR28PpDpC92i8lB22ZP5nbPxlxAHSTQXnSf4ayP
	 togEshUZ/JRz1NTO6kCRjlEZ3g+OcTn246gY8CrVijEPbCymqDxAqOqmU2sDhWEFwK
	 PKgJ7MoJEBKczywp73x1YyAYaAoxmlCDCtUoywckgjpsXhT8bnl+wBu6QKtz5qD56d
	 xPnZDsUxh24WQs+GOdXDaDylKjQL530a2VxT5+yLfJqx2/75GPicnGy+o0jR/dFfSJ
	 GmqCfwzb21b2A==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 553A0603AC;
	Sat, 19 Dec 2026 02:05:00 +0100 (CET)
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
Subject: [PATCH net-next 11/14] netfilter: nft_ct: validate hook and priority for ct zone set
Date: Sat, 19 Dec 2026 02:04:37 +0100
Message-ID: <20261219010440.3670534-12-pablo@netfilter.org>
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

Setting a conntrack zone template via "ct zone set" only makes sense
before the real conntrack hook runs: nft_ct_set_zone_eval() attaches a
shared per-cpu template conntrack entry to the skb so that both defrag
engine and nf_conntrack_in() can pick up the requested zone when creating
the real connection.

If the rule runs too late, e.g. in a NAT type chain or at a priority after
conntrack, nft_ct_set_zone_eval() is a no-op because of the already
attached conntrack entry: the rule loads fine but silently has no effect.

Add a .validate callback that mirrors what the classic xtables CT target
does: it is restricted to the 'raw' table and therefore tied to the
'before conntrack' priority (PREROUTING/OUTPUT, ahead of conntrack).
Restrict the expression to PREROUTING/OUTPUT, to base chains with priority
before conntrack, to non-NAT chain types, and to families where that
hook/priority namespace is actually meaningful (ip, ip6, inet, bridge).
Other families are rejected.

Bridge is further limited to prerouting only: locally originating
traffic is tracked at the IP layer already.

inet ingress is not supported: its priority is not ordered against the
conntrack hook, so the priority check cannot be applied there.  Such
rulesets were accepted before, but only worked as a side effect of hook
ordering.  This could be re-added if a use-case emerges by tracking
min/max prio per hook, but at this time it is better to err on the side
of caution.

The netdev family was never supported, init function calls
nf_ct_netns_get() which fails with -EPROTO.

Fixes: edee4f1e9245 ("netfilter: nft_ct: add zone id set support")
Signed-off-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nft_ct.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/net/netfilter/nft_ct.c b/net/netfilter/nft_ct.c
index 5a8db5592036..7a1661a2189c 100644
--- a/net/netfilter/nft_ct.c
+++ b/net/netfilter/nft_ct.c
@@ -11,6 +11,7 @@
 #include <linux/module.h>
 #include <linux/netlink.h>
 #include <linux/netfilter.h>
+#include <linux/netfilter_ipv4.h>
 #include <linux/netfilter/nf_tables.h>
 #include <net/netfilter/nf_tables_core.h>
 #include <net/netfilter/nf_conntrack.h>
@@ -755,6 +756,46 @@ static const struct nft_expr_ops nft_ct_set_ops = {
 };
 
 #ifdef CONFIG_NF_CONNTRACK_ZONES
+static int nft_ct_set_zone_validate(const struct nft_ctx *ctx,
+				    const struct nft_expr *expr)
+{
+	unsigned int hooks;
+	int err;
+
+	/* Setting the zone template only makes sense before conntrack has
+	 * assigned a zone to the packet, i.e. in prerouting and output,
+	 * and only if this rule runs before the conntrack hook itself.
+	 * Locally originated bridge traffic is conntrack'd by the IP stack,
+	 * not on the bridge, so only prerouting applies there.
+	 */
+	switch (ctx->family) {
+	case NFPROTO_IPV4:
+	case NFPROTO_IPV6:
+	case NFPROTO_INET:
+		hooks = (1 << NF_INET_PRE_ROUTING) | (1 << NF_INET_LOCAL_OUT);
+		break;
+	case NFPROTO_BRIDGE:
+		hooks = (1 << NF_INET_PRE_ROUTING);
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	err = nft_chain_validate_hooks(ctx->chain, hooks);
+	if (err)
+		return err;
+
+	if (nft_is_base_chain(ctx->chain)) {
+		const struct nft_base_chain *basechain = nft_base_chain(ctx->chain);
+
+		if (basechain->type->type == NFT_CHAIN_T_NAT ||
+		    basechain->ops.priority >= NF_IP_PRI_CONNTRACK)
+			return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
 static const struct nft_expr_ops nft_ct_set_zone_ops = {
 	.type		= &nft_ct_type,
 	.size		= NFT_EXPR_SIZE(sizeof(struct nft_ct)),
@@ -762,6 +803,7 @@ static const struct nft_expr_ops nft_ct_set_zone_ops = {
 	.init		= nft_ct_set_init,
 	.destroy	= nft_ct_set_destroy,
 	.dump		= nft_ct_set_dump,
+	.validate	= nft_ct_set_zone_validate,
 };
 #endif
 
-- 
2.47.3

