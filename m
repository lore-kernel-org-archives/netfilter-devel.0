Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900628;
	b=Htrukxcrp/DGO9p+hYD3fRf+49u8Lg7JgAlhBwtq2uiCF8pNW4NfxvRPIz0DLIR9QXLN
	 JbwHlkm0bdfLWcMrDBQpeBro5IE6qEALIWPP0d6v7MvLTMm6njbVINOSP8Ol7Rg1xc8dw
	 Kzt1HqapSSnRYDn53ot+SDuNEaghE40MhypzlKS6LCmf+wEETD5QD1U32QPj50KB9FKFm
	 oIe4e232ei0RcUE4viVuWWU5BNUIqPjdUj5FdwjhdqQFt5/QWqrjBVin7pUnbJ49yhoju
	 YCZnD4wryVSNrPlzinevJ8mMJyEcj+EYplKGYy4MFrepG+O3sB8JnoeAm4/r1uiO/vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F9EuCxuPTXyg7nep/loGO1USbklA9yaM9T3aZz3hMP4=;
	b=T4DoPK1IlJvxJRhGjnz9wPSTbz2288ebPgpznCBK2IOWYpWbUqQgr5/mWorjcrMKLcb3
	 LntiRCwSk7zjxH0hKrDuvJxTEDhzy77EHvnYQ13vxBDHbzbgN+MRWEwwz4YhxIDgWD5dw
	 on10/EJsp7omNDzsGU0DzuPtGNd3Ssy9Ih697TA2Brbwt0VTGoZnVPRxPJXv6thaun53K
	 6CotxCr7LJmuX+0gLRvM3KEqUWR9YnR56oUy2xpn20ADVnxI1yOPYNI/SyqBde2N+stn3
	 YkpY9C0LWbUnrOGwKCmEMkZRdN8HXW2letOt/s0vo/XHYDhm1crB1e0x/0PJJTDQAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gvwjwy1/";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB2F606A683
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 14:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB2F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gvwjwy1/
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4786618a12.0
        for <netfilter-devel@vger.kernel.org>; Sat, 02 Jan 2027 06:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900627; x=1799505427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F9EuCxuPTXyg7nep/loGO1USbklA9yaM9T3aZz3hMP4=;
        b=Gvwjwy1/AVuKc9pZgmoqIcNvOw7HW8hj7rqJ8GjF/B83otydl559KoJjROcA9Vmo/h
         wlXC/Da0asEuWOeeDEcTcpDk3Pu7C+souUW060kDGdBGXZ/2KQGVw6caSmC0rLMLSe5W
         +RIzlXGt15RIJ9J/bFuS0pONg4zxpb3TpMcf/7t6htZM6buYONS3OhIhhauZYn62HaUA
         5EkcWaps94but2M7/7cmtrsVh2s+kImirzsrDrMRxf1LQlSfxQpp0mBunZhB3FkRwXW6
         puqjTX05kGFMvm88KGqi0qWgx4dF15aVrrZj6Bj1vftLvVY3E95hOXpGv4YKylL+Z8jh
         6BlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900627; x=1799505427;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F9EuCxuPTXyg7nep/loGO1USbklA9yaM9T3aZz3hMP4=;
        b=M1X/8ELlRMu5BN+l27RYP+YR2SricgFsCRYoC9kaDnEhzNSs6qIECA1T0uWbf8aAyZ
         amcNrOxYzxRaCZiAn+b0Neflk7uxyYe4NWt/l9f12P1lCljy8H24rD/Nb7vdy6Sg4NTi
         Kj5wu/bmFnyKSjhTFijcTEQfeWUZ8QPEIcmbq8VPqw3XtMHc9acn4wR+WqDgq+3G9p2L
         Tjo6mJzJzYSmORibb++gG9EoUnWZfQUGegJq9yrc8LfGI8bVXY5rDprO098s4VTgETPZ
         v8eq9m2NqdlUjBdIW92lNq+dpUoAQcOHTE+KGk0eTACmkdx7efSeDjXN9Ee7gVHL+Rtu
         Rxrw==
