Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161281;
	b=b6fpuyMY3rP3WXE8pDkRwbhgyja9G0XsEBifSlVVvGyXDO0CPGofckV06fabal9bRSqk
	 YBR9+r21fM6rqIxCYibhXyVkFh60RmrW2wDHcsGGchH7xIINsytgAl9udqpUYmMDW6i57
	 HZbGMXHCu/97kQ1wfdlzs8jX8/IyqR6445Ce9pTMLrLRASLLFiyPdvlru0B5r+W9/EPbQ
	 zXwFpd6XUDDoSH8/FHejIaAxoWwBhz2RVcyBuP5s8gY2QfG2MwCnqnc7XEDOk7jfKdpHv
	 2u1jERMFR038wHGKXNQhGrOm7VNgPPOUdYoaL6bwbuiESjfPppc+mg5kWL8487FkWQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0N/QFkuOpsSJuC7lQoDbUdy/5ofyjKQTohBqLncy3kk=;
	b=PzeWCaprXHhaAvuvMIwLbd3hgWbg1XkW6C0a9ID9vqYkkRQ7jrURS+cSVi7WDYZP2RtO
	 T2PLpzESlVujFUsQi8Ulsh7V8bKqltAT69NOKAD/uGh+Uhvea0uNoFnOXVzbYfj8Fb00y
	 pdc3yQ3+K7WNblhFZsfB34r9Jh4KhX0MAkgFtMrBlYGJrKhlm4e+D/hxAMfMLt5e66Svo
	 jKsYIMctAVxH0808umBnS3Ldn/OGZUOuVja4kFgsTWtNUG0Z5OLTsKNVbtQw5ZbrKMsJS
	 PmZbOd4rkCDDkkpXrMkSLYwJrDxaNMEqSXeAXSi6MFH4Pi+g+bYFmm++RJTHm7oIhXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=ZUj8b3p1;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F372606A320
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 21:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F372606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=ZUj8b3p1
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6de2f213b7aso5091314eaf.0
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 13:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796161280; x=1796766080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0N/QFkuOpsSJuC7lQoDbUdy/5ofyjKQTohBqLncy3kk=;
        b=ZUj8b3p1QoHRHFjkdhzs28J3dGXv5TzlCXE2HVeVV4dNwjm9KbSMCTPak8kdirTT5I
         sBNxnakVN5chgEYyyDTUUAi+XkQbNVA44kNldJVOqNDc9GCsO/PoW3N52FaihxbAObNL
         6T2yqvTXHaLzmnydja+c+eYDhKnAqoVyMJbzbWW3USAqAeWVZ99Audx51vOamFoBTJb5
         CGPOAvatP44inK9AK3SOTYCx1DvHrsA4F7gEjvn28aj1UkX3nSH1bsZr24DVIABD6tHQ
         6dzyltkX2w7Z1+/8OEmtdTwdV0cdQ7RK6EU97RERWBs4AKq4Jb2k4fe7T5Yu6lcJN8iV
         /csg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161280; x=1796766080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0N/QFkuOpsSJuC7lQoDbUdy/5ofyjKQTohBqLncy3kk=;
        b=BKs9aG3xv31idFio7/YpZC5P+sozAvsMyzJSK32ylt1AfChts3Mm4f8L7iz7ng45ZZ
         zUzZkK0o56r1OzaGR2UaLd0lIpnMDfcZTDbmbgDVfGXNG3NfHr4kBdNbcqs69xbXLrbB
         IZ0JcZbSZ6cYVS9snQMl0cj90YbWi4n+7veake5vnOkElZHgC/KmQU6/Rn/RhVbDhMdq
         8xBzSaH0qpbz5blIIrRxm93WvpFYHrQIm0ypUPzCum6m4N4KwVHcvfFPiu3yy8rt4uaN
         qrntoGyAjmiiITGPgAjTkLS6sMAsUw9jUmk+Vwpp0hZ7PNKPbS1Lvkkp+LEBHYRJmVHi
         Aesg==
X-Gm-Message-State: APuU4Z/2fKdyHxFkAaXHPTxsrVkIFyqEoX5soQ6oXKsUvjVysksZYGXQ
	oLPH7/trx6622rYS6Tm5cQETw/vMhbL/ww1DLb9LaKmPVNwfyZz7xUTqjs1GQM5xD+1Br15L4Jg
	qAY7I/Cc=
