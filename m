Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354325;
	b=S9DNOqh0Avi1h2Nuai0HPhBRerBitmN6i6oaHQVCEmPB52oj5AbPg0tUSLqGc+GIudqx
	 34/illPZz3GVs/a6J5VowfnF0aj8g2tFh4sQ6n5gKf0SPKrX5owtupghSYzswkB2SMEQW
	 JqoUqvAakblM0ZxCyHvDm66mKRLLqVtaRHOxaR6dFE6LZ4PWDaiSzQajx7g3Mc60i+C4m
	 W/+Sjo5kXtXOvXIIA9FGCxmY/PsUcwO37bC1Xbs+JuPWNxDo5Ndhaw2i5Vu+gmyFUVwXM
	 n/2KSNbsseuBgtcUMiudgXJh3iOvnvS+sbI0W1ecuPW6GROAJH5SFYUHpp72cYVRwJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354325;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JIPqSeGilFrRNOKDjftYHcFTWkQljM1Y2IvlfebQkzE=;
	b=a/BeyFienJA8adIsml7dUPgCze1rkNOJext3qJbnb+75G19f4XgMOZUZsFSEOYTntcAk
	 qQoUUZAnEzplaGFCxl+oqxiTUqoZqxRuhvZUU43oP++qOALRFMTbYUzkKGwIe5EHkQda/
	 JuqFVgDLnIYCM1jKaaFxyGS59VWfpNnBNApArlTn4wxINfZxJx4vr72nGfa1BsHr79NII
	 6N5OIBCEntgkx7sX2mkWZRoQ9UAdPUC5vyCD58ODx38UY7X9J/FPx32iJwBOM/04Q8iNF
	 ZG9aMDNfdVew9MoCeCP4OUTJ3Ia1Loe5ulCCh9uouDtbNZ4B0cFE5itn8V1H4LYl6nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A262606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A262606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DA01A60844; Tue, 15 Dec 2026 18:05:22 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 0/2] tests: DF-bit clearing test cases
Date: Tue, 15 Dec 2026 18:05:14 +0100
Message-ID: <20261215170516.11064-1-fw@strlen.de>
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

I will hold off until the relevant kernel patch that enables this
again is in -stable.

The test passes on old kernels, fails on restricted ones and
passes with the 'netfilter: nft_payload: allow clearing DF bit' change
applied.

1) Extend payload packetpath test to verify IPv4 DF-bit removal on TCP
packets. Check the bit is cleared post-mangle across netdev, inet, and
bridge stages.

2) Improve payload test diagnostics by reporting the failing mode, stage, and
counter with a full table dump. Treat unlistable counters as hard failures
and surface namespace/link/ruleset setup errors with context. Fix
bogus-mode arm to exit non-zero.

Florian Westphal (2):
  tests: shell: check IPv4 DF-bit removal in packetpath/payload
  tests: shell: improve payload test failure diagnostics

 tests/shell/testcases/packetpath/payload | 209 +++++++++++++++++------
 1 file changed, 153 insertions(+), 56 deletions(-)

-- 
2.56.1

