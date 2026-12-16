Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388413;
	b=Rg29l617JvR9HEagKqhPedeoTiTQOkZ56G26XqSrZCwLsxqrqB7usBL/avbsg+ryCXOz
	 Ro/4XBW2zqxxPMlMUVuupqCy2Hl1o8iI52mxy8ZftPZOXYTPKc4SFvA1xKmrFS3i0cbWL
	 NjvsjLv2McTpshZGuRZ1/eWPLhM48burN1ypT6bOfMaPb9faxj6zeywu+ftsJMxSPOxaX
	 5k5LnkWYk3fZ51rd4RfyXzQBjutv7ughanGfuQjcGgbd2Vn31/rJVUMM3m/g6/0CpnEzz
	 BdoRNwlpuf+CM4yJLgEShLf5MsLjrCM+eqNxLEjoU+7v9mPn+ojNcrk3sxhBG54niEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ee9O8JcVhRpS1CjKNXA8/+i+JenSe1VU8KCV/rmIqas=;
	b=XZuRqvAjc4T4CCxcxaEsYNadup7+4Teql4r4sKj9QW4sbqeSMbQN3p/el/68RFZJJ3KY
	 kX7u2C+7Ao6aNsC+0BT1QiT0H/gmBHXFawysqim5cZPLI6iAI6qLm+HvwlC9wonx4sqOf
	 D/WjO2P0keLcfW0YZhFUWXhoF8gvJputlPI8lHez88PbPbAeo7UwoyLbxWIa1i1JgKOqe
	 rDrEE0aUFOXseLySCbwzOudq1tQUhAp3mHp1yUCdxHbrEJn83X7V6NsK3s1+BvMe9xkeg
	 OruFqFU4D2pCNyUXTDvyLBd02d+ZPtDA6NQn1ALrLN7GRvW11AlAgCIWdO1bPbyq6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/EKEG+6";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42565606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42565606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/EKEG+6
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566b9e2899so85794966b.0
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388410; x=1797993210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ee9O8JcVhRpS1CjKNXA8/+i+JenSe1VU8KCV/rmIqas=;
        b=k/EKEG+6fwRh/S7GWVAB6kL07FNhTBQLe12hBWPnUB8/sdFR3z0lmBLiq95bELSN8I
         4D/1mD0ftOEtwphKhKxuxcCAEkr4wcyT587AyGFmZqSzF/RYNZouKfsiMVmmMiDHKaeX
         fF5TfnWxCgIh2324GNp2Z0vjSzBq8k4dy6U2+hwviMdnpw4nIhtlC4dHcPRgB5dzHWCC
         lEsG4tt66vmE5YCmJd6hiD5FPMTw99bxid96EjNCIWj/51t4JTZqksAWS3qs89RpngGm
         Vg807Wa/DE/0PHN8aLmfJS8zJvXpJ+xNd1dGYwPV1cEsIhY57EHYQGnGpH94XHVTi/11
         o5Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388410; x=1797993210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ee9O8JcVhRpS1CjKNXA8/+i+JenSe1VU8KCV/rmIqas=;
        b=OJW4Ee7edh4VP4in6lPuHbfbjc+RXmwGP/3NOIRG6rYuSuRdaACfw0Amyh6ljZN939
         6PFcTNcUYScNG02CFsWuhXpClm4eBzabufvMSDusN70XjlSc7gDGMD8OIw+zH7ZimPqU
         pUe/BUFwAGsFAE/gP8pq9yHnzohH5F3xXhomVDJ09TSyNLRETKLdlCtc2rNjYrkUxGl3
         kTIPbNbzWFXnI7Wcrcv0c+/797kPLuw/8ggsE/ez6KPAS2Icv7AmW2FsWe6rIMCqHOc+
         LxkWWK8X9IuzJckFyGfNl/o7xTjJw7CmxtO3e29IY6DRtZUDNS1bY0ETay/szAahiCb0
         w0YQ==
X-Gm-Message-State: AB4q+uHfcCdORYA29iVSWmeRz8+POZFQJzkbz3CJYSEAgsCEPZJ2jRjP
	e+DQh8aykz3GA4VVdGeYuM0XBbwadkFEfqKur8Aeso+yuxLYurUtJoj51A7NWuF1gj0=
