Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637015;
	b=1xY18PGZZr/ZennS6m9/oO+pn4YV4p5nDDg1gFZgA1bjwCzSMfsBPHMRapQHMXUPn3sQ
	 12GgRVZ94NWZg0NSooIjdsol5t5ymnK2X8K8GNaFnqu0K9M6mqUmVoNPH7iGKC2xnIBjq
	 64IOpi1tinStpzWH4EB/bssbtn4x/0JJBZfVLDjb+1cBRpUdKYa0TvTGgVZUr/OXnuRCi
	 hrRZxJtL6qTLV9itK1qp8B1Ow5z1wjThwzbbDTvuDjpRfbbbgVlfA+UsxjKDWX1H5Kffz
	 eZgwsxECYNZJ6rPoHebNjznmUYORLMIFLGRw1lXIixtXfaPrn0ldw3RPeoYTbW2c3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637015;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lkqGpuqgyf9UYcpts8MRAybywfJ1RJum9zaHtuYVcVU=;
	b=Y7xAjAyq/3UKXMVSz/y2v9sl81DG6H+SwG4TajOIUpjWtBR8BGMCDfszRRFu123bK9Gm
	 sJSz7a1ukB6lLJc1X1qJqfruSMUKRxZ0ymRth0GddcIgz0I/u17JQnHmxmSVZfIFyx6I6
	 3GW8X3UhsS81yPEQQUCxdbFZYkjEFQ+YUeB0o1kPfnYuQRGRURLb0qX6ubMNMcVdEVncS
	 GDgUs+sX0tC2MRwVQl6l7UpZiUeLwnHtb3z97jCsDaPEEnW1634gj+noejejF01pCssfP
	 HmmwzrwM2YB1nMs07AFVj1aSr+mZk5ea+QmCkXy9zriZIvvyyIUr4CX15WY9aIOpYWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74F0606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 368B4603C7; Wed, 30 Dec 2026 14:23:33 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 06/10] src: make nftnl_*_set_array() argument const-correct
Date: Wed, 30 Dec 2026 14:22:53 +0100
Message-ID: <20261230132257.26319-7-fw@strlen.de>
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

nftnl_chain_set_array() and nftnl_flowtable_set_array() take a
'const char **' argument although they only read from the array.
Callers that pass the result of the matching getters, which return
'const char * const *', need a cast that discards const.

Change the parameter type to 'const char * const *' so the getter
result can be passed back without a cast.

This does not change the ABI: the symbol names in libnftnl.map are
untouched and both types are passed as a single pointer argument
with identical representation, so no library (soname) revision bump
is needed.

The change is source-visible only: tests already passed
'const char *' arrays.

Passing a non-const 'char **' array now need an explicit cast.

There are no such callers in netfilter at this time,
neither nftables nor iptables call these functions.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/libnftnl/chain.h     | 3 ++-
 include/libnftnl/flowtable.h | 3 ++-
 src/chain.c                  | 2 +-
 src/flowtable.c              | 2 +-
 tests/nft-chain-test.c       | 4 +---
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/libnftnl/chain.h b/include/libnftnl/chain.h
index bac1f5f8af77..51d35f2adac0 100644
--- a/include/libnftnl/chain.h
+++ b/include/libnftnl/chain.h
@@ -49,7 +49,8 @@ void nftnl_chain_set_u32(struct nftnl_chain *t, uint16_t attr, uint32_t data);
 void nftnl_chain_set_s32(struct nftnl_chain *t, uint16_t attr, int32_t data);
 void nftnl_chain_set_u64(struct nftnl_chain *t, uint16_t attr, uint64_t data);
 int nftnl_chain_set_str(struct nftnl_chain *t, uint16_t attr, const char *str);
