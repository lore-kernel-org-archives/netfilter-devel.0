Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324343;
	b=vBUF/my0z0b/9G+Q/YuOvwTpeQKvYhJ50M75hnk56oYVGP0Y6X3U2b7INSODfVgLYX2c
	 U7KKwJIcqkQoqR6D9qkhixvF8qgIdg2vnBnC2BxWBgyJR6nunmOTLeSxMeaJdlgfzCeDm
	 QCOaQ9UngBCceW+JgyM8uorKMzJDWnp/GEqH0nZbDIVspeTL36QEY8bjw1DjfCtgcY6MI
	 ih+m8O+Ym8NNCtaG/DC8ZEoxEeubnGAgsvdj7jUFkzrTudwd09ZPAU+PBAHU3vPctfXRH
	 VyXBxCiSnO3Us+/imC8RwaG53NaLxLzRPjyhdNHLk/LjCdhTBM+JoZ/8mhjAdWfuIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D2o1/EGpp6jvACeRJeOD7CPgBU6R+axICV9U/ONjbzQ=;
	b=epFq57Ov00ABwFrL7SDpZnIcevT3ojqhzWbIZnesLiWiyET9dv75MGt2n3OXPcDcSeij
	 7oMt0fyaZZsLjVBqESUd1LRBO9+Sly2o4EmAhP/RumIrFBldBwtBsepr6VHDWbOTFuslS
	 5rCg7L4pnu0JokS0tqITW8/3sH0NZI5hKqOydJDg+Nizx/AyWEst7UjwzCPAljqs/g2GX
	 IuvhtS5hlLg9a2Sby76/nRhG7vVfXrFpB5S8CSecWGA5mpb/6Nu22GyI0UYIC2YCavd9z
	 ELa43wdzg5uJCgRA5XjXS+tsbabWZw6XH8SRKmvrDqgARf+J/TZc0TrqPGgVDTAQPLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/QQgxxH";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78219606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 08:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78219606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/QQgxxH
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so201725a91.0
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 00:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324343; x=1797929143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2o1/EGpp6jvACeRJeOD7CPgBU6R+axICV9U/ONjbzQ=;
        b=f/QQgxxHR8YtfHygyTHiFzJNyoiXtr1L+4L8RLzJioD9/2ZkKCl8a+13JpvnSI0mp6
         2VBD/lVWxS4idodyFaFQyh6ayLVH0tIlxJaXH4M2Moorgam93SNd05dXo4cZzO0J5+gP
         E+YKE36wSGMJi5w6XWrDNOUtRLoWpJzcsMFjNuE7PTcKBWgQKBwAqKpVsHTwpViDELEh
         zj6/2xNZiYgLCKuz4uCMKypD+/VlDBObkMPLsHYjI6ABO6Tna53kQ7EkgVbpeTk0MgK/
         J6o62Chpljcs9LP5lzhhFTANpJxQ+phdv8was25JsWwG3Fmqj4VuUUEsEm0pE5llwNiW
         fG9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324343; x=1797929143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2o1/EGpp6jvACeRJeOD7CPgBU6R+axICV9U/ONjbzQ=;
        b=BCnWVZaVrTU82awWOs1tbhtncpH4Fhlg2wJN9XzuwvswslrpMzvInQyAqbjlCa019U
         rNBZwlKmZkGIbrLgrt3hPrpnsfKcgnCZyIxzMVJafV5GxnL2P4z5OiXdq4n+fDCe5jcJ
         vJ4AyJYCPcBKYZytSKtb2y9vDPCPBW2cANPQXHpi6SAqrYVSuNW4Jc1iAEtesANatOIs
         Erhq78Mwe++azmyQMsaY0oQiqwssUV+vIkD+HNizIMKbPl9ydb3tpASCBFf3hoIkijTr
         w+xyeIFa6DmAa13VAOACX/yGNQjW/npe2IYSdyHZfyb+YNVquCtAA47Erk+5RRYF18GY
         0A4w==
