Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458180;
	b=SskOKrIpDHz38CfAFALds85ucitSrIwX/ZaSpErU5qILvUf6vEwz+B/lK3u7Yn+25mhi
	 Im7Lgaq19+/7fenrh0v9EZs9RklCipF47faqp2D/fEIBPqVZN71Z6v3/KvEVS3L1G+Uuz
	 aPAWojRJWjNG2L74Ormj0IDYyuv9IfsmLVGQF1YsWDxSKP0MAdf8/LyNoN2s2IMdRDemU
	 ezIGxF8x9ZBVJfO/yFCSn/Vgb6PyQpWOQ3zG4OlfSZ31Lh83AIT2FYJA8wzgb4THF2VMz
	 qad4PaIIT9FhAcJOvwF6/GTZpG8WYeKf8lkfmkLadz5fLkwLRFYaowuRpLBa4tzqfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458180;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=AR64F4uQEq1Kfdy4Pi1QNM5CNByoe4L0s/ieFsY870M=;
	b=1NL8v2OdmNHxtAEakEF17lDvCAop2R/lHH0mV4VK8L6sa2c3RjRy0By8AsUL8LjGyYAx
	 ICFcy26GE01WuURM4RaBbIiEYf3sNnEEPRER6vj16Bbjhq94VCpJbuXRjz+B2xmVDir4D
	 WYOugqC3EUFxVYDCDBcuOHtKJU9SXqZ80excZFCaMEyX1+Dh5FBgLWMmq0h3HRs/oxhF4
	 oGNv97zolJYj7p2WjLdB5XKc0dsThc6dStMpl9QF+uFS4Uj97lnf8yCQDx/xJUBf6x+cA
	 M/OQR2F3YzPVEHlyuAil6xtU9n4JHDUn8q3kEua9ljlPDalKEkF2jOobGOWtwRRtkig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=wIi7EQbg;
	arc=none smtp.remote-ip=57.103.90.231
