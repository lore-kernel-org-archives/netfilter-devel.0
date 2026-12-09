Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813195;
	b=yazDLsZbH56j0tkycMzPA4GiCyAyUkoJzlZcMtuEOHLPLA4cNXAESRotBTnpjzgYLct0
	 +bKoQRjPSsbDLjp0WZKrCc8l1hBup6afyXZTEp//hzi1rscuYqBvrPtE9biHe0lJ76lur
	 hcVNqHWUitDGRXYEQ27APNi2y0BKd+WmbkY+1hhm8zDSonyGEOyBkMxUuivlG73fgXn8d
	 zvxoOWArg3RIMGSBo1C0W4S0ykx6Th+3P34fCD1cVPfcyphRNkzPjDzoTwWFhgJ6P9oWK
	 SO4K5fD8gm3h0vbiK0nC0j8m9QkDNdsHKTNeta/T1yHB9rLnRXhH5pSGq94Ijozewww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813195;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fdYinMCuyvn3eLwSKXCngoBhVgM89pnMYdW5qYBrjR4=;
	b=yH5ltsHQkg0Xo3XVt2tT5/acKebb/U90VpjQx65+wZEXlFaP+b7XWD1IOOi3QybjqZQi
	 dZ/WBlFadtilYY4ZauLdGmIioqiSeCdxBccLbbeoCUGot2RrjiLHHhOCkM6zi5p46zbR2
	 ubsS4/TtoGd1eEvIyKx9qYmPI92wIUUYyBvQtb0OSD6ltvTlVlNbfHJ4Kusu+g6ub+R0J
	 KvvnyHi2AXbTBvyXOlx7VP+dtg0yCA/HkMr0HVS54/AklfRFU0fDRG73Q2m8Idl/kn4aq
	 Y6rYbAX1pGmEjek4iyjlTjt5uXUvHmRmJEzxY4qR0GAQhfcvAmYVS77Zs3l4w1fSETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE9C606A31D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 19BE560CC5; Wed, 09 Dec 2026 11:46:33 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next] netfilter: ctnetlink: cap too large expectation timeout
Date: Wed,  9 Dec 2026 11:46:27 +0100
Message-ID: <20261209104627.27775-1-fw@strlen.de>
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

Expectation expiry is evaluated as a signed 32-bit delta of a u32 jiffies
timestamp, so the remaining lifetime can be at most S32_MAX jiffies.

ctnetlink_change_expect() computes nfct_time_stamp + timeout * HZ in u32
without checking the user supplied value.  A timeout of S32_MAX / HZ
seconds or more reads as already expired, so the expectation is reaped
right away by the conntrack GC or the next lookup.

This was reported by an LLM review (sashiko); no actual bug or reproducer
was reported.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nf_conntrack_netlink.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
index 3f3a32cd40eb..ae03a82ac103 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -3488,9 +3488,15 @@ static int
 ctnetlink_change_expect(struct nf_conntrack_expect *x,
 			const struct nlattr * const cda[])
 {
-	if (cda[CTA_EXPECT_TIMEOUT])
-		WRITE_ONCE(x->timeout, nfct_time_stamp +
-			   ntohl(nla_get_be32(cda[CTA_EXPECT_TIMEOUT])) * HZ);
+	if (cda[CTA_EXPECT_TIMEOUT]) {
+		u32 timeout = ntohl(nla_get_be32(cda[CTA_EXPECT_TIMEOUT]));
+
+		/* values larger than this would time out instantly */
+		if (timeout > S32_MAX / HZ)
+			timeout = S32_MAX / HZ;
+
+		WRITE_ONCE(x->timeout, nfct_time_stamp + timeout * HZ);
+	}
 
 	return 0;
 }
-- 
2.56.1