X-Gm-Message-State: AB4q+uFSWBrurHR6xpsJMAhuxB5Mxd2jUDdN4MrOlZwn9uTD+eE9ew8k
	p7BqGQg4G7/KdX5WCyWRF1KpK332RA86VDYKxlaoUVSEqoju0Z46XjAZydgqMfxbH367+X29
X-Gm-Gg: AZFdTZevJxcXx1cnyaBCrX0mWrNDG+mgAAfdRmS/GeVpRjyoToyt+Yx1obSrSmwWGoV
	MB2GXOCXFUg3f0LihoGGTE6BaL+5ZIfAQRoOSGhM9pBpbDCX2Zr+8ik+2HsRKbolIpI46Q9oA11
	XHiXMHqMsGS3hoevgA94cZ2oepj524KZVZwumSwB00KyNgn0We6EUgpsPpG1ElSujHsPw1Q3Lp8
	K2PLqwOunKhPEzTPA1N3FvCUw5p39nHkRTQ00mF933NulPLNVY2o8134j2WmBgkmUjHWloBElE3
	6/0/UdUDFobAGVnL9wOFF6bkMck/0uweoCoGSZ5XOunXpQ/cEPYCth7EBLjsa8rlUxv6EY5SoUx
	2rGEYGxfHAkcrEcLl7OpZ+slmpnV/z6KyGe4/tX2kV+EirtSH2oJCMAo/zfhYiMraEHy43x/gnd
	5Mihhjt3hjYl06oxxmAcJAiyJCvf0m5TbfcxZTD+ld2jY8Vm8w6KvjZoIqA6fyHffGm4pF4Bk/J
	jWIdhUNXq1S3GlLARfFqGq2ubZIABrjg6xf/f2CC2NpWP/833WWnXxUb9Ew80UMMvOoYEFq6/G/
	KKPkOmzbZ8PBN/OfeDwa/zyBA0zCKlb6LDRtSevl0PnTHdVjf8fu06Z4Nanox+MrK8XB6gbg2yF
	uqpsCD8YYqeudf8246rXi0c6kMcnPch3jsoJhPFi9RKRmPA==
X-Received: by 2002:a17:90b:2dc5:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b8ea02635dmr7367579a91.62.1797324342658;
        Tue, 15 Dec 2026 00:45:42 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm10875032a91.2.2026.12.15.00.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:45:42 -0800 (PST)
From: Dangel <sid753855@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_immediate: fix chain->use double decrement on PREPARE_ERROR
Date: Tue, 15 Dec 2026 17:45:06 +0900
Message-ID: <20261215084506.1325-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

nft_immediate_deactivate() for NFT_TRANS_PREPARE_ERROR unbinds the chain
and marks it inactive, but then falls through to nft_data_release() which
calls nft_verdict_uninit() and decrements chain->use.  Later,
nft_immediate_destroy() also decrements chain->use because chain->bound
is still set (nf_tables_unbind_chain() only clears the transaction's bound
flags, not chain->bound itself).

This results in chain->use being decremented twice for a single
nf_tables_bind_chain() increment, causing an underflow that triggers
WARN_ON_ONCE in nft_use_dec().

Fix this by returning early from nft_immediate_deactivate() for
NFT_TRANS_PREPARE_ERROR, so that nft_data_release() is not called.
nft_immediate_destroy() will handle the single chain->use decrement
via the chain->bound check.

Fixes: 0a771f7b266b ("netfilter: nf_tables: skip immediate deactivate in _PREPARE_ERROR")
Signed-off-by: Dangel <sid753855@gmail.com>
---
 net/netfilter/nft_immediate.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_immediate.c b/net/netfilter/nft_immediate.c
index XXXXXXX..YYYYYYY 100644
--- a/net/netfilter/nft_immediate.c
+++ b/net/netfilter/nft_immediate.c
@@ -177,7 +177,8 @@ static void nft_immediate_deactivate(const struct nft_ctx *ctx,
 		}
 	}

-	if (phase == NFT_TRANS_COMMIT)
+	if (phase == NFT_TRANS_COMMIT ||
+	    phase == NFT_TRANS_PREPARE_ERROR)
 		return;

 	return nft_data_release(&priv->data, nft_dreg_to_type(priv->dreg));
--
2.43.0
