Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867897;
	b=oOHVHFGynhzWo9q3XXo8GXC+Q7FhD4UjmMELdafI6UlNFAEsqDPFjEWWnE2X6XfUcou9
	 7TZg9Ix+jDn1LjYVhRTRV2AC90kTQSgjpz3dZjxIY9tFUojL+BKvuA9GNBX5cn/yIgC3H
	 /TMk/cCA8GoPiv9z9i51oJxYDXk30AhVc/lZxtxahrYHlvwyNO1zK6O02+tc32d+oVRCJ
	 Qqj29Qr2P8Uyl+yL9XBB2TE341Ey0PCJ5XgwHboRP75pckEIkLn2vjxhK6jqdOby2YGQs
	 fXDPiayotV4oaRv07jzjDejnLPJ9QIJ8Z4S+HCmH0QogKGJWJ4VmPLta0Ux2p1KeWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867897;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPy6+Wkq8Lpli60AsRtfQ7hg0KljUozfyqStDJbFqLA=;
	b=cuIof2hpgKIAU4g9R6ok8RShcdlPOJtZTKBXMPIiqJzgrljX8H7ZdY/xFnDE/g7n+lVj
	 W634hoMaL5HSxS+T1NlXXTGNbnUF9d8GC0MBExnzpqNyaP1mQM/zRB3hbsIGwuB4pp8Ra
	 dhBUwzOFhfUe2K55vyy8vREOy5Cd2EmvYMj8SXk8eC5sFv4fEYU8saj258hSPYFXZ/IXE
	 R6r44LWy8A6BSONk6gcG6J6bOiwWfs9olL26K1xJnt58u6jqtrj+3NSkBLWOJ+1u/SoiJ
	 rqL7GJCosYv4BDSA2L3o6oyh8fallRSKyG1H33Bi79okvZpdPr/wVhFCK31Wkd/3YfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFA8606A31A
	for <netfilter-devel@vger.kernel.org>; Mon, 21 Dec 2026 15:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 2D0E96028A; Mon, 21 Dec 2026 16:44:48 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH conntrack-tools 1/2] log, conntrack: add missing printf format attributes
Date: Mon, 21 Dec 2026 16:44:37 +0100
Message-ID: <20261221154438.24643-2-fw@strlen.de>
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

dlog() and exit_error() are printf-style variadic functions, but
neither declares the format attribute, so -Wformat never checks the
arguments at any of their call sites.

Add __attribute__((format(printf, 2, 3))) to both declarations so
the compiler can police the format strings and argument types.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/conntrack.h | 3 ++-
 include/log.h       | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/conntrack.h b/include/conntrack.h
index 317cab673059..76554de42b09 100644
--- a/include/conntrack.h
+++ b/include/conntrack.h
@@ -120,7 +120,8 @@ int generic_opt_check(int options, int nops,
 		      char *optset, const char *optflg[],
 		      unsigned int *coupled_flags, int coupled_flags_size,
 		      int *partial);
-void exit_error(enum exittype status, const char *msg, ...);
+void exit_error(enum exittype status, const char *msg, ...)
+	__attribute__((format(printf, 2, 3)));
 
 extern void register_proto(struct ctproto_handler *h);
 
diff --git a/include/log.h b/include/log.h
index ae58e79ddcee..b9d1609064ed 100644
--- a/include/log.h
+++ b/include/log.h
@@ -7,7 +7,8 @@ struct nf_conntrack;
 struct nf_expect;
 
 int init_log(void);
-void dlog(int priority, const char *format, ...);
+void dlog(int priority, const char *format, ...)
+	__attribute__((format(printf, 2, 3)));
 void dlog_ct(FILE *fd, struct nf_conntrack *ct, unsigned int type);
 void dlog_exp(FILE *fd, struct nf_expect *exp, unsigned int type);
 void close_log(void);
-- 
2.56.1

