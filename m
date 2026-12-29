Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547415;
	b=4QVyCrVJ3+OolinrsGLy1/RhmMS4uxL5yT5keDyKcQVask5M/1SeISpx8xV9XxPni7bM
	 dqY+dTReTR6C8BWZVBNrKcgnm1urv+O13dvj3Oae4XXyG/l5dXka8ty5qMQ5qJ8o5TMfr
	 pMop9NGUk1f82TXkajg7sAlANdiz3TLWjsl9viPtPHpVzHTRECsIJ4DidIbQw023Kv38H
	 ekhGjB+I9jrchajPNFWDsifpI0Vdm7fMeDcmTDUQ65W648Od/CcOlv72V9l/1Qe8w/FzI
	 3/chs++S93E1/fBJm4koEhnQsCFpixwnkCRTXdqLOhk62Rl0kyZUPkqcP+ZlzC7hNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547415;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GgixBONBvUjWX+lXE8N0A1/z1LGxloAJNUanmxayBYI=;
	b=eXVhJexLuNkm5z6xDXMYhsQ5ndgmwbs7yoIb1ymr83fymG6xWML83G45xeb/9cIgY/rj
	 wZACnBlZI6HlwQOCNYsZnX2iOXkt/1K4aH3QqHySCIOqLhIurNJ1okrIGXmRl7t+TwzmZ
	 w7rX9icwQOt17WDOwOnezv3OfsYqEerne8gvLbi/F44vxu1vmeQ057DwD2X8kzXFkK9z7
	 elnWsT8ssKTKYDAC7f2nI9OxHRGasVkFa1ka+NkS1zft9Z9YKMdLYg0rFajuPT5JN1qiK
	 GyEoQstVySFEp4nre0E3di7kwqDTu5ochbdR0H4yhWn05WJrdFRlONlyLLQ4snlNb6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fY1Ih6N8;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94F7606A335
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 12:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fY1Ih6N8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798547409; bh=GgixBONBvUjWX+lXE8N0A1/z1LGxloAJNUanmxayBYI=;
	h=From:To:Cc:Subject:Date;
	b=fY1Ih6N86DwBTxiL/NKBX+5Ffcl5k2f0Ym6O/rTJvDqVbhgW+fSSf6pUl9jWSXFNS
	 7j2kO471+R60pSZl1CdjPbw62C++eJwIRRQPwPybpMzUG8WRENCTRF6qBkUpuWLyLS
	 SX5LMXdE4A+hETtEu1da2TZmRu2qoJLtZATj7EeI=
