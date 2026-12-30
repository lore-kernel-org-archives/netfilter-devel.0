Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637002;
	b=VgsNKTkiWht0vyLwFgR1RFAmghHWGMzV1PALka11RCKwdIxj+ZBwaozr/NivNVg1PKLE
	 eZGMN8Uj08WbhBpXQFlr6JU3GBbks+lBYRDVzGIZiyxsCNGDlM4Mf1XVLNHViRj7Ajtzr
	 V/KJDw0I7InnuvV/vaVGAYuzwtoL89Nhm+aCg/Z9L+ADtsONc2t/sXkVThfjqsShIx3s2
	 HdQRKmqZup/Mdd5dcLfh1Atu1ZMoXwkNc6YVKaZqeegHZLFv07T12rRK43TCk83O8bu7t
	 la2ZXGc3a8iOgBRQyxoAQzd41t5ByzoVO7C+RHprcvCAWEoJ773CZ0rl0jYuEtRexjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637002;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/VeFRbfloGE7LbjsT+uT5aXqvcsNPWbOmAMqZ1BMRII=;
	b=qHzmlcgL21j5+H0EsafA3pIbzhk2jTsCqrNDOI9Vjh0Goyobxf1Cd+/5oCrPKVLjLOk8
	 5X+mQsqep2c3Af9jC6TMTL/CpjboECe8s5y8Hzu1I+bS1g28r+YHQh5Ovt1esNVHhBu2F
	 FnjfgVpzx4bkwMZ1aCsS5fur3xbEuEiOnWnw82+qjeuhCzEo2ZwoaprwDue/O5BW9POgQ
	 xDwAQsvBatI2TZiI41lcuCunYRNvhbYmzV/4v/WmfoCmFOBVkk6C/KsB0CymqbOc0Wtyk
	 RA9ESjIIQgv6yoC3ZR5fdo3UGGvjFqgiF8alr4Aq1m2wgK/vYylfmc6wyDGVP2ZS09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FDE606A682
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FDE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 59F60603C7; Wed, 30 Dec 2026 14:23:20 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 03/10] src: udata: fix out-of-bounds read in attribute iterators
Date: Wed, 30 Dec 2026 14:22:50 +0100
Message-ID: <20261230132257.26319-4-fw@strlen.de>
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

nftnl_udata_for_each_data() and nftnl_udata_for_each() only check
that at least one byte is left before running the loop body, but
an attribute header is two bytes (type and len).  When the
attribute stream ends with a one byte remainder, the callback
runs on an attribute with a truncated header and
nftnl_udata_next() reads attr->len one byte past the end of the
caller provided buffer.

nftnl_udata_parse() iterates externally supplied data, such as
userdata TLVs received from the kernel, so a truncated tail makes
the library walk past the end of the buffer:

    nftnl_udata_parse()              // data_len leaves 1 byte
      nftnl_udata_for_each_data()    // gate: end > attr -> true
        cb(attr)                     // sees truncated header
        nftnl_udata_next(attr)       // reads attr->len past end

AddressSanitizer confirms the read for a 4 byte region holding
{ 1, 1, 'A', 0x42 } parsed with nftnl_udata_parse():

    ERROR: AddressSanitizer: heap-buffer-overflow ... READ of size 1
    #0 nftnl_udata_len src/udata.c:118
    #2 nftnl_udata_parse src/udata.c:151

The header is not the only truncation the loop passes on: an
attribute whose len field claims more data than the buffer holds
is handed to the callback as well, and the callback then reads
past the end of the buffer when it fetches the attribute data,
e.g. via nftnl_udata_get() or nftnl_udata_get_u32().
AddressSanitizer confirms this for a 3 byte region holding
{ 1, 8, 'A' }: the callback sees len 8, but the region holds a
single payload byte.

Require a complete attribute to be left, i.e. the two byte header
plus the payload, so that the callback and nftnl_udata_next()
only ever see attributes that are completely inside the data
region.  The header is checked first, this is what makes it safe
for the iterator to look at attr->len for the payload bound.
Streams that end exactly on an attribute boundary and zero length
attributes are iterated as before.

