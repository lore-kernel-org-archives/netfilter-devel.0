Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388421;
	b=eGB/Sv2RVEpW5KUMEmUBM6qEH6tZUPP2t7BhCe3z/ueZhxgiLaf/zjWoJuw+4UWwxW5m
	 JA78tGOvtFZAY5BeNkNwLSC5wHPznv04wKq8xvYD0dVYMgXRtUZ4alhsn+UVgP+D828XH
	 gC+oPnLbs9irk8BtdtvuxqqPBjzXnurP5mqZKbT6tSx23sh9EUcHbgHpMSCnYY26W1xzM
	 Zk6o9fMel90XUHpDyxqCEnju9WhZVAEaxpylJFI5km7NeHoVmuSxs/MbHsSVm19M2yA5U
	 Grx766m9FjMrApzVb5FeWtAfPdbxh/PRnqGCgIuWdx4p91w4isO/dsO5lFRvakyfqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UYNJMmcGbY2Zi4TCQ4OeBECYyJlCTg7taBVwpHoAExM=;
	b=1o3XU1MlRbdEJ51RttcK0DZ6L4NSUE9zEUBMIVLsQIK1SGer7TrkencBnD0i/5SXurSY
	 KjULFxrFLpuxtz7ecc+n0tistBPOLJPyfb4CJjq4vwNJl6lj0Ft1mjLUD8FnhDWKAgtXq
	 yGeAC5Pfi+gQCeRsgq3+WoY3cuItvAB2iAILBFqVagNNeIFVC9XDL8BGEQvrZvwZjAiCu
	 XkqIA+Uvz+4F2K/Wh3EpcPRS03q/uTlKJ8SnszF11H8QWI8YGp6PsuQd3ShuMxvklBdZf
	 7fDV48jaU2NORVy0tQeK3FzNgtdO+CPM0DpkPvOXnk+IwShu2izwXsMa1RUAOv0zOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUVY0cu2;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9496F606A69B
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9496F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUVY0cu2
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so239849666b.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388410; x=1797993210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYNJMmcGbY2Zi4TCQ4OeBECYyJlCTg7taBVwpHoAExM=;
        b=WUVY0cu2QzFQ206MMU7tRLDQq8/te/YWkhpeA1HIyXbchI2327zuwMFfkZWJzMATow
         qO2Dl7EuHqTUQrtIrUUahE195Ptfc+FnUyscY0uLxdIyKpFmQYjXL9MhS22OFTB41MLA
         TwdBIZWqZlIvmcdQZQpCaGU68cBae468x6MXuxRCpiBEpWlTrG7rOcb0P5nqQgnaOBvl
         cpMCd5x+ZhkGCsEbrsl5g7obASYUt1DmxYie/E1gP38ceNjkglsLV5M0DqyQdujuT4gq
         zCFsp6AMOGoFYWxowZ08UiRE8an/SYg4dZFKALvMv7WSLxiw4G9g4f4rHjUdxpddI4Yi
         v0tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388410; x=1797993210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UYNJMmcGbY2Zi4TCQ4OeBECYyJlCTg7taBVwpHoAExM=;
        b=KxXlQVorKOzPOLQ3NvBtub9bQo28WW+uX42HGlZnQvIdZDAAEfX0usJ5ZpYDx+0+Bi
         XVxthQOOLwZ/B52OctpFuNE7S2N65Hv8TEugMdEQhODjnmYI2IWGo37thQcPMq8Izjed
         u7Tf43l3/on+Tq+xTQntsdmlGUBBpQxIvGJromDfNC9ASbAEr0uFyKt9dRtGvJ7LIOLw
         qN2Lso9rUFQ57eSURJHKG8otFY5DJtKhfd2BemNBij4o8n853NbuFGoFSLQ+9T6Oepv3
         iovWw5zdA/GVpxxHgTFaHICdJKuPv/r1Z/HrXeSnyztCVCNyPuogrF8DW2WMRn3dD74f
         0Z5Q==
