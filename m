Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637006;
	b=LxIHfMn3GM9BL/cIypUoHBsljLyn44QD36HZGFIf3tKyTGbIk5rO5JCIVLvuBrVH+LVR
	 ZbT0j+6Edqaq0tbmoFySwJ5HeajLXMbRjmCVfXrPigISgHwezEHfCry0x47Ytf61itbj/
	 vHem+XBAO9Q6stBQGnQLVB8xG5tsROATr2NQw+n9SzlyHCG2WC8eFDtIL1zgrz7SvpEXg
	 7Cxl5MxtYMFzH92pEVW4q5wfKn3+20kg6Cu1a4Vt+AIIK3OFC0XJKElMQzgUTNJ7zmbbU
	 jNBjgiNAyz3155DOpQWxAYb+5848Uzhai1P1b6LDaQ/xVkw3RFST4yir01T626FtV6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637006;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XF17UnM8Omky222eGjg5mvM1Eu3sSq2wvoa/BfXVSko=;
	b=RJyXpVtow1iGFKxkdbJcf7Kja2lk96nO6l7UI2U7mC4LA7FFvpvJE21od/fHojq+pDOK
	 NpVbQfnvBHXwPrAXRa2LJLzzmUXTsbQZmp0xwOG3tyvZxnGtLbnLay1x6suR0femNRCTX
	 Epje0sdRNnBl5shxHHPCpiaV3y3nPawJuVKOIRCVs3I87umLoov2dCt84H/7pR4zi1b2D
	 1gTmaXNWnhG72PeCHtCrWVrdI6fDH+/Pg2jYhBLaRGP0Ia5AZKz7m7ZC9R3z3lwB/SWkG
	 Lmrgez4ePuEOUde1hKgnNf0HFdbpJ8yFMADzbLZEvI8sPBzME+9uL5cYRHRJI0QSyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8BB606A335
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8BB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9DA76603C7; Wed, 30 Dec 2026 14:23:24 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 04/10] src: str_array: fix use-after-free in nftnl_str_array_set()
Date: Wed, 30 Dec 2026 14:22:51 +0100
Message-ID: <20261230132257.26319-5-fw@strlen.de>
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

nftnl_str_array_set() drops the old array, including all strings in
it, before the replacement is allocated and populated.  If a caller
passes an object's own current array, the strdup() loop reads freed
memory.

The device array of a chain is exposed to applications, so this is
reachable via the public API:

    nftnl_chain_get_array(c, NFTNL_CHAIN_DEVICES)       // internal array
    nftnl_chain_set_array(c, NFTNL_CHAIN_DEVICES, ptr)  // ptr from above
      nftnl_str_array_set(&c->dev_array, array)         // array == sa->array
        nftnl_str_array_clear(sa)                       // frees array + strings
        sa->array[sa->len] = strdup(array[sa->len])     // reads freed memory

After the free, calloc() will typically hand out the block that was
just released, so the loop reads NULL entries and calls strdup(NULL):

    Segmentation fault (core dumped)  ./tests/nft-chain-test

Align with nftnl_set_str_attr() and nftnl_set_udata_attr(), which
duplicate the new value before releasing the old one.  As a side
effect, a failing call no longer destroys the old array.

There is no known user that passes the result of the getters back
into the setters, so no behaviour change is expected for existing
callers.

Found by an LLM based memory-safety audit.

Fixes: 0576274ad54a ("Introduce struct nftnl_str_array")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/str_array.c        | 23 ++++++++++++++---------
 tests/nft-chain-test.c | 15 +++++++++++++++
 2 files changed, 29 insertions(+), 9 deletions(-)

diff --git a/src/str_array.c b/src/str_array.c
index a983dd4114c1..eca0d8f86f2b 100644
--- a/src/str_array.c
+++ b/src/str_array.c
@@ -19,24 +19,29 @@ void nftnl_str_array_clear(struct nftnl_str_array *sa)
 
 int nftnl_str_array_set(struct nftnl_str_array *sa, const char * const *array)
 {
-	int len = 0;
+	int len = 0, i;
+	char **new;
 
 	while (array[len])
 		len++;
 
-	nftnl_str_array_clear(sa);
-	sa->array = calloc(len + 1, sizeof(char *));
-	if (!sa->array)
+	new = calloc(len + 1, sizeof(char *));
+	if (!new)
 		return -1;
 
-	while (sa->len < len) {
-		sa->array[sa->len] = strdup(array[sa->len]);
-		if (!sa->array[sa->len]) {
-			nftnl_str_array_clear(sa);
+	for (i = 0; i < len; i++) {
+		new[i] = strdup(array[i]);
+		if (!new[i]) {
+			while (i--)
+				free(new[i]);
+			free(new);
 			return -1;
 		}
-		sa->len++;
 	}
+
+	nftnl_str_array_clear(sa);
+	sa->array = new;
+	sa->len = len;
 	return 0;
 }
 
diff --git a/tests/nft-chain-test.c b/tests/nft-chain-test.c
index 62f2d7061194..8ae94ffd005b 100644
--- a/tests/nft-chain-test.c
+++ b/tests/nft-chain-test.c
@@ -81,6 +81,7 @@ static void cmp_nftnl_chain(struct nftnl_chain *a, struct nftnl_chain *b)
 int main(int argc, char *argv[])
 {
 	const char *devs[] = { "eth0", "eth1", "eth2", NULL };
+	const char * const *cur_devs;
 	struct nftnl_chain *a, *b;
 	char buf[4096];
 	struct nlmsghdr *nlh;
@@ -128,6 +129,20 @@ int main(int argc, char *argv[])
 	nftnl_chain_unset(a, NFTNL_CHAIN_DEVICES);
 	nftnl_chain_set_array(a, NFTNL_CHAIN_DEVICES, devs);
 
+	/* re-set with the object's own getter result: this used to make
+	 * nftnl_str_array_set() read freed memory */
+	cur_devs = nftnl_chain_get_array(a, NFTNL_CHAIN_DEVICES);
+	nftnl_chain_set_array(a, NFTNL_CHAIN_DEVICES,
+			      (const char **)cur_devs);
+
+	nlh = nftnl_nlmsg_build_hdr(buf, NFT_MSG_NEWCHAIN, AF_INET, 0, 1234);
+	nftnl_chain_nlmsg_build_payload(nlh, a);
+
+	if (nftnl_chain_nlmsg_parse(nlh, b) < 0)
+		print_err("parsing problems");
+
+	cmp_nftnl_chain(a, b);
+
 	nftnl_chain_free(a);
 	nftnl_chain_free(b);
 
-- 
2.56.1

