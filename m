Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399000;
	b=sfN8TYvONxbkmWKnpYynBmtPAo7RzpGL+N6GgfpOdAhm00WicNl3ec4/uY7oizDaSFKs
	 QqD9PQpsgy17TP2FBIOZkuKlBdPUTXNMEcWgroT8NYfl/7pP08+ItmPOn9jX3c8WZhd9x
	 Qv10jX1oP/47a7DlV+rGr3uZYMWPYJBAdRDmDrIlNGGu1WH4TAZEXH36IM4vfTzq4MU1/
	 hib/SmYkQsXLAtO+mgIGkcdYDjxR42+0ylGx1Vtu4Pekcf3rxfyE1inW67lgDP70GEGZ3
	 ADRdGDrc3XL4y2+5URfeo/3UVP0zpXTxSPEkgqSGpQlbaLBacQIFOaHsB1hE+S2dWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
	b=J0h1xZFqwC7nxZpo6D2dWsV4U2DEbMgNY8JkJCaPHKcKEiytTDUKCr1Ujj1FBYLRXGwW
	 Q9jRRbRvEUoby2/BUnFPWyeU+9JH/eIs1koZesqsqNoyIsv0Mzj0OziJqAlj4O9wTpVAr
	 oAV/SGeRWVUZ1iVYDCmuLMzfwNLNF2iHC5i7F0khK0SPMdEvy8laOQsj/Mey7VvHxqkrG
	 pET/1iGvpg01UhlpZCusT6s7y+7F/uM7EioTja6cZKrl0bi9QBTlWfIrJ6f2BqmWzZfsY
	 ky1i062jDGLLvc0X9AGAQ05PeDBXf3JIMq1tGo78lN3+aEu0gSBXFoGIkET4XHstM8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hva7vJbT;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD32606A68F
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 15:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD32606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hva7vJbT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so10808325e9.2
        for <netfilter-devel@vger.kernel.org>; Fri, 04 Dec 2026 07:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398997; x=1797003797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
        b=Hva7vJbTfUhapCGEIkKtgREh/G2lA161aEtBf+B0wD88u8fw80gVWqIG53+3kCxOq1
         cH3/Uvc2kdzT/e7iRNn20hHDFGJl+Ec3dtPSIo7pmOXEzvlpkhxAb0ZTGpR7MUYDURvZ
         kzHUyvYxrt6s4X2t353s0yBQ8XJHJV0aCLeeuzJ9yv7So3se/6Z/q0GMQ0mClRgrIaK8
         Yfhc6zyjVBpgCaMdsVJwVgwP4ZFaKDtZ0H+3rcpSEx8iId0RI0xBnfPW1sr4iSum4qQ7
         YjCRuWj0arzvsspkyl+o85Oy0vJqUL5LbJ7go9xVtqZcMgwE5iAPsbqmqcvDLqmw1FiL
         +0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398997; x=1797003797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
        b=BpfGJJ3MK1usQGVhXmKyG6bMl/X4KQVRwT4j3J1HnRvTBQwAYA08J3+OE6uB1bqsIJ
         el90T+oHAZmh7bOecCNTbGKbwSvGhHVVCay1yFbRY7Zh9P/xca3lIOt7m4/dYkPgbT3J
         /zKG+h/7jq2E2OfKYq87mKKD1sRGvnwkdwhA85yGfmPLvTNl8qZQXJL3BGRzdJJnzbIZ
         DvN3OTSATVJG/83aSA59t35AY/woU8uWgqDiTy79qqdMylShIxK8DKSGlZkVgL70AG4e
         zoNk2QaNBq2hmp5naUfLSoUGuKNfdvS3G3vuA7dtPqJc/TU0AO4XNA4/ZPpJPPCLBqkg
         2cgg==
X-Gm-Message-State: APuU4Z+b5uR5ZXLoim6s+CE061N2ka3vo2nJ8VznPHjvKde07bMEN27l
	SD7Uu1JY80bjYyQB1oRS3ExuvJNUIvylVdlzMl+GGk3jF1eqMiSliBmc