X-Gm-Gg: AZFdTZe2ZqKLZGYiKd06tQRXELmv4UrQMe6r9FapDF7f1cEp7gN3cbI8ytMiwUHhTLo
	KTORdOQ6XMdgHZVKwtBCJ5a4QLS/7X7ODi8q3GX5Am8GMvxCWmjzDEFFFCZrXailJ391F+yN+Qb
	ujz1E/tCH9SBo/KwENwbaEj3FS37Ha07r3+U2k5m+4Z/q5QEcjlWVlEG9Vtz9N4o32os3Zsrpoi
	e5wBMpmTx6K75x7nQYwlR9OY58+ut1dJkFYtUDVl6gRAUfa6j/dnk1/b2cIq8E45KxUp61alMDU
	aytwNb9Bz8EQ6v1sSiEevnsMAiqpbNEJfBoy0t29mXXzPeeqkwXvGldeA/N3GT4YWOHvGb3ntfD
	vgt6ysHJF1v4lByk8IGZRyRa6KxxQYZJVCRQ1ElZmhG8+foqUTrbYcTA36fNjr7roEe8n1RDt5i
	ZxNfd37WU2VrlVVJog0WVXuq/Y5poodVxxNxxcXoDyUhpmXcIjcpm3UumDn4OmKJ3hlhnMGYyMF
	2HGTjP6GO+pM1GN5p9L680TM9x0ecyOZJOSosmPXukQRqS372FIV9Rni+1d3syCankhbK4PbrOt
	7BTdST0wYZ7vl/M=
X-Received: by 2002:a05:6820:1501:b0:71a:e4a8:bed0 with SMTP id 006d021491bc7-71b395c0ce0mr30580072eaf.90.1796161279996;
        Tue, 01 Dec 2026 13:41:19 -0800 (PST)
Received: from 6M23FY3.. ([2a09:bac6:bed5:1b2d::2b5:e])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690f53dsm27011404a34.19.2026.12.01.13.41.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:41:19 -0800 (PST)
From: Tejaswi Tanikella <tejaswi@cloudflare.com>
To: netfilter-devel@vger.kernel.org
Cc: Tejaswi Tanikella <tejaswi@cloudflare.com>,
	Yan Zhai <yan@cloudflare.com>
Subject: [PATCH nft] cache: dont dump sets for tables destroyed in a batch update
Date: Tue,  1 Dec 2026 15:40:55 -0600
Message-ID: <20261201214058.2830514-1-tejaswi@cloudflare.com>
X-Mailer: git-send-email 2.43.0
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

For certain set operations, nft reads the full set contents from the
kernel to check before updating the set. But if the table is being
destroyed, reading set entries is unnecessary. During evaluation,
`destroy table` command frees the cached table.

Each such set dump makes the kernel walk every interval set in the
table and nft parse and delinearize every element, so the cost grows
with the set size, and the result is just thrown away.

So mark tables whose first command in a batch naming them is a destroy
command. Do not dump elements for such tables.
If a different command names it first, such tables are not marked. More
precise tracking can be done in later commits.

A simple batch that sets up a set:
  # cat > new.nft <<'EOF'
  destroy table inet T
  add table inet T
  add set inet T s { type ipv4_addr; flags interval; auto-merge; }
  add element inet T s { 10.0.0.0/24, 10.1.0.0/24 }
  EOF

First apply the config `nft -f new.nft`, then run it a second time
with strace to track NFT_MSG_GETSETELEM messages.
  # strace -f -e trace=sendto,sendmsg -o new.strace nft -f new.nft
  # grep --count NFT_MSG_GETSETELEM new.strace

With these changes, the second nft batch apply should not read the set
elements (grep count is 0).

In local testing (using patched nft v1.1.7 on kernel 7.0.0), the time
to apply a batch update like above, with a single set with 20k
elements reduced by ~20%.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Tejaswi Tanikella <tejaswi@cloudflare.com>
Reviewed-by: Yan Zhai <yan@cloudflare.com>
---
 include/cache.h | 10 +++++++++
 src/cache.c     | 59 ++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/include/cache.h b/include/cache.h