X-Gm-Gg: AZFdTZcrHr/oXrClpVC3759wCN/eMlBeEGCCaWtLo8yQk8rJqx5CcOB/OmVbNiem8PY
	ZlwRGQqpiOIJeq87ynfpF5O3UIo5gR4hUDMcNz5DeRdscoWm8TdBr9jNAQMfMoq9+chKOIq1oiu
	haK2p/M8H8mFIfH39wT9d96twIWLYKzEm3xONcldHcE4GcDU+gDfm+aRSYhWHJsNG53bptU+rKg
	dOqSY1zNa0x/UrsCeP88V2PL6psOpP8K/GHVBwQNXk69k1Sqjm7+LstteImkxSv2TShir4P3ED2
	BGg49C6ZAGH7jnM9k1oO9EQCDRetyUUq6mvB5QoumN6S8BRssL6AZAx9dYisBSmj6B7ZAqR3ub6
	L+yVc5hvzgdQ7TxZl2owYe50U42TqBb7GlM1jTtafZYqa7zXatqek991EA/suCak1XDxrSfymS+
	5jNPaNuFspxwQ4brtc4Y0vN4E3/dpjdYDJF8qS0Gu8aijddVIxmNB2lEPQJRytsTnHO//MJ3wAI
	sNFhS6k4habDDosRu5p+GXC76VkI3m+L6n2cXe2SXidubKGS9kq21LAOsJs1TD4N85SIj1LjNie
	ZHziPdqK3fnmPGF6V8Yy057+puzN/62jmZSOj9koREP+tBkIWhveksUnSQRbQM+TOwEP+pUUs9D
	wHL7DRJdrDETEzubVm4qVZWekZcegK68BnxaUg6re9UBz9EUvQoB4erEBPzS2Sg==
X-Received: by 2002:a17:907:9412:b0:c56:6a18:1f25 with SMTP id a640c23a62f3a-c566e5229a2mr105405266b.21.1797388409352;
        Tue, 15 Dec 2026 18:33:29 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:29 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/6] cache: allocate and grow cache hash tables dynamically
Date: Wed, 16 Dec 2026 05:32:19 +0300
Message-ID: <20261216023224.49556-2-GermanAizek@yandex.ru>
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

Every struct cache (table_cache plus chain_cache, set_cache, obj_cache,
and ft_cache inside every struct table) previously allocated a fixed
8192-bucket hash table (64 KiB on 32-bit, 128 KiB on 64-bit) upfront in
cache_init(), even when the cache remained empty or held only a handful
of items.

Allocate the bucket array lazily on the first cache_add(), starting at
NFT_CACHE_HSIZE_INIT (32 buckets) and doubling up to NFT_CACHE_HSIZE
(8192) when the item count reaches the current bucket count. Store the
full djb_hash() in struct cache_item so rehashing walks cache->list
without type-specific callbacks.

Measured on OpenWrt 24.10.5 (mipsel_24kc, musl):
- nft list ruleset peak RSS: 2304 KiB -> 1920 KiB (-384 KiB)
- nft -c -f (router ruleset) peak RSS: 2560 KiB -> 1792 KiB (-768 KiB)
- nft -c -f (4-table ruleset) peak RSS: 4480 KiB -> 3328 KiB (-1152 KiB)
- nft monitor idle RSS / RssAnon: 2392 / 620 KiB -> 2012 / 272 KiB

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 include/cache.h |  6 +++-
 src/cache.c     | 88 +++++++++++++++++++++++++++++++++++++++++--------
 2 files changed, 79 insertions(+), 15 deletions(-)

diff --git a/include/cache.h b/include/cache.h
index c969534f..97b561e5 100644
--- a/include/cache.h
+++ b/include/cache.h
@@ -47,7 +47,8 @@ struct nft_filter_obj {
 	const char	*set;
 };
 
