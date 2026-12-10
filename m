Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915118;
	b=BxP/UbuSg7XHWQbqeQGpYnG57c++vqG/EOAknNoyP35XtNaek3SP4RU+Pw8H4jjBChB5
	 xHh/h9uuNBuVktvik64xahRU+bCkVV1s08Fc8AO37WoXAitmKvC/KS1K2/VibekURsdVE
	 9uv3I9SOia8sH93X92mCW1g8odc5fZlQTXZzWjDD6tssLK4CU7CGS7aZ+Yw7Q5JhpyskI
	 ANVdMqEOpiXMdz0uW6SieX+ukatnR/lfLxt6AJ8GOd6AvaMW+QlSyRSgdk6IvyAFUAJ3k
	 vM+0bmztWpSOxyfACW5JFpdQ16IjqjkZyMn0RM5si9QqSz086L0d33d5KxI2BH503Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915118;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/WUn1pV35U9kgXTAYpWgw5gFkYsz9TXaLb+ktWo1e+Y=;
	b=sDRRYHxP5yGQfzRFHjWja1+B3RNKlL8hOGcPboqr2oN8mEMAQImozAxEwJPzetp0BNNS
	 GtrKkZYSC8KjGXjLM/gGqPhJhUbMA1wLyfcVNT/5fRpOeR0uB13WhzpGf5agUjjVaKq9F
	 FYMQRQ7+u/GkqK9e7LPW6Yp79TBnzcGA1lIMv8+D/2UoxsdtJiOqtIzFrks0TIPDoukQs
	 GHJzjdcN6WSwaQ6jWJ4PqMvqHtiO9q4bduBHlUPPD6P4Xdar8qVRoszYWKxlOknbcPce8
	 tGW6hkLN//17w99RLXXtqIAAFDRXY+aGqqu5IW+UPGyPMNTDSqUA0mi6OUUHAoCVeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269AB606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9B5836042E; Thu, 10 Dec 2026 16:05:16 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 8/9] netfilter: ipset: remove rcu_barrier from destroy paths
Date: Thu, 10 Dec 2026 16:04:35 +0100
Message-ID: <20261210150436.15105-9-fw@strlen.de>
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

ip_set_destroy() and _destroy_all_sets() call rcu_barrier() for set
types that have the IPSET_TYPE_NAME feature, i.e. list:set, to wait for
the flush to be really finished.

This was added in commit 45040978c899 ("netfilter: ipset: Fix set:list
type crash when flush/dump set in parallel") because list:set released
elements from a call_rcu() callback that dereferenced the set, its data
and the netns.  Destroying the set before those callbacks ran would have
freed that memory under them.

list:set no longer uses call_rcu(); elements are destroyed at unlink time
and then released with kfree_rcu(), whose callbacks never touch the set.
There is nothing left to wait for, and ip_set_destroy() already defers
the actual teardown through queue_rcu_work().

Remove the barriers together with the 'need_wait' and 'features' locals
that only existed for them.  The rcu_barrier() calls in the module exit
handlers are left alone.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/ipset/ip_set_core.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_core.c b/net/netfilter/ipset/ip_set_core.c
index 4e60fc548029..a145d793e320 100644
--- a/net/netfilter/ipset/ip_set_core.c
+++ b/net/netfilter/ipset/ip_set_core.c
@@ -1171,20 +1171,13 @@ _destroy_all_sets(struct ip_set_net *inst)
 {
 	struct ip_set *set;
 	ip_set_id_t i;
-	bool need_wait = false;
 
 	/* First cancel gc's: set:list sets are flushed as well */
 	for (i = 0; i < inst->ip_set_max; i++) {
 		set = ip_set(inst, i);
-		if (set) {
+		if (set)
 			set->variant->cancel_gc(set);
-			if (set->type->features & IPSET_TYPE_NAME)
-				need_wait = true;
-		}
 	}
-	/* Must wait for flush to be really finished  */
-	if (need_wait)
-		rcu_barrier();
 	for (i = 0; i < inst->ip_set_max; i++) {
 		set = ip_set(inst, i);
 		if (set) {
@@ -1233,7 +1226,6 @@ static int ip_set_destroy(struct sk_buff *skb, const struct nfnl_info *info,
 		inst->is_destroyed = false;
 	} else {
 		u32 flags = flag_exist(info->nlh);
-		u16 features = 0;
 
 		read_lock_bh(&ip_set_ref_lock);
 		s = find_set_and_id(inst, nla_data(attr[IPSET_ATTR_SETNAME]),
@@ -1246,15 +1238,10 @@ static int ip_set_destroy(struct sk_buff *skb, const struct nfnl_info *info,
 			ret = -IPSET_ERR_BUSY;
 			goto out;
 		}
-		features = s->type->features;
 		ip_set(inst, i) = NULL;
 		read_unlock_bh(&ip_set_ref_lock);
 		/* Must cancel garbage collectors */
 		s->variant->cancel_gc(s);
-		if (features & IPSET_TYPE_NAME) {
-			/* Must wait for flush to be really finished  */
-			rcu_barrier();
-		}
 		INIT_RCU_WORK(&s->rwork, ip_set_destroy_set_work);
 		queue_rcu_work(ipset_destroy_wq, &s->rwork);
 	}
-- 
2.56.1

