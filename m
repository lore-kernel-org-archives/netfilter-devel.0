Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915101;
	b=TUx/qapBMfY6jSrRbl0V10ECiwGeJt0MmHKRAHkaPKu1fBf0ZOqnc8tzaWfkTJC8kx7l
	 heiA91dGtl9fcs4/janlZghM8UR4ZMD4pxzVlSZDztmjsP1IffJdnuwVO+Y1yMv1tls4T
	 E/B7SwElqCNpfKXQKxRVHYxzGRCmJjnAocP4aAolygvBvW9OHJSisO5fL0Xv0LymqjkbR
	 OZ+FaHQOdZffRfHfkcGE5HE6vJL+IAnz291yYwx6+izxgoZijOnpg02ROOMm8xuJ5zMw6
	 H/J+QdsdGByjuNhAhsiZzI+PF2px7QWIlkMeoJQ7ZpMsMM4lZfwW03evVTikCBVMPYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915101;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PqwqDAoTKzqrALid/jbbKUPsQKHhQcfoGHtxJOvQz98=;
	b=mSI9+6YQ6UjkmgOTj6MBdKg7BIorRjyaiCcN12JUGnHXw+oExRzs2U69pdO0uyoWsBh4
	 i5ECinv+UhLKLLt3CX/G8UDR01MvAfac8lNMa4aAnD2W6rtF8qdhjxamWCd7xQOonAVLz
	 xGYh7MM5zy55v7GUqB3DJii710P9iViAnJMJc1wu+CQt1pFmeFZJ87fy27q9+C9sZ+GfP
	 GzQ2lDLKvBuduPssEIjixEx4vS4Lt0pcm2dBwwT/o9swGCozr9W0Xgua41b/kJUCDdD08
	 MjcC2eK8nPeAo8iIEDUKZ2JLy5Fnd5TTccnpcNioGxD4s3xHJvirozm0FGP1/0ALaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084CA606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 6FE346042E; Thu, 10 Dec 2026 16:04:59 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Jozsef Kadlecsik <kadlec@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 4/9] netfilter: ipset: remove resize completely
Date: Thu, 10 Dec 2026 16:04:31 +0100
Message-ID: <20261210150436.15105-5-fw@strlen.de>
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

From: Jozsef Kadlecsik <kadlec@netfilter.org>

It is not needed anymore, only user was the old hash code.
After the rhashtable switch there are no remaining callers.

Signed-off-by: Jozsef Kadlecsik <kadlec@netfilter.org>
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/linux/netfilter/ipset/ip_set.h | 4 +---
 net/netfilter/ipset/ip_set_core.c      | 5 +----
 net/netfilter/ipset/ip_set_hash_gen.h  | 1 -
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/include/linux/netfilter/ipset/ip_set.h b/include/linux/netfilter/ipset/ip_set.h
index 37cfda517c1b..a64f35e06dbd 100644
--- a/include/linux/netfilter/ipset/ip_set.h
+++ b/include/linux/netfilter/ipset/ip_set.h
@@ -166,8 +166,6 @@ struct ip_set_type_variant {
 	/* Low level add/del/test functions */
 	ipset_adtfn adt[IPSET_ADT_MAX];
 
-	/* When adding entries and set is full, try to resize the set */
-	int (*resize)(struct ip_set *set, bool retried);
 	/* Destroy the set */
 	void (*destroy)(struct ip_set *set);
 	/* Flush the elements */
@@ -179,7 +177,7 @@ struct ip_set_type_variant {
 	/* List elements */
 	int (*list)(const struct ip_set *set, struct sk_buff *skb,
 		    struct netlink_callback *cb);
-	/* Keep listing private when resizing runs parallel */
+	/* Set up (start) or release (!start) per-dump private state */
 	void (*uref)(struct ip_set *set, struct netlink_callback *cb,
 		     bool start);
 
diff --git a/net/netfilter/ipset/ip_set_core.c b/net/netfilter/ipset/ip_set_core.c
index 5bc1809e9bc8..651eb4193c8a 100644
--- a/net/netfilter/ipset/ip_set_core.c
+++ b/net/netfilter/ipset/ip_set_core.c
@@ -1744,10 +1744,7 @@ call_ad(struct net *net, struct sock *ctnl, struct sk_buff *skb,
 
 		ret = set->variant->uadt(set, tb, adt, &lineno, flags, retried);
 		retried = true;
-	} while (ret == -ERANGE ||
-		 (ret == -EAGAIN &&
-		  set->variant->resize &&
-		  (ret = set->variant->resize(set, retried)) == 0));
+	} while (ret == -ERANGE);
 
 	if (!ret || (ret == -IPSET_ERR_EXIST && eexist))
 		return 0;
diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 787b45984a4e..67b1bf801873 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1921,7 +1921,6 @@ static const struct ip_set_type_variant mtype_variant = {
 	.head	= mtype_head,
 	.list	= mtype_list,
 	.uref	= mtype_uref,
-	.resize	= NULL,
 	.same_set = mtype_same_set,
 	.cancel_gc = mtype_cancel_gc,
 };
-- 
2.56.1

