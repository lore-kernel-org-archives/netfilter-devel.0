Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633965;
	b=M5qaEcXIwjdCjUXovNvr/qztEyVvAQ358k6pJlOTWvRTAyOPJ0Nb+O/8MVDTOhR4G0co
	 MdJ+v3ToKzyotYF4nccy8jyygNm9xRKy7WjiP3j2AWYDyzl+i3UTcv57/amrJNbEsmF9/
	 y0amuveJ3b0hBGrm9l/8ZubO0c6DwT3vKdUqyIMS3Rt2eGn3KUEIQaiIh1qrsXKuFD9ig
	 IQMxFSF9jjo5RgO0QPPrILRSfnpXX2BizDiRzHhG/pI6ns+XhZpq6mgV7Bj5RdzOrfd+T
	 kCe3x0ZNIchaEn5SXkRqZnhyrWs0+A0ltDtqGNR5IK6m5RAfhGRdpV+wFwhgqok0rMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633965;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0LYDLZ3bHuNtsfRiCjZwjyIBHsP4EBkkxvZQnxTwjHo=;
	b=fH3PjUMw64mF76/zEfPtX2ouYjbcHxUviRVtfS8ctzvqgBmP5oSxcBms8XRO5sTjUx40
	 lqkQWfEPv3RrwNj/+15YwOwz8fRyiPtblkR5HTS1JFC4W2OpW6D9f1USD1g5bE5WOKfTK
	 IegChIC8HbHfuWqfEIm9YN/XtWQ7mX1NQkvfH2LkNCupFQIy2/xMt4Cq2uN4K1X5L+olJ
	 cxeaYk009161VLYsuyxHzy1ncAZlrIPJmWJQc1FCChAnPfqBLkhr1ChzPZ80UHXswrhem
	 8HidOD4Tc+S5NVWCu/KD9t+yzjerdvibPcph5cclrrcUZCjLcHBKs+4vtmfC6PkCjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFAB606A335
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFAB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 8E5D1603D9; Wed, 30 Dec 2026 13:32:37 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 1/8] expr: tolerate non-byte divisible constant expressions
Date: Wed, 30 Dec 2026 13:32:16 +0100
Message-ID: <20261230123223.19004-2-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230123223.19004-1-fw@strlen.de>
References: <20261230123223.19004-1-fw@strlen.de>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLM finding:
 `constant_expr_join` computes the stack-buffer size as
 `(e1->len + e2->len) / BITS_PER_BYTE` but splits the export into
 `e1->len / BITS_PER_BYTE` and `e2->len / BITS_PER_BYTE` bytes each; when
 neither operand length is a multiple of 8, the two truncated quotients
 sum to less than the total, leaving a trailing byte of `data[]`
 uninitialised and driving a zero-length call into `mpz_export`
 where `(…+size−1)/size` divides by zero.

I can't spot a constant_expr that would not end on a byte boundary,
but then again lets just change this to accept such inputs.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/expression.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/src/expression.c b/src/expression.c
index 870c7ee1db7d..ba3d7f0ff684 100644
--- a/src/expression.c
+++ b/src/expression.c
@@ -508,16 +508,17 @@ struct expr *constant_expr_alloc(const struct location *loc,
 
 struct expr *constant_expr_join(const struct expr *e1, const struct expr *e2)
 {
-	unsigned int len = (e1->len + e2->len) / BITS_PER_BYTE, tmp;
+	unsigned int len1 = div_round_up(e1->len, BITS_PER_BYTE);
+	unsigned int len2 = div_round_up(e2->len, BITS_PER_BYTE);
+	unsigned int len = len1 + len2;
 	unsigned char data[len];
 
 	assert(e1->etype == EXPR_VALUE);
 	assert(e2->etype == EXPR_VALUE);
 
-	tmp = e1->len / BITS_PER_BYTE;
-	mpz_export_data(data, e1->value, e1->byteorder, tmp);
-	mpz_export_data(data + tmp, e2->value, e2->byteorder,
-			e2->len / BITS_PER_BYTE);
+	mpz_export_data(data, e1->value, e1->byteorder, len1);
+	mpz_export_data(data + len1, e2->value, e2->byteorder,
+			len2);
 
 	return constant_expr_alloc(&e1->location, &invalid_type,
 				   BYTEORDER_INVALID, len * BITS_PER_BYTE,
-- 
2.56.1