-int nftnl_chain_set_array(struct nftnl_chain *t, uint16_t attr, const char **data);
+int nftnl_chain_set_array(struct nftnl_chain *t, uint16_t attr,
+			  const char * const *data);
 
 const void *nftnl_chain_get(const struct nftnl_chain *c, uint16_t attr);
 const void *nftnl_chain_get_data(const struct nftnl_chain *c, uint16_t attr,
diff --git a/include/libnftnl/flowtable.h b/include/libnftnl/flowtable.h
index 168f8334cdb1..9da90c17a3bf 100644
--- a/include/libnftnl/flowtable.h
+++ b/include/libnftnl/flowtable.h
@@ -41,7 +41,8 @@ void nftnl_flowtable_set_u32(struct nftnl_flowtable *t, uint16_t attr, uint32_t
 void nftnl_flowtable_set_s32(struct nftnl_flowtable *t, uint16_t attr, int32_t data);
 void nftnl_flowtable_set_u64(struct nftnl_flowtable *t, uint16_t attr, uint64_t data);
 int nftnl_flowtable_set_str(struct nftnl_flowtable *t, uint16_t attr, const char *str);
-int nftnl_flowtable_set_array(struct nftnl_flowtable *t, uint16_t attr, const char **data);
+int nftnl_flowtable_set_array(struct nftnl_flowtable *t,
+			       uint16_t attr, const char * const *data);
 
 const void *nftnl_flowtable_get(const struct nftnl_flowtable *c, uint16_t attr);
 const void *nftnl_flowtable_get_data(const struct nftnl_flowtable *c, uint16_t attr,
diff --git a/src/chain.c b/src/chain.c
index 34fa295552a1..d50572a0001f 100644
--- a/src/chain.c
+++ b/src/chain.c
@@ -293,7 +293,7 @@ int nftnl_chain_set_str(struct nftnl_chain *c, uint16_t attr, const char *str)
 
 EXPORT_SYMBOL(nftnl_chain_set_array);
 int nftnl_chain_set_array(struct nftnl_chain *c, uint16_t attr,
-			  const char **data)
+			  const char * const *data)
 {
 	return nftnl_chain_set_data(c, attr, data, 0);
 }
diff --git a/src/flowtable.c b/src/flowtable.c
index fa9cf5a4100b..14020f91b738 100644
--- a/src/flowtable.c
+++ b/src/flowtable.c
@@ -171,7 +171,7 @@ void nftnl_flowtable_set_u64(struct nftnl_flowtable *c, uint16_t attr, uint64_t
 
 EXPORT_SYMBOL(nftnl_flowtable_set_array);
 int nftnl_flowtable_set_array(struct nftnl_flowtable *c, uint16_t attr,
-			      const char **data)
+			      const char * const *data)
 {
 	return nftnl_flowtable_set_data(c, attr, data, 0);
 }
diff --git a/tests/nft-chain-test.c b/tests/nft-chain-test.c
index 8ae94ffd005b..9aba8d17f8e9 100644
--- a/tests/nft-chain-test.c
+++ b/tests/nft-chain-test.c
@@ -81,7 +81,6 @@ static void cmp_nftnl_chain(struct nftnl_chain *a, struct nftnl_chain *b)
 int main(int argc, char *argv[])
 {
 	const char *devs[] = { "eth0", "eth1", "eth2", NULL };
-	const char * const *cur_devs;
 	struct nftnl_chain *a, *b;
 	char buf[4096];
 	struct nlmsghdr *nlh;
@@ -131,9 +130,8 @@ int main(int argc, char *argv[])
 
 	/* re-set with the object's own getter result: this used to make
 	 * nftnl_str_array_set() read freed memory */
-	cur_devs = nftnl_chain_get_array(a, NFTNL_CHAIN_DEVICES);
 	nftnl_chain_set_array(a, NFTNL_CHAIN_DEVICES,
-			      (const char **)cur_devs);
+			      nftnl_chain_get_array(a, NFTNL_CHAIN_DEVICES));
 
 	nlh = nftnl_nlmsg_build_hdr(buf, NFT_MSG_NEWCHAIN, AF_INET, 0, 1234);
 	nftnl_chain_nlmsg_build_payload(nlh, a);
-- 
2.56.1

