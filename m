Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637023;
	b=jWDnMsXmDeZdlIcWThqGgCe1RRG/jCX/xKwzMLGoOG30kk3H+fWbdjiee7/xfePEkJbo
	 WJnzov5+VlaZmn8mhmvU6Hp1WnzwBR6jnmH1LJsQsUmLNeiXtz7ljJ6H8CAiy/1O9AdYW
	 P5EN2SWgqpSfeomwA90xJ0h2aaEn9qPx02DUA9LGyWya5CFAakugU9OLcPUnbuD841spV
	 iVyeNENOEF1Dv/ld1OJdInCOKZaepLGDntc9eYr4UyyDociLVod/pRpGVJRK945t3xVtn
	 jgp35/cLUeLYRLGWcDP9+a6YVNCBuakYEJ71bE73syC89y3XNxZtehYveQ5RjAl1H6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637023;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BtlIhxV6ooh7nG0iJt9PwdonC3MxfZJ4kpnP3xJKazI=;
	b=UbcyiqWE6GzbS9vtIxTgTrmCargbpnlk9GF+SFx3JZWrwEUU/m+dUeG2zl4m3Nk9ix20
	 OA7VVrMAgE8wzYvFjgPD3g/CL2twcacbBb5aErPhb6H7t4wSEOzazfIgZwWkQsv29QnG/
	 MPIJ3Pf+rKFsB6mAin1Eyg8sOGAT6GPwAqHRTMvov5FhZFvW+qVXvhLIemO/+3oudmGVv
	 5WdZjPgY73GNm2PDnbHfslqa3eUGi52e1b59gmx0HPWLcz+Ngpg/lxLJgogfcxQoNAnll
	 YExfw7gQwRmMAa07OXvOqqZiMrc1JVu6pbLktbdvZMohuNHUfWE3LZJix7FsewYOkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40284606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40284606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id BD093603D9; Wed, 30 Dec 2026 14:23:41 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 08/10] src: set_elem: fix invalid free in nftnl_set_elem_free()
Date: Wed, 30 Dec 2026 14:22:55 +0100
Message-ID: <20261230132257.26319-9-fw@strlen.de>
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

The verdict chain name and the plain data value of an element share
the same union (nftnl_data_reg): data.chain is stored at the offset
of data.val[2] and data.val[3].

nftnl_set_elem_free() releases data.chain when the CHAIN attribute
flag is set, but setting the DATA attribute overwrites the union via
nftnl_data_cpy() without releasing the chain string or clearing its
attribute flag:

    nftnl_set_elem_set_str(e, NFTNL_SET_ELEM_CHAIN, "foo")
      s->data.chain = strdup("foo")            // heap pointer
      s->flags |= (1 << NFTNL_SET_ELEM_CHAIN)
    nftnl_set_elem_set(e, NFTNL_SET_ELEM_DATA, val, 16)
      nftnl_data_cpy(&s->data, val, 16, ...)
        memcpy(dreg->val, val, 16)             // bytes 8..15 land on
                                                // the chain pointer
    nftnl_set_elem_free(e)
      xfree(s->data.chain)                     // releases value bytes

free() is then called with a pointer assembled from the value bytes:

    free(): invalid pointer
    Aborted (core dumped)  ./tests/nft-set-test

The netlink parser allocates a fresh element per message and stores
at most one representation in the data union, so this is only
reachable when an application sets the data of an element that
already has a verdict chain attached.

d2a0036dd3e1 introduced the union aliasing, but its nft_set_elem_free()
did not release data.chain; c3012b12769b added that free, which makes the
invalid free reachable from then on.

There is no known caller that re-parses or reuses an element in
this way, so no behaviour change is expected for existing callers.

Found by an LLM based memory-safety audit.

Fixes: d2a0036dd3e1 ("set: add support to add elements to sets")
Fixes: c3012b12769b ("set-elem: fix a memory leak")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/set_elem.c       |  9 +++++++++
 tests/nft-set-test.c | 18 ++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/src/set_elem.c b/src/set_elem.c
index 268aa0259a9a..44a44d143547 100644
--- a/src/set_elem.c
+++ b/src/set_elem.c
@@ -147,6 +147,15 @@ __nftnl_set_elem_set(struct nftnl_set_elem *s, uint16_t attr, const void *data,
 			return -1;
 		break;
 	case NFTNL_SET_ELEM_DATA:	/* NFTA_SET_ELEM_DATA */
+		/* the data value shares the union with the verdict chain
+		 * string: release it before the storage is reused,
+		 * nftnl_set_elem_free() would otherwise release the raw
+		 * value bytes.
+		 */
+		if (s->flags & (1 << NFTNL_SET_ELEM_CHAIN)) {
+			xfree(s->data.chain);
+			s->flags &= ~(1 << NFTNL_SET_ELEM_CHAIN);
+		}
 		if (nftnl_data_cpy(&s->data, data,
 				   data_len, byteorder, sizes) < 0)
 			return -1;
diff --git a/tests/nft-set-test.c b/tests/nft-set-test.c
index 68d9d913fc4c..593fd8294ae9 100644
--- a/tests/nft-set-test.c
+++ b/tests/nft-set-test.c
@@ -60,7 +60,9 @@ int main(int argc, char *argv[])
 {
 	struct nftnl_set *a, *b = NULL, *s;
 	struct nftnl_set_list *set_list;
+	struct nftnl_set_elem *e;
 	uint8_t field_lengths[16];
+	uint8_t elem_data[16];
 	char buf[4096];
 	struct nlmsghdr *nlh;
 
@@ -117,6 +119,22 @@ int main(int argc, char *argv[])
 
 	nftnl_set_list_free(set_list);
 
+	e = nftnl_set_elem_alloc();
+	if (e == NULL)
+		print_err("OOM");
+
+	nftnl_set_elem_set_str(e, NFTNL_SET_ELEM_CHAIN, "test-chain");
+
+	/* the chain name shares the union with the element data: this
+	 * used to make nftnl_set_elem_free() release the raw value
+	 * bytes as if they were the chain name */
+	memset(elem_data, 0xff, sizeof(elem_data));
+	if (nftnl_set_elem_set(e, NFTNL_SET_ELEM_DATA,
+			       elem_data, sizeof(elem_data)) < 0)
+		print_err("setting element data failed");
+
+	nftnl_set_elem_free(e);
+
 	if (!test_ok)
 		exit(EXIT_FAILURE);
 
-- 
2.56.1

