Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911851;
	b=A/5HGnaYPGxd1eIAUNjSVrGpFUrfy/km2lYeUTEEBXEWlr0OZQFu5QhcQbM5n7mVDP+z
	 w7R2p5nPIUBNRq3mep+6F3UFzoCt4XD0ofal7HsDFpvNGj2EvJlseC3asP9hZed6KWkfi
	 Mf62owzvNUno83Q/wbJUfeMdN/kYvB0OkiZERswplEhKOqn+veRBpkZpSzTC+8B2hM4TE
	 pewmLUeCuumUEjKS50v1ODfEpQLkZDvYkWSjpAm9p+zwZjrsl6hdHRBLr9LuM311oCOTC
	 InmyI/WdqVkcwiVpV2dPtu53gYGmCUfGccAj9LZtTDeASsgRyvDJUs6V346xjL6UOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911851;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QCORrNTzZquDM8Ke5Gv2XSriQ/BxMuaCjrmr5+sb59s=;
	b=Z/bl93AoTZQ/s+wu19xWf0984zBSvPv6sUGyvd1aGP3Ubwkb/2trEiQ/XnGlQ9I1DMeX
	 GWMRquwuRqV7woE22dYB6mhPs5gjr6ieecjUbnQnYN4J/mM2C8DbWMm1CKGaUp/dm7dVy
	 MxgVRbfv9JxLQIl2n4K7i5WYaNyZXnS0c/YfbjUTZDh4k9i/+q7eWnRw6KnTmvMiMPYfY
	 72RFpp3+ltUpHxvi7V2jYsgQRxvcxcFqih1ATvCxTCxjWp2ge2PblO8iXQbpW2aujUy6a
	 OQSYsd0AmNdqqpsgSKn4ctm9ty7f0HYdVFwklpKHHyDJc+u5nTGCGjR9RCaSm8gpvDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755C2606A32D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 14:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 490A460286; Thu, 10 Dec 2026 15:10:48 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 0/2] netfilter: conntrack: more AI followups
Date: Thu, 10 Dec 2026 15:10:36 +0100
Message-ID: <20261210141038.12702-1-fw@strlen.de>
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

More AI followups related to the conversion of the expectation timer to
reaping from GC worker.

Previously, when expectation expired, timer reaped the entries right
away.  Now reaping can be delayed by up to 1 minute. When this happens,
no new expectation can be created until GC runs.

1) Reap expired expectations from process context when the table hits its
limit, since per-bucket reaping alone can leave the table artificially
full. Queue a rate-limited (1/sec) work item to walk the full table, using
64-bit jiffies to avoid suppression on 32-bit boots or jiffies wrap.

This bug is real, but so far noone reported a problem with the extra
delay, so this can also be parked in the patchwork backlog for now.

2) Fix nf_ct_expect_related_pair() overshooting nf_ct_expect_max by passing a
'pending' count to __nf_ct_expect_check() for the global limit check.

This bug is harmeless, however.

Florian Westphal (2):
  netfilter: nf_conntrack_expect: reap expired expectations when table is full
  netfilter: nf_conntrack_expect: count pending expectation in pair insert

 net/netfilter/nf_conntrack_expect.c | 69 +++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 4 deletions(-)

-- 
2.56.1
