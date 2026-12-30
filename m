Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637032;
	b=MG4werSExi3KTHELYdAJ394GBt2Pl0TZXeucH6ojdSiy7kwOIEuxcLPCbqSGZfD2kTEf
	 7WQXoRnLjoenFEL0ngmm7/yuoyV2NCbdFSfyiXyzehcVCeFSInquq7U4gNEFCoG3o6lsF
	 4YMthtXj+qHb3+43ZdONyt1bGrVrLsKIL7YWnUuTunXKTT7efdxvSN3vDVTg24HS0ogI7
	 eFJ+/BAXUDxUnwONg3NpZccfiRSi5Jr8+Ht/GxsVZhDNv1SKRWvUjYaMeXYJSQZyDkvEh
	 DW3o7dVqYXJd2+rSizvfbvjB/we+DdjqzsBEflZL5hU0DOSNRfa8anV9nD2h+M1K0pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637032;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zLq+hBb2kJpd1HCvHF7ApD/4ZOGdV8STU9vMtdGCP8Y=;
	b=Pd9K1mj4QPwf0h9jXyrMnk3aQ9/UmSBy5LhIdlvr83UxGL8LIgUWpJH+t06RTVs9E/V3
	 kbWh4v17qZIKbUubODUpjmm0PWuCZuclOX3OW+megKjWjlxiqO+OL2AcgcJv5szBrE1Vn
	 v969wRpO7dXkAJS/o3go5idlyX9rp4ovWzMyPhMVUySM6uzI7bYrVoFqgG6ZHwHfJpybR
	 ZAi7GZAzIgUTPsO9dNUqZLQ4WeibfM8Jik0yk8iiMAQLK6YEMdgi8G0wKuGtbaVmYX7/p
	 NW7pkAC9NhDeNiPf4ljU9m3YXcdomigyPipT5K9DyjechRDnbasLvMduCqH0a8+2zEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02FE606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 5B5C9603C7; Wed, 30 Dec 2026 14:23:50 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 10/10] expr: immediate: fix invalid free in nftnl_expr_immediate_free()
Date: Wed, 30 Dec 2026 14:22:57 +0100
Message-ID: <20261230132257.26319-11-fw@strlen.de>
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

The verdict chain name and the plain data value of an immediate
expression share the same union (nftnl_data_reg): data.chain is
stored at the offset of data.val[2] and data.val[3].

nftnl_expr_immediate_free() releases data.chain when the CHAIN
attribute flag is set, but setting the DATA attribute overwrites
the union via nftnl_data_cpy() without releasing the chain string
or clearing its attribute flag:

    nftnl_expr_set_str(e, NFTNL_EXPR_IMM_CHAIN, "foo")
      imm->data.chain = strdup("foo")            // heap pointer
      e->flags |= (1 << NFTNL_EXPR_IMM_CHAIN)
    nftnl_expr_set(e, NFTNL_EXPR_IMM_DATA, val, 16)
      nftnl_data_cpy(&imm->data, val, 16, ...)
        memcpy(dreg->val, val, 16)               // bytes 8..15 land on
                                                 // the chain pointer
    nftnl_expr_free(e)
      nftnl_expr_immediate_free(e)
        xfree(imm->data.chain)                   // releases value bytes

free() is then called with a pointer assembled from the value bytes:

    free(): invalid pointer
    Aborted (core dumped)  ./tests/nft-rule-test

The netlink parser allocates a fresh expression per message and
stores at most one representation in the data union, so this is
only reachable when an application sets the data of an immediate
expression that already has a verdict chain attached.
f15f1e3feb13 made nftnl_expr_immediate_free() release data.chain
based on the CHAIN attribute flag, which is what turns the union
aliasing into an invalid free; before that commit there was no
free path for the chain name at all.

The same problem was fixed for set elements in the preceding patch
("src: set_elem: fix invalid free in nftnl_set_elem_free()").

Found by an LLM based memory-safety audit.

Fixes: f15f1e3feb13 ("expr: immediate: check for chain attribute to release chain name")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/expr/immediate.c  |  9 +++++++++
 tests/nft-rule-test.c | 21 +++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/src/expr/immediate.c b/src/expr/immediate.c
index 94531984bafc..64352e1863a2 100644
--- a/src/expr/immediate.c
+++ b/src/expr/immediate.c
@@ -32,6 +32,15 @@ nftnl_expr_immediate_set(struct nftnl_expr *e, uint16_t type,
 		memcpy(&imm->dreg, data, data_len);
 		break;
 	case NFTNL_EXPR_IMM_DATA:
+		/* the data value shares the union with the verdict chain
+		 * string: release it before the storage is reused,
+		 * nftnl_expr_immediate_free() would otherwise release the
+		 * raw value bytes.
+		 */
+		if (e->flags & (1 << NFTNL_EXPR_IMM_CHAIN)) {
+			xfree(imm->data.chain);
+			e->flags &= ~(1 << NFTNL_EXPR_IMM_CHAIN);
+		}
 		return nftnl_data_cpy(&imm->data, data,
 				      data_len, byteorder, NULL);
 	case NFTNL_EXPR_IMM_VERDICT:
diff --git a/tests/nft-rule-test.c b/tests/nft-rule-test.c
index d865d267366e..a8279aca6db3 100644
--- a/tests/nft-rule-test.c
+++ b/tests/nft-rule-test.c
@@ -9,6 +9,8 @@
 
 #include <netinet/in.h>
 #include <linux/netfilter/nf_tables.h>
+#include <libmnl/libmnl.h>
+#include <libnftnl/expr.h>
 #include <libnftnl/rule.h>
 #include <libnftnl/udata.h>
 
@@ -64,6 +66,8 @@ int main(int argc, char *argv[])
 {
 	struct nftnl_udata_buf *udata;
 	struct nftnl_rule *a, *b;
+	struct nftnl_expr *expr;
+	uint8_t imm_data[16];
 	char buf[4096];
 	struct nlmsghdr *nlh;
 
@@ -103,6 +107,23 @@ int main(int argc, char *argv[])
 
 	nftnl_rule_free(a);
 	nftnl_rule_free(b);
+
+	expr = nftnl_expr_alloc("immediate");
+	if (expr == NULL)
+		print_err("OOM");
+
+	nftnl_expr_set_str(expr, NFTNL_EXPR_IMM_CHAIN, "test-chain");
+
+	/* the chain name shares the union with the immediate data: this
+	 * used to make nftnl_expr_free() release the raw value bytes as
+	 * if they were the chain name */
+	memset(imm_data, 0xff, sizeof(imm_data));
+	if (nftnl_expr_set(expr, NFTNL_EXPR_IMM_DATA,
+			   imm_data, sizeof(imm_data)) < 0)
+		print_err("setting immediate data failed");
+
+	nftnl_expr_free(expr);
+
 	if (!test_ok)
 		exit(EXIT_FAILURE);
 
-- 
2.56.1

