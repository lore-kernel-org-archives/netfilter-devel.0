Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270370;
	b=vMQbVwPBYpUnjN5nVCtkD6T051qSx+m3k8npBOnSW3Ymgo2VEMrasJFznNsyUHs6WUxD
	 0z9lZv3qJm2YZvNVIQcD0hkfA+oMhOgtzVEQCxtftb9lS3i1EP/YxXfcY4/UZ0oKFKY8P
	 SlXFB9n5upOtyQwWFCIOS0JzA0hjwfhIKzbhHLsJJBtNYatov19y1kj+fRcyjk80iv1TM
	 l4DYrDhR+Ic7RS8V93lv6MyIpFZ1cPydb7bL11jiCvGb4pgeubdhkEyu6CrHbzS06/JEp
	 +LFj+55/IFsS/bL/emhMTpPf64gwKuxlp2asyN6EQjYBePLSFihfA66pt0wR+jtiOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270370;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ali5HAAKMaA66P6K5JnCvbCI9pVbyghHjmzPHaZgdbo=;
	b=LYKFXqtRt6VkhKNQQsSnkaUOvRzmGuL5eWoJxGLxYO2DXMrQPFpT6HdX6Vkc5MklN8V6
	 sAwFn0M/Iwuw3M6bttC0bVW3kflhfkG0l5YmAs0Sg6DuB5CHw4xYuxjvFZdYAkOirn0+P
	 T8lxmzt2p2d0Yl3VuEosrqF7C7h+NQuG2VwDSlfma33BHSe2K6SeK38rkcj9m891hzVBM
	 vKyaJKVITE08dM/yIDlCxDDs4boH1rEFwY7CcQrUoWOEpc23fO2EOdLZhB/VZ2I6t3pul
	 9Dw9NlVwk4JU1c8KbD5uWM9KJIfXkZndEUd4SYl8FndCVZzwGBMlbvbwDOEqnul2fKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711B2606A33D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 711B2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9B0F1603C7; Mon, 14 Dec 2026 18:46:08 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 02/15] cache: don't truncate genid to 16bit
Date: Mon, 14 Dec 2026 18:45:40 +0100
Message-ID: <20261214174553.4796-3-fw@strlen.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLM finding:
  uint32_t genid = mnl_genid_get(&ctx);   // genid = 65537 (0x00010001)
  nft_cache_is_updated(cache, genid)      // 32-bit arg implicitly narrowed to uint16_t → 0x0001

ATM genid comes from a 16bit field (ntohs(nfh->res_id)), so its
fine, but it looks buggy, so change it: everything else
uses uint32_t.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/cache.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/cache.c b/src/cache.c
index 77408272fca1..aff39fa0d761 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -1288,7 +1288,7 @@ static bool nft_cache_needs_refresh(struct nft_cache *cache, unsigned int flags)
 	       (flags & NFT_CACHE_REFRESH);
 }
 
-static bool nft_cache_is_updated(struct nft_cache *cache, uint16_t genid)
+static bool nft_cache_is_updated(struct nft_cache *cache, uint32_t genid)
 {
 	return genid && genid == cache->genid;
 }
-- 
2.56.1

