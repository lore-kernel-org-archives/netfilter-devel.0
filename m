Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=76.223.180.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473770;
	b=KiwRmDKP5SB5FebQ/uN9iLueP2WrmuJpK6v6rZNMFspYw656OxjjgfiMTDiRkiE6GltD
	 UPk96f1kJA6KzuIBwReZDgDfc303DV1bUtbJd47HKTNJOTguh/m19BTQc2Ytbgk5mFpz/
	 VUZmlH4o2F4QrhQKGVeQ0AlZKH51qwZ6swUpVUSQQVCK7c2AYGsKwHk4QowWnlhZl4PWm
	 6y++ObmTJde80+3nBvML9nMYY1cPbAAxtEK1QLJrKTDWROEhsMqqBupnk8+yLcVNFbj4i
	 sS9CDrkDvnLaja6S0XHm0WR8E7Y1uZdQ+MA45Wyd/rDrdL6RZNbq28lvACNZcpXPTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473770;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=M10AHfbOqccDzuOPR6W9NJayvKcmnuKgqTTA9mEtMDg=;
	b=TEd2nzSIZnQ6FGnZzWu7pqNWxLXLHNDWu2JPmzD556Njjt1DMstOTPXw8Gs9opApm66u
	 x6a2qLMWpLCZDtQrSR+57LLezg49+jYsuseOg5kOpSWFKtQ8X/dz58nN9TpGVOxwkQyFp
	 vo/LqKgzH+jPDUL6hwy9C7/uGij63bAbksL0Gm8cOipD9hzKW1dHlPkbS/L9WD2LqUQ8H
	 1qnpRjvwKxheDxI5ymFjKsI7tRtsjz/tVnN0DbXEoCcey2ZXZ4yVvg/0KgRqyfkjmTYKd
	 ukjvuZrPFoMDH6GYH/JvA2L9i+/NcAfo2jL2CobOYIFe+mqzVfkbd7vBsovimU7BZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blackroot.com.np;
	spf=pass smtp.mailfrom=bounce.blackroot.com.np;
	dkim=pass header.d=blackroot.com.np header.i=@blackroot.com.np header.a=rsa-sha256 header.s=z4pag54trnftrhopirtm7nk4cbjo2ims header.b=J2B06Umo;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=rlntogby6xsxlfnvyxwnvvhttakdsqto header.b=ieXPXu1j;
	arc=none smtp.remote-ip=76.223.180.40
