Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915114;
	b=SVd/us8Z5p6AXKTxFdTF7CNjYTrcCUwUtoh4Rg7k9w7kAXg283urD67N/YSt34p9hRwV
	 ACLex+3KNIGo8ppbNVvQeOWZPKJ3dFerek5VPc5ZtvOhHm/m4KUq2CUO4hWCJmOWpXD+a
	 lTf35FdarBNyTB56Huls+qghOoctSPgGUMyBN67L3rhqBloEg4NavRTqhByeyq5KWDLL3
	 8WgdL8W/DDZMLYhGc8W9xmRfAdis8H/XpdmpH50VOTdvnYxSQNInrnJB2K/nCnABXqhva
	 CwdlTdMh7gJ9LsWAgqqi8uzGxj9dl0bGaKzSqXQ/3PxIIGMKxim0iSIvf2/j7dPKcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915114;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6xPd/APg1AUruzJggYIKyI68SSjMHrMrCAS2CfSqrtA=;
	b=Wgpe6p5S1kHhpiUd9O0TuWzVXR+6L34yymeTQ9XS3ijv01pC8PSeCLg0SNq/UV8EJ+h0
	 1VDxZwzFi3XjCtR6iBAAh/0btjai1uml0ARHWG0i7E9shHj+ld8eeUqwB44jaMbUNb51V
	 JxYal00M1hZ5qwoON37HSjJnb4RgUiSI/YKhu5GLWlcQ31/NzOD2QAKR1XGvMScwZ/lWC
	 tTu+EQzcjD7MAzUs+EaPm+BWgrd8ujmfJgcSfoyB5HcpMRS9tfGpGrFKyIwgz8SDthrgR
	 U1OAOU7mVNJljrGuFMGr+FSwjH2tuyEh8viQFmRvEITBJSDdXDs36R0tEm4qsILTPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AB2606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 54E4F6042E; Thu, 10 Dec 2026 16:05:12 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 7/9] netfilter: ipset: list:set: destroy extensions at unlink time
Date: Thu, 10 Dec 2026 16:04:34 +0100
Message-ID: <20261210150436.15105-8-fw@strlen.de>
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

list:set is the only set type that destroys element extensions from a
call_rcu() callback, i.e. after the grace period and without holding
set->lock.  The hash and bitmap types destroy extensions while the
element is unlinked, under the set lock, and release the element via
kfree_rcu().

The deferral dates back to commit 45040978c899 ("netfilter: ipset:
Fix set:list type crash when flush/dump set in parallel").  The thing
that needed to wait for the grace period there was the reference
counter decrement: a parallel dump calls ip_set_name_byindex() for each
element it still sees, so the referenced set must not go away early.
ip_set_ext_destroy() was moved into the callback only because it was
called from the same helper.  It never needed the delay: the comment
extension has always been released via kfree_rcu() and is read with
rcu_dereference() by the dump code.

Commit 439cd39ea136 ("netfilter: ipset: list:set: Decrease refcount
synchronously on deletion and replace") then made the reference count
update synchronous again, so the callback only destroyed extensions and
freed the element.

Do the same as the other set types: call ip_set_ext_destroy() from
list_set_del() and list_set_replace(), both of which are always called
with set->lock held.  Readers walking the list under rcu_read_lock()
remain safe: the counter, timeout and skbinfo extensions are embedded in
the element and live until the grace period has elapsed, and the comment
is either seen as NULL or still valid because it is freed via
kfree_rcu().

The element can then be released with kfree_rcu() directly, so remove
__list_set_del_rcu() and the now unused set_elem->set back pointer.

As a side effect, extension destruction no longer happens in a lockless
context, so lockdep checks in the destroy paths need no special casing
for list:set.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/ipset/ip_set_list_set.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_list_set.c b/net/netfilter/ipset/ip_set_list_set.c
index 5343101c69ac..d43af739ee21 100644
--- a/net/netfilter/ipset/ip_set_list_set.c
+++ b/net/netfilter/ipset/ip_set_list_set.c
@@ -26,7 +26,6 @@ MODULE_ALIAS("ip_set_list:set");
 struct set_elem {
 	struct rcu_head rcu;
 	struct list_head list;
-	struct ip_set *set;	/* Sigh, in order to cleanup reference */
 	ip_set_id_t id;
 } __aligned(__alignof__(u64));
 
@@ -139,16 +138,6 @@ list_set_kadt(struct ip_set *set, const struct sk_buff *skb,
 
 /* Userspace interfaces: we are protected by the nfnl mutex */
 
-static void
-__list_set_del_rcu(struct rcu_head * rcu)
-{
-	struct set_elem *e = container_of(rcu, struct set_elem, rcu);
-	struct ip_set *set = e->set;
-
-	ip_set_ext_destroy(set, e);
-	kfree(e);
-}
-
 static void
 list_set_del(struct ip_set *set, struct set_elem *e)
 {
@@ -156,8 +145,9 @@ list_set_del(struct ip_set *set, struct set_elem *e)
 
 	set->elements--;
 	list_del_rcu(&e->list);
+	ip_set_ext_destroy(set, e);
 	ip_set_put_byindex(map->net, e->id);
-	call_rcu(&e->rcu, __list_set_del_rcu);
+	kfree_rcu(e, rcu);
 }
 
 static void
@@ -166,8 +156,9 @@ list_set_replace(struct ip_set *set, struct set_elem *e, struct set_elem *old)
 	struct list_set *map = set->data;
 
 	list_replace_rcu(&old->list, &e->list);
+	ip_set_ext_destroy(set, old);
 	ip_set_put_byindex(map->net, old->id);
-	call_rcu(&old->rcu, __list_set_del_rcu);
+	kfree_rcu(old, rcu);
 }
 
 static void
@@ -298,7 +289,6 @@ list_set_uadd(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	if (!e)
 		return -ENOMEM;
 	e->id = d->id;
-	e->set = set;
 	INIT_LIST_HEAD(&e->list);
 	list_set_init_extensions(set, ext, e);
 	if (n) {
-- 
2.56.1

