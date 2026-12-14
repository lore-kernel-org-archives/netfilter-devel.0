Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270400;
	b=yoeEI3P1eGcyYAVAN7JbUtgd/mOgBk8StCw3jpTIFFOdzqdPPl5tkm/U1Q22VaizA7du
	 vi9kjEkXTiRET6FgOgu/umcyQuZgAqZlBVAoFmAnBzCoEYHKjAL4P0R+JS+svaQqAjA2R
	 pvJ6CuZ6CaTPHsnpZF0ShKujy79eFmJxIS5nP6je3Llx19zVAOeffrD6NctIoKIAlskBn
	 ENZlpFp4hq+mgcLJ7cDFrc1wPqajdIcu/dCMvVb6VwVxtpTz2+mT6K2Yiw2tydPCEb6ZE
	 52lygRtzLu8KPOs6U9EO2xjXuwN2SD3qVbf/tf7s1OsX0MbqAqv/wUP86BTayCBArBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270400;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HgDmN4slYrHkp6NTpzJO1T+21/hjHqwxbIybS9yioyk=;
	b=l5uDS0b3oKWg2FgnFh14DfLt8ZxliqZjofBcntOeUp+q5mP54f4qELfBsOlkDiHy14xk
	 djPlvfjcZRG6PYjqs2qjHQX2LlWfidwQPANTXBALDDfMRhia2gdTpO5T0EBInOWPU8ezI
	 MQARlHtR3dPi1292H7zSXuPZe9jW7q093jXwqQfnnQbQdDlOv1/nEh/lDWH4c2mVNxByr
	 lKewJ7k+yaFwhh/vgrRS3QT2K/JnhcE9dJM41Fy2a47HtTKwpz1bTk7j9Hr3C1hPFHid3
	 1MSpwwt9lslDzxCcIi3LFmzB46d41kK1QyRpv2T6FZRQOcACsN6E1U2H5YQJdMasPew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C41B606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C41B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9685B6028B; Mon, 14 Dec 2026 18:46:38 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 09/15] segtree: fix possible limb buffer double-free
Date: Mon, 14 Dec 2026 18:45:47 +0100
Message-ID: <20261214174553.4796-10-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214174553.4796-1-fw@strlen.de>
References: <20261214174553.4796-1-fw@strlen.de>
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

LLM finding:
 Double-free of the GMP limb buffer in `add_interval` caused by
 `interval_to_range` taking `mpz_t` by value and reallocating the
 shared `_mp_d` pointer via `mpz_add`, leaving the caller's copy
 dangling before `mpz_clear`.

 // In add_interval():
 mpz_t range, p;            // local stack variables
 mpz_init(range);           // range._mp_alloc=0, _mp_d=&dummy_limb
 mpz_sub(range, expr_value(i)->value, key->value);
 //    -> mpz_abs_sub -> MPZ_REALLOC(r, an) -> gmp_xalloc_limbs(an)
 //        range._mp_d = heap_ptr_A,  range._mp_alloc = A
 mpz_sub_ui(range, range, 1);
 //     -> MPZ_REALLOC(r, an) (same size, no realloc)
 expr = interval_to_range(low, i, range);
 //     range is COPIED by value: param._mp_d = heap_ptr_A, param._mp_alloc = A

 // In interval_to_range():
 mpz_add(range, range, key->value);
 //     -> mpz_abs_add -> MPZ_REALLOC(r, an+1)
 //        an+1 > A  (because an == A in the common case)
 //        -> mpz_realloc -> gmp_xrealloc_limbs(heap_ptr_A, an+1)
 //           -> realloc(heap_ptr_A, ...):  *** frees heap_ptr_A ***
 //        param._mp_d = heap_ptr_B (new),  param._mp_alloc = an+1
 //     Caller's range._mp_d still == heap_ptr_A  (NOW FREED)

 // Back in add_interval():
 mpz_clear(range);
 //     -> gmp_free(range._mp_d) == gmp_free(heap_ptr_A)
 //        heap_ptr_A was already freed by realloc -> DOUBLE-FREE

Fixes: ada50f84bf5a ("segtree: split prefix and range creation to a helper function")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/segtree.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/src/segtree.c b/src/segtree.c
index 1dc94688aee1..405657e8ac04 100644
--- a/src/segtree.c
+++ b/src/segtree.c
@@ -550,7 +550,7 @@ static struct expr *interval_to_string(struct expr *low, struct expr *i, const m
 	return __expr_to_set_elem(low, expr);
 }
 
-static struct expr *interval_to_range(struct expr *low, struct expr *i, mpz_t range)
+static struct expr *interval_to_range(struct expr *low, struct expr *i, const mpz_t range)
 {
 	struct expr *tmp, *key;
 
@@ -562,8 +562,7 @@ static struct expr *interval_to_range(struct expr *low, struct expr *i, mpz_t ra
 				  low->byteorder, key->len,
 				  NULL);
 
-	mpz_add(range, range, key->value);
-	mpz_set(tmp->value, range);
+	mpz_add(tmp->value, range, key->value);
 
 	tmp = range_expr_alloc(&low->location, expr_clone(key), tmp);
 
-- 
2.56.1

