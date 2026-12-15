Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323737;
	b=aX6EZyH8u2FU8x4miTEWg/FaYggovLZX5A64KurDEhh/J3+rct1V6JOHN48Ap8tP0bBl
	 jRDQjD3smjqGmTeYsgaYJQ1xaSKAlBVykJ3lrT/dCkcq3cTHzeLr0ZWSBYR0q9g2wQZNS
	 Xg1lvsOQQPgv6ZZjbOc4uCrplb5MemgVOdI1SVQhROdCyQts1u1q+2TqmdiRCw7uiWivP
	 ixxg8J64qNS0YLqQM/P1omsR4FIq3eM/bysW4QiZ8yYWE5lpVV8llPCE0VoVu2rl8vktp
	 YJJQt54onFan+EpUa96pmPY1xPKLTDaW7wJD01cBNLl59Yu15B+mqjWVqrR50CqZzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k0BDWf9LUeq9Z/2VcrZzyGJee4aLzX9/VVnZJaiEkik=;
	b=4mpe2/csCXO4s2Tuo4RA5Jhcrpq8jWDUGRfTavY4DN5pMA/ajWw+hDMEspGYYNgNztU/
	 zD0Gq/7Q3mJSPdmN3KQ7Tgj/xb8p8t10mfoxXZ5OVFTT4LMRsUMYGC5Z9iAtKwzOr2j7N
	 0+bOl9yXRwjgFZ9k63vIV/EFPan/hE2G1v0g5uS+yXayxOjtd+y6MXI+YT3Fljm+CX4rV
	 e5FGIERPQLOCuSEwKFe2aD9W1E5ZNycxnuVyavbO68R9wI6HB9OVa7QU/paYmxoVSTj6x
	 36weMIl2/KMpt2JB8Pv0nrTG+xdFTbtaxduJB/fIPR0kWZ7bUPlzdofZdUQnDjoDvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWykQUH4;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A39606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 08:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWykQUH4
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1136225eec.0
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 00:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323737; x=1797928537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0BDWf9LUeq9Z/2VcrZzyGJee4aLzX9/VVnZJaiEkik=;
        b=OWykQUH4tRrYpcDHJ2xuEw34HmV0NSQF6DfBfVOOkHZ5+NfhLDKwjuaAsAV6/tqz4Z
         eSjzL/wgdBgQVaM4Gb+wHmpJyFS4ic4xUnOq/LgSALcNtAUlwYb1ETI5pX2nJg9lAZWK
         HOsV1eIst9YW55pIlT2TjeQ6dC+vCnI3g3PPFhu7etqZYnunITdz2V9Sn8AW9KjHxRal
         EKF0cL29nMnbuythk+XrT4GJ0uartUvTuPCeJ+llS3TQCDkzrKVqnvaezfeoZB/HF/QO
         IMpJQOKev/NyQ8d7GSWIZALJzrf2QFqBKaKJY9UvN7XSy5m8ROuFfh9Z4K0QBTjfJfL1
         jcPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323737; x=1797928537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0BDWf9LUeq9Z/2VcrZzyGJee4aLzX9/VVnZJaiEkik=;
        b=nSuwX4p/sUXCH2o4GCABuqJmm4G0WO0Uf5uKXXLf3VBF6Rnsjng/+y30g+z4i4MXyJ
         31X0K9DQV+7Gsly1Pm3tP/ni+TeyZuU6w+EzO2WJJ29BZvGTHvdRLYjxYdcrMq1QD2zd
         hPv6WG7L7HiHD14C3VXOetXDdeR6npv7NHwp0Jw35As4PySdJukGJYwplZ0kILON/fyr
         rIc/3VctPZuFTwIRWePN6K/nJ9YsvE2ICtUWl2g73yQQiAm/wSJyeiTyig7W1W3q9Hne
         1a9lhx4nyHrZpGoqSRjaDuxS4M2RBzetfqtKdq1a+wnUdwiG4ZQVLQA0CIt+5u2ev37e
         RqTw==
X-Gm-Message-State: AB4q+uGlcgPymJ1WSpZ3pwHIaSLiKlt9xOq6gxxCYxKL1aPwsccht54L
	oCfH14DNcMWWQrC1fT47nB1pLKl6dIO1QqQ2d/XYiDgmf5w/NHqZNPeE/H871REER/o=
