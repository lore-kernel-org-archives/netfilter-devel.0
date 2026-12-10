Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915093;
	b=z4+SeYKVc69meSP+UFt1DH+uaPyYTq0WQ2naSyMwq+AWav2s7XZSnhWfT+SvAAWDJB5G
	 nra8+9X653xykMpQzCiojiwGH+qipRmxu+GI1TN4VXsvnLcbkPCub034cr6sw0MDnxWEu
	 ruLQDWENTV/VZPUN32wywvBciio+WhVKnBblOcJSEXV16UMSLSvteCQCZO+NibkR2IkpP
	 JrGNRzazgi5m5Q6rR/xZfXA8MwpMBtQqc5fMSc0ACiJ5kP+Ekk5RhFiwbkEqWVkU9Kn2V
	 WdkKA4gGc3gdd4cFpaQdt36C+5DvilAxjlRRCZmfHDw6LLS/31Mws2WFVHA1lEDe6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915093;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3itVXAbddc20qdgUuA9uVJ/g9Dh4TnW+eRe//Raejwk=;
	b=zVqQjduofJJpJ8Co9hgJYvOGvF4TKWsc9BP1KXFzqztko/cZ1epAA5xJQ1QH3Mb6srwl
	 dgKfOl5r1wj7D1vb2qAsQ8dBYlRmZK2cy9mZEZAxy9CYVdzRCYZ+q1TKvZYtYXICwdg+X
	 2DEnKzjd+eATyMPUWDCYoIl2zF5MgvuZ1yOvQbeW6RP/1bigQd41zu0N9k5pnbPqRRwRR
	 WiwvrpvpxhF+r2z5Boj6IxxQKaGKzhO5eumq9UCPNAA/bwBXQJ53fwboomsmn3re6kw3r
	 OCHeLlBgCewxvgmURUEgDXH6Auc4V+wOCi2ODHMv4QJg5iAVMli8+9l0gseMKyBWp6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B7A606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id D18B76042E; Thu, 10 Dec 2026 16:04:50 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 2/9] netfilter: ipset: remove obsolete data_next stubs
Date: Thu, 10 Dec 2026 16:04:29 +0100
Message-ID: <20261210150436.15105-3-fw@strlen.de>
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

Was used in the generic resize code.  This code is now gone, we only
need this is a few selected set backends for netmask expansion on
insert.

Retain it in those specific helpers and remove all the obsolete/unused
stubs.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/ipset/ip_set_hash_gen.h        |  4 ----
 net/netfilter/ipset/ip_set_hash_ip.c         |  5 -----
 net/netfilter/ipset/ip_set_hash_ipmac.c      | 13 -------------
 net/netfilter/ipset/ip_set_hash_ipmark.c     |  6 ------
 net/netfilter/ipset/ip_set_hash_ipport.c     |  7 -------
 net/netfilter/ipset/ip_set_hash_ipportip.c   |  7 -------
 net/netfilter/ipset/ip_set_hash_ipportnet.c  |  7 -------
 net/netfilter/ipset/ip_set_hash_mac.c        |  6 ------
 net/netfilter/ipset/ip_set_hash_net.c        |  6 ------
 net/netfilter/ipset/ip_set_hash_netiface.c   |  6 ------
 net/netfilter/ipset/ip_set_hash_netnet.c     |  6 ------
 net/netfilter/ipset/ip_set_hash_netport.c    |  7 -------
 net/netfilter/ipset/ip_set_hash_netportnet.c |  7 -------
 13 files changed, 87 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 6f3474720baa..9fd689085ad5 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -130,7 +130,6 @@ static const union nf_inet_addr zeromask = {};
 #undef mtype_data_reset_flags
 #undef mtype_data_netmask
 #undef mtype_data_list
-#undef mtype_data_next
 #undef mtype_elem
 
 #undef mtype_key_equal
@@ -204,7 +203,6 @@ static const union nf_inet_addr zeromask = {};
 #define mtype_data_reset_flags	IPSET_TOKEN(MTYPE, _data_reset_flags)
 #define mtype_data_netmask	IPSET_TOKEN(MTYPE, _data_netmask)
 #define mtype_data_list		IPSET_TOKEN(MTYPE, _data_list)
