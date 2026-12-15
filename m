Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797376682;
	b=x1daqmdLObWbyZHARwmza1nN8PPHsQH297AVrlw4c8WcKMl+K7U9nBljNKZsPyzsC1zZ
	 mkITz9mvC+f26296ifu4cDW5Q2oMT0WhoQT9ZwqKYn5PhJbOsDSTOFInKV0UF+LGwxa6I
	 JCGtpRmM92K608E1uesZ7tAyV/oonImSKy3bpXc/UxSUFcz4WiaZbGy21C1zbYsuciIcZ
	 gJtJHU+/jNj4GodadvtmtwQJnHPcQhs56+Y546vYWzsuAdUUqGZz0lXq0ZZ0HK8uBaJvX
	 h2f5735sGDFlEdaC7hvHdR+N2AzIlXzPGvwDfNErCndrDX5wnXOP5iBr+vKPjwpVEtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376682;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dPeE41LOoCVBqtpVExkrvvs86YqKRZllcF90RTMuuS4=;
	b=SAPy9MS2k8A65ZwfgoxpX4JEGNseUL+hB0OqQDa2b3XobdZOCWgsLvu6nD72OGcNYoe1
	 Aq2L7kfOkDv99QRwlG4RZ7tZRH+RgfIaXa6gxM+UGG1921kWdDTrsQU7UozJ0m0I8RacP
	 KZOf2fdQTS4nxMl7BSM7zBe3rC4CM+HdEzK8Waw05cIfvwZmoEm34eG1Doa/8PiscZJnP
	 hOGgnyzb22etBQF+cz4za7D5WR7hbTBUefb4fu1ps5n1sviyozlUH3ESc5QVqwZ0w+um0
	 NId2DeldYEznFrLXwvuiLwGuApVov5HM2uZPKIP1PU5Fzby1Z6sUM7t1Blm0NxTLjuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqT6JPWe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BE0606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqT6JPWe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797376682;
	b=3e51B/QfsbkOTZ5CnAhmtpVMx8xLdIboYfCCEBTEoX8YR5AnlG+g+/7t5z7y24Dmhhvp
	 iLSMJmtxrtMpn6m7SDVlS+r+F8E6Yg19JfpuACO7YY4K+qPw6UTZUrFsPFIy6KUUK2Z9D
	 JAgb+23KnQRz95APaAjipBLTVTCvj1dxBU9fj7LEnNh+0oCWcAOi+++E21BMyrK5+o4uA
	 sChwvwvmh/QMYFg8BO16epY1NUdtuU07wqI9i2k+kAnbUV37ScdNI0pOSlARdjB5JTNma
	 DA/310BrdHM/Qo/nWAkjU5Iyv9dd0PAJAXgV6Ae9DhJEbJvX/FoMuSJlCawlkwVm5cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797376682;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dPeE41LOoCVBqtpVExkrvvs86YqKRZllcF90RTMuuS4=;
	b=w1SokpStgv0BR18eX12CS0OmMeMT05thu5qgjhKTO4vmclZpkxqQrEE74oo11w+ASFoh
	 ekNm2JwtCXCPvbCUyGKGIh7u4WJTBeKXcXqgcSg7tZ3+ySBO7BqeLPjIZriOVvo5W0cBq
	 SYJvwi9OpUs0e0zaeWqaGgTJp2/N46X26spPm1WEwtkraaHLtDCag0NhrmAfRL1O5+K2M
	 wnb3XK0P93L4OrhgqrqBpJXuw9mteWVaoKpe4SkgyA4ORaZwz/Lp3rfRiZFvogKv4ClPu
	 xkY61gbb16Hqt/qnjMSYk2LzN12XcSz0i0tWlgflb4B9peasltX/HZYG9gc1IU8PzFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63CCE1F01564;
	Tue, 15 Dec 2026 23:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376682;
	bh=dPeE41LOoCVBqtpVExkrvvs86YqKRZllcF90RTMuuS4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DqT6JPWeckr7asYqfGnVTK3nuLLgyKm6RoZvnAz5UhTjc/AfA6XWd0CbAKLudOdjB
	 pSxxwkwHDx3vSppVtFfucGcik12Ee9xp+cyn4lhy4xh5EOMv061G53Xi+DcsWnsRcv
	 h84FYVA1oEZoB6vbRyofakHPt8csRGXKHVTUyN87R5FfvftbqPPrhKP/62Y1duYubj
	 Sl0XfllAkf1DbVwvO53NeqlDI/X2DKjYsS3o0OEaUhWaIdxZuHEtUM5vrr4Tug38c4
	 LXf/LZbPcFTib5Wm7c2JeJUEWBcNG6KxqLyQEzZKYdXCLu2v/a4J6Ja5L8JUDotg1E
	 ijr0x7v55sGIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2FE9543AB;
	Tue, 15 Dec 2026 23:18:00 +0000 (UTC)
