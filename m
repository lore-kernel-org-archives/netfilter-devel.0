Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637011;
	b=P/a8akIe40HLXa3ht/C5v4qOKG/z1Am+COS+thWTbjEEhvxD9DY1aDV5MSXFe918jud4
	 0IFqbRP9sqrxQHZ3aT1acVSQyECmE4TO1qSpjMWTUFWq4TkxDzabLF2xZ5CY0C0cjRuO9
	 DQ1qtCzZKc02v+geMCTNA0Ae5Vpzrm7NIT3jfy5rlf6Od4iaz7sdyOZ1OdkdqN9PtoW0/
	 GHE0yfggAOad0bXgCp6Gki1Bt6hMIVzNX7lEJYXqjI+S5xhBZrQlt7VdcGdmjRL9k0r/Q
	 4e/BgKuoMU97TDhCZxTxhDTKXKfk9H4fdafzWHj3v+OD3Xfg3LCV2NzsGWT7L9R62+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637011;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sVo5sZiRUi8uyJD87K75tIJMks/buwhgLOxVWzcDqtI=;
	b=wtBMsDtQvkYy8oUQlkV7x+L8XAj4GyO6IWMWthPKKLEeGtILZOVuvmvpKgaOXOpQzVWh
	 5Cw0e/Kgso1qpV2VY2SSbaYJ0zZ+Gc43NmM4RGyaU1xJRN12UpqFItwbbE+aHGagryZR6
	 6kclAniNYvXVyk+/IBRR1uyjIZ+9xf7DFmj/VrbS/Hq7TS1HzrSa3LYdV4W1cvp/SG1ne
	 rt+0WBO6SLIaEPDg4OdqLyeBGvChudVErauEQM7/lSVs1UHj8XBwpN9qhMdvRoUwMlsv2
	 hSiLrfLXG2CQSSMa2VYxLpv9PbJBQAZ4VWZT6+WWaLThOawWWbiX+z2qy1+YWUjF/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86148606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86148606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id E74A2603D9; Wed, 30 Dec 2026 14:23:28 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 05/10] src: set: fix use-after-free in nftnl_set_list_lookup_byname()
Date: Wed, 30 Dec 2026 14:22:52 +0100
Message-ID: <20261230132257.26319-6-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230132257.26319-1-fw@strlen.de>
References: <20261230132257.26319-1-fw@strlen.de>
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

nftnl_set_unset(NFTNL_SET_NAME) releases the name string, but the set
stays linked in the set list:  nothing removes it from the name hash
and s->name isn't cleared either.

A later lookup of a set by name then reads the freed string:

    nftnl_set_set_str(s, NFTNL_SET_NAME, "foo")
    nftnl_set_list_add(s, list)
      key = djb_hash(s->name) % SET_NAME_HSIZE
      hlist_add_head(&s->hnode, &list->name_hash[key])
    nftnl_set_unset(s, NFTNL_SET_NAME)
      xfree(s->name)                       // name released, not cleared
      s->flags &= ~(1 << NFTNL_SET_NAME)   // set not unlinked from hash
    nftnl_set_list_lookup_byname(list, "foo")
      hlist_for_each_entry(...)            // s is still in the bucket
        strcmp(set, s->name)               // reads freed memory

Remove the set from the name hash in nftnl_set_unset() instead: once the
name is gone there is nothing left to index, and unlinking at unset time
also keeps re-add/re-set sequences well defined.  hlist_del_init() is used
so that a later second unlink (via nftnl_set_list_del() or
nftnl_set_list_free()) is safe: plain hlist_del() poisons the node and
crashes on the double unlink.

Also clear s->name and s->table in nftnl_set_unset():
nftnl_set_snprintf() prints both without checking the attribute flags.

Switch hlist_del() to hlist_del_init() in nftnl_set_list_del() and
nftnl_set_list_free() for consistency, so any order of unset/del/free
is safe.

