Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900746;
	b=rvNSmcy8bJtYt17RtgOGgw83gB7HiogHuDmQYWUgudSi9j4qpm7SZAPuvsgShBOsT0FI
	 5RusL1gmCWb8I5UsEFxI0slpvmObPKVUVeBiT8/e3Mnsc+EcAkIzGYU8l/7SaSkXmO3IL
	 6QZm/STxMuNfNtpsyyEOBF7IcUBqOC5a9/tA6atq5AF8AP4lf2c/g+RV5E3DzJQibXFN2
	 v+0T+ffa9IZIK99yzRpIPL+ZDbFJHGAVdOS+MgdmYhtg6x8eTDd2angb1xrhQEo7vF+/m
	 20PmlW4uLQR64E73JbkkYOif0Mgy7InkC2/IVUhora5D8Hx3hG2sLhqcBjtBwhzIhqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900746;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PyK8rBiUIiUgBZ42RfdI+Ro5PnZFxAwmQrEJiQoeIKM=;
	b=eMfvQtQ4/bI8fbd2R0MvGEk/dH+6OYPf2MFzAc82D2yhxQ3TwLwB6UlUB3ZBGykGDj9e
	 ZgA7+tP4HK/LNvn2ozeBsuq/3XqE2m5Ik1BckbwwlmMr4ipEuDDfd5nTTFaELrFE80lL8
	 0CPepO4oDMdlDz7yC8ZxYJkoYr6eA5SCGivRflPYOr6hdMjW8MPzry7JteH2RyPe+xlnb
	 GpaQ3ypdtX9fp/jMLwAu10BZ+bECON2LENU5cKtYFiUhK0RsvO/BMP5uKoNIPoH8CuAhF
	 bMYuwxAimwrDRXTSj3g8PVD4pcI3c3F3zERNTnJpZGraMfu13rsi4q5LH4Vlmj33SyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812B4606A339
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 11:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812B4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id B6B1C60286; Thu, 10 Dec 2026 12:05:43 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next v2] netfilter: nf_conntrack_sip: cap expires of signal expectation
Date: Thu, 10 Dec 2026 12:05:38 +0100
Message-ID: <20261210110538.30700-1-fw@strlen.de>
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

refresh_signalling_expectation() computes nfct_time_stamp + expires * HZ
in u32 from the "expires" value found in the SIP message, i.e. a value
controlled by the peer.

Expectation expiry is evaluated as a signed 32-bit delta, so a large
value (or one where the product wraps) reads as already expired and the
expectation is reaped right away.

Cap expires to S32_MAX / HZ so the delta stays representable.  Do not
cap it to sip_timeout: the expectation is already removed when the
master conntrack is destroyed, and for TCP the master can outlive
sip_timeout (e.g. pure ACKs do not reach the SIP helper's refresh), so
a lower cap would reap valid registrations early.

This was reported by an LLM review (sashiko); no actual bug or reproducer
was reported.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 v2: cap at S32_MAX, not at lower rate.

 net/netfilter/nf_conntrack_sip.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..b2a29505b662 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -884,6 +884,12 @@ static int refresh_signalling_expectation(struct nf_conn *ct,
 	if (!help)
 		return 0;
 
+	/* 'expires' is supplied by the peer.  Keep the lifetime within what
+	 * the signed jiffies delta check in nf_ct_exp_is_expired() can
+	 * represent.
+	 */
+	expires = min_t(unsigned int, expires, S32_MAX / HZ);
+
 	spin_lock_bh(&nf_conntrack_expect_lock);
 	hlist_for_each_entry_safe(exp, next, &help->expectations, lnode) {
 		if (exp->class != SIP_EXPECT_SIGNALLING ||
-- 
2.56.1

