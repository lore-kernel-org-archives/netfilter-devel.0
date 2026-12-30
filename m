Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637028;
	b=utoftZ1LFVpVtzkNKL9M+5RfgYfg7gjjXmsMhtz7/gJgWtl66hxR3lsiBg16WzCdsulB
	 GAoCx+2UK+MIJhKib6gOtWG1xZwkwUlxYFQp4s8lnVLymNhQygisR9cEdmKIANyIbv5CA
	 7sebaymR76lCt8ZMgPv4B4ORjdb1rwhfyN8PyiutkGPPGcngbXqqWUx65z8crIbeIVwcG
	 F0FnzCZTnrlPrr0p44K2hf5CpGDDJK3+y7rfDDxibs5LYcHm4dEv6/fuitS7QtpWwe+YZ
	 OfuASXM12bkiac7qyzZq1mmAn86E9mhuKDUjRjwB59/Dr3SvZKS8t8v55yhcLxbeY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637028;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dbLlGEICO7zAAHbBCPFeBDW/mwLPE75qwGfRFof1SBI=;
	b=biE7BlUOKB4ixp9ZUz9katQoXnUR5UDfT3sOfSMEYrEwCBJ29nyJ+Ao7/H4LXiCzwzAw
	 fbVYqqYyk5Be/xBgtzanoDXTpR6eDdUf7+jRmztpeM1xI4L16mA4OCb2TMUpnaoK2DiRJ
	 UYtOZ63+khQd0TfDacIgOf6/6ZsgtA3bnZ01QtTLdYjXej3sXwdToVQr8mzhG8R00YUXf
	 8e/R1xoA+D9R/8ng0xm1VdiIRIt+E/zGy6Lk4Y6cFibMgFJdAtrlKD1HuHg2ZV4/3LH7n
	 JFjtEH9po2OPBuywiFJqdfkGQ+V4w/q/5KN+jgGxCn2y0wKnqkJOnYUqr5/8jyRBqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFD6606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 14B0B603C7; Wed, 30 Dec 2026 14:23:46 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 09/10] src: chain: fix use-after-free in nftnl_chain_list_lookup_byname()
Date: Wed, 30 Dec 2026 14:22:56 +0100
Message-ID: <20261230132257.26319-10-fw@strlen.de>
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

nftnl_chain_unset(NFTNL_CHAIN_NAME) releases the name string, but the
chain stays linked in the chain list:  nothing removes it from the name
hash and c->name isn't cleared either.

A later lookup of a chain by name then reads the freed string:

    nftnl_chain_set_str(c, NFTNL_CHAIN_NAME, "foo")
    nftnl_chain_list_add(c, list)
      key = djb_hash(c->name) % CHAIN_NAME_HSIZE
      hlist_add_head(&c->hnode, &list->name_hash[key])
    nftnl_chain_unset(c, NFTNL_CHAIN_NAME)
      xfree(c->name)                        // name released, not cleared
      c->flags &= ~(1 << NFTNL_CHAIN_NAME)  // chain not unlinked from hash
    nftnl_chain_list_lookup_byname(list, "foo")
      hlist_for_each_entry(...)             // c is still in the bucket
        strcmp(chain, c->name)              // reads freed memory

Remove the chain from the name hash in nftnl_chain_unset() instead: once the
name is gone there is nothing left to index, and unlinking at unset time
also keeps re-add/re-set sequences well defined.  hlist_del_init() is used
so that a later second unlink (via nftnl_chain_list_del() or
nftnl_chain_list_free()) is safe: plain hlist_del() poisons the node and
crashes on the double unlink.

Also clear c->name, c->table and c->type in nftnl_chain_unset():
nftnl_chain_snprintf() prints the name and the table without checking
the attribute flags, and the type is printed while only the hooknum
attribute flag is checked.

Switch hlist_del() to hlist_del_init() in nftnl_chain_list_del() and
nftnl_chain_list_free() for consistency, so any order of unset/del/free
is safe.

AddressSanitizer confirms the read:

    ERROR: AddressSanitizer: heap-use-after-free ... READ of size 1
    #1 nftnl_chain_list_lookup_byname src/chain.c:1005
    freed by thread T0 here:
    #1 nftnl_chain_unset src/chain.c:145