X-Gm-Gg: AZFdTZcv4M7UUD45X3eaQVuXkT5K+neW7c/xalbPDdqD5Rt5O2+uuD8K0vXeeYJFWqq
	3g9h0eCuUEcwrfq98AG/09OohewRhaPDoKmrLfjZLFB1BHY4sb3WWgiQRmMwWysQe1Ax13dv6xl
	66wTKvs8cSt4d1vv5pQEzTA3HrVOh2Znx7A1R9IKZowyqbL9SFJ5hweSYjaT98fHsiynrxpV4s3
	adUD1290pUMh6DMCPUaTbVZvW4l9/QFh01e9Z06jvSeBeFJBrUds/O7q4BqvMWz1sUE8YOfU6be
	sJUmTFsZ2Tfz+99mkDlOy4LpZt5aI2W5nctkF/qdt8Zp1ayJuHz269OwEToGm3BAMPe+qABtJTp
	vk+D0cwG32lqxzwvOqliLeP9HP3Jj2NKqoW6phl9Qug/BHvQscIEgGILMbSv5nXRZSRC1elA/BH
	QCuMpHKdSrR6g3MEP1sXpFzhQER07NXD9DGKReHNTGwCOhSGdcpuaF1kXZ75ZuGuvfxCfZcSsSN
	DN7/NMALermWc40VibW1usBRbdhxOTXZf0BLl3UL1JtB0H478RXF92FBO52UaGYFbthP4kmFaty
	RuQFb2L1ieoLSa1YOn6GkrTAuTHuC0qdCqpMUK0gl1L/l4s+KzH1DCaa2+HoNywSwoFG
X-Received: by 2002:a05:7300:4305:b0:387:4b50:f109 with SMTP id 5a478bee46e88-389fc936630mr10334528eec.18.1797323736478;
        Tue, 15 Dec 2026 00:35:36 -0800 (PST)
Received: from localhost.localdomain ([27.72.57.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm2933208eec.14.2026.12.15.00.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:35:36 -0800 (PST)
From: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	katrina.xiaorz@gmail.com
Subject: [PATCH nf] netfilter: nf_nat_sip: try the next port pair on -EALREADY
Date: Tue, 15 Dec 2026 15:35:21 +0700
Message-Id: <20261215083521.1831214-1-quan.nn24022000@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nf_nat_sdp_media() looks for a free pair of ports for the RTP and RTCP
expectations. It moves on to the next pair on -EBUSY and gives up on any
other error, in which case the packet is dropped.

Since commit 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation
clash"), __nf_ct_expect_check() returns -EALREADY instead of -EBUSY if an
identical expectation exists for a different master conntrack. This is
what happens if two phones behind the same NAT use the same RTP port and
talk to the same server:

  phone A  INVITE, m=audio 4000  -> expect 4000/4001, forwarded
  phone B  INVITE, m=audio 4000  -> -EALREADY, dropped

The second phone cannot make the call, although port 4002 is free.

The same happens if a single SDP message uses one port for two media
types, e.g. m=audio and m=image. This case returns -EALREADY since
commit 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP
expectations"), which only handled it for connections without NAT.

The existing expectation belongs to another media stream, so it cannot be
shared here. Treat -EALREADY like -EBUSY and try the next pair of ports.

Reproduced with SIP traffic through masquerading on User Mode Linux:
without this change the INVITE of the second phone is dropped, with it
all phones receive their own RTP and RTCP.

Fixes: 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP expectations")
Fixes: 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation clash")
Signed-off-by: Alexander Nguyen Nhat Quan <nguyenquan@kaonbroadband.com>
---
 net/netfilter/nf_nat_sip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
index 8c412bcf6cff..b8f51fb4305c 100644
--- a/net/netfilter/nf_nat_sip.c
+++ b/net/netfilter/nf_nat_sip.c
@@ -634,7 +634,7 @@ static unsigned int nf_nat_sdp_media(struct sk_buff *skb, unsigned int protoff,
 						NF_CT_EXP_F_SKIP_MASTER);
 		if (ret == 0)
 			break;
-		else if (ret == -EBUSY)
+		else if (ret == -EBUSY || ret == -EALREADY)
 			continue;
 		else if (ret < 0) {
 			port = 0;

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.25.1