-#define mtype_data_next		IPSET_TOKEN(MTYPE, _data_next)
 #define mtype_elem		IPSET_TOKEN(MTYPE, _elem)
 
 #define mtype_rht_elem		IPSET_TOKEN(MTYPE, _rht_elem)
@@ -1338,8 +1336,6 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	if (ret == 0 && old)
 		mtype_add_replace_old(set, h, d, ext, e, old);
 
-	if (0)  /* to be removed */
-		mtype_data_next(&h->next, d);
 out_rcu_unlock:
 	/* IPSET_ERR values cannot be used with ERR_PTR: IS_ERR_VALUE
 	 * returns false for them, so translate those here.
diff --git a/net/netfilter/ipset/ip_set_hash_ip.c b/net/netfilter/ipset/ip_set_hash_ip.c
index 226c9f9195aa..44aac980b0b2 100644
--- a/net/netfilter/ipset/ip_set_hash_ip.c
+++ b/net/netfilter/ipset/ip_set_hash_ip.c
@@ -196,11 +196,6 @@ hash_ip6_data_list(struct sk_buff *skb, const struct hash_ip6_elem *e)
 	return true;
 }
 
-static void
-hash_ip6_data_next(struct hash_ip6_elem *next, const struct hash_ip6_elem *e)
-{
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_ipmac.c b/net/netfilter/ipset/ip_set_hash_ipmac.c
index 6389dbb8b48b..88f4931aadeb 100644
--- a/net/netfilter/ipset/ip_set_hash_ipmac.c
+++ b/net/netfilter/ipset/ip_set_hash_ipmac.c
@@ -67,13 +67,6 @@ hash_ipmac4_data_list(struct sk_buff *skb, const struct hash_ipmac4_elem *e)
 	return true;
 }
 
-static void
-hash_ipmac4_data_next(struct hash_ipmac4_elem *next,
-		      const struct hash_ipmac4_elem *e)
-{
-	next->ip = e->ip;
-}
-
 #define MTYPE		hash_ipmac4
 #define PF		4
 #define HOST_MASK	32
@@ -174,12 +167,6 @@ hash_ipmac6_data_list(struct sk_buff *skb, const struct hash_ipmac6_elem *e)
 	return true;
 }
 
-static void
-hash_ipmac6_data_next(struct hash_ipmac6_elem *next,
-		      const struct hash_ipmac6_elem *e)
-{
-}
-
 #undef MTYPE
 #undef PF
 #undef HOST_MASK
diff --git a/net/netfilter/ipset/ip_set_hash_ipmark.c b/net/netfilter/ipset/ip_set_hash_ipmark.c
index c1eb78b0c7c4..88c8239ea3b8 100644
--- a/net/netfilter/ipset/ip_set_hash_ipmark.c
+++ b/net/netfilter/ipset/ip_set_hash_ipmark.c
@@ -199,12 +199,6 @@ hash_ipmark6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_ipmark6_data_next(struct hash_ipmark6_elem *next,
-		       const struct hash_ipmark6_elem *d)
-{
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_ipport.c b/net/netfilter/ipset/ip_set_hash_ipport.c
index 29f55d6bb659..f2f41700d59e 100644
--- a/net/netfilter/ipset/ip_set_hash_ipport.c
+++ b/net/netfilter/ipset/ip_set_hash_ipport.c
@@ -243,13 +243,6 @@ hash_ipport6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_ipport6_data_next(struct hash_ipport6_elem *next,
-		       const struct hash_ipport6_elem *d)
-{
-	next->port = d->port;
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_ipportip.c b/net/netfilter/ipset/ip_set_hash_ipportip.c
index 4115d7c9afef..7e82bcd9aa42 100644
--- a/net/netfilter/ipset/ip_set_hash_ipportip.c
+++ b/net/netfilter/ipset/ip_set_hash_ipportip.c
@@ -242,13 +242,6 @@ hash_ipportip6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_ipportip6_data_next(struct hash_ipportip6_elem *next,
-			 const struct hash_ipportip6_elem *d)
-{
-	next->port = d->port;
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_ipportnet.c b/net/netfilter/ipset/ip_set_hash_ipportnet.c
index 0cc5c7e1805a..01950dbff27d 100644
--- a/net/netfilter/ipset/ip_set_hash_ipportnet.c
+++ b/net/netfilter/ipset/ip_set_hash_ipportnet.c
@@ -373,13 +373,6 @@ hash_ipportnet6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_ipportnet6_data_next(struct hash_ipportnet6_elem *next,
-			  const struct hash_ipportnet6_elem *d)
-{
-	next->port = d->port;
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_mac.c b/net/netfilter/ipset/ip_set_hash_mac.c
index af96243d5796..0e7b30faddee 100644
--- a/net/netfilter/ipset/ip_set_hash_mac.c
+++ b/net/netfilter/ipset/ip_set_hash_mac.c
@@ -56,12 +56,6 @@ hash_mac4_data_list(struct sk_buff *skb, const struct hash_mac4_elem *e)
 	return true;
 }
 
-static void
-hash_mac4_data_next(struct hash_mac4_elem *next,
-		    const struct hash_mac4_elem *e)
-{
-}
-
 #define MTYPE		hash_mac4
 #define HOST_MASK	32
 #define IP_SET_EMIT_CREATE
diff --git a/net/netfilter/ipset/ip_set_hash_net.c b/net/netfilter/ipset/ip_set_hash_net.c
index 4324e68df0e5..431f0ae56054 100644
--- a/net/netfilter/ipset/ip_set_hash_net.c
+++ b/net/netfilter/ipset/ip_set_hash_net.c
@@ -267,12 +267,6 @@ hash_net6_data_list(struct sk_buff *skb, const struct hash_net6_elem *data)
 	return true;
 }
 
-static void
-hash_net6_data_next(struct hash_net6_elem *next,
-		    const struct hash_net6_elem *d)
-{
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_netiface.c b/net/netfilter/ipset/ip_set_hash_netiface.c
index 1eff96e3f23e..582a6140b830 100644
--- a/net/netfilter/ipset/ip_set_hash_netiface.c
+++ b/net/netfilter/ipset/ip_set_hash_netiface.c
@@ -407,12 +407,6 @@ hash_netiface6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_netiface6_data_next(struct hash_netiface6_elem *next,
-			 const struct hash_netiface6_elem *d)
-{
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_netnet.c b/net/netfilter/ipset/ip_set_hash_netnet.c
index fe2c9e32da86..a6bd24e3b1ac 100644
--- a/net/netfilter/ipset/ip_set_hash_netnet.c
+++ b/net/netfilter/ipset/ip_set_hash_netnet.c
@@ -357,12 +357,6 @@ hash_netnet6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_netnet6_data_next(struct hash_netnet6_elem *next,
-		       const struct hash_netnet6_elem *d)
-{
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_netport.c b/net/netfilter/ipset/ip_set_hash_netport.c
index eaa96c7dcd47..a301aff67c6d 100644
--- a/net/netfilter/ipset/ip_set_hash_netport.c
+++ b/net/netfilter/ipset/ip_set_hash_netport.c
@@ -328,13 +328,6 @@ hash_netport6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_netport6_data_next(struct hash_netport6_elem *next,
-			const struct hash_netport6_elem *d)
-{
-	next->port = d->port;
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
diff --git a/net/netfilter/ipset/ip_set_hash_netportnet.c b/net/netfilter/ipset/ip_set_hash_netportnet.c
index e9d08c5de4fb..8575a2c5e215 100644
--- a/net/netfilter/ipset/ip_set_hash_netportnet.c
+++ b/net/netfilter/ipset/ip_set_hash_netportnet.c
@@ -419,13 +419,6 @@ hash_netportnet6_data_list(struct sk_buff *skb,
 	return true;
 }
 
-static void
-hash_netportnet6_data_next(struct hash_netportnet6_elem *next,
-			   const struct hash_netportnet6_elem *d)
-{
-	next->port = d->port;
-}
-
 #undef MTYPE
 #undef HOST_MASK
 
-- 
2.56.1