struct nftnl_udata is opaque to applications, so the iterators
cannot use sizeof() and use a NFTNL_UDATA_HDRSIZE constant
instead; the payload bound check has to go through the
nftnl_udata_len() accessor for the same reason.  A BUILD_BUG_ON_ZERO()
ties the constant to the size of the attribute header: the struct
is packed, so its size is the header size, and the build fails if
the two ever go out of sync.

Found by an LLM based memory-safety audit.

Fixes: 5c3bc232dc9d ("udata: add TLV user data infrastructure")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/libnftnl/udata.h | 20 +++++++++-
 src/udata.c              |  7 ++++
 tests/Makefile.am        |  4 ++
 tests/nft-udata-test.c   | 83 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 112 insertions(+), 2 deletions(-)
 create mode 100644 tests/nft-udata-test.c

diff --git a/include/libnftnl/udata.h b/include/libnftnl/udata.h
index 9b8a3b639adc..cf84c09d1b90 100644
--- a/include/libnftnl/udata.h
+++ b/include/libnftnl/udata.h
@@ -112,14 +112,30 @@ uint32_t nftnl_udata_get_u32(const struct nftnl_udata *attr);
 /* iterator */
 struct nftnl_udata *nftnl_udata_next(const struct nftnl_udata *attr);
 
+/*
+ * Size of an attribute header (type and len).  struct nftnl_udata is
+ * opaque to applications, so the iterators below can't use sizeof(),
+ * and they must call the nftnl_udata_len() accessor to also check
+ * that the attribute payload is inside the buffer.
+ */
+#define NFTNL_UDATA_HDRSIZE	2
+
 #define nftnl_udata_for_each(buf, attr)                       \
 	for ((attr) = nftnl_udata_start(buf);                 \
-	     (char *)(nftnl_udata_end(buf)) > (char *)(attr); \
+	     (char *)(nftnl_udata_end(buf)) >= (char *)(attr) \
+				+ NFTNL_UDATA_HDRSIZE &&               \
+	     (char *)(nftnl_udata_end(buf)) >= (char *)(attr) \
+				+ NFTNL_UDATA_HDRSIZE +                 \
+				nftnl_udata_len(attr);                  \
 	     (attr) = nftnl_udata_next(attr))
 
 #define nftnl_udata_for_each_data(data, data_len, attr)  \
 	for ((attr) = (struct nftnl_udata *)(data);      \
-	     (char *)(data + data_len) > (char *)(attr); \
+	     (char *)(data + data_len) >= (char *)(attr) \
+				+ NFTNL_UDATA_HDRSIZE &&           \
+	     (char *)(data + data_len) >= (char *)(attr) \
+				+ NFTNL_UDATA_HDRSIZE +             \
+				nftnl_udata_len(attr);              \
 	     (attr) = nftnl_udata_next(attr))
 
 typedef int (*nftnl_udata_cb_t)(const struct nftnl_udata *attr, void *data);
