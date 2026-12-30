Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633964;
	b=KH/7wwlaMx3r/W6xI0ttAoUyzBqty+zQqX5w/9vfe5OAvzuIO6adofXxGZiYB7BfeS0m
	 Opl1exeEEEi3cbLC/ooz3YOPTK2Hv+hhzYCCOU9WclveaVG5x2H0vpVJDeMP7Y620odeq
	 XfVW6D2ZWv0wpjx2Ax01zd3dRITG10yrThLL+pD1XcOnrRGorjyZaURnFyT+F3TTK38Zx
	 AL0Gkh/wCTp1RpFwLy4MlVhOjW7m+nPp240GBuV1NZs4OTwjj9WrUeHrw6mNLb3KaQNYe
	 tPoX+z+nJ8vCkTyMKphV9vkBVMQ3Z1DWrUhp2+xXshw/JGlSyQWFB39/Yc/MXFKsBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633964;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nacgZZWfOaSpo/nhvvyKA3A2gVq82YEQsTZO0R0VqSk=;
	b=gA2WGLx9X/58BoEjGJ87u7fJr8WtcBc/cJ+lmTshKAuQhSw2qSQxzYgdZvNv7mhQFPy/
	 /3QCkF0HtW2uvEtKR8lnhaUxP2b5cNg3DpnS4faap+Cs9olC6r1Jt/RJ/EqQ+btv5FNae
	 +rfQkq2zjTC+qJrYBIZP8fn18CrLt1l6rGAtbRY7dqjutc9WmnqjMG63IYE8fDfwH1dn/
	 gmwj9OOcwMrSzNzRUxEFoIntHZ2JeuNClNnBfVcxZCkLJjaNbzyi8NLTMwt4d48rlXaUD
	 k8IDSTX2boWf7tvioCnEHW7lcK7ULDCnoMUWLIAJeSbktnXmn6BPsgCIrGu6u6xO68w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFAC606A335
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFAC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id D4F6B603E2; Wed, 30 Dec 2026 13:32:41 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 2/8] netlink_delinearize: don't return stack garbage when no expression parser matches
Date: Wed, 30 Dec 2026 13:32:17 +0100
Message-ID: <20261230123223.19004-3-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230123223.19004-1-fw@strlen.de>
References: <20261230123223.19004-1-fw@strlen.de>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLM finding:
  struct netlink_parse_ctx ctx, *pctx = &ctx;
  // ctx is a local stack variable with NO
  // initialiser — every field has an
  // indeterminate (garbage) value.

  pctx->rule = rule_alloc(&netlink_location, &h);
  pctx->table = table_cache_find(...);

  if (netlink_parse_expr(nle, pctx) < 0)
    ── in netlink_parse_expr ──
    for (i = 0; i < array_size(netlink_parsers); i++) { ... }
        // loop completes: no parser matches
        // (e.g. corrupted/unknown nle)
        netlink_error(ctx, &loc,
                   "unknown expression type '%s'", type);
                   // logs error but does NOT set
                   // ctx->stmt
    // returns 0 (success) — the < 0 check
    // in the caller is dead code
    return 0;

  ── back in netlink_parse_set_expr ──
  // 0 < 0 is false
  init_list_head(&pctx->rule->stmts);
  rule_free(pctx->rule);
  return pctx->stmt;
  // READS ctx->stmt which was never
  // assigned — indeterminate stack
  // value returned to the caller

Init the ctx to all-zeroes and return -1 in case no parser
matches.

Note that this would need a new expression in the kernel that
isn't supported by the nftables binary, and an alternative
nftables client that did install a rule with that expression,
so this isn't a real-world-issue.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/netlink_delinearize.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/src/netlink_delinearize.c b/src/netlink_delinearize.c
index 81763206f136..804059bb2921 100644
--- a/src/netlink_delinearize.c
+++ b/src/netlink_delinearize.c
@@ -1991,7 +1991,7 @@ static int netlink_parse_expr(const struct nftnl_expr *nle,
 	}
 	netlink_error(ctx, &loc, "unknown expression type '%s'", type);
 
-	return 0;
+	return -1;
 }
 
 static int netlink_parse_rule_expr(struct nftnl_expr *nle, void *arg)
@@ -2013,7 +2013,7 @@ struct stmt *netlink_parse_set_expr(const struct set *set,
 				    const struct nft_cache *cache,
 				    const struct nftnl_expr *nle)
 {
-	struct netlink_parse_ctx ctx, *pctx = &ctx;
+	struct netlink_parse_ctx ctx = {}, *pctx = &ctx;
 	struct handle h = {};
 
 	handle_merge(&h, &set->handle);
-- 
2.56.1

