Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915088;
	b=g67g/W7/406UUCS50+BcGTkmvnNy1nWkPPEGBpXuvA7PMsSrNoO/q56gz62I93vjy0Ht
	 ogvyuzPl37SNPGGtOslOOOw47GSCc3a202Y0hx6y1kN6fVksnlLXDkJ+RzrVlAc0eetEG
	 E06csrhX4EdYvzBEUCY9+vkuRgqu/zC0p5gUB82kxYgQ9y+Lqzuhskgt1+9u32NyLbGDF
	 jw85VotPIOO3Rm5xrz1ljksLMimtZOg3afokMyxOb1TdnabLVwUb9SJ5Hj9xAV6UuuhFf
	 EIf4bwI23vVVZCW5KlUyzq0+eqRZdWszsTv0YPQOY9nedehAYXob+A9XSb7PPPhYzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915088;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V5TmQ7MYV81TNaInpnHNSkg3s/dsJYuK3XJ1LQBJARM=;
	b=PzAw/PavxHBgUYRftGUfu5H/58u0OWwlUFc413g+t+2CeJqZ+nHocJlzCu+857Avwz+l
	 DFRs7Bthg0JVvxfEh5h1HmPypKR0GaYrwOWI+S+3D1Z8TNAWeN9sM83nisPajVTqQp3mq
	 YuvTrNXXoSZ6JMiL5oWOalUVXwQ4CFdjpZ5XOM4Cu0GeGyxgBoOZ0wK3WjKGCynGiRp1E
	 FrqGdqsKZeYsYGgaS4YwQI0U9/ly8mhkrSucln2yyEuYWLEy/82Auqm6TAmvnAItw+gBY
	 1aJwW90o6qwmeIGUEUc0vnFNgM7gCBZ+2B9/a0SEyfNzkAZfIkImoRzEJrLv6t50/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F37B606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F37B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 87D4060286; Thu, 10 Dec 2026 16:04:46 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 1/9] netfilter: ipset: limit hashsize to 2^30
Date: Thu, 10 Dec 2026 16:04:28 +0100
Message-ID: <20261210150436.15105-2-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150436.15105-1-fw@strlen.de>
References: <20261210150436.15105-1-fw@strlen.de>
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

The create path accepts any hashsize up to INT_MAX, but htable_bits is
fls(hashsize - 1), so a hashsize in (2^30, INT_MAX] results in
htable_bits = 31.  mtype_head() then reports jhash_size(31) = 2^31, which
is above INT_MAX, so 'ipset save | ipset restore' fails with -ENOMEM.

Reject hashsize values above 2^30 so every reported hashsize can be
created again.

Fixes: d9e64be130e1 ("netfilter: ipset: replace internal hash table with rhashtable")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/ipset/ip_set_hash_gen.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 193a5e87989f..6f3474720baa 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -2025,9 +2025,12 @@ IPSET_TOKEN(HTYPE, _create)(struct net *net, struct ip_set *set,
 	if (tb[IPSET_ATTR_HASHSIZE]) {
 		/* Not used anymore, just for backwards compat, old hash
 		 * implementation used to -ENOMEM on too large hashsize.
+		 * Limit to 2^30 so that the size reported back via
+		 * mtype_head() (a power of two) is never above INT_MAX and
+		 * can always be fed back to create.
 		 */
 		hashsize = ip_set_get_h32(tb[IPSET_ATTR_HASHSIZE]);
-		if (hashsize > INT_MAX)
+		if (hashsize > (1U << 30))
 			return -ENOMEM;
 		if (hashsize < IPSET_MIMINAL_HASHSIZE)
 			hashsize = IPSET_MIMINAL_HASHSIZE;
-- 
2.56.1