X-Gm-Gg: AZFdTZeqvritktOz6H4Tkv3wMUb8NnJiZ9KhMuaVwqlvWmPFg03G4/9BUrms0JMSM++
	jHuTLuph0tAJ7+AQHCA/DBPK+cYrB73CtAtHz9SSLAAf8OU1sviAExF/gKfBhbBAK6C8Vc0cors
	k2yjTkfN6O4bfjjAvJDdiWxyOO8QCH7f0oEqx6JrzvqOQGIMKPo+38mEzQjCBBQLPi2oMoADl+u
	NOE669RuZxQmnZTg4ijV++UpmeHVr7gD9UwHYgPRdJzHmASelDgs44rLXrzQNeWUU30jkcHr6R0
	ue7BJ0MlNlSGO5UAgZ1j1qiFWv6GPBDRmQmQ6l1XIEqHZfzZNolNYnNaoVB5Atri92hSYLi69m9
	qZ9tZKlBqVzSkQVd2RwW9EZ6pnS2p7Pav3J3oLAuOU+FQPpR49vr+9uD5VdpzDYPy9TkleSzAbJ
	KctsyOKnQiCN0mtlSheDrzJTeXH7GwniXQbvNv10LLFtIwejQ8or0r6PKieW2hksJCCH8KLpdnb
	ulQo850k1VTGSbxP51lH3TDAhX95IOay/1e1M3j8DtNoYUSH3/Fl+ZajFGfq4PasBHOIoHeYq6V
	wth2diff9q4RuN2Jxb2efquUsKWShLj6dkJ/0Z4YROqbQU9xCd+ZvKqw6mGQ
X-Received: by 2002:a05:600c:3543:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bbeb8bd0cdmr48748705e9.27.1796398997458;
        Fri, 04 Dec 2026 07:43:17 -0800 (PST)
Received: from debian-ql.TELEVIC.com ([84.199.255.188])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm175742375e9.9.2026.12.04.07.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:17 -0800 (PST)
From: Qing Lee <l.qing95@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Lee <l.qing95@gmail.com>
Subject: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a deleted slot
Date: Fri,  4 Dec 2026 16:43:07 +0100
Message-ID: <20261204154307.178115-1-l.qing95@gmail.com>
X-Mailer: git-send-email 2.47.3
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

In mtype_add(), reusing a previously deleted slot (!test_bit(i, n->used))
sets deleted = reuse = true and jumps directly to copy_data, incrementing
elements without checking elements >= maxelem. Because a deleted slot was
already decremented from elements when removed, reusing it when the set is
full allows the number of elements to exceed maxelem.

Only select a deleted slot for reuse when elements < maxelem. This also
allows the loop to keep scanning for a timed-out entry in the same bucket
when the set is full. For forceadd when no timed-out entry was found, pick
the first in-use slot with find_first_bit() instead of hardcoding slot 0
(which may be deleted), and fall back to set_full if the bucket has no
in-use entries.

Fixes: 18f84d41d34f ("netfilter: ipset: Introduce RCU locking in hash:* types")
Signed-off-by: Qing Lee <l.qing95@gmail.com>
---
 net/netfilter/ipset/ip_set_hash_gen.h | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 80ca523f3..fe56bf857 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1039,8 +1039,8 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	npos = smp_load_acquire(&n->pos);
 	for (i = 0; i < npos; i++) {
 		if (!test_bit(i, n->used)) {
-			/* Reuse first deleted entry */
-			if (j == -1) {
+			/* Reuse first deleted entry only if set is not full */
+			if (j == -1 && elements < maxelem) {
 				deleted = reuse = true;
 				j = i;
 			}
@@ -1063,8 +1063,11 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 		}
 	}
 	if (reuse || forceadd) {
-		if (j == -1)
-			j = 0;
+		if (j == -1) {
+			j = find_first_bit(n->used, npos);
+			if (j >= npos)
+				goto set_full;
+		}
 		data = ahash_data(n, j, set->dsize);
 		if (!deleted) {
 			mtype_del_cidr_all(set, h, data);
-- 
2.47.3