X-Gm-Message-State: AB4q+uEx5PT6NNLwIFnKckSqwWbchmT/sgxRcJGYJYGykRRKgxaiWGJU
	a2lYxEXsib7jSLdpRIF8fE/gLZbuIW0XOmoaw5P9ebDTcLKvRW5a05SlmMTu8tqzGBg=
X-Gm-Gg: AZFdTZcDBfl3o+6rdKQMp5YbLXuHLci0+Eie0thOd2EMuZ2KdWb4quptncpW4xq2AIl
	qVRr3zjDT10Gdd5e5tBtbfz9gHUcywv2jQ50xzpnMf1QeN7MOKYg60mcKm/vhxy3mQrUExyXhBp
	HeKd2ZIunPYxOn4z7/PrFdfXWCW+HYWyi1o2NQ15fG+ZFQVilu/659yiixy7beTMG6jmPb0WmVN
	UwS/2MCsplLWf7XEE+8vc1TAehhCKrMeBLsx7l4wojjhTPFlhyI1c/DmCL0QSsDmSq5SAyMHoPV
	PQ1nIR0uPJTDTO8xrSKKb9Xl5XTWLSWpN9XuMzoUMSD9owD6H+IVlCZKWljmpmB3Q+AYDpIGUrc
	QrelQGZZ6kex/TmY1XOj7qjEfQCWxYsPtXRMiFgqHfKFtNytAU0IeaFyMDSSUrM1ex1yDkv0Rbz
	YMaW0tGLDrkfv5rJmJjqnNrRw5dgyRbeyJW27KwzbfVZcH3PJbQn4bKj+ZBlz5qSuggzfpxkTtt
	rTRJ4OiL7B28UbOH8RZcWFr3N6869SAUVKFdOi8SWE/a9SbK8p8hagvDBI4m1AYbXJX2vKXDNA4
	vfFhGH6R5JMdF0i7TtoYl9YhlBL3i9EEEc7dzTDgVnddUwTt7QP1IieXiFVj8kn8VDey7cZMs8n
	UPMK0MgqqDHgNx/O3G9qom6pvXxbor20iUcF4co4u8/b5bBAlc6IgRVFrIm4stbuBgjQLCjLWQb
	oo/vozX+k=
X-Received: by 2002:a17:907:d20:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c566e44008bmr119142666b.22.1797388409897;
        Tue, 15 Dec 2026 18:33:29 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:29 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 2/6] cache: reuse dynamic struct cache for nft_cache_filter objects
Date: Wed, 16 Dec 2026 05:32:20 +0300
Message-ID: <20261216023224.49556-3-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216023224.49556-1-GermanAizek@yandex.ru>
References: <20261216023224.49556-1-GermanAizek@yandex.ru>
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

struct nft_cache_filter embedded a fixed obj[NFT_CACHE_HSIZE] array of
8192 list_head entries (64 KiB on 32-bit, 128 KiB on 64-bit), allocated
and zero-initialized on every nft_evaluate() call and placed on the
stack in implicit_chain_cache(), even though filter->obj is only used
by flush set/map/meter commands.

Replace the fixed array with struct cache so filter->obj allocates no
hash buckets unless cache_filter_add() is actually called, and grows
dynamically from NFT_CACHE_HSIZE_INIT on demand. This shrinks struct
nft_cache_filter from 64 KiB (128 KiB on 64-bit) to ~60 bytes.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 include/cache.h | 44 +++++++++++++++++++++-----------------------
 src/cache.c     | 27 ++++++++++++---------------
 2 files changed, 33 insertions(+), 38 deletions(-)

diff --git a/include/cache.h b/include/cache.h
index 97b561e5..d51f1160 100644
--- a/include/cache.h
+++ b/include/cache.h
@@ -40,16 +40,29 @@ enum cache_level_flags {
 	NFT_CACHE_FLUSHED	= (1 << 31),
 };
 
-struct nft_filter_obj {
-	struct list_head list;
-	uint32_t	family;
-	const char	*table;
-	const char	*set;
-};
-
 #define NFT_CACHE_HSIZE_INIT	32
 #define NFT_CACHE_HSIZE		8192
 