Received: from c180-40.smtp-out.ap-south-1.amazonses.com (c180-40.smtp-out.ap-south-1.amazonses.com [76.223.180.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BF8606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=blackroot.com.np
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bounce.blackroot.com.np
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackroot.com.np header.i=@blackroot.com.np header.a=rsa-sha256 header.s=z4pag54trnftrhopirtm7nk4cbjo2ims header.b=J2B06Umo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=rlntogby6xsxlfnvyxwnvvhttakdsqto header.b=ieXPXu1j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=z4pag54trnftrhopirtm7nk4cbjo2ims; d=blackroot.com.np;
	t=1798473767;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=0/rg2zzPCwLBvCyzlR8rRAvq3Lx3cHqw5k5NnZ/lmps=;
	b=J2B06UmoyoZ/uThaECft5IpHvfVvvKJls9CSSweMp0Pu8qDTldWLccD7kHeeA3Ef
	EvMB020V928ux6eBOP6ssor4+Npjh6+jqvKlLviHwpNNv+fXrmN8TejHhoVlxZEFLV5
	V16aP5xCEX8SxprKYQT7Of2WBC2XR+QlFYPgmM2D9XLsxtBo0R4Myz5ExqI3LFex/Pv
	lWoG5qekFOnPAq7WSypbMLcv57LoP/zHVr1sgekDewlVkzrieEZBzGdFqgmJq3okd28
	3FsuLW0AtmRP7QahKhk3r4gBLH1A8u2SUdk9O1UcrJXDyNv92jmmQJvWkvp9a03tn0h
	Iv7mD6sn9w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=rlntogby6xsxlfnvyxwnvvhttakdsqto; d=amazonses.com; t=1798473767;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=0/rg2zzPCwLBvCyzlR8rRAvq3Lx3cHqw5k5NnZ/lmps=;
	b=ieXPXu1j5tS2W4IjaVSi/hs9SV2NWmFZCi3mVZppHDlG+QMK9h0DkIvXT0OyTh0b
	U+GY1Fulz76aLA6yennDyCn67XSoJVIw7TVBRclXDSrzBIS87Fnt5kOcwRweIRSpme2
	onAoD2EscuqLELm7A44JDeOe3O1vrmqd+CJVE37w=
From: "Vision K.C" <vision@blackroot.com.np>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org
Subject: [PATCH] netfilter: nft_set_pipapo: fix big-endian range expansion
Date: Mon, 28 Dec 2026 16:02:47 +0000
Message-ID: <010901a2bd63d922-53609c90-154a-4883-821c-d08a1bd2759f-000000@ap-south-1.amazonses.com>
X-Mailer: git-send-email 2.56.1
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
Feedback-ID: ::1.ap-south-1.fZa9NZRJe7JrE+/5R1l2VCVWS4DWJdJGU87VTKte2f0=:AmazonSES
X-SES-Outgoing: 2026.12.28-76.223.180.40

From: Vision KC <vision@blackroot.com.np>

pipapo_step_diff(), pipapo_step_after_end() and pipapo_base_sum() contain
__BIG_ENDIAN__ branches that address the network-order key byte array from
the opposite end compared to the little-endian path.  pipapo_insert() and
pipapo_get_boundaries() always interpret the key bytes as MSB-first network
order, regardless of host byte order.

On big-endian systems this mismatch makes pipapo_expand() collapse a normal
range to a single rule covering only its start key.  When such a ranged
element is deleted, nft_pipapo_remove() reconstructs the boundaries, fails
the comparison with the stored KEY/KEY_END, emits WARN_ON_ONCE() at
nft_set_pipapo.c:2142 and returns without dropping the mapping.  The
transaction still completes and frees the element, leaving a stale element
pointer in the lookup table that can be dereferenced by later lookups or
set destruction.

Remove the endian-conditional branches and always use the network-order
byte addressing that was previously selected for little-endian builds.
Host endianness does not affect the layout of a network-order byte array.

This issue was identified and analyzed with the assistance of an AI coding
assistant (Blackroot) from a session focused on reviewing nft_set_pipapo
range expansion and preparing a minimal defensive fix; the assistant
proposed this change and performed the build and isolated QEMU regression
testing.  Tested on ppc64 big-endian KASAN and x86_64 little-endian KASAN
kernel builds.

Fixes: 3c4287f62044 ("nf_tables: Add set type for arbitrary concatenation of ranges")
Signed-off-by: Vision KC <vision@blackroot.com.np>
---
 net/netfilter/nft_set_pipapo.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/net/netfilter/nft_set_pipapo.c b/net/netfilter/nft_set_pipapo.c
index a40f9d952184..99cdd4d1bfb5 100644
--- a/net/netfilter/nft_set_pipapo.c
+++ b/net/netfilter/nft_set_pipapo.c
@@ -1045,12 +1045,8 @@ static int pipapo_insert(struct nft_pipapo_field *f, const uint8_t *k,
 static bool pipapo_step_diff(u8 *base, int step, int len)
 {
 	/* Network order, byte-addressed */
-#ifdef __BIG_ENDIAN__
-	return !(BIT(step % BITS_PER_BYTE) & base[step / BITS_PER_BYTE]);
-#else
 	return !(BIT(step % BITS_PER_BYTE) &
 		 base[len - 1 - step / BITS_PER_BYTE]);
-#endif
 }
 
 /**
@@ -1074,11 +1070,7 @@ static bool pipapo_step_after_end(const u8 *base, const u8 *end, int step,
 
 	/* Network order, byte-addressed */
 	for (i = 0; i <= step; i++)
-#ifdef __BIG_ENDIAN__
-		tmp[i / BITS_PER_BYTE] |= BIT(i % BITS_PER_BYTE);
-#else
 		tmp[len - 1 - i / BITS_PER_BYTE] |= BIT(i % BITS_PER_BYTE);
-#endif
 
 	return memcmp(tmp, end, len) > 0;
 }
@@ -1095,11 +1087,7 @@ static void pipapo_base_sum(u8 *base, int step, int len)
 	int i;
 
 	/* Network order, byte-addressed */
-#ifdef __BIG_ENDIAN__
-	for (i = step / BITS_PER_BYTE; i < len; i++) {
-#else
 	for (i = len - 1 - step / BITS_PER_BYTE; i >= 0; i--) {
-#endif
 		if (carry)
 			base[i]++;
 		else

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