diff --git a/src/udata.c b/src/udata.c
index 11de73402569..e7f3efa4a3cc 100644
--- a/src/udata.c
+++ b/src/udata.c
@@ -63,6 +63,13 @@ void nftnl_udata_buf_put(struct nftnl_udata_buf *buf, const void *data,
 EXPORT_SYMBOL(nftnl_udata_start);
 struct nftnl_udata *nftnl_udata_start(const struct nftnl_udata_buf *buf)
 {
+	/* nftnl_udata_for_each() and nftnl_udata_for_each_data() use the public
+	 * NFTNL_UDATA_HDRSIZE constant to locate the payload of an attribute.
+	 * Keep it in sync with struct nftnl_udata: the struct is packed, so its
+	 * size is the header size, and the build fails if the two diverge.
+	 */
+	(void)BUILD_BUG_ON_ZERO(NFTNL_UDATA_HDRSIZE != sizeof(struct nftnl_udata));
+
 	return (struct nftnl_udata *)buf->data;
 }
 
diff --git a/tests/Makefile.am b/tests/Makefile.am
index c7d77edc020f..427436ac6cea 100644
--- a/tests/Makefile.am
+++ b/tests/Makefile.am
@@ -6,6 +6,7 @@ check_PROGRAMS = 	nft-table-test			\
 			nft-rule-test			\
 			nft-set-test			\
 			nft-flowtable-test		\
+			nft-udata-test			\
 			nft-expr_bitwise-test		\
 			nft-expr_byteorder-test		\
 			nft-expr_counter-test		\
@@ -53,6 +54,9 @@ nft_set_test_LDADD = ../src/libnftnl.la ${LIBMNL_LIBS}
 nft_flowtable_test_SOURCES = nft-flowtable-test.c
 nft_flowtable_test_LDADD = ../src/libnftnl.la ${LIBMNL_LIBS}
 
+nft_udata_test_SOURCES = nft-udata-test.c
+nft_udata_test_LDADD = ../src/libnftnl.la ${LIBMNL_LIBS}
+
 nft_expr_bitwise_test_SOURCES = nft-expr_bitwise-test.c
 nft_expr_bitwise_test_LDADD = ../src/libnftnl.la ${LIBMNL_LIBS}
 
diff --git a/tests/nft-udata-test.c b/tests/nft-udata-test.c
new file mode 100644
index 000000000000..8e9fbf7e7fba
--- /dev/null
+++ b/tests/nft-udata-test.c
@@ -0,0 +1,83 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <libnftnl/udata.h>
+
+static int test_ok = 1;
+
+static void print_err(const char *msg)
+{
+	test_ok = 0;
+	printf("\033[31mERROR:\e[0m %s\n", msg);
+}
+
+static int count_attr(const struct nftnl_udata *attr, void *data)
+{
+	(*(int *)data)++;
+
+	return 0;
+}
+
+int main(int argc, char *argv[])
+{
+	/* well formed stream: the second attribute has a zero
+	 * length payload */
+	static const char wellformed[] = { 1, 4, 't', 'e', 's', 't', 2, 0 };
+	/* valid attribute followed by a one byte remainder: the
+	 * truncated header must not be passed to the callback */
+	static const char truncated_hdr[] = { 1, 4, 't', 'e', 's', 't', 0x42 };
+	/* the attribute claims 8 payload bytes, but only one is
+	 * present: the truncated attribute must not be passed to the
+	 * callback either */
+	static const char truncated_len[] = { 1, 8, 'A' };
+	struct nftnl_udata_buf *udbuf;
+	struct nftnl_udata *attr;
+	int num = 0;
+
+	udbuf = nftnl_udata_buf_alloc(1024);
+	if (udbuf == NULL)
+		print_err("OOM");
+
+	if (!nftnl_udata_put(udbuf, 1, 4, "test"))
+		print_err("nftnl_udata_put failed");
+	if (!nftnl_udata_put(udbuf, 2, 0, ""))
+		print_err("nftnl_udata_put failed");
+
+	num = 0;
+	nftnl_udata_for_each(udbuf, attr)
+		num++;
+	if (num != 2)
+		print_err("stream iteration count mismatches");
+
+	num = 0;
+	if (nftnl_udata_parse(wellformed, sizeof(wellformed),
+			      count_attr, &num) < 0)
+		print_err("nftnl_udata_parse failed");
+	if (num != 2)
+		print_err("well formed stream parse count mismatches");
+
+	num = 0;
+	if (nftnl_udata_parse(truncated_hdr, sizeof(truncated_hdr),
+			      count_attr, &num) < 0)
+		print_err("nftnl_udata_parse failed");
+	if (num != 1)
+		print_err("callback ran on truncated attribute header");
+
+	num = 0;
+	if (nftnl_udata_parse(truncated_len, sizeof(truncated_len),
+			      count_attr, &num) < 0)
+		print_err("nftnl_udata_parse failed");
+	if (num != 0)
+		print_err("callback ran on truncated attribute payload");
+
+	nftnl_udata_buf_free(udbuf);
+
+	if (!test_ok)
+		exit(EXIT_FAILURE);
+
+	printf("%s: \033[32mOK\e[0m\n", argv[0]);
+	return EXIT_SUCCESS;
+}
-- 
2.56.1

