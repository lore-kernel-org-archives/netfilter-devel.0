Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613901;
	b=p762EVEJfdAH6aEupMt/gJ4AAzAscIyO8+tvXSJTTRyYRizxJ28+mxYZB8l+yicmRhZ8
	 uXj+Dez8HIDvnI2VPvOWMwBM8OX4iBarRYoEO6ddHk4+ZaKTC5q/vNdeu2eJ7JuBNpFiR
	 p7sN7vXv5yITBchEVr3N22esMwOllLyOVt6NKjY7YADMNirOvB/wVTBej7P54wErTw1Ii
	 F/FSfU+F5zUjN0iftv8X5j8DkOJGt8OQQj0QEgzCXKxzigJBRcdahZXIf16wXrG4fe2ok
	 X7bRkSnqoCZU9kFJD5U75lYe33ybBVY7nUaD+bN2soYgRHee+e5rmMv3GYbdREAKi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613901;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ci09Y0ZCiUFyma6PLpwgw2QYDh6+mY1SGL2yqnoXslM=;
	b=kbw/V8iLyUoFfs5bwOE5/X2Yd5niQ+czoqzgHToix88wv31VhXPfgxilVBwUqjOtNX8K
	 cUvx49wGgi0K54EZfJW6emvGDqXOE2zy5HEFNIpO/7tQBuJ+7/tlesxNZlN3I44BmZQfW
	 LBCVEchyotplA2aGHzXW7nMnvF3RGTmkZ/41uocs4ab0IKfS7dcwEMW5KsPYjcQzLBCF8
	 P2bigDl2TNcP7q7fSNskSAiUcUl2U2oIbeHY3LneYaf0fxMxsJYXkEzH/Wzesj1iSCzJw
	 gK2M0UJWO78PVEZTmOaTdNtC0sx5el6jhx34yFsVZIik/nNnszgSF/YVzxhzlRioM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MBfyXXms;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50989606A689;
	Wed, 30 Dec 2026 06:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50989606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MBfyXXms
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798613889; bh=ci09Y0ZCiUFyma6PLpwgw2QYDh6+mY1SGL2yqnoXslM=;
	h=From:To:Cc:Subject:Date;
	b=MBfyXXmsHv/yA/dShdQbIkEWB/nIHLjiF46x2VTUUYG0P8Jazog7N1O+AJ4iA0Xsi
	 KH/ajfWjMwShycM0xrRSkUEL0R3lyH/AMXRIQvS7dgpNglrGCLF7uZm7wFze6kYf1a
	 rmcAB5qbISxoPU7yDnAtAnpFSKRWyeUChp2Xea7w=
Received: from martis.localdomain ([110.178.14.218])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E8318872; Wed, 30 Dec 2026 14:58:03 +0800
X-QQ-mid: xmsmtpt1798613883t3bzcojmi
Message-ID: <tencent_493075FF4A6C334AAFE237931D16693DB009@qq.com>
X-QQ-XMAILINFO: N8xf3Kn/xs1HgZ8jBx0OPrceX3GOGhV6lio/PXw5olDgy8WP4NO6dGBLfd1R/Z
	 hYUlXX234Hx0aS/+ZIgdJy9MCIZ6tM31uei2SkyEv+q9wLdtBEJlkvhkr1xrED81noEFDLOPJiJQ
	 uF0ls4SrGRmKHbv6ZtuzsulL9Nav42nM3N+lsHElNOOpIDeQcKagzyOexOliUHi9A0ZwEi7WzJJo
	 qPW8ZOZ2/WUt013UaQmLINY99QxRZaAvSBxssqNvyFC1H0x9H9uU+NkxMEgfdFIlku6oXZdqXnRN
	 EEEuvvNUEBfgPlggTzXd/TAVfBRNhV50zIqcqxYFPHVtHIPnOKd+xETGAvBomgKNfcTZaO5EyLAm
	 jbBVNiZOq+33CgongxFq0wtuMQ1cawJE1XUF1k1jp4FHGyIPazo3LyD7nCSqsitpn1cHsh5fSWN7
	 p0WXcIs1G8FUznoiYVy9tFoEf//i5/3t9UyB+IXb5Gh4kf8g1K3HzsuBVyQbbcrcTGxLVAO6F6/j
	 84eByMG7+aNdduT02ZvAnKApPQR4gB9q2hXIRyM6/b5WaXrQctotuh4UTALhGQaC/qmqcjuxzaLQ
	 B2osZc1EsEdaIcq9tiUJkn2RaMEXCLUosLTWq6VMhIkaYd0UgvgIywcgcznzyWmqjHZCGXn6rAgR
	 sO7eebapKDGDzA/QCJd2O3h2Hy3umB2qxkreRzBlFJYS9WBpmAI9GxDA4hE3kO7akTJtBVrTeAM+
	 tB9LVGno1Iba5yo+Y3EytlZgMV3dRs5jA8PFAHQre+JKtp6vkWNgUhitBQ5ibcuwmmuxWIfNsRJA
	 Qg1WTJZcXwrbMPVZc3/NoLfQZJa+7q9fR2WWoXnUnOauZXZ3JdttQvFOMsTms4XG31z9gfd5XRl4
	 fhOf1D2Tip+dFo0wZLWQmw8IB0F8PTDwjl6X27dfHcSSnSTLPYu4fA74SfFTbEPIN43LM6VW2YU+
	 iVCtFsNHixRMuD6mpAw7wMZ8SiTjB5al37RaqTsLpNF8T2vvT4nujuQxP97085QEPHjWnBiMj28e
	 02xcwYJQ8sUiYHoGOEphrToDJ40DXiOKbLBl+ASDdL5iXPocn51XTnTEezyIvIlATqeCjmSCTGCB
	 Zv5TIyy/jTIE975ajGk9+xw+16j+BvZrZo8/NmnYVqRdO3rzwVCfoBG0pQd5jiq2Y04yw3
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Haoxiang Lin <1328216639@qq.com>
To: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, coreteam@netfilter.org
Cc: Shirong Qu <qc_n3ep@outlook.com>, stable@vger.kernel.org
Subject: [PATCH nf v2] netfilter: nf_tables: do not mark reg_inited during set bind validation
Date: Wed, 30 Dec 2026 01:58:03 -0500
X-OQ-MSGID: <179861388355.43783.1556411427288649546@qq.com>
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

