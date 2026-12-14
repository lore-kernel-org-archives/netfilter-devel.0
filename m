Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270417;
	b=GpBf0MlNWm8vRjZVQo/jc1V8TroJTs/rT1sgMfLL7YjBcGUdgNFN8WWQzKM4wwxZQrCU
	 Gs0gTXq43NdY4wvu+jz9+y3IdYb4dOcWVpfvdyek72CGW6+m6yOAsMvRrGgVWWHeCY3qj
	 oNSxWDihscOTE5NhEFHb/LOqcKY/fNNp9ZtAFhpqwHipqJCSi2eRVBUugVJDR0mZjecLK
	 X5Gs+9EK1BAO1Dsg6NHaNSeDeDQAFM6GHivpSWfYzeOn84BD28U16n821uiRwShkMXvo2
	 Z8pnNHElRHRewqgWX9D4TsAXIHNwQojgDuRN4NS12qZa1JI3tFketaq9QcbvR6QXZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270417;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xCRDc4OLsDfjCr4WU8Od0xTfigHgTyApBS4Uj4L/AsU=;
	b=ZuFC+Ie/Lj93Fz7ghtsThQqYfQcPrfRmKZREfbqNbLpqRBA2ObEW7R39FQSQwkoLccui
	 Kj3AS4n857+ERDQ8khNK2cwaaN6o4K4sztmdaFSR5Y4UXNy39iGrfRavBGNsNH2xXNzjI
	 1g8S+fZzR1P6iEr/oCFDNC1pudsf1+t76H++gZw+vvzhz4LHu6/xvc8b5G9QYuW4W3nMM
	 IBPkZ0vIMbEH6DtFgPqaOUqm9cKOyKnKZS8cWFYFxbtK1EFxcxLF4SIxN9tnD+S//A1xM
	 A8xAy3hJfc/uBIuGUDSh2aNgl77ubRbxJUZOfE6STUiljNmEcs5E/qLIpVLTaXMLDMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DABE606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DABE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id C3DDB60295; Mon, 14 Dec 2026 18:46:55 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 13/15] fib: avoid out-of-bounds read with negative subscript
Date: Mon, 14 Dec 2026 18:45:51 +0100
Message-ID: <20261214174553.4796-14-fw@strlen.de>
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
 `fib_result_str` assigns a `uint32_t` field to a signed `enum nft_fib_result` (int),
 i  values >= 0x80000000 become negative and pass the `result <= NFT_FIB_RESULT_MAX`
 guard.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/fib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/fib.c b/src/fib.c
index f39da9331654..4c7f632d1e81 100644
--- a/src/fib.c
+++ b/src/fib.c
@@ -64,7 +64,7 @@ const char *fib_result_str(const struct expr *expr, bool check)
 	    flags & NFTA_FIB_F_PRESENT)
 		return "check";
 
-	if (result <= NFT_FIB_RESULT_MAX)
+	if (result >= 0 && result <= NFT_FIB_RESULT_MAX)
 		return fib_result[result];
 
 	return "unknown";
-- 
2.56.1

