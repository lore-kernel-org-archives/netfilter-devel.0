Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994551;
	b=ScRIruRl6TWTlloQzEI4oFLCOnvv5G9oyiE7Xr5gLyR9F4KrCMFBUhAbaNQ7/lVmI+hm
	 eDh5EQM2CARFWIrFnLftLTCpOjmp7F6HTLDPjVsIyybnsnoluHDTkxbZgv2nD7xl/bPia
	 7TTRwOsjUGCt1cEyGAqH4OVTzOOD+L/iWsz3WuW2DzH0jGNwUfC7cJ6P6c5Y9P2XWbzZY
	 UtqvJUGU1ylNXDqnrPDO6JyBD4hKIv7qpvKTu0BFwXwTsAy/3BysvOJ46YqAjF6fwH1f/
	 Cwl2YbVtvUsOu8SrVUMmLWn52IcOjBAcE91VWgG1jjkMsB2Eya+NtvT7d/crW7pKAMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994551;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a4kYfekKyHulIjzevysKoi8HgAGdguICBYPheFcgtug=;
	b=p1oCnWMUF5tifFqy1c2ADpaxfonT3tdS8c097WgjIhlnrgdfH9fzboKwSmTBELUP+kyK
	 bD5syjyegx0jpOABSPZ8dBoxD4oWrha4RVXSAuD9iWYgTxK51G/pUeHX4muDzXoCHuSPw
	 lmVGtbCtJh8ZWSZfqGp+T19FWzlohbwH1EIY1Qb8yH2EVS3s2C7Qdlh1J5MHUv9ml4MjG
	 5xwI2AMhvNLt7yQ8ca55HcIRri4tx+lurRiFnPB/ai+XEVU/02e6prqzVNd+h4nz6J2pY
	 CvQVhWVZuH3ZAErpuc68ryRsymf/jzLhZ1LG+ViXpodZ/ryHyb4tSpeO/bSGFECc5sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajeEBo5N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D897606A327
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajeEBo5N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994551;
	b=NjkIRvkQ232Tu1hZoklaCG0H1GVQdIuarwm7YppEYduA5QmEwkodQXslabA/pf+HosXR
	 7eZjWpb4kFCQc9mOwqjvfgqT9AVZbDIVrEEml+M3jxZ/0GKtlML92ew171/993n6tcmBI
	 cbJ9YjIgVMNGwd4HcHdYAngYdBmTmxWaz9VdypGDhT8fzxBgqmqiw/tut5B4nQIFpaMPz
	 3/myb5OLOK92s+r0sGcUvDsAhRATOKf/n4ixowDvxJIPlvBaz/UjgQGqTdVu5TMSvoZh/
	 8AOe9VZO/FgDIzlYhAFRJnzRS7mC6tb1niI6YX3AzYeYpzY7KLQiVyD2ozh/zKouLbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994551;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a4kYfekKyHulIjzevysKoi8HgAGdguICBYPheFcgtug=;
	b=R5acnZa8t09Z3Rw9toskQsyQsyjPNmLc0DHwLcntarAhk66SSN6hmYj/7+KuVmNv+9FE
	 79HAsx5aHMnw2QTVgnf6cm4s494rvhoS2d1nN4n7G+hzmG0QVit0it3YaZ8+j69woCVZv
	 ontiPpeFD7B2gAAfSmbMts8CtG4Y83bEN5439uHHMLKTSxjZUG8MPNKwHIBoApb72AZC2
	 goekxvr+2S9XYFj2hjO0B+rJKUh8n4ddLuPc+ZT1F4ITVZ+CeDxLO7S3lXuBYFnuEuyV1
	 QGSRIhEvgJ3REKpt4tuQCKHONZNLjFJXUGCNujLsN6CB6LKAyFn9NVS48RKq662cZbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 656A81F0093B;
	Fri, 11 Dec 2026 13:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994551;
	bh=a4kYfekKyHulIjzevysKoi8HgAGdguICBYPheFcgtug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ajeEBo5NAxZ0YIHBcnI4bLItpRwNh3PF8plFGy2IKsZpZNGrwQ0UU/FrC5VxxFeUs
	 XeYRvbcP87ySRK6PyVpK1wKmCo7RLfjHujMaR5UXpjARdp/DCcceiKkM5HNahOp9/p
	 7x/Wg2QDNiRal2hFPCnO1rHvZQnpqwTcMxeLFxqrnweSN9cK2CjB63qV/MthBo6HcY
	 axQdiHxd8IQi2PfhwC4MaDuZg7q3g6kYvgUVlQUfTYwvr64DixT6nmp7i6iVg7JLZI
	 A08BkSkFQLPDUeVligbjJQW2g+GzSHDkip1KrHXmv3YwQXNBHSMuBhBngZGL2CpIMU
	 ovakKkipfoUog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBC36527E2;
	Fri, 11 Dec 2026 13:09:09 +0000 (UTC)