From: sppmaster via B4 Relay <devnull+sppmaster.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 01:17:25 +0200
Subject: [PATCH nft v2 1/2] cache: filter set element fetching to target
 sets
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-b4-setelem-cache-filter-v2-1-d63d6f9238ef@proton.me>
References: <20261216-b4-setelem-cache-filter-v2-0-d63d6f9238ef@proton.me>
In-Reply-To: <20261216-b4-setelem-cache-filter-v2-0-d63d6f9238ef@proton.me>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 Thomas Coward <thomas01155@gmail.com>, sppmaster <sppmaster@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797376679; l=10732;
 i=sppmaster@proton.me; s=20261211; h=from:subject:message-id;
 bh=mr0an3Lx9KBxRO5AhDvgeja8kidEMLn4IgLr5m17MhI=;
 b=63CehtHt32OmMPgG2UxFOsxsQdQsLoDG4udUtpFBS5NQXfvhovx4mhyFuxfkkP5JK2IJAU+j0
 YR1oB4H0lmOAV3YNxTN8vbwUW7yzZSyrK8ugi/ReaST+TlayQZeo4r7
X-Developer-Key: i=sppmaster@proton.me; a=ed25519;
 pk=XVJ1Y0g274AUzpivO9JvYwMyZIK+PqrOOJQMZguIdn0=
X-Endpoint-Received: by B4 Relay for sppmaster@proton.me/20261211 with
 auth_id=1838
X-Original-From: sppmaster <sppmaster@proton.me>
Reply-To: sppmaster@proton.me
Content-Transfer-Encoding: 7bit

From: sppmaster <sppmaster@proton.me>

For add/create/delete/destroy/get element commands and table declarations
containing auto-merge interval sets, nft_cache_evaluate() requests
NFT_CACHE_SETELEM_MAYBE or NFT_CACHE_SETELEM without narrowing the cache
filter to the affected set(s).

In cache_init_objects(), this causes libnftables to dump every non-concat
interval set across every table in the kernel (for example large blocklist
sets containing tens of thousands of elements) on every element update,
even when targeting a single small set or a non-interval hash set.

Track required sets in filter->obj alongside flush exclusions (with flush
exclusions taking precedence) and enable setelem_only filtering whenever
every command requiring set elements specifies its target set(s). Also
collect non-concat interval sets with initial elements from add/create
set/map and table declarations so mixed batches retain both auto-merge
and userspace interval-overlap checks when another command requests the
element cache.

When all commands in a batch are set-element operations on a single table
(or a single set), also narrow filter->list accordingly. Set
NFT_CACHE_REFRESH whenever either filter is active so persistent nft_ctx
users never reuse a partially populated cache.

Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=1735
Signed-off-by: sppmaster <sppmaster@proton.me>
---
 include/cache.h |   8 +++
 src/cache.c     | 187 ++++++++++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 182 insertions(+), 13 deletions(-)

diff --git a/include/cache.h b/include/cache.h
index c969534..81fcdf0 100644
--- a/include/cache.h
+++ b/include/cache.h
@@ -40,11 +40,17 @@ enum cache_level_flags {
 	NFT_CACHE_FLUSHED	= (1 << 31),
 };
 
+enum nft_filter_obj_flags {
+	NFT_FILTER_SETELEM_SKIP = (1 << 0),
+	NFT_FILTER_SETELEM_NEED = (1 << 1),
+};
+
 struct nft_filter_obj {
 	struct list_head list;
 	uint32_t	family;
 	const char	*table;
 	const char	*set;
+	unsigned int	flags;
 };
 
 #define NFT_CACHE_HSIZE	8192
@@ -70,6 +76,8 @@ struct nft_cache_filter {
 		bool		rule;
 		bool		elem;
 	} reset;
+
+	bool			setelem_only;
 };
 
 struct nft_cache;
diff --git a/src/cache.c b/src/cache.c
index 3fb952e..b56c007 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -125,36 +125,62 @@ void nft_cache_filter_fini(struct nft_cache_filter *filter)
 	free(filter);
 }
 
-static void cache_filter_add(struct nft_cache_filter *filter,
-			     const struct cmd *cmd)
+static void cache_filter_add(struct nft_cache_filter *filter, uint32_t family,
+			     const char *table, const char *set,
+			     unsigned int flags)
 {
 	struct nft_filter_obj *obj;
 	uint32_t hash;
 
+	if (!table || !set)
+		return;
+
+	hash = djb_hash(set) % NFT_CACHE_HSIZE;
+	list_for_each_entry(obj, &filter->obj[hash].head, list) {
+		if (obj->family == family &&
+		    !strcmp(obj->table, table) &&
+		    !strcmp(obj->set, set)) {
+			obj->flags |= flags;
+			return;
+		}
+	}
+
 	obj = xmalloc(sizeof(struct nft_filter_obj));
-	obj->family = cmd->handle.family;
-	obj->table = cmd->handle.table.name;
-	obj->set = cmd->handle.set.name;
+	obj->family = family;
+	obj->table = table;
+	obj->set = set;
+	obj->flags = flags;
 
-	hash = djb_hash(cmd->handle.set.name) % NFT_CACHE_HSIZE;
 	list_add_tail(&obj->list, &filter->obj[hash].head);
 }
 