-#define NFT_CACHE_HSIZE	8192
+#define NFT_CACHE_HSIZE_INIT	32
+#define NFT_CACHE_HSIZE		8192
 
 struct nft_cache_filter {
 	struct {
@@ -114,11 +115,14 @@ struct set *set_cache_find(const struct table *table, const char *name);
 struct cache {
 	struct list_head	*ht;
 	struct list_head	list;
+	uint32_t		hsize;
+	uint32_t		count;
 };
 
 struct cache_item {
 	struct list_head	hlist;
 	struct list_head	list;
+	uint32_t		hash;
 };
 
 void cache_init(struct cache *cache);
diff --git a/src/cache.c b/src/cache.c
index 3fb952eb..28d8dd5c 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -571,7 +571,10 @@ struct table *table_cache_find(const struct cache *cache,
 
 	assert(name);
 
-	hash = djb_hash(name) % NFT_CACHE_HSIZE;
+	if (!cache->ht)
+		return NULL;
+
+	hash = djb_hash(name) & (cache->hsize - 1);
 	list_for_each_entry(table, &cache->ht[hash], cache.hlist) {
 		if (table->handle.family == family &&
 		    !strcmp(table->handle.table.name, name))
@@ -687,7 +690,10 @@ struct chain *chain_cache_find(const struct table *table, const char *name)
 
 	assert(name);
 
-	hash = djb_hash(name) % NFT_CACHE_HSIZE;
+	if (!table->chain_cache.ht)
+		return NULL;
+
+	hash = djb_hash(name) & (table->chain_cache.hsize - 1);
 	list_for_each_entry(chain, &table->chain_cache.ht[hash], cache.hlist) {
 		if (!strcmp(chain->handle.chain.name, name))
 			return chain;
@@ -851,7 +857,10 @@ struct set *set_cache_find(const struct table *table, const char *name)
 
 	assert(name);
 
-	hash = djb_hash(name) % NFT_CACHE_HSIZE;
+	if (!table->set_cache.ht)
+		return NULL;
+
+	hash = djb_hash(name) & (table->set_cache.hsize - 1);
 	list_for_each_entry(set, &table->set_cache.ht[hash], cache.hlist) {
 		if (!strcmp(set->handle.set.name, name))
 			return set;
@@ -962,7 +971,10 @@ struct obj *obj_cache_find(const struct table *table, const char *name,
 
 	assert(name);
 
-	hash = djb_hash(name) % NFT_CACHE_HSIZE;
+	if (!table->obj_cache.ht)
+		return NULL;
+
+	hash = djb_hash(name) & (table->obj_cache.hsize - 1);
 	list_for_each_entry(obj, &table->obj_cache.ht[hash], cache.hlist) {
 		if (!strcmp(obj->handle.obj.name, name) &&
 		    obj->type == obj_type)
@@ -1063,7 +1075,10 @@ struct flowtable *ft_cache_find(const struct table *table, const char *name)
 
 	assert(name);
 
-	hash = djb_hash(name) % NFT_CACHE_HSIZE;
+	if (!table->ft_cache.ht)
+		return NULL;
+
+	hash = djb_hash(name) & (table->ft_cache.hsize - 1);
 	list_for_each_entry(ft, &table->ft_cache.ht[hash], cache.hlist) {
 		if (!strcmp(ft->handle.flowtable.name, name))
 			return ft;
@@ -1373,12 +1388,9 @@ void nft_cache_release(struct nft_cache *cache)
 
 void cache_init(struct cache *cache)
 {
-	int i;
-
-	cache->ht = xmalloc(sizeof(struct list_head) * NFT_CACHE_HSIZE);
-	for (i = 0; i < NFT_CACHE_HSIZE; i++)
-		init_list_head(&cache->ht[i]);
-
+	cache->ht = NULL;
+	cache->hsize = 0;
+	cache->count = 0;
 	init_list_head(&cache->list);
 }
 
@@ -1387,12 +1399,60 @@ void cache_free(struct cache *cache)
 	free(cache->ht);
 }
 
+static struct list_head *cache_ht_alloc(uint32_t hsize)
+{
+	struct list_head *ht;
+	uint32_t i;
+
+	ht = xmalloc(sizeof(struct list_head) * hsize);
+	for (i = 0; i < hsize; i++)
+		init_list_head(&ht[i]);
+
+	return ht;
+}
+
+static void cache_rehash(struct cache *cache, uint32_t new_hsize)
+{
+	struct list_head *new_ht = cache_ht_alloc(new_hsize);
+	struct cache_item *item;
+	uint32_t mask = new_hsize - 1;
+
+	list_for_each_entry(item, &cache->list, list) {
+		list_del(&item->hlist);
+		list_add_tail(&item->hlist, &new_ht[item->hash & mask]);
+	}
+
+	free(cache->ht);
+	cache->ht = new_ht;
+	cache->hsize = new_hsize;
+}
+
+static uint32_t cache_count_items(const struct cache *cache)
+{
+	const struct cache_item *item;
+	uint32_t count = 0;
+
+	list_for_each_entry(item, &cache->list, list)
+		count++;
+
+	return count;
+}
+
 void cache_add(struct cache_item *item, struct cache *cache, const char *name)
 {
-	uint32_t hash;
+	if (!cache->ht) {
+		cache->hsize = NFT_CACHE_HSIZE_INIT;
+		cache->ht = cache_ht_alloc(cache->hsize);
+	} else if (cache->count >= cache->hsize &&
+		   cache->hsize < NFT_CACHE_HSIZE) {
+		cache->count = cache_count_items(cache);
+		if (cache->count >= cache->hsize)
+			cache_rehash(cache, cache->hsize * 2);
+	}
 
-	hash = djb_hash(name) % NFT_CACHE_HSIZE;
-	list_add_tail(&item->hlist, &cache->ht[hash]);
+	item->hash = djb_hash(name);
+	cache->count++;
+	list_add_tail(&item->hlist, &cache->ht[item->hash & (cache->hsize - 1)]);
 	list_add_tail(&item->list, &cache->list);
 }
 
-- 
2.55.0