+struct cache {
+	struct list_head	*ht;
+	struct list_head	list;
+	uint32_t		hsize;
+	uint32_t		count;
+};
+
+struct cache_item {
+	struct list_head	hlist;
+	struct list_head	list;
+	uint32_t		hash;
+};
+
+struct nft_filter_obj {
+	struct cache_item	cache;
+	uint32_t		family;
+	const char		*table;
+	const char		*set;
+};
+
 struct nft_cache_filter {
 	struct {
 		uint32_t	family;
@@ -62,9 +75,7 @@ struct nft_cache_filter {
 		uint64_t	rule_handle;
 	} list;
 
-	struct {
-		struct list_head head;
-	} obj[NFT_CACHE_HSIZE];
+	struct cache		obj;
 
 	struct {
 		bool		obj;
@@ -112,19 +123,6 @@ void set_cache_add(struct set *set, struct table *table);
 void set_cache_del(struct set *set);
 struct set *set_cache_find(const struct table *table, const char *name);
 
-struct cache {
-	struct list_head	*ht;
-	struct list_head	list;
-	uint32_t		hsize;
-	uint32_t		count;
-};
-
-struct cache_item {
-	struct list_head	hlist;
-	struct list_head	list;
-	uint32_t		hash;
-};
-
 void cache_init(struct cache *cache);
 void cache_free(struct cache *cache);
 void cache_add(struct cache_item *item, struct cache *cache, const char *name);
diff --git a/src/cache.c b/src/cache.c
index 28d8dd5c..fccd22a6 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -102,26 +102,22 @@ static unsigned int evaluate_cache_get(struct cmd *cmd, unsigned int flags)
 struct nft_cache_filter *nft_cache_filter_init(void)
 {
 	struct nft_cache_filter *filter;
-	int i;
 
 	filter = xzalloc(sizeof(struct nft_cache_filter));
-	memset(&filter->list, 0, sizeof(filter->list));
-	for (i = 0; i < NFT_CACHE_HSIZE; i++)
-		init_list_head(&filter->obj[i].head);
+	cache_init(&filter->obj);
 
 	return filter;
 }
 
 void nft_cache_filter_fini(struct nft_cache_filter *filter)
 {
-	int i;
-
-	for (i = 0; i < NFT_CACHE_HSIZE; i++) {
-		struct nft_filter_obj *obj, *next;
+	struct nft_filter_obj *obj, *next;
 
-		list_for_each_entry_safe(obj, next, &filter->obj[i].head, list)
-			free(obj);
+	list_for_each_entry_safe(obj, next, &filter->obj.list, cache.list) {
+		cache_del(&obj->cache);
+		free(obj);
 	}
+	cache_free(&filter->obj);
 	free(filter);
 }
 
@@ -129,15 +125,13 @@ static void cache_filter_add(struct nft_cache_filter *filter,
 			     const struct cmd *cmd)
 {
 	struct nft_filter_obj *obj;
-	uint32_t hash;
 
 	obj = xmalloc(sizeof(struct nft_filter_obj));
 	obj->family = cmd->handle.family;
 	obj->table = cmd->handle.table.name;
 	obj->set = cmd->handle.set.name;
 
-	hash = djb_hash(cmd->handle.set.name) % NFT_CACHE_HSIZE;
-	list_add_tail(&obj->list, &filter->obj[hash].head);
+	cache_add(&obj->cache, &filter->obj, cmd->handle.set.name);
 }
 
 static bool cache_filter_find(const struct nft_cache_filter *filter,
@@ -146,9 +140,12 @@ static bool cache_filter_find(const struct nft_cache_filter *filter,
 	struct nft_filter_obj *obj;
 	uint32_t hash;
 
-	hash = djb_hash(handle->set.name) % NFT_CACHE_HSIZE;
+	if (!filter->obj.ht)
+		return false;
+
+	hash = djb_hash(handle->set.name) & (filter->obj.hsize - 1);
 
-	list_for_each_entry(obj, &filter->obj[hash].head, list) {
+	list_for_each_entry(obj, &filter->obj.ht[hash], cache.hlist) {
 		if (obj->family == handle->family &&
 		    !strcmp(obj->table, handle->table.name) &&
 		    !strcmp(obj->set, handle->set.name))
-- 
2.55.0