There is no known user that unsets the name of a chain that is still
in a chain list, so no behaviour change is expected for existing
callers.

Found by an LLM based memory-safety audit.

Fixes: 1a829ec0c328 ("chain: Add lookup functions for chain list and rules in chain")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/chain.c            | 12 ++++++++++--
 tests/nft-chain-test.c | 23 ++++++++++++++++++++++-
 2 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/src/chain.c b/src/chain.c
index d50572a0001f..7ea3779c3ca0 100644
--- a/src/chain.c
+++ b/src/chain.c
@@ -142,15 +142,23 @@ void nftnl_chain_unset(struct nftnl_chain *c, uint16_t attr)
 
 	switch (attr) {
 	case NFTNL_CHAIN_NAME:
+		/* the chain may still be linked into a list's name hash:
+		 * unlink it so lookups don't touch the freed name string.
+		 */
+		hlist_del_init(&c->hnode);
+
 		xfree(c->name);
+		c->name = NULL;
 		break;
 	case NFTNL_CHAIN_TABLE:
 		xfree(c->table);
+		c->table = NULL;
 		break;
 	case NFTNL_CHAIN_USE:
 		break;
 	case NFTNL_CHAIN_TYPE:
 		xfree(c->type);
+		c->type = NULL;
 		break;
 	case NFTNL_CHAIN_HOOKNUM:
 	case NFTNL_CHAIN_PRIO:
@@ -929,7 +937,7 @@ void nftnl_chain_list_free(struct nftnl_chain_list *list)
 
 	list_for_each_entry_safe(r, tmp, &list->list, head) {
 		list_del(&r->head);
-		hlist_del(&r->hnode);
+		hlist_del_init(&r->hnode);
 		nftnl_chain_free(r);
 	}
 	xfree(list);
@@ -973,7 +981,7 @@ EXPORT_SYMBOL(nftnl_chain_list_del);
 void nftnl_chain_list_del(struct nftnl_chain *r)
 {
 	list_del(&r->head);
-	hlist_del(&r->hnode);
+	hlist_del_init(&r->hnode);
 }
 
 EXPORT_SYMBOL(nftnl_chain_list_foreach);
diff --git a/tests/nft-chain-test.c b/tests/nft-chain-test.c
index 9aba8d17f8e9..ca6a9ebdb42d 100644
--- a/tests/nft-chain-test.c
+++ b/tests/nft-chain-test.c
@@ -81,7 +81,8 @@ static void cmp_nftnl_chain(struct nftnl_chain *a, struct nftnl_chain *b)
 int main(int argc, char *argv[])
 {
 	const char *devs[] = { "eth0", "eth1", "eth2", NULL };
-	struct nftnl_chain *a, *b;
+	struct nftnl_chain *a, *b, *c;
+	struct nftnl_chain_list *chain_list;
 	char buf[4096];
 	struct nlmsghdr *nlh;
 
@@ -144,6 +145,26 @@ int main(int argc, char *argv[])
 	nftnl_chain_free(a);
 	nftnl_chain_free(b);
 
+	c = nftnl_chain_alloc();
+	chain_list = nftnl_chain_list_alloc();
+	if (c == NULL || chain_list == NULL)
+		print_err("OOM");
+
+	nftnl_chain_set_str(c, NFTNL_CHAIN_NAME, "test-chain");
+	nftnl_chain_list_add(c, chain_list);
+
+	if (nftnl_chain_list_lookup_byname(chain_list, "test-chain") != c)
+		print_err("chain lookup by name failed");
+
+	nftnl_chain_unset(c, NFTNL_CHAIN_NAME);
+
+	/* this used to read freed memory: the lookup called strcmp() on
+	 * the name string released by nftnl_chain_unset() above */
+	if (nftnl_chain_list_lookup_byname(chain_list, "test-chain") != NULL)
+		print_err("chain found by name after unset");
+
+	nftnl_chain_list_free(chain_list);
+
 	if (!test_ok)
 		exit(EXIT_FAILURE);
 
-- 
2.56.1