-static bool cache_filter_find(const struct nft_cache_filter *filter,
-			      const struct handle *handle)
+static bool cache_filter_skip_setelem(const struct nft_cache_filter *filter,
+				      const struct handle *handle)
 {
 	struct nft_filter_obj *obj;
+	unsigned int flags = 0;
 	uint32_t hash;
 
+	if (!filter)
+		return false;
+
 	hash = djb_hash(handle->set.name) % NFT_CACHE_HSIZE;
 
 	list_for_each_entry(obj, &filter->obj[hash].head, list) {
 		if (obj->family == handle->family &&
 		    !strcmp(obj->table, handle->table.name) &&
-		    !strcmp(obj->set, handle->set.name))
-			return true;
+		    !strcmp(obj->set, handle->set.name)) {
+			flags = obj->flags;
+			break;
+		}
 	}
 
+	if (flags & NFT_FILTER_SETELEM_SKIP)
+		return true;
+
+	if (filter->setelem_only && !(flags & NFT_FILTER_SETELEM_NEED))
+		return true;
+
 	return false;
 }
 
@@ -166,7 +192,9 @@ static unsigned int evaluate_cache_flush(struct cmd *cmd, unsigned int flags,
 	case CMD_OBJ_MAP:
 	case CMD_OBJ_METER:
 		flags |= NFT_CACHE_SET;
-		cache_filter_add(filter, cmd);
+		cache_filter_add(filter, cmd->handle.family,
+				 cmd->handle.table.name, cmd->handle.set.name,
+				 NFT_FILTER_SETELEM_SKIP);
 		break;
 	case CMD_OBJ_RULESET:
 		flags |= NFT_CACHE_FLUSHED;
@@ -483,6 +511,76 @@ err_name_too_long:
 	return -1;
 }
 
