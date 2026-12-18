Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561488;
	b=CAvjGI+MxatjCLdJ00Z7D0HkGlfQ54l2RQxy1Yy/p0XiOd6JpapOliKg8jzNz9U7g6xF
	 4VV93etVFlfMFeUhqAJluolX/vU+TXhyc6jye8t8tBONLRYq+D0asW11jH432EpE8BGga
	 JHpp3PXvemu2qWlcy0oiktsU/Th28zJ7t+RAgad7+5uz/Rp8DNexH/uCYTRyUyV8ipo7x
	 sBvSkdQJB8trrhn9uGqCkWzoc5oCd5LO/LhRtHD1FAcez1RWZQUF8045l+a2L/7TodeUQ
	 o4rw05yKysHFjqv+aPUSRrbNRcxmR4G72LxkQpYUgsF3/vdW/e1BlD6rziBmanOmUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UI0Ub9inr81qgG1Tg+jTxDHjMA1BzCtzd14j2UHoDQI=;
	b=Re2RcS6mO+VRC1KtKl0rrlTZW8sFRp0RX6vncX96Y0IMSgX/AUdPbqQ6lAa1hA0vxYWS
	 4HPtQW5/gc8ZE28iQFbHfOkPIhIuw00/aA9tMvt4r3ss4fm9K12iexITO3lfEUcXgTPGl
	 96TfleD2Q9aKDJ/vY1IKwor6ZFasldCL7ybsbCR88lc6PpnqaA2OACYeKRCna6f8YnG9d
	 CiMsDYsyfS1UCFIqB5K0XZBmggbfbFq/QrCfGUoyc15QEq2vfWOdfetsNeN8vWSZkVMmU
	 RGR1KscuYfwlCEPD4hJGd5ugWkNZD7G/y50mGCufvZaTsXblXASSzjVRx5fxZhYrmmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUGlkRXO;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C01606A31D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUGlkRXO
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso181782eec.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561487; x=1798166287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UI0Ub9inr81qgG1Tg+jTxDHjMA1BzCtzd14j2UHoDQI=;
        b=ZUGlkRXOzjzA+q/jbyVMb+4zTAJx8IQAambuPKJIkUkk8VL7qHlt8ZlktlshTLtg+L
         16cMiB6ZJ+ELLXnmbH9HANQlUv3cKoTrqme6rcYCcYKEVbBSxXQ5lMLEYVoNsCS7ZdmO
         3J7LJ/K3+UiR0rYtg0w1YsYREGjXQOnYkQj6jFTwMbNNX+UVdq5jg8QLrZJVagjfjSJg
         krH/lInKLOE1U9Zl73sKH65zSR9lrXAPdSuiHGT9gcG3puPgiAo4tq4nYFNDkstYMddu
         9h+F5Hr6FdrOXYZ3DVB2Iogq5tnWvceHVSPHCPvBTXb8EXw49zO5a01gKAEKvNc5W2EU
         3IHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561487; x=1798166287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UI0Ub9inr81qgG1Tg+jTxDHjMA1BzCtzd14j2UHoDQI=;
        b=uMjtaGFpIDE0Ells2Zr004aCI4+2G3zwcWRFeE9G6g+VZSICL5CIrh3DNrLoL40mul
         R3uDHIDiP4I3iddz9SZRXpw0pZFvpAvnXMAPVbiNF0zC3UFekzXQM7qv3Y6kMyxEezn+
         dUUefN0hpxyDAHQg4aF7hShrKHhBYlxIUKmotqWfEwskpAOyfuVhYBZgG+GT9M2aC00i
         DgcwM1V1uzkSBORT8LnwWAMCyE5WhRMQ3dK7u5eaIuKw6rA98K3l3XEeWz+0GrIMiXhP
         7xo1s7n8kdlLVxvXSNutfOiStLPYPIjlm86Vr951qzxO8hb1nrbcYV8g+Jm/kNletYwT
         BQeg==
