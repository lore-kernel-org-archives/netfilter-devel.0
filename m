Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726275;
	b=H12bdGIv1DQCpAhFugLwguRRGMN7fet75oU+gEZdgHBWLjVx9Ekm7UCmw50d9yk82fut
	 gTGLTQuxtS1XN4QBD2yq1UhemeBvTdAilLjZ2UI3XjoGyY0iKfrDt0baufzjaYy+qi5vR
	 qEuyqgoP3OvvQX7jxhMGBj+o8IK/68Fbm1+3PC64IyoU5XUO5JezrEovWPoVaLv4NNDVy
	 XQopW43/mjEb0CUC7gnnPhlzpxjYkBR+GSMmtoAs+0NL2/Np7LkjzPOqjMS/6U+hltx4j
	 o/+ojBSQW60cyEzxYKMw+GAusPv7EbeilPvhB1lwzhdhfV/sHVQjDnK/4+CL+TuTG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726275;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KY438ilcuyYny+l5URlalBJSECl5cR+IBYQUGt4sXIE=;
	b=JxG82tius4EonMURWCtk+PJyn4hpS9VpUw2tUL3XjMVlWbQsRgW/JbA2kTLBET8jCJ28
	 08iCR3ASjhXuONBvB9csl3v05+D+7qqaXCEzv8AxAWOwwcKEjsRZnkKMxVb9blBnbNOnt
	 7ZgxXDWrn9k+3MbEobv2JeBV56dwtk0e6d67rT3FmhZOKye2gzAQH/b0DmWZkZokBu9KJ
	 bBLBQsigd5+te2bp1b7sBILm+ZBUry6h48C3sNt8JZSTop8xxv2BnWqbZdiIpcMgRoloH
	 L4rgvOEofSD2jL/PHAldqR8uhC7G+vykUBvsCYTfMJzF93zM00Xp8dQwKPTJyZXe9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B6F606A31D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 932FA60331; Tue, 08 Dec 2026 11:37:53 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 2/2] netfilter: nft_ct: validate hook and priority for ct zone set
Date: Tue,  8 Dec 2026 11:37:31 +0100
Message-ID: <20261208103731.15259-3-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208103731.15259-1-fw@strlen.de>
References: <20261208103731.15259-1-fw@strlen.de>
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
2.56.1