+static bool set_needs_setelem_cache(const struct set *set)
+{
+	if (!set || !set->init)
+		return false;
+	if (!set_is_interval(set->flags))
+		return false;
+	if (set->key && set->key->etype == EXPR_CONCAT)
+		return false;
+
+	return true;
+}
+
+static bool setelem_filter_add(const struct cmd *cmd,
+			       struct nft_cache_filter *filter)
+{
+	const char *table, *set_name;
+	uint32_t family;
+	struct set *set;
+
+	switch (cmd->obj) {
+	case CMD_OBJ_ELEMENTS:
+		if (!cmd->handle.table.name || !cmd->handle.set.name)
+			return false;
+
+		cache_filter_add(filter, cmd->handle.family,
+				 cmd->handle.table.name, cmd->handle.set.name,
+				 NFT_FILTER_SETELEM_NEED);
+		return true;
+	case CMD_OBJ_SET:
+	case CMD_OBJ_MAP:
+		if (!set_needs_setelem_cache(cmd->set))
+			return true;
+
+		family = cmd->handle.family ? cmd->handle.family :
+					      cmd->set->handle.family;
+		table = cmd->handle.table.name ? cmd->handle.table.name :
+						 cmd->set->handle.table.name;
+		set_name = cmd->handle.set.name ? cmd->handle.set.name :
+						  cmd->set->handle.set.name;
+		if (!table || !set_name)
+			return false;
+
+		cache_filter_add(filter, family, table, set_name,
+				 NFT_FILTER_SETELEM_NEED);
+		return true;
+	case CMD_OBJ_TABLE:
+		if (!cmd->table)
+			return true;
+
+		family = cmd->handle.family ? cmd->handle.family :
+					      cmd->table->handle.family;
+		table = cmd->handle.table.name ? cmd->handle.table.name :
+						 cmd->table->handle.table.name;
+
+		list_for_each_entry(set, &cmd->table->sets, list) {
+			if (!set_needs_setelem_cache(set))
+				continue;
+			if (!table || !set->handle.set.name)
+				return false;
+
+			cache_filter_add(filter, family, table,
+					 set->handle.set.name,
+					 NFT_FILTER_SETELEM_NEED);
+		}
+		return true;
+	default:
+		return false;
+	}
+}
+
 static void reset_filter(struct nft_cache_filter *filter)
 {
 	memset(&filter->list, 0, sizeof(filter->list));
@@ -494,11 +592,19 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		       unsigned int *pflags)
 {
 	unsigned int flags, batch_flags = NFT_CACHE_EMPTY;
+	bool only_setelems = !list_empty(cmds);
+	bool same_table = true, same_set = true;
+	bool setelem_only = true;
+	uint32_t elem_family = NFPROTO_UNSPEC;
+	const char *elem_table = NULL;
+	const char *elem_set = NULL;
 	struct cmd *cmd;
 
 	assert(filter);
 
 	list_for_each_entry(cmd, cmds, list) {
+		bool handled_setelem = false;
+
 		if (nft_handle_validate(cmd, msgs) < 0)
 			return -1;
 
@@ -510,6 +616,14 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		case CMD_INSERT:
 		case CMD_CREATE:
 			flags = evaluate_cache_add(cmd, flags);
+			if (flags & NFT_CACHE_SETELEM_MAYBE)
+				handled_setelem = setelem_filter_add(cmd, filter);
+			else if (cmd->obj == CMD_OBJ_SET ||
+				 cmd->obj == CMD_OBJ_MAP ||
+				 cmd->obj == CMD_OBJ_TABLE) {
+				if (!setelem_filter_add(cmd, filter))
+					setelem_only = false;
+			}
 			break;
 		case CMD_REPLACE:	/* only for rule */
 			flags = NFT_CACHE_TABLE | NFT_CACHE_SET;
@@ -517,9 +631,13 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		case CMD_DELETE:
 		case CMD_DESTROY:
 			flags = evaluate_cache_del(cmd, flags);
+			if (flags & NFT_CACHE_SETELEM_MAYBE)
+				handled_setelem = setelem_filter_add(cmd, filter);
 			break;
 		case CMD_GET:
 			flags = evaluate_cache_get(cmd, flags);
+			if (flags & NFT_CACHE_SETELEM_BIT)
+				handled_setelem = setelem_filter_add(cmd, filter);
 			break;
 		case CMD_RESET:
 			if (nft->check)
@@ -546,8 +664,51 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		default:
 			break;
 		}
+
+		if ((flags & (NFT_CACHE_SETELEM_BIT | NFT_CACHE_SETELEM_MAYBE)) &&
+		    !handled_setelem)
+			setelem_only = false;
+
+		if (only_setelems) {
+			if ((cmd->op == CMD_ADD || cmd->op == CMD_CREATE ||
+			     cmd->op == CMD_DELETE || cmd->op == CMD_DESTROY ||
+			     cmd->op == CMD_GET) &&
+			    cmd->obj == CMD_OBJ_ELEMENTS &&
+			    cmd->handle.table.name && cmd->handle.set.name) {
+				if (!elem_table) {
+					elem_family = cmd->handle.family;
+					elem_table = cmd->handle.table.name;
+					elem_set = cmd->handle.set.name;
+				} else if (cmd->handle.family != elem_family ||
+					   strcmp(cmd->handle.table.name, elem_table)) {
+					same_table = false;
+					same_set = false;
+				} else if (same_set &&
+					   strcmp(cmd->handle.set.name, elem_set)) {
+					same_set = false;
+				}
+			} else {
+				only_setelems = false;
+			}
+		}
+
 		batch_flags |= flags;
 	}
+
+	if (only_setelems && same_table) {
+		filter->list.family = elem_family;
+		filter->list.table = elem_table;
+		if (same_set)
+			filter->list.set = elem_set;
+		batch_flags |= NFT_CACHE_REFRESH;
+	}
+
+	if (setelem_only &&
+	    (batch_flags & (NFT_CACHE_SETELEM_BIT | NFT_CACHE_SETELEM_MAYBE))) {
+		filter->setelem_only = true;
+		batch_flags |= NFT_CACHE_REFRESH;
+	}
+
 	*pflags = batch_flags;
 
 	return 0;
@@ -1186,7 +1347,7 @@ static int cache_init_objects(struct netlink_ctx *ctx, unsigned int flags,
 		}
 		if (flags & NFT_CACHE_SETELEM_BIT) {
 			list_for_each_entry(set, &table->set_cache.list, cache.list) {
-				if (cache_filter_find(filter, &set->handle))
+				if (cache_filter_skip_setelem(filter, &set->handle))
 					continue;
 				if (!set_is_anonymous(set->flags) &&
 				    flags & NFT_CACHE_TERSE)
@@ -1199,7 +1360,7 @@ static int cache_init_objects(struct netlink_ctx *ctx, unsigned int flags,
 			}
 		} else if (flags & NFT_CACHE_SETELEM_MAYBE) {
 			list_for_each_entry(set, &table->set_cache.list, cache.list) {
-				if (cache_filter_find(filter, &set->handle))
+				if (cache_filter_skip_setelem(filter, &set->handle))
 					continue;
 
 				if (!set_is_non_concat_range(set))

-- 
2.53.0