Received: from martis.localdomain ([110.178.11.222])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 78629429; Tue, 29 Dec 2026 20:30:06 +0800
X-QQ-mid: xmsmtpt1798547406tmf9bzcdf
Message-ID: <tencent_6D6C0D4AFBE20992E717393CCC304FFF4609@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GevpqaKte0ffKVZa72guOc7hgUSvuXE/w83PKduu7KKaNhJ4Fwl
	 P3a9bKQRZdO/dj3IQdzg6vEDO8gTj2USswJ+e4j5Kr0FDRx+Y9c933NjN+YNt7jeDRAwwIjUTI5G
	 NDfT9T6HIS1spi3lrtJhIfAQk/loXdCgW4VXHyp8hFNNzwRV08WKEWZsvlgXtX/t4O5D85BQDX9H
	 Ja/4HVwToXgHZNW2HL/bTHQr68FuRUaNuYksMNj28W7QbmWpiPq2x9lIoiva2x6gdzJH0TOZ9/tW
	 R65NhZDvE+eVz3yBN/Rqaojpm7aqtxQfOw4ZMiU+qC9Lf7LX5zeVeu0oozxC+Z3jaoBOdIXLUaqn
	 oJDIh3yOUtmwvYG52E3p6+P1mBqqwM1p5qjSsNvlpFQyDBzp74P2UDAI7RxjpqLVj8doPgtTVu8d
	 BEbnU9WA5lzMeo+Y6OYrj69m5W8LllxUBjeRs7WJaMDHJs2oFU5T0FZ3v83nIKFqpZPwUyt5TiLH
	 IRK7HUsaduTaikfkW3gv7ySUGFb3HU3g9vYq6uIYURQRyQU6irJkX5F693yoMxdVH/OHSrj+I16K
	 VbgmxcOcAj2iUWmgNh05nekau9y/o5mn4I26bmRBbtKPvAOVOU2EyPufBxZkjuHagVdGlKaPY9Kq
	 GNsvd+UTZDUGEGaideND2cSxO+OxTgJ4d0Y/CVsEaY0qTRODjt2QrEzcLBjRb3r8dmlGxnG3bFnm
	 wpITarZEoovI0VrUAfv0BLIoGSWOpm2O9JctK7rrn71qkGhPVLToGfcE1Mjer65wHCeAGmJDEGb5
	 nqf1NtLJC2eOoRYQhaj4rtuPZ1nPpcW+4XNm/s63fuwGqLo/3wA4KrEWXT51yqQB22IJdsT6UibR
	 h16hMltmNBXj/iUGmbwgu7GBYFyO9rsX5gMepTWev1AtaTdmgbbxM2hZCO2vAeMVPx0y4YzV1BnS
	 zu0k4jC3VddWf3BBZSLjsgPmNzopS/W8QvVsqj+fk7qfO91k9eU6VGAFpyRMLGLukZUGnFJTOMkI
	 5/n4eWa9Cje9L7domwdqBiIIHBPBUgD5TfprdwHWgNTwZes3vK7WpA94Iu+DjmO9rZ8JS1Eg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Haoxiang Lin <1328216639@qq.com>
To: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 coreteam@netfilter.org
Cc: Shirong Qu <qc_n3ep@outlook.com>, Haoxiang Lin <1328216639@qq.com>
Subject: [PATCH nf] netfilter: nf_tables: do not mark reg_inited during set
 bind validation
Date: Tue, 29 Dec 2026 07:30:09 -0500
X-OQ-MSGID: <179854740952.2738906.13821278216437712985@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

nft_validate_register_store() currently calls nft_saw_register_store()
to mark bits in ctx->reg_inited. However, nft_validate_register_store()
is also called from nft_setelem_data_validate() during
nf_tables_bind_set() when binding a map set (NFT_SET_MAP) to a rule,
passing the rule's live nft_ctx.

When an nft_lookup expression references a non-anonymous map set without
NFTA_LOOKUP_DREG (lookup-only), or with NFTA_LOOKUP_DREG targeting a
register other than NFT_REG_1, nf_tables_bind_set() walks the set
elements and calls nft_validate_register_store() with
dreg = nft_type_to_reg(set->dtype), marking registers starting at
NFT_REG_1 as initialized in ctx->reg_inited even though those registers
are never written at runtime. Subsequent expressions in the same rule
can then pass nft_parse_register_load() and read uninitialized
struct nft_regs stack memory.

Move nft_saw_register_store() out of nft_validate_register_store() and
into nft_parse_register_store(), so only expressions that actually
parse and store to a destination register update ctx->reg_inited.

This issue was found via manual code inspection assisted by AI/LLM
analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM: a
rule with immediate + lookup (non-empty map, no DREG) + dynset is
accepted instead of returning -ENODATA, while identical control rules
without the non-empty map lookup are rejected with -ENODATA.

Fixes: 14fb07130c7d ("netfilter: nf_tables: allow loads only when register is initialized")
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 net/netfilter/nf_tables_api.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -11815,7 +11815,6 @@ static int nft_validate_register_store(const struct nft_ctx *ctx,
 		break;
 	}
 
-	nft_saw_register_store(ctx, reg, len);
 	return 0;
 }
 
@@ -11835,6 +11834,7 @@ int nft_parse_register_store(const struct nft_ctx *ctx,
 	if (err < 0)
 		return err;
 
+	nft_saw_register_store(ctx, reg, len);
 	*dreg = reg;
 	return 0;
 }
-- 
2.47.0