X-Forwarded-Encrypted: i=1; AL+hErEIcfPdJKwlvEWs8i0hK+fYV9t6PlQ7sAzn7q203dp7hFulh5/WaZrjkSemp1TZC9zusa3bCDIxkoPZCF14yFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgEkDfRaBPwQ7BI943HAwD18cb2g2HLbmrJEIe4EfQZKt2fA6y
	GORUPhxlWu8wVM7bwqfMy4ohpT32rtXtYMbB95JsC+CP2Xn855JMGgy5YyG2psezNU0YWw==
X-Gm-Gg: AZFdTZf3cBoGTjFLyU6UGefX/CHJ0sgPVH71/MlpxKGcCptfOtjOHhAMhT85FoPvxyF
	E4BNDsQbKX2ialD3NpEomC7OFgmWx/qqHHMNE2wVtrf3L1jl55NJPTpZCjK621PZtWRB5dLFU25
	t1rMN3JIed7sbrU5C3YcvG6X78L2Gk19n2hu9a32MwdCoUGqaquOtPNDy5rMgeoJu+Y8P62/WtI
	zbcWfJMzeTVap32x8I2Sk4yViuwr4glnYoDF4orxFyX+vLtYRZ512U5edPWFOjZ6IWOQwPZFcxd
	Ck5NFnY8dkF+7HDlmvbAPsthDVCgxUHXoxzFeeK2BHCYF7SthViqfmgq0aeQ8HqAF+AaCdJYWrb
	Z724SKN48Oc/LlxfoD5Eb/dIkWRPUnnmKbuaXQMlh+WHlLaKV7HluMlLBCV/SS8t4Av0IbIJd6o
	Npwex+bHZkTwfh8+3vB2R1A+Da/xXvG7qVb2r5Wor1cM5EB8U3t/FHRwFT/OC90YBmDB7xrAAlv
	qiV4CvmPFlTtaAvsBDc4e6jFuGQRXyv38iq8DaFvno+u4RpLeDFcn9Nv6Ck9z6DkXl2x+jDCqri
	Ry7klzV+KvlSp6jTq9lPdwxF0QyXBwObl/R5zqHz3fICvxXh4vlWm++B5ah7ui9x7RprAjrF/We
	5SK3ZNBR4udWPBwSEMMif7cCw9Kc=
X-Received: by 2002:a05:7301:4185:b0:383:9f52:e54d with SMTP id 5a478bee46e88-38a725f283cmr5174386eec.8.1797561486595;
        Thu, 17 Dec 2026 18:38:06 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm28264540eec.24.2026.12.17.18.38.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:05 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nf_tables: preserve the set element dead bit
Date: Fri, 18 Dec 2026 10:37:56 +0800
Message-Id: <20261218023756.81621-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

The packet path and asynchronous garbage collector can mark a set
element dead without holding commit_mutex. The dead bit shares byte 0
(ext->genmask) of struct nft_set_ext with the generation bits. A
control-plane update using non-atomic read-modify-write (^= or &= ~) can
read that byte before the dead bit is set and write it back afterwards,
losing the dead mark.

For example, nft_rhash_delete() marks an element dead but leaves it in
the hash table. If a concurrent flush loses the mark and the batch is
aborted, an unexpired element can match again.

KCSAN reported a race between a marked read in nft_rhash_delete() and
the byte update in nft_rhash_flush(), as well as races between
nf_tables_dump_setelem() and both nft_rhash_flush() and
nft_rhash_activate().

Use change_bit() and clear_bit() to update the generation bits with the
same byte order adjustment as NFT_SET_ELEM_DEAD_BIT. Use READ_ONCE() in
nft_set_elem_active() and route the catchall deactivation check through
this helper.

Tested in a 4-vCPU QEMU/KVM guest with KCSAN enabled: concurrent packet
deletes, set expiration, flush/abort cycles, and set dumps triggered
nf_tables KCSAN reports in 3/3 runs on an unmodified kernel and 0/3
runs with only this fix applied. Built cleanly with W=1 under Clang and
GCC (CONFIG_NF_TABLES=y and =m); nftables kselftests and fault
injection were not run.