From: sppmaster via B4 Relay <devnull+sppmaster.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 15:08:59 +0200
Subject: [PATCH nft 1/2] cache: filter set element fetching to target sets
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
Message-Id: <20261211-b4-setelem-cache-filter-v1-1-c0f3b49782e1@proton.me>
References: <20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me>
In-Reply-To: <20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me>
To: netfilter-devel@vger.kernel.org
Cc: Phil Sutter <phil@nwl.cc>, Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, sppmaster <sppmaster@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994547; l=9299;
 i=sppmaster@proton.me; s=20261211; h=from:subject:message-id;
 bh=7nvkojM5o1DW5NEadjY07dJ1m4OQo3fgBKKT8HqVWoY=;
 b=dBKFD3m+aiBLLBq7rrQrKh/+47xVzhYov6YWMtpxRBOFIhIwRW3yEPABWHy/YxEZHhrXN7F3C
 /R2Mrjnus6PCYjwoQSOnHCWfFr4HNFAZEf/4dM+9fEJvQPsUcli4UWB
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
every command requiring set elements specifies its target set(s). When all
commands in a batch are set-element operations on a single table (or a
single set), also narrow filter->list accordingly. Set NFT_CACHE_REFRESH
whenever either filter is active so persistent nft_ctx users never reuse a
partially populated cache.

Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=1735
Signed-off-by: sppmaster <sppmaster@proton.me>
---
 include/cache.h |   8 +++
 src/cache.c     | 148 +++++++++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 143 insertions(+), 13 deletions(-)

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
index 3fb952e..ea20e64 100644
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
@@ -483,6 +511,43 @@ err_name_too_long:
 	return -1;
 }
 
+static bool setelem_filter_add(const struct cmd *cmd,
+			       struct nft_cache_filter *filter)
+{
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
+	case CMD_OBJ_TABLE:
+		if (!cmd->table)
+			return true;
+		if (!cmd->handle.table.name)
+			return false;
+
+		list_for_each_entry(set, &cmd->table->sets, list) {
+			if (!set->automerge)
+				continue;
+			if (!set->handle.set.name)
+				return false;
+
+			cache_filter_add(filter, cmd->handle.family,
+					 cmd->handle.table.name,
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
@@ -494,11 +559,19 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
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
 
@@ -510,6 +583,8 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		case CMD_INSERT:
 		case CMD_CREATE:
 			flags = evaluate_cache_add(cmd, flags);
+			if (flags & NFT_CACHE_SETELEM_MAYBE)
+				handled_setelem = setelem_filter_add(cmd, filter);
 			break;
 		case CMD_REPLACE:	/* only for rule */
 			flags = NFT_CACHE_TABLE | NFT_CACHE_SET;
@@ -517,9 +592,13 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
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
@@ -546,8 +625,51 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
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
@@ -1186,7 +1308,7 @@ static int cache_init_objects(struct netlink_ctx *ctx, unsigned int flags,
 		}
 		if (flags & NFT_CACHE_SETELEM_BIT) {
 			list_for_each_entry(set, &table->set_cache.list, cache.list) {
-				if (cache_filter_find(filter, &set->handle))
+				if (cache_filter_skip_setelem(filter, &set->handle))
 					continue;
 				if (!set_is_anonymous(set->flags) &&
 				    flags & NFT_CACHE_TERSE)
@@ -1199,7 +1321,7 @@ static int cache_init_objects(struct netlink_ctx *ctx, unsigned int flags,
 			}
 		} else if (flags & NFT_CACHE_SETELEM_MAYBE) {
 			list_for_each_entry(set, &table->set_cache.list, cache.list) {
-				if (cache_filter_find(filter, &set->handle))
+				if (cache_filter_skip_setelem(filter, &set->handle))
 					continue;
 
 				if (!set_is_non_concat_range(set))

-- 
2.53.0


