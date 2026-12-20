Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771357;
	b=LXlo+7MZ+MP8Lof7M2NwvlYd/KaaEcdz9m6syf+SLtJUv/vR7nT1TYDlOwM2a8yLp328
	 T9ah7M9epAvqh6tUuNXQ3UvomwWAQZasVpQKDriBuNkzIVpDFBg7CQaCIw9OLI++XX60J
	 B7jfhEARd5qvmf7Y17DYJuq1Dbfn0vev2LouHYAezoeYhw9woeW8zBmHfNJIJ6hzi89ek
	 H71GY09X7MTz3I2RKn1JoOrma58i6m8VuYJFV3WDB100rpM4UD3qzPCgu7NBoBIYpMb2J
	 0D4DmdxNENoW/E8Er/WP2qWHuuilUXODaZ0dmQL1w7Z0kLYBPV/6rDO4Dy3YVF0R+1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771357;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bRMVC5kwHNIpJxP37S8TYZ5NB8FpHjRfAeCiKhihM8w=;
	b=jWiCAVGzfNlreSm6UOjYl8W0lJKZ/8IahfU743NsAjF5Wr/sbjpYcmmxSfo3wHURIv0m
	 Xs/9anmq1Wn/nxY1xlobFoEsj67vbGlRku72tzxunUbdUigsdfHVyB2eweTF09JcCXNy8
	 UpQabr3Dl+h7UYVZ5Bqk4CpzqEapUEQXd5vMPXamdhNWB/KfJELF1lVgkk0EIwVO4334L
	 wfJ1DU1iGcWs5xNDc5Blq7aH9XVAskaJjdpwU63q1ieYJUrg1A/JWON7i2p/WEB9iD8uD
	 7cF1BoaMHJF21Z/ZYrFTDXMrtS2WSiibfsu2I4oDOt9hcGII4j0SyLPvI7BfdbRLhTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=U8mzAb1m;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B438606A31A
	for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 12:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B438606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=U8mzAb1m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=bRMVC5kwHNIpJxP37S8TYZ5NB8FpHjRfAeCiKhihM8w=; b=U8mzAb1mPqLzDvfLUiIT3L2LAm
	OwEpDoG7idMzsiUdJ45A77yhc254LzXmMxHnhNX4dy3uXzZKdk4uohfPXGLw/BkYOr/+Md+K8LA07
	roy4WYV0WlTWhVX/iJyDmDEc+jZXO+3hQ/XWmqjlB5Yzgd9/Y3h9khMDdxd4JFdkbYPowKDXpbelu
	USMXzpmTWIM0P6PyAMLaMSk8vaey6BKaajd5RUxrlS7SkZAOEUg344jDPk1W+BgCt39syWK6H4k9f
	fZA5CMMxa2FOXR53ZxHSGpohpjJMb30thVzuTfXgNzzCZR0+aebrAnBY+cTAo39Qq5FrGfDby+PKY
	jlAzrWNg==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xfGS3-00000002hIQ-3FBE;
	Sun, 20 Dec 2026 13:55:47 +0100
From: Phil Sutter <phil@nwl.cc>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org
Subject: [nft PATCH] tests: shell: packetpath/meta_time: Fix for corner-case date
Date: Sun, 20 Dec 2026 13:55:43 +0100
Message-ID: <20261220125543.103617-1-phil@nwl.cc>
X-Mailer: git-send-email 2.56.1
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

Right now the call to generate an in-range start time misbehaves:

| % date
| Sun Dec 20 01:46:55 PM CET 2026
| % date -d "-1 years +10 days" +%G-%m-%d" "%H:%M:%S
| 2026-12-30 13:33:43

The one year negative offset seems to be ignored. Interestingly, this
depends on the number of days positive offset:

| % for i in {7..13}; do
|      date -d "-1 years +$i days" "+$i:  %G-%m-%d %H:%M:%S"
| done
| 7:  2025-12-27 13:51:18
| 8:  2025-12-28 13:51:18
| 9:  2026-12-29 13:51:18
| 10:  2026-12-30 13:51:18
| 11:  2026-12-31 13:51:18
| 12:  2026-01-01 13:51:18
| 13:  2026-01-02 13:51:18

Just avoid it by dropping the positive day offset.

Fixes: b5145809b1bb8 ("tests: shell: add packetpath test for meta time expression.")
Signed-off-by: Phil Sutter <phil@nwl.cc>
---
 tests/shell/testcases/packetpath/meta_time | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/shell/testcases/packetpath/meta_time b/tests/shell/testcases/packetpath/meta_time
index 9bddccbd80cee..0badd1df5b045 100755
--- a/tests/shell/testcases/packetpath/meta_time
+++ b/tests/shell/testcases/packetpath/meta_time
@@ -35,7 +35,7 @@ gen_out_of_range_day()
 
 gen_in_range_time()
 {
-	echo \"$(date -d "-1 years +10 days" +%G-%m-%d" "%H:%M:%S)\"-\"$(date -d "+2 days" +%G-%m-%d" "%H:%M:%S)\"
+	echo \"$(date -d "-1 years" +%G-%m-%d" "%H:%M:%S)\"-\"$(date -d "+2 days" +%G-%m-%d" "%H:%M:%S)\"
 }
 
 gen_out_of_range_time()
-- 
2.56.1