X-Forwarded-Encrypted: i=1; AL+hErFHrU+tFbDzIrh0wcRuVriSjFtvN8iVdU620E7fig34dVxfG4sItgTm7hP8zxsHTibXaGyYk+zQMr0R3CpELlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGadVpomqDpFhNXsBjgsCvqP4Hk0avGKEn5+mhXln9WWghBLhjZ
	yLugZQ1V7D87Mys33kTvvWQXJWIIKssguxZsLqF3qAfjX8foVa5+ZVVQ0ZaAuT1m
X-Gm-Gg: AZFdTZdWgSrPI/04P3lbUWDAiruBIQlLSSsMSZi8e5GpguYajI6OtxTSyLRgDVJW9VV
	8SdtepncXpUd7uACPS4kyayiDf2E60rhB4ZRbH51hNiaysRTbKLdB7l9SIItWw3AmADb+siujTM
	6eb67fbbkaK69bAlLKiHgamGvgKdW6m0V8fH8tzv8igqYAnbQ/qJ9DazSTqYI9lPWK/mb5l4sUL
	48IKWGQBKQdPythU8+g6OvbnYqhXc6xHt5qCbeNtr6MB9IwNykb6OiVf/5RoaVtEVs14olkktQC
	7ezkcWfYwQZhkYqPzEk5qMn2tGV5sMHoHh0vMe7BiLFN7LMiBh/G69UBLigff2MDS6srblAAJ3z
	mUlYlhouVJ2+FwKKveg9q0nLVPXjY4BfrE3m7ZzkXjnHk9/1ye8zsB+DLfCxkJFaH1yt2RUTSxe
	Mj/vIcH7IwXioF1iPhI46HakeRYzJ+89Naac8wGeaWG9YLzDCCsJfC/pzamhB6RPmW8Chwul/OS
	HMawRnpeYYfOendgrftgIdox1n0gqMp5D676VTn7Bk0wer1LOEWd88SZU6TqtrJrVS7rsOL6bcv
	+gSBhls9G3WfUqtdBLCv3k5NxroZj+h+hffSCobs+eE1xLKCw0xhmWqRCdMT
X-Received: by 2002:a17:90a:51e5:b0:3be:dbbc:a45b with SMTP id 98e67ed59e1d1-3bedbbca6admr1561109a91.53.1798900627118;
        Sat, 02 Jan 2027 06:37:07 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm38222781a91.0.2027.01.02.06.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:37:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Stefano Brivio <sbrivio@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH nf] netfilter: nft_set_pipapo_avx2: return the first matching element
Date: Sat,  2 Jan 2027 14:36:50 +0000
Message-ID: <20270102143650.1889864-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When the last field is processed, every 256-bit chunk of the map has to
be consumed, but the index to return must be the one from the first
chunk that matches. Since the commit below, each later matching chunk
overwrites it.

With two overlapping elements in different chunks, the AVX2 lookup then
returns the one added later, while the C implementation returns the one
added first. A verdict map applies the wrong verdict, and deleting the
first element removes the other one.

Add a selftest for this.

Found by reading the code.

Fixes: d3c0037ffe12 ("netfilter: nft_set_pipapo_avx2: don't return non-matching entry on expiry")
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested on x86 under QEMU TCG with 300 elements between the two
    overlapping ones: get, packet verdict and delete are wrong without the
    fix, and correct with it or with AVX2 disabled. match_order fails
    without the fix and passes with it.

 net/netfilter/nft_set_pipapo_avx2.c           | 60 +++++++------------
 .../net/netfilter/nft_concat_range.sh         | 46 +++++++++++++-
 2 files changed, 65 insertions(+), 41 deletions(-)

