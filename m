Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458188;
	b=UYR0crfq8YM7acIxylwpoM0yqMZtvvnSQMYYhWc1piFrj0nFoT6S3sG2QaQ5seP4M8tZ
	 hhYm7oExW4qEaf+ox6GFKiUwdPLjUjioRirxfxDy7aK4AUIlLVtIG05TIW9HSF77CLUj0
	 mQLPfmEhCb96Wi1UNCH/y+6h3LR9yWvdPq/d4HBeB44EVncCG4WVGIH42j9o9mBPRY+YP
	 eQ5bTWHLMbD/NwWdeH0hrax8lW5aZvOobtEpvYotJEs7s1cPalkN20VBTwDdrB/LhPd7r
	 8iUlvDVv5DHoibxQOcXjKOlkRWuhyzYNToPEQXeXpmMvSA9Xdb/gYI4+8bDlaB4R53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458188;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=MNMEDWagWMl8D2k5yY+XVRGEQfyM+MUf9FjqEbS9bAI=;
	b=dtLOBYXiDor49J1UmaqQlkZS6ly5Vg6JuawzbyfAEaHTCg/HUyKoYhLMptnn7/BdMeFX
	 1yrw6VFTObMELx4dvx3uxn/zmOrGt/BTPblA0Pg6Lx2PXU3CDxDCGrwMXAk9QGtnQZKqD
	 +V23EJwtWApZFy5pj/fbHg0MXIe17DleWjp2KH8aRVN1zxCqPI2GDkSMBF4FgYyTl044L
	 hRQCKYg+1kn684G1iqhnKUAEShSQl8Xa95Fqk7mBDNF0UOqh1qNlucFxGGvkUn2H+w+hq
	 OtSIIFG4Myw89YskQIAjyAnZ2Vk/mQa20cwwAfOSy43evxUH2vBpA9i/hgIiIy04ZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=U8JF3OE+;
	arc=none smtp.remote-ip=57.103.90.214
