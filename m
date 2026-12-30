Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613882;
	b=GZOgxva6gmYamS6Es+y1cf6IfVQqSjOVxArKp5yFbWvxC3fkG2R280QM3c8k44GzEO+F
	 QKIH8LPRLc3qlbFktYkTeG+ClbhzOd2poeVuM5lC5EWi9JMT0JybnMzLj9A6PwO11ekSR
	 gfvGSDiJAbwRwZ70uXyFirUcz5Vk4zGcm9Uai6kFIo8xIPwygAba/o2E5apVpSEvgDW5V
	 Bcoc24jVkyFghseluHVXVI8Y4yDCVTEcRkJAPPd66e06Mg+W5o5T7D5vDxPVkn4ddyspN
	 zOxRFS+wld2JAF1lkoAxUStXOLnvHWMAgkT18u42WF+sL+pBo/Xe+GfavBkkWEznjjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613882;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ci09Y0ZCiUFyma6PLpwgw2QYDh6+mY1SGL2yqnoXslM=;
	b=40PuueVrdXKVkbsV68lpB/VuxbehZY6aEnK1tT1zDYReqaM0LQv3Jvk+ny9ls8dL8mQl
	 4ifvva0IDR+8mEAdgRxalPHlHERJ2AyFOMFkCTvkI/se6Xvop+sVGIi7KgRQ9TrjrppUh
	 UgwFTqOoBcvrLp03IsJkVco4q8KnnmiMsoQ/rWChpym0S8rwi9HboUh24pZb15QY92+Ql
	 38WOfhSfIRNxqusRtOusBaM198dckfItdntRGLRZ769NUPGFJPxynVK+GNgapTQbf+XbX
	 E8Xdj5Xx0ga0jiBrCgFcf8fBGXoiCtODX6NhFdkii3pZzPurAeRBqSGdZyBFjHNbXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sCJw+np6;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E76606A31F;
	Wed, 30 Dec 2026 06:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sCJw+np6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798613876; bh=ci09Y0ZCiUFyma6PLpwgw2QYDh6+mY1SGL2yqnoXslM=;
	h=From:To:Cc:Subject:Date;
	b=sCJw+np6CMZbY4yg46afU7ONZdfyUe2bpX2iZrEFps3hOtI3Qinmuc6oDm5Z8JMWg
	 2sIV/TJZHVhvd/GcMjbPVNbjwiDBxNlpAIYaIp+SZQmz4ZKOmBAr7Auv5sABsPxfjH
	 1MgiyM+TuDHWHu1UNKcCTSqsMXVBDf5C9SiIBXYQ=
Received: from martis.localdomain ([110.178.14.218])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id E7526A3F; Wed, 30 Dec 2026 14:57:53 +0800
X-QQ-mid: xmsmtpt1798613873tqpodcn20
Message-ID: <tencent_1C2D556978BC5F72E8A2AAC72566D51FAF06@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5ki1D2S1/bKvO21+YbaKXCUEQMEuaicyGcrPxDjZna2Uga4Wrna
	 /5ujRR4bt9d4/X1Ky1OYW1/FuX+R0crhlghLcGHqqLziQA1eOM7C6cMAG08Dv6R9a6ccZq5nz8ug
	 joLfkDYyjrpAlPo6K3jsnJzUCzBX9vpEcZQpO6BeeSuCct/ZIHuz7luqJYJuyaxCy0X8dY2ndKdu
	 Smwcc7ZyitjRyg9B/LbUiLfQHKLpgCItJy4eOHnUr9O+A8QgIzIyk8NVesvEN+vDiY2AD+YsTyoa
	 VGybJov+RpZ6W5wLDuzghE4OrI9sAGdMB0qE1gLMvQ7Wpv+khJsrtMpOQxbfnpujI3zWHuwF+PnD
	 mX+ZIWYUzvxN5w+uB2WyKJ/l0fQ4Cc/nPvRRSnNy7tn3f99aMy5Dt1XaVFh5x7RF1DUcELoJuMGW
	 XWxc5jcsHi2A/IWlmEwoIrie1B00ASPcmTgS3mZc6V+vMC4ZUhRLKOT9YulIiWG+HmtIFAu/ZHkc
	 BJPLMca5ysl6MS9bPcQxWhQjH/xSRJO+vfKlT3mSKsj/5S0Hyk9OLdcs/b1EsBUMPDaeUzHbchD9
	 QKq3jzFnsW/MO83j/ElurrxhRw4hygCdH3UC+5gD5qhQaWfA36mOmBXO+gf/aCwYPqYG+0uhD7fI
	 ptgvyHfHg7GGKVhNsbntZwvWcjvlIeWC7urZhoJ7DXERvfg1hiGxN08zt7/GuKzbLW1n+yYGPyhZ
	 rrZKqVSff03a8GnH2dHakkoufq/VvLIijz7KnYfgWiMOff8A+IKQ+pUQDr2LASXYZZsDbZdDB8pq
	 iN/rmnsnMuHFQNQs3PiNIUAO+TBo/hssAUtHKhGSHSXwSQh+gY1PX//K8Yq6iVjxZ9l97Xbxf+JN
	 SfMZEnxRf8RZIZTCQJaU7h/eA+wK173vKjFbhRM677qbrsgpX3BDiTDlhO+/oMZjpoXzSKm77CwI
	 yajVetXeR3UXcqX8Z6WzxkcmQ5T4BpuAr4zrzl3+ahBcY15LM2sJUraZQOdZsIoJbdndd/8mAbHW
	 csmSSzEtXLuPrSoW5UH6TE/fPv7eA3ur7jXA5ORy5y9Jux56PNROdFxGZSaUKQlv3P5MliFA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Haoxiang Lin <1328216639@qq.com>
To: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, coreteam@netfilter.org
Cc: Shirong Qu <qc_n3ep@outlook.com>, stable@vger.kernel.org
Subject: [PATCH nf v2] netfilter: nf_tables: do not mark reg_inited during set bind validation
Date: Wed, 30 Dec 2026 01:57:53 -0500
X-OQ-MSGID: <179861387341.43578.6641115767700930560@qq.com>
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
Cc: stable@vger.kernel.org
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
v2: add Cc: stable@vger.kernel.org tag; no code changes.
v1: https://lore.kernel.org/netfilter-devel/tencent_6D6C0D4AFBE20992E717393CCC304FFF4609@qq.com/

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

