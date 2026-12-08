Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721618;
	b=jNQmQg0n7AgyfOtaT6P6EEHhvE7zES7ANL3eBNpWLBncbHkPPCcCI+9VCnQ7qsq6hXFO
	 75HQmzBoFrT8SizPR2kFBL1sRM1E0j+t5E+x48BzGzuOwrvL2kUBVgowX7b8CN6rjYie2
	 q69Vv5/j0eXkF2ZpLlg8rFqNu4W3ZIciYTpVa2tN29R61Df+XwF6INtPfmrz7z8H2yKCa
	 /voUgh6WGnfzR3Y66aW/AW6RS+XFfgOPIUKwsFVU15tL4ENPNqC3UScv7akJOhe0R8mcN
	 +RCPYup50LIlKt1oKcFpIdMnYyzwNCxjKubyQg4eCed5KpRRryTLg59aVuL9i+SweRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721618;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ovR1SYI1cX2jCs7Wvaj3r6p2gMEHbBXCON87Ky5cvr0=;
	b=QbCyMdvBKn++oKc36LqMCuHPx/NlJ0N7dJwUMmwPIzLTT2awSuKRs24/tHNi0bgdmIBQ
	 QLIZ10G5+gqyaFb+BypXUtgsF5TQU2+7eIzVCUAhnd5x6DfoXoR1SFHpELNrP2okFtVtp
	 6077842ij8ZnFuSaPeqLhXni9fuE5cqi7ZYVrL6TB0Ei9v29LIxz5EA4b1VjSaALloKPx
	 SkiBobCu+6QAco7lnQ4xCCrq1g10KWi0sXyp9VcWdIsLIs3y84LT7KLfEZe5JdKFaq7wU
	 GStjHq82i6sWf/7Nv50YUd6XF+/rnXHDWdgGRilShrXONOTYRTj8YoQNPbIGMZYwt9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE78606A32D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 088686008A; Tue, 08 Dec 2026 10:20:16 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 0/2] netfilter: nat: LLM drive-by fixes
Date: Tue,  8 Dec 2026 10:20:07 +0100
Message-ID: <20261208092009.27088-1-fw@strlen.de>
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

While working on ct helper hardening series sashiko reported a myriad
of other issues. I am splitting those from the main series as that is
gettig too large.

Note that second "bug" is a nothingburger; no helper today calls
into mangle_contents() with bogus offsets, so drop it if you prefer.

1) Fix NAT conntrack helper payload offsets for bridged traffic where the
network header is not at skb->data. Use skb->data plus protoff/dataoff
instead of skb_network_header()-relative pointers in mangle_contents() and
the H.323 helper.

2) Check that match_offset + match_len stays within the packet before the
memmove in mangle_contents(). Reject out-of-bounds NAT mangles to prevent
a heap overflow from pointer-arithmetic wraparound.

Florian Westphal (2):
  netfilter: nat: fix payload offsets when network header is not at
    skb->data
  netfilter: nat: reject mangling outside of the packet

 net/ipv4/netfilter/nf_nat_h323.c |  6 +++---
 net/netfilter/nf_nat_helper.c    | 28 ++++++++++++++++++++--------
 2 files changed, 23 insertions(+), 11 deletions(-)

-- 
2.56.1