Received: from outbound.ci.icloud.com (ci-2006i-snip4-3.eps.apple.com [57.103.90.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ABE606A687
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 11:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2ABE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=U8JF3OE+
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id 212341800786;
	Mon, 28 Dec 2026 11:43:04 +0000 (UTC)
X-ICL-RepId: 01a2bc76-11a5-7c45-bb01-65b151a36ff0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798458185; x=1829994185; bh=MNMEDWagWMl8D2k5yY+XVRGEQfyM+MUf9FjqEbS9bAI=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=U8JF3OE+pEGkWfBznPWFXBFVzHQFAHSf2USiwKs9fooSBCtiAsorw0eThnQ63kBgjYs0AeoIIT8Sl2HxUUe+2KU8nlq6STsEtuYDRwEIjEMNMT0xfTzht5oK/Ta4y9GOak+sanv5kcSHx4j9Rzmv5F+Vd2tAgWoXkrO87VQoeoXsz3jKYcYNAzyHkkLGqy58PwnTspx0eD/dVJ8Zf5A1zG9wJSd2ppgPdYjzwB5uu2zzQBiSkrqY5kNwzdytDrekNuqRkVTAokLxPlPrTNaGZ9bcLEjB0FTYT3rKGzYz0WaxbAGz+G6ei2kgEkuKJs5WNPGuQ1HjuS2DhfSHhg/gFg==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id 6A65E18001E6;
	Mon, 28 Dec 2026 11:43:00 +0000 (UTC)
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
Subject: [PATCH nf-next v2 3/4] netfilter: nf_conncount: size the slot array by CPU count
Date: Mon, 28 Dec 2026 14:42:30 +0300
Message-ID: <20261228114231.35807-4-deliran@verdict.gg>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfXw0GgG7pBTu9R
 LIZv0LYV5BIpYyzC8ZEugCRgjg/S2vVvlLmU015KbvhleNumNPF+VN+KAh4WgjGQdj2cYzH1PFX
 Cqn+0IBXyF+URQw+K0yHS2Hu2Bqbf0C0KzEsubcfq2V2SlDrnzbjBDbU/k48lZteu0iJGPpipmZ
 80lttHJlhot0XRM2xxuPeq9JILN4bMru2qvclUTr+A16j3YPpoq2y0b04sEXK8X/gI+nlIjtNER
 dcTB5auxa3mmuDz/GZYz3X8inOPefcp19SvRgOlYL+taDXSHqth7FQI3DoDGOKOp7RJfsCBJXYj
 ZeA8rbRhHSaUgTBP86ursQSU5Ki0DSZUthqWrZQp288IYxPpDGqpmRmaBXr/K4=
X-Proofpoint-GUID: if7fdduvjWt3JUtmk7OxyJ9ZbSqYtpkt
X-Authority-Info-Out: v=2.4 cv=UfrE26SN c=1 sm=1 tr=0 ts=6b324b48
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=xMDwETJtoVPTnyRVXtnQ:22 a=VwQbUJbxAAAA:8
 a=o7nlkRZ15rAJ-2Iw0L8A:9
X-Proofpoint-ORIG-GUID: if7fdduvjWt3JUtmk7OxyJ9ZbSqYtpkt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX2+ydxIVfh6o/
 bxKX2WZ9OHaOutDWP92y1LXoXGnoD6rv5R9+asih8bu8oakEbxqmX37CnVNyBzHud9lbbKgY9MG
 gdxmrsJZzVg6+Zk39qykz4Zfsp59R/o=
X-JNJ: AAAAAAABUXn6NJG2fKDpUma/rJvU+g1FU17C14vz5tfsrcAfMEAee6QkglvhlOfdOcwPl2
 LTbLE45jD14GbyKx6id/APfcPMqEAo2ysHOLL3w4L/DLRf4aUd54tYe4fx1HcCOLipCsrq
 o7wm50vdLo1aOhkqyV3ADgRteV7+F5LsGc++mSdI9QZPM15DIsz+E5XrIdWBDP6IvvntHX
 NtQVV+mlc4e1y5nb+yGlqQyfrjU73CK54I/nOxEMfR4kSP0Be+3UZPRZcvjJ8e9h3Lga+T
 NZWYPTylj74PZOUR+uWYuRG2Mm7irVy+O/XgzSNVThwfty0L1AIwzMQr/QPbMtWqOgTlf5
 spWVAmcZpSmNvqn06Rgp+BS/NlctnVi8JZTlqNFHQ7n3XGv50A9mC05lrmoEszYdhW24aB
 RnOgaSINVxHfr1wB24l57FYI0cZIAO7KtiFCHPPhq00TeEcGzQhDXEsHXoEDXOuzlayyqf
 di+16pbPOoQ2EEtdsX9mbh6EWBaLKcRr0L8l81sFgOwX2zQ+QOLg1tKaoUAliawV09LkLo
 IvTT3kbfw9x7KstSMqVPl3xbcvvbLoHAr73fIq/ch7aNdxjZbIp/YClCXE4+wrpWBRdNI0
 iOWne5L01p/ZZKrBekgCGGM0qDkSfWxAUcem696m+c22hEx0xCZo0iGeYIwjdakRdlysro
 nRVlJWTVcZRmHKHRWHvCRvvpdoz/q7iSGsamVCTGB14fzAet5SEDPhjB6Gr2tmS9r89i+w
 7JkJgJo8DN6nlfWPpFljdiXGnhiKZCdz+PFY21Tw8hF6VWQMZOmt/YVrAGY7PQ7+zI93xp
 Cp/q0Rg3HdKMuCgwOBtDnkAD68fayYATrreMxCO1Q51YCA4aKSWU275zgeuWvq0lkgWWf0
 raOC+As5MLONvNOwyrEyjheHbekmafULmBpQZzkskSpW3rYm1BfhJTPg1s3TRlpzHyxsV+
 bqQbZVBaJgZWpV+I7JCGMuoHSbUwsdOwrmj89rkMi9M=

Keys that hash to the same slot share an rbtree and a lock for
insertion and removal. With a fixed 256 slots, unrelated keys are
more likely to contend for the same lock as the CPU count grows.

Allocate 16 slots per possible CPU, rounded up to a power of two.
Keep the existing minimum of 256 slots and cap the array at 8192
to bound the memory cost per instance. Use possible CPUs to account
for CPUs brought online later.

Allocate the roots as a flexible array and size the pending GC
bitmap accordingly.

Suggested-by: Florian Westphal <fw@strlen.de>
Link: https://lore.kernel.org/netfilter-devel/20260413123712.42993-1-deliran@verdict.gg/
Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 net/netfilter/nf_conncount.c | 44 +++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/net/netfilter/nf_conncount.c b/net/netfilter/nf_conncount.c
index b8c232c3c9bd..28dd9dd690cf 100644
--- a/net/netfilter/nf_conncount.c
+++ b/net/netfilter/nf_conncount.c
@@ -12,6 +12,7 @@
  *   (C) CC Computer Consultants GmbH, 2007
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bitmap.h>
 #include <linux/in.h>
 #include <linux/in6.h>
 #include <linux/ip.h>
@@ -32,7 +33,8 @@
 #include <net/netfilter/nf_conntrack_tuple.h>
 #include <net/netfilter/nf_conntrack_zones.h>
 
-#define CONNCOUNT_SLOTS		256U
+#define CONNCOUNT_SLOTS_MIN		256U
+#define CONNCOUNT_SLOTS_MAX		8192U
 
 #define CONNCOUNT_GC_MAX_NODES		8
 #define CONNCOUNT_GC_MAX_COLLECT	64
@@ -64,13 +66,15 @@ struct nf_conncount_root {
 struct nf_conncount_data {
 	unsigned int keylen;
 	u32 initval;
-	struct nf_conncount_root root[CONNCOUNT_SLOTS];
 	struct net *net;
 	struct work_struct gc_work;
-	unsigned long pending_trees[BITS_TO_LONGS(CONNCOUNT_SLOTS)];
+	unsigned long *pending_trees;
 	unsigned int gc_tree;
+	unsigned int nr_slots;
+	struct nf_conncount_root root[] __counted_by(nr_slots);
 };
 
+static unsigned int conncount_slots __read_mostly;
 static struct kmem_cache *conncount_rb_cachep __read_mostly;
 static struct kmem_cache *conncount_conn_cachep __read_mostly;
 
@@ -583,7 +587,7 @@ count_tree(struct net *net,
 	unsigned int hash;
 	int ret;
 
-	hash = jhash2(key, data->keylen, data->initval) % CONNCOUNT_SLOTS;
+	hash = jhash2(key, data->keylen, data->initval) & (data->nr_slots - 1);
 	root = &data->root[hash];
 
 	rbconn = find_tree_node(root, data, key);
@@ -643,9 +647,10 @@ static void tree_gc_worker(struct work_struct *work)
 	struct rb_node *node;
 
 	if (data->gc_tree == 0)
-		data->gc_tree = find_first_bit(data->pending_trees, CONNCOUNT_SLOTS);
+		data->gc_tree = find_first_bit(data->pending_trees,
+					       data->nr_slots);
 
-	tree = data->gc_tree % CONNCOUNT_SLOTS;
+	tree = data->gc_tree & (data->nr_slots - 1);
 	root = &data->root[tree];
 
 	spin_lock_bh(&root->lock);
@@ -688,10 +693,11 @@ static void tree_gc_worker(struct work_struct *work)
 	tree_nodes_free(root, gc_nodes, gc_count);
 	clear_bit(tree, data->pending_trees);
 
-	next_tree = (tree + 1) % CONNCOUNT_SLOTS;
-	next_tree = find_next_bit(data->pending_trees, CONNCOUNT_SLOTS, next_tree);
+	next_tree = (tree + 1) & (data->nr_slots - 1);
+	next_tree = find_next_bit(data->pending_trees, data->nr_slots,
+				  next_tree);
 
-	if (next_tree < CONNCOUNT_SLOTS) {
+	if (next_tree < data->nr_slots) {
 		data->gc_tree = next_tree;
 		schedule_work(work);
 	} else {
@@ -726,18 +732,25 @@ static void nf_conncount_root_init(struct nf_conncount_root *r)
 struct nf_conncount_data *nf_conncount_init(struct net *net, unsigned int keylen)
 {
 	struct nf_conncount_data *data;
-	int i;
+	unsigned int i;
 
 	if (keylen % sizeof(u32) ||
 	    keylen / sizeof(u32) > MAX_KEYLEN ||
 	    keylen == 0)
 		return ERR_PTR(-EINVAL);
 
-	data = kvzalloc_obj(*data, GFP_KERNEL_ACCOUNT);
+	data = kvzalloc_flex(*data, root, conncount_slots, GFP_KERNEL_ACCOUNT);
 	if (!data)
 		return ERR_PTR(-ENOMEM);
 
-	for (i = 0; i < ARRAY_SIZE(data->root); ++i)
+	data->nr_slots = conncount_slots;
+	data->pending_trees = bitmap_zalloc(data->nr_slots, GFP_KERNEL_ACCOUNT);
+	if (!data->pending_trees) {
+		kvfree(data);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	for (i = 0; i < data->nr_slots; ++i)
 		nf_conncount_root_init(&data->root[i]);
 
 	data->keylen = keylen / sizeof(u32);
@@ -780,15 +793,20 @@ void nf_conncount_destroy(struct net *net, struct nf_conncount_data *data)
 
 	disable_work_sync(&data->gc_work);
 
-	for (i = 0; i < ARRAY_SIZE(data->root); ++i)
+	for (i = 0; i < data->nr_slots; ++i)
 		destroy_tree(&data->root[i]);
 
+	bitmap_free(data->pending_trees);
 	kvfree(data);
 }
 EXPORT_SYMBOL_GPL(nf_conncount_destroy);
 
 static int __init nf_conncount_modinit(void)
 {
+	/* The slot mask requires a power-of-two array size. */
+	conncount_slots = clamp(roundup_pow_of_two(num_possible_cpus() * 16),
+				CONNCOUNT_SLOTS_MIN, CONNCOUNT_SLOTS_MAX);
+
 	conncount_conn_cachep = KMEM_CACHE(nf_conncount_tuple, 0);
 	if (!conncount_conn_cachep)
 		return -ENOMEM;
-- 
2.56.0