Fixes: 5f68718b34a5 ("netfilter: nf_tables: GC transaction API to avoid race with control plane")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 include/net/netfilter/nf_tables.h | 36 ++++++++++++++++++++++---------
 net/netfilter/nf_tables_api.c     |  8 +++----
 net/netfilter/nft_set_bitmap.c    |  2 +-
 net/netfilter/nft_set_hash.c      |  4 ++--
 net/netfilter/nft_set_pipapo.c    |  2 +-
 net/netfilter/nft_set_rbtree.c    |  2 +-
 6 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/include/net/netfilter/nf_tables.h b/include/net/netfilter/nf_tables.h
index 9d5974823..0d0d0d575 100644
--- a/include/net/netfilter/nf_tables.h
+++ b/include/net/netfilter/nf_tables.h
@@ -1545,6 +1545,14 @@ void nft_trace_notify(const struct nft_pktinfo *pkt,
 #define MODULE_ALIAS_NFT_OBJ(type) \
 	MODULE_ALIAS("nft-obj-" __stringify(type))
 
+#if defined(__LITTLE_ENDIAN_BITFIELD)
+#define NFT_SET_ELEM_GENMASK_SHIFT	0
+#elif defined(__BIG_ENDIAN_BITFIELD)
+#define NFT_SET_ELEM_GENMASK_SHIFT	(BITS_PER_LONG - BITS_PER_BYTE)
+#else
+#error
+#endif
+
 #if IS_ENABLED(CONFIG_NF_TABLES)
 
 /*
@@ -1605,32 +1613,40 @@ static inline u8 nft_genmask_cur(const struct net *net)
 
 /*
  * Set element transaction helpers
+ *
+ * The packet path and asynchronous GC can set the dead bit without
+ * commit_mutex. Update the generation bits atomically to preserve it.
  */
 
 static inline bool nft_set_elem_active(const struct nft_set_ext *ext,
 				       u8 genmask)
 {
-	return !(ext->genmask & genmask);
+	return !(READ_ONCE(ext->genmask) & genmask);
 }
 
 static inline void nft_set_elem_change_active(const struct net *net,
 					      const struct nft_set *set,
 					      struct nft_set_ext *ext)
 {
-	ext->genmask ^= nft_genmask_next(net);
+	unsigned long *word = (unsigned long *)ext;
+
+	BUILD_BUG_ON(offsetof(struct nft_set_ext, genmask) != 0);
+	change_bit(NFT_SET_ELEM_GENMASK_SHIFT + nft_gencursor_next(net), word);
+}
+
+static inline void nft_set_elem_clear(const struct net *net,
+				      struct nft_set_ext *ext)
+{
+	unsigned long *word = (unsigned long *)ext;
+
+	BUILD_BUG_ON(offsetof(struct nft_set_ext, genmask) != 0);
+	clear_bit(NFT_SET_ELEM_GENMASK_SHIFT + nft_gencursor_next(net), word);
 }
 
 #endif /* IS_ENABLED(CONFIG_NF_TABLES) */
 
 #define NFT_SET_ELEM_DEAD_MASK	(1 << 2)
-
-#if defined(__LITTLE_ENDIAN_BITFIELD)
-#define NFT_SET_ELEM_DEAD_BIT	2
-#elif defined(__BIG_ENDIAN_BITFIELD)
-#define NFT_SET_ELEM_DEAD_BIT	(BITS_PER_LONG - BITS_PER_BYTE + 2)
-#else
-#error
-#endif
+#define NFT_SET_ELEM_DEAD_BIT	(NFT_SET_ELEM_GENMASK_SHIFT + 2)
 
 static inline void nft_set_elem_dead(struct nft_set_ext *ext)
 {
diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index b184c739c..a4581bac4 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -5983,7 +5983,7 @@ static int nft_mapelem_activate(const struct nft_ctx *ctx,
 	if (nft_set_elem_active(ext, iter->genmask))
 		return 0;
 
-	nft_clear(ctx->net, ext);
+	nft_set_elem_clear(ctx->net, ext);
 	nft_setelem_data_activate(ctx->net, set, elem_priv);
 
 	return 0;
@@ -6001,7 +6001,7 @@ static void nft_map_catchall_activate(const struct nft_ctx *ctx,
 		if (nft_set_elem_active(ext, genmask))
 			continue;
 
-		nft_clear(ctx->net, ext);
+		nft_set_elem_clear(ctx->net, ext);
 		nft_setelem_data_activate(ctx->net, set, catchall->elem);
 	}
 }
@@ -7083,7 +7083,7 @@ static void nft_setelem_activate(struct net *net, struct nft_set *set,
 	struct nft_set_ext *ext = nft_set_elem_ext(set, elem_priv);
 
 	if (nft_setelem_is_catchall(set, elem_priv)) {
-		nft_clear(net, ext);
+		nft_set_elem_clear(net, ext);
 	} else {
 		set->ops->activate(net, set, elem_priv);
 	}
@@ -7131,7 +7131,7 @@ static int nft_setelem_catchall_deactivate(const struct net *net,
 
 	list_for_each_entry(catchall, &set->catchall_list, list) {
 		ext = nft_set_elem_ext(set, catchall->elem);
-		if (!nft_is_active_next(net, ext) ||
+		if (!nft_set_elem_active(ext, nft_genmask_next(net)) ||
 		    __nft_set_elem_expired(ext, tstamp) ||
 		    nft_set_elem_is_dead(ext))
 			continue;
diff --git a/net/netfilter/nft_set_bitmap.c b/net/netfilter/nft_set_bitmap.c
index 8d3f040a9..442c4b66e 100644
--- a/net/netfilter/nft_set_bitmap.c
+++ b/net/netfilter/nft_set_bitmap.c
@@ -179,7 +179,7 @@ static void nft_bitmap_activate(const struct net *net,
 	nft_bitmap_location(set, nft_set_ext_key(&be->ext), &idx, &off);
 	/* Enter 11 state. */
 	priv->bitmap[idx] |= (genmask << off);
-	nft_clear(net, &be->ext);
+	nft_set_elem_clear(net, &be->ext);
 }
 
 static void nft_bitmap_flush(const struct net *net,
diff --git a/net/netfilter/nft_set_hash.c b/net/netfilter/nft_set_hash.c
index eb4e38211..4f5ace18e 100644
--- a/net/netfilter/nft_set_hash.c
+++ b/net/netfilter/nft_set_hash.c
@@ -199,7 +199,7 @@ static void nft_rhash_activate(const struct net *net, const struct nft_set *set,
 {
 	struct nft_rhash_elem *he = nft_elem_priv_cast(elem_priv);
 
-	nft_clear(net, &he->ext);
+	nft_set_elem_clear(net, &he->ext);
 }
 
 static void nft_rhash_flush(const struct net *net,
@@ -706,7 +706,7 @@ static void nft_hash_activate(const struct net *net, const struct nft_set *set,
 {
 	struct nft_hash_elem *he = nft_elem_priv_cast(elem_priv);
 
-	nft_clear(net, &he->ext);
+	nft_set_elem_clear(net, &he->ext);
 }
 
 static void nft_hash_flush(const struct net *net,
diff --git a/net/netfilter/nft_set_pipapo.c b/net/netfilter/nft_set_pipapo.c
index a40f9d952..956fa2fb0 100644
--- a/net/netfilter/nft_set_pipapo.c
+++ b/net/netfilter/nft_set_pipapo.c
@@ -1899,7 +1899,7 @@ static void nft_pipapo_activate(const struct net *net,
 {
 	struct nft_pipapo_elem *e = nft_elem_priv_cast(elem_priv);
 
-	nft_clear(net, &e->ext);
+	nft_set_elem_clear(net, &e->ext);
 }
 
 /**
diff --git a/net/netfilter/nft_set_rbtree.c b/net/netfilter/nft_set_rbtree.c
index 9d685899d..0afc861ce 100644
--- a/net/netfilter/nft_set_rbtree.c
+++ b/net/netfilter/nft_set_rbtree.c
@@ -725,7 +725,7 @@ static void nft_rbtree_activate(const struct net *net,
 {
 	struct nft_rbtree_elem *rbe = nft_elem_priv_cast(elem_priv);
 
-	nft_clear(net, &rbe->ext);
+	nft_set_elem_clear(net, &rbe->ext);
 }
 
 static struct nft_rbtree_elem *
-- 
2.53.0