index c969534f..73b17749 100644
--- a/include/cache.h
+++ b/include/cache.h
@@ -49,6 +49,14 @@ struct nft_filter_obj {
 
 #define NFT_CACHE_HSIZE	8192
 
+/* per-table decision recorded while scanning the batch */
+struct nft_filter_table {
+	struct list_head list;
+	uint32_t	family;
+	const char	*table;
+	bool		skip_set_dump;
+};
+
 struct nft_cache_filter {
 	struct {
 		uint32_t	family;
@@ -65,6 +73,8 @@ struct nft_cache_filter {
 		struct list_head head;
 	} obj[NFT_CACHE_HSIZE];
 
+	struct list_head tables;
+
 	struct {
 		bool		obj;
 		bool		rule;
diff --git a/src/cache.c b/src/cache.c
index 3fb952eb..a4e28790 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -108,12 +108,14 @@ struct nft_cache_filter *nft_cache_filter_init(void)
 	memset(&filter->list, 0, sizeof(filter->list));
 	for (i = 0; i < NFT_CACHE_HSIZE; i++)
 		init_list_head(&filter->obj[i].head);
+	init_list_head(&filter->tables);
 
 	return filter;
 }
 
 void nft_cache_filter_fini(struct nft_cache_filter *filter)
 {
+	struct nft_filter_table *t, *tnext;
 	int i;
 
 	for (i = 0; i < NFT_CACHE_HSIZE; i++) {
@@ -122,6 +124,8 @@ void nft_cache_filter_fini(struct nft_cache_filter *filter)
 		list_for_each_entry_safe(obj, next, &filter->obj[i].head, list)
 			free(obj);
 	}
+	list_for_each_entry_safe(t, tnext, &filter->tables, list)
+		free(t);
 	free(filter);
 }
 
@@ -158,6 +162,56 @@ static bool cache_filter_find(const struct nft_cache_filter *filter,
 	return false;
 }
 
+static struct nft_filter_table *
+cache_filter_table_find(const struct nft_cache_filter *filter,
+			uint32_t family, const char *name)
+{
+	struct nft_filter_table *t;
+
+	list_for_each_entry(t, &filter->tables, list) {
+		if (t->family == family && !strcmp(t->table, name))
+			return t;
+	}
+
+	return NULL;
+}
+
+static bool
+cache_filter_table_skip_set_dump(const struct nft_cache_filter *filter,
+				 const struct table *table)
+{
+	const struct nft_filter_table *t;
+
+	if (!filter)
+		return false;
+
+	t = cache_filter_table_find(filter, table->handle.family,
+				    table->handle.table.name);
+	return t && t->skip_set_dump;
+}
+
+static void cache_filter_track_table(struct nft_cache_filter *filter,
+				     const struct cmd *cmd)
+{
+	struct nft_filter_table *t;
+
+	if (!cmd->handle.table.name)
+		return;
+
+	/* only the first command using the table is recorded */
+	if (cache_filter_table_find(filter, cmd->handle.family,
+				    cmd->handle.table.name))
+		return;
+
+	/* mark table skip_set_dump if the first command is to destroy the table */
+	t = xmalloc(sizeof(*t));
+	t->family = cmd->handle.family;
+	t->table = cmd->handle.table.name;
+	t->skip_set_dump = cmd->obj == CMD_OBJ_TABLE &&
+			   cmd->op == CMD_DESTROY;
+	list_add_tail(&t->list, &filter->tables);
+}
+
 static unsigned int evaluate_cache_flush(struct cmd *cmd, unsigned int flags,
 					 struct nft_cache_filter *filter)
 {
@@ -505,6 +559,8 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		flags = NFT_CACHE_EMPTY;
 		reset_filter(filter);
 
+		cache_filter_track_table(filter, cmd);
+
 		switch (cmd->op) {
 		case CMD_ADD:
 		case CMD_INSERT:
@@ -1197,7 +1253,8 @@ static int cache_init_objects(struct netlink_ctx *ctx, unsigned int flags,
 				if (ret < 0)
 					goto cache_fails;
 			}
-		} else if (flags & NFT_CACHE_SETELEM_MAYBE) {
+		} else if (flags & NFT_CACHE_SETELEM_MAYBE &&
+			   !cache_filter_table_skip_set_dump(filter, table)) {
 			list_for_each_entry(set, &table->set_cache.list, cache.list) {
 				if (cache_filter_find(filter, &set->handle))
 					continue;
-- 
2.43.0