AddressSanitizer confirms the read:

    ERROR: AddressSanitizer: heap-use-after-free ... READ of size 2
    #1 nftnl_set_list_lookup_byname src/set.c:1012
    freed by thread T0 here:
    #1 nftnl_set_unset src/set.c:86

There is no known user that unsets the name of a set that is still in
a set list, so no behaviour change is expected for existing callers.

Found by an LLM based memory-safety audit.

Fixes: 38e70330ee6c ("set: Export nftnl_set_list_lookup_byname()")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/set.c            | 11 +++++++++--
 tests/nft-set-test.c | 23 ++++++++++++++++++++++-
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/src/set.c b/src/set.c
index e56133561ac6..749304770486 100644
--- a/src/set.c
+++ b/src/set.c
@@ -81,9 +81,16 @@ void nftnl_set_unset(struct nftnl_set *s, uint16_t attr)
 	switch (attr) {
 	case NFTNL_SET_TABLE:
 		xfree(s->table);
+		s->table = NULL;
 		break;
 	case NFTNL_SET_NAME:
+		/* the set may still be linked into a list's name hash:
+		 * unlink it so lookups don't touch the freed name string.
+		 */
+		hlist_del_init(&s->hnode);
+
 		xfree(s->name);
+		s->name = NULL;
 		break;
 	case NFTNL_SET_HANDLE:
 	case NFTNL_SET_FLAGS:
@@ -889,7 +896,7 @@ void nftnl_set_list_free(struct nftnl_set_list *list)
 
 	list_for_each_entry_safe(s, tmp, &list->list, head) {
 		list_del(&s->head);
-		hlist_del(&s->hnode);
+		hlist_del_init(&s->hnode);
 		nftnl_set_free(s);
 	}
 	xfree(list);
@@ -933,7 +940,7 @@ EXPORT_SYMBOL(nftnl_set_list_del);
 void nftnl_set_list_del(struct nftnl_set *s)
 {
 	list_del(&s->head);
-	hlist_del(&s->hnode);
+	hlist_del_init(&s->hnode);
 }
 
 EXPORT_SYMBOL(nftnl_set_list_foreach);
diff --git a/tests/nft-set-test.c b/tests/nft-set-test.c
index 1cb66e4a3ea6..68d9d913fc4c 100644
--- a/tests/nft-set-test.c
+++ b/tests/nft-set-test.c
@@ -58,7 +58,8 @@ static void cmp_nftnl_set(struct nftnl_set *a, struct nftnl_set *b)
 
 int main(int argc, char *argv[])
 {
-	struct nftnl_set *a, *b = NULL;
+	struct nftnl_set *a, *b = NULL, *s;
+	struct nftnl_set_list *set_list;
 	uint8_t field_lengths[16];
 	char buf[4096];
 	struct nlmsghdr *nlh;
@@ -96,6 +97,26 @@ int main(int argc, char *argv[])
 
 	nftnl_set_free(a); nftnl_set_free(b);
 
+	s = nftnl_set_alloc();
+	set_list = nftnl_set_list_alloc();
+	if (s == NULL || set_list == NULL)
+		print_err("OOM");
+
+	nftnl_set_set_str(s, NFTNL_SET_NAME, "test-name");
+	nftnl_set_list_add(s, set_list);
+
+	if (nftnl_set_list_lookup_byname(set_list, "test-name") != s)
+		print_err("set lookup by name failed");
+
+	nftnl_set_unset(s, NFTNL_SET_NAME);
+
+	/* this used to read freed memory: the lookup called strcmp() on
+	 * the name string released by nftnl_set_unset() above */
+	if (nftnl_set_list_lookup_byname(set_list, "test-name") != NULL)
+		print_err("set found by name after unset");
+
+	nftnl_set_list_free(set_list);
+
 	if (!test_ok)
 		exit(EXIT_FAILURE);
 
-- 
2.56.1