diff --git a/net/netfilter/nft_set_pipapo_avx2.c b/net/netfilter/nft_set_pipapo_avx2.c
index 21f5be68c703..bc7e3145a600 100644
--- a/net/netfilter/nft_set_pipapo_avx2.c
+++ b/net/netfilter/nft_set_pipapo_avx2.c
@@ -243,10 +243,8 @@ static int nft_pipapo_avx2_lookup_4b_2(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 4);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 nomatch:
@@ -319,10 +317,8 @@ static int nft_pipapo_avx2_lookup_4b_4(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 7);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 nomatch:
@@ -413,10 +409,8 @@ static int nft_pipapo_avx2_lookup_4b_8(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 1);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 
@@ -503,10 +497,8 @@ static int nft_pipapo_avx2_lookup_4b_12(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 8);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 nomatch:
@@ -638,10 +630,8 @@ static int nft_pipapo_avx2_lookup_4b_32(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 5);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 nomatch:
@@ -695,10 +685,8 @@ static int nft_pipapo_avx2_lookup_8b_1(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 2);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 nomatch:
@@ -759,10 +747,8 @@ static int nft_pipapo_avx2_lookup_8b_2(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 4);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 nomatch:
@@ -833,10 +819,8 @@ static int nft_pipapo_avx2_lookup_8b_4(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 0);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 
@@ -918,10 +902,8 @@ static int nft_pipapo_avx2_lookup_8b_6(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 4);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 
@@ -1011,10 +993,8 @@ static int nft_pipapo_avx2_lookup_8b_16(unsigned long *map, unsigned long *fill,
 		NFT_PIPAPO_AVX2_STORE(map[i_ul], 6);
 
 		b = nft_pipapo_avx2_refill(i_ul, &map[i_ul], fill, f->mt, last);
-		if (last)
-			ret = b;
-		else if (unlikely(ret == -1))
-			ret = b / XSAVE_YMM_SIZE;
+		if (unlikely(ret == -1))
+			ret = last ? b : b / XSAVE_YMM_SIZE;
 
 		continue;
 
diff --git a/tools/testing/selftests/net/netfilter/nft_concat_range.sh b/tools/testing/selftests/net/netfilter/nft_concat_range.sh
index ffdc6ccc6511..67c1215f4d27 100755
--- a/tools/testing/selftests/net/netfilter/nft_concat_range.sh
+++ b/tools/testing/selftests/net/netfilter/nft_concat_range.sh
@@ -30,7 +30,7 @@ TYPES="net_port port_net net6_port port_proto net6_port_mac net6_port_mac_proto
 
 # Reported bugs, also described by TYPE_ variables below
 BUGS="flush_remove_add reload net_port_proto_match avx2_mismatch doublecreate
-      insert_overlap load_flush_load4 load_flush_load8"
+      insert_overlap load_flush_load4 load_flush_load8 match_order"
 
 # List of possible paths to pktgen script from kernel tree for performance tests
 PKTGEN_SCRIPT_PATHS="
@@ -433,6 +433,18 @@ race_repeat	0
 perf_duration	0
 "
 
+TYPE_match_order="
+display		first matching element wins
+type_spec	ipv4_addr . ipv4_addr
+chain_spec	ip saddr . ip daddr
+dst		addr4
+proto		icmp
+
+race_repeat	0
+
+perf_duration	0
+"
+
 TYPE_load_flush_load4="
 display		reload with flush, 4bit groups
 type_spec	ipv4_addr . ipv4_addr
@@ -2065,6 +2077,38 @@ test_bug_load_flush_load8()
 	return 0
 }
 
+test_bug_match_order()
+{
+	local narrow="10.0.0.5 . 10.0.1.1"
+	local broad="10.0.0.0/24 . 10.0.1.1"
+	local i
+
+	setup veth send_"${proto}" set || return ${ksft_skip}
+
+	add "{ $narrow }" || return 1
+
+	# more than 256 elements, so that $broad lands in another bucket chunk
+	for i in $(seq 0 299); do
+		echo "add element inet filter test { 11.0.$((i / 256)).$((i % 256)) . 10.0.1.1 }"
+	done > "$tmp"
+	nft -f "$tmp" || return 1
+
+	add "{ $broad }" || return 1
+
+	if ! nft get element inet filter test "{ $narrow }" | grep -q "$narrow"; then
+		err "Lookup of $narrow did not return the element added first"
+		return 1
+	fi
+
+	nft "delete element inet filter test { $narrow }" || return 1
+	if ! nft list set inet filter test | grep -q "$broad"; then
+		err "Deleting $narrow removed $broad instead"
+		return 1
+	fi
+
+	return 0
+}
+
 test_reported_issues() {
 	eval test_bug_"${subtest}"
 }
-- 
2.43.0