Received: from outbound.ci.icloud.com (ci-2006j-snip4-11.eps.apple.com [57.103.90.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D04606A692
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 11:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D04606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=wIi7EQbg
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id D4BCE18001F5;
	Mon, 28 Dec 2026 11:42:56 +0000 (UTC)
X-ICL-RepId: 01a2bc75-f546-7574-a337-836d4ba2df3b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798458178; x=1829994178; bh=AR64F4uQEq1Kfdy4Pi1QNM5CNByoe4L0s/ieFsY870M=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=wIi7EQbgAy2NYv9a1UUTDJZbimexwSiWSc6+x4D4ZXTmg815bbB/oBDED6nChcv69Y1SB6KqwPsUdBgY3M2QmuoYbyuStSBtW8f3I0NmZ4epja3VF+FcaCiY0YfK2qVr0o9sVwsvh6p7NzN8WbuS73WLmoqMIeFRLUjuxyqvuGAOyY/NWP6ui6LRf7ghUl7tKGIPwb3dKo7RnEYXpY6jwiNZCUBEJVvClNhqI4PQOwWHZX32Lt0v4FilXfHxq1Q3IqoMOlFvDD8fUizp0lJ4YVfxTgjPp6eHuLOvelnc0sW3TceUI6iQ0AOHaW+mY433OKAB24r7l25K/wullVTgog==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id E56AA1800786;
	Mon, 28 Dec 2026 11:42:52 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-hardening@vger.kernel.org,
	fmancera@suse.de,
	jamessawyer@outlook.com,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH nf-next v2 1/4] netfilter: nf_conncount: bound the number of entries examined by GC
Date: Mon, 28 Dec 2026 14:42:28 +0300
Message-ID: <20261228114231.35807-2-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261228114231.35807-1-deliran@verdict.gg>
References: <20261228114231.35807-1-deliran@verdict.gg>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfXxcArxJPGniFx
 3EDvw4z4etew0ea+WHY6hCbxIzuCch7o4gesOkn1HCE6KT9ePi2fe8ZZbKpLOqaGakO83KG+hh3
 2S91qKxkp93a/2RXagaN/MTWPK6+irQ=
X-Proofpoint-GUID: Ed4y7p8QyBSqS844DV2kzi98f5STWQ_w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX2QkV2IiIf2Wq
 RbURjK2fSprCQhMTHZAT2ryaT9Dq3B1VnTEwIDtx+S3ktgIzgC3EWlPwkaumXpBuZy6ims6OSZN
 CC5HRUnlGzHNy9KNy+DIZ4nKEzQm06CAKpCzxc+h/Soah4RK8HCCzqTA0ZWJjAMwcAsChn61+KH
 rb7GEhQCmyKHFBAAB9fhzK/75bnBQrzATf/9x2fkN2yOp7W24IPGtkXS6010SB445xJo+jWAbpw
 o3KYbAZr1L7Tch0jbQGrTcLmJiopfC5DV/POa+dm8ob7o7e+LN6++SFcoiaCWNgxXL/h4nKK7zK
 iw3bg4/Am/HXuyyt/IhGNxKDcYoMvNN6gFy7w6Y8KN912Skc824jAUiFao2BfU=
X-Proofpoint-ORIG-GUID: Ed4y7p8QyBSqS844DV2kzi98f5STWQ_w
X-Authority-Info-Out: v=2.4 cv=BLsmP1QG c=1 sm=1 tr=0 ts=6b324b41
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=RwuFXZ2R_MmAvR3-S1nW:22 a=eiUBn8hDVTaLHKhFb90A:9
X-JNJ: AAAAAAAB3RPNL7bB4JQVxRmR3sZStn52QfyqG59LP+VT/0u9CJDsdre7qLFYJVqIyp5gSm
 i046QnZdQkKFr3o/sMzfG9T8KD2aqdMGZo2NJGpa1f4MNuMrYxrJX/VTokUNTv9gnOGfrn
 qbzYnfW94l/rMISt96wTSbDhQ+qb9Y9pXHvdMJ8jOqZqxPbYjuoMArzgtwepp7SHuAW89O
 uQNPzPG6cXlryQgIfzv6kGyzyXM2R1PQ9btH9vdfQHdbj8viZTLQaBJzs5norOoZt6qSXh
 8U9DvDkv5/UTlho5go5754bnBZWWQRjWaR+9njGJrw7riRZN9XpuKfJNvd42w+ZqK4yuLt
 R6PrKaBsD6djXIN5uFQ6BSDGAr+AawSjDmRF+ad/RXwfQWDswexH/4Mwh1+KBY5R+y77Au
 U2H9/3MGV58HU4G3UH0+Uj9hJuYkXBlC1/940F7Aa8WlGMabyHjvXg1KF1TX0NqrOosqKq
 uDWNYAphvadbSAuYO3n3FnE9RUXUrjh4gOltJATRWcTaTNGmQx/laT5jgDDtkAuVH7J87r
 N00pVHX2+LVRwoPFmIoury0un0o5f2viMqYMcqOEhaYTSl1xoiS0nxfRGLMzfZfZBs84Sd
 fhUeNGML+TC1ZvNAZxscoR7qY4h6+1FDkGvbkz35B1jEd60kcCI5ChFnT+g8o0qlnLITta
 IdB7u6CNp174hpoSzYhKuU8dH2VgHt5oNECC2YNGX3h/TY+hlcVk0iaCcefP/VrlOtOhLo
 ULGizGUAauk+y4GLLbHZIhMsCyCpTevirJF481b/otuT1o0sySqC0sjvVjPrETKPqbsUZk
 NID/s88VtP8vfNFVYdwUtzTrKa72WRYyq8wKJzVlWRGKevLZXUQuAFGhFBHzxW6cuJ+LLy
 6YHY7se0frv20++BEIbgvNxbjP9MBFTMkrfGkkeh/mecKJKRXxRbeh23xYiF0N5uPJ4ycB
 QnIxm8PJsPHN5H6TmeP6zhrUn9pgZCP7

The GC budget counts evictions. With a list of live connections,
a single pass looks up every tuple on the list under list_lock
with BH disabled. Entries that another CPU may still be confirming
do not count towards the budget either.

Limit each GC pass to 128 entries and save the next entry so that
both the insertion and count-only paths can resume the scan.
Expired entries may remain counted until a later pass reaches them.

Check the eviction limit at the start of the count-only loop too,
since both eviction paths skip the check at the end of the loop.

Keep the list in insertion order. For confirmed but unassured
connections, search for duplicates from the head without applying
the new scan limit. A duplicate may precede the saved entry or
lie beyond the scan limit.

Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 include/net/netfilter/nf_conntrack_count.h |  1 +
 net/netfilter/nf_conncount.c               | 47 +++++++++++++++++++---
 2 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/include/net/netfilter/nf_conntrack_count.h b/include/net/netfilter/nf_conntrack_count.h
index cf0166520cf3..cf1c227294d8 100644
--- a/include/net/netfilter/nf_conntrack_count.h
+++ b/include/net/netfilter/nf_conntrack_count.h
@@ -12,6 +12,7 @@ struct nf_conncount_list {
 	spinlock_t list_lock;
 	u32 last_gc;		/* jiffies at most recent gc */
 	struct list_head head;	/* connections with the same filtering key */
+	struct list_head *gc_next; /* next entry to scan, or &head to restart */
 	unsigned int count;	/* length of list */
 	unsigned int last_gc_count; /* length of list at most recent gc */
 };
diff --git a/net/netfilter/nf_conncount.c b/net/netfilter/nf_conncount.c
index eca7a8d330ce..240885c3810d 100644
--- a/net/netfilter/nf_conncount.c
+++ b/net/netfilter/nf_conncount.c
@@ -36,6 +36,7 @@
 
 #define CONNCOUNT_GC_MAX_NODES		8
 #define CONNCOUNT_GC_MAX_COLLECT	64
+#define CONNCOUNT_GC_MAX_SCAN		(CONNCOUNT_GC_MAX_COLLECT * 2)
 #define MAX_KEYLEN			5
 
 /* we will save the tuples of all connections we care about */
@@ -92,12 +93,28 @@ static void conn_free(struct nf_conncount_list *list,
 {
 	lockdep_assert_held(&list->list_lock);
 
+	/* A duplicate lookup can remove the next entry between GC passes. */
+	if (list->gc_next == &conn->node)
+		list->gc_next = conn->node.next;
 	list->count--;
 	list_del(&conn->node);
 
 	kmem_cache_free(conncount_conn_cachep, conn);
 }
 
+/* Resume GC without changing the order of duplicate lookups. */
+static struct nf_conncount_tuple *gc_start(struct nf_conncount_list *list)
+{
+	struct list_head *next;
+
+	lockdep_assert_held(&list->list_lock);
+
+	next = list->gc_next;
+	if (next == &list->head)
+		next = list->head.next;
+	return list_entry(next, struct nf_conncount_tuple, node);
+}
+
 static const struct nf_conntrack_tuple_hash *
 find_or_evict(struct net *net, struct nf_conncount_list *list,
 	      struct nf_conncount_tuple *conn)
@@ -178,7 +195,9 @@ static int __nf_conncount_add(struct net *net,
 	struct nf_conn *ct = NULL;
 	struct nf_conn *found_ct;
 	unsigned int collect = 0;
+	unsigned int scanned = 0;
 	bool refcounted = false;
+	bool dedup = false;
 	int err = 0;
 
 	if (!get_ct_or_tuple_from_skb(net, skb, l3num, &ct, &tuple, &zone, &refcounted))
@@ -195,6 +214,11 @@ static int __nf_conncount_add(struct net *net,
 			goto out_put;
 		}
 
+		/* A duplicate may precede gc_next or lie beyond the GC
+		 * scan limit.
+		 */
+		dedup = true;
+		conn = list_first_entry(&list->head, typeof(*conn), node);
 		goto check_connections;
 	}
 
@@ -202,11 +226,13 @@ static int __nf_conncount_add(struct net *net,
 	    (list->count - list->last_gc_count) < CONNCOUNT_GC_MAX_COLLECT)
 		goto add_new_node;
 
+	conn = gc_start(list);
 check_connections:
-	/* check the saved connections */
-	list_for_each_entry_safe(conn, conn_n, &list->head, node) {
-		if (collect > CONNCOUNT_GC_MAX_COLLECT)
+	list_for_each_entry_safe_from(conn, conn_n, &list->head, node) {
+		if (collect > CONNCOUNT_GC_MAX_COLLECT ||
+		    (!dedup && scanned >= CONNCOUNT_GC_MAX_SCAN))
 			break;
+		scanned++;
 
 		found = find_or_evict(net, list, conn);
 		if (IS_ERR(found)) {
@@ -247,6 +273,8 @@ static int __nf_conncount_add(struct net *net,
 
 		nf_ct_put(found_ct);
 	}
+	if (!dedup)
+		list->gc_next = &conn->node;
 	list->last_gc = (u32)jiffies;
 	list->last_gc_count = list->count;
 
@@ -296,6 +324,7 @@ void nf_conncount_list_init(struct nf_conncount_list *list)
 {
 	spin_lock_init(&list->list_lock);
 	INIT_LIST_HEAD(&list->head);
+	list->gc_next = &list->head;
 	list->count = 0;
 	list->last_gc_count = 0;
 	list->last_gc = (u32)jiffies;
@@ -310,13 +339,20 @@ static bool __nf_conncount_gc_list(struct net *net,
 	struct nf_conncount_tuple *conn, *conn_n;
 	struct nf_conn *found_ct;
 	unsigned int collected = 0;
+	unsigned int scanned = 0;
 	bool ret = false;
 
 	/* don't bother if we just did GC */
 	if ((u32)jiffies == READ_ONCE(list->last_gc))
 		return false;
 
-	list_for_each_entry_safe(conn, conn_n, &list->head, node) {
+	conn = gc_start(list);
+	list_for_each_entry_safe_from(conn, conn_n, &list->head, node) {
+		if (collected > CONNCOUNT_GC_MAX_COLLECT ||
+		    scanned >= CONNCOUNT_GC_MAX_SCAN)
+			break;
+		scanned++;
+
 		found = find_or_evict(net, list, conn);
 		if (IS_ERR(found)) {
 			if (PTR_ERR(found) == -ENOENT)
@@ -337,9 +373,8 @@ static bool __nf_conncount_gc_list(struct net *net,
 		}
 
 		nf_ct_put(found_ct);
-		if (collected > CONNCOUNT_GC_MAX_COLLECT)
-			break;
 	}
+	list->gc_next = &conn->node;
 
 	if (!list->count)
 		ret = true;
-- 
2.56.0

