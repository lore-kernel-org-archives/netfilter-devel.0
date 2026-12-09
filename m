Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813244;
	b=ZUnyQMlP10HZ2aOK9JRLW37nA3ijuF2cQ+jr1y3TwmGFTOw6QxB7LArGzSujr0vhoh1a
	 fm4ZSihlO4LP/0JPsfoEq6ouTfUCwP0KmVUHlPlGHJC/V6rrB6daT1VLjbctYXAnx6q9F
	 hDOSkAwSjTzYTEj9wPJt8bA9DEVSDtPXrc3Zb+ygcY2ULUoTXnaUKPxBOkudm3ng+NjIk
	 3JyIt4BW3/Sk1WqXdccUw3UUZwJIRm+q/ZTfFD9NM+Cbrf/gDFrZZyvw7f2Hi7j/EWfbP
	 95jIwqxVqb4723oOpR3TGpPWy9G9jJKBYRKlKOdz+tLF3C3Xjghz1Tf7WaXzG01gnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813244;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=klXOzWbfiAqlPyxF+SRZngW4IbZhQxp6y1RDWX5x7hQ=;
	b=dfN3Xfi5TAqutwylZdOa298ytTyeSgXFk6eAMBH5Otf7l+O9AMxqLnYJuI8BLo1/tUsb
	 uNuzQ7WWxbkuPh+RaIZy19OgyU74GmcfCZzq2tY8FHjvzu3TOyXHVP+N+6SyzaFsYdejh
	 Dp3Sr6PhxAgCupvrsdNInZm+35/NCws7KvQ7hasU35qbsvJQ9cSkMunjaC29kCKCHylUb
	 GXHWCNqvMmkRVP5ryJvquRzHgkmelnLjcOU9TZ/fQUysHE14uu9wBye1AnMELEeUQBl0u
	 cBeRV3Owiz/N+/r0fxAqA41GbW+CjboJ8kA8WjYE10y1vRB4t74MWir3f9+k4SV6E2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D661B606A31D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D661B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 342DC60CC5; Wed, 09 Dec 2026 11:47:22 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next] netfilter: nf_conntrack_sip: cap expires of signal expectation
Date: Wed,  9 Dec 2026 11:47:17 +0100
Message-ID: <20261209104717.27834-1-fw@strlen.de>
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
expectation is reaped right away.  A value that does not wrap can also
keep the expectation around far longer than needed.

Cap expires to sip_timeout, the timeout of the master conntrack which
owns the expectation and releases it on destruction, and to
S32_MAX / HZ, so sip_timeout set to a huge value cannot reintroduce the
problem.

This was reported by an LLM review (sashiko); no actual bug or reproducer
was reported.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nf_conntrack_sip.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
index b05dc8858d09..a252a79dec30 100644
--- a/net/netfilter/nf_conntrack_sip.c
+++ b/net/netfilter/nf_conntrack_sip.c
@@ -884,6 +884,12 @@ static int refresh_signalling_expectation(struct nf_conn *ct,
 	if (!help)
 		return 0;
 
+	/* 'expires' is supplied by the peer.  Do not let it outlive the
+	 * master conntrack, and keep the lifetime within what the signed
+	 * jiffies delta check in nf_ct_exp_is_expired() can represent.
+	 */
+	expires = min3(expires, sip_timeout, (unsigned int)(S32_MAX / HZ));
+
 	spin_lock_bh(&nf_conntrack_expect_lock);
 	hlist_for_each_entry_safe(exp, next, &help->expectations, lnode) {
 		if (exp->class != SIP_EXPECT_SIGNALLING ||
-- 
2.56.1

