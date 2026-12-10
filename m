Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911858;
	b=0Z7dmI1AgZRz3bqlXpacPkMruM7zf9KPLdCl/MN2Fi0PZydpdzdD1GjMFaBTH+bizWxD
	 QWA592zPcebTcwD8iCReP0GOHn7Gge/IErNbawqIDrc75byXY4qlb3kXJ0TQe23wUrqsW
	 R6XDgWXFue750wrLz6KoCkHf50yCcqUAgQdz7/snjWfIJYGMyKydbUJEDLo1C4azImaDj
	 s4AX+TZkiJ+I3nbcwrE7ZWiBf264/FatsSBS2mLjIBiabu1ORB1I55yy71qR1vew4OxEY
	 FbXQCaxNCJXbJ3cxD1JlMEjr15Ax0mIU0PtUy2sHrpKQgD6J35gMssLkdrUcTEgTvSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911858;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1P9SPBZEJX7xesyWMgZ7HXELAvjQUeGoyAlE4s7USPE=;
	b=YiBjf+3o89K8Q2oMK1Mbo+NWR3KeaMjO2cf3Qp1GLkWztsVqIs/ESlRU9QU/mvYX2SY2
	 Wnp2KP+r4KnvA8e+GyfcJ+RCYIsOe7uSwTF5pPkHsblHMdbGC18AAZnIXURs2T+zyrv2D
	 dOZ28UYajiqRjfC+Don3NwCYYyrYSvhe0Jr5SNzUymE3psfxAjEERNFH+wyhebToFXAXZ
	 rlzZCURnpsY84eHHvAfmPND3fmPYgMgKDV9GGCUE0uYjXnCoavUL21VUh6kAYCKNl2PzI
	 b1tNqz199g32DJshdA0xYqc05hJG9M8n8M6VEMw4wwaFIQhHjqO9S0LJWAHXKz+yRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE24606A32E
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 14:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE24606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id D6C7860286; Thu, 10 Dec 2026 15:10:56 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 2/2] netfilter: nf_conntrack_expect: count pending expectation in pair insert
Date: Thu, 10 Dec 2026 15:10:38 +0100
Message-ID: <20261210141038.12702-3-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210141038.12702-1-fw@strlen.de>
References: <20261210141038.12702-1-fw@strlen.de>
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

nf_ct_expect_related_pair() runs __nf_ct_expect_check() for both
expectations before inserting either one.  expect_count is only bumped on
insertion, so the second check cannot see the first expectation.  With
expect_count at nf_ct_expect_max - 1 both checks pass and the count ends
up at nf_ct_expect_max + 1.

The "bug" is benign: nf_ct_expect_max is a soft limit, the
overshoot is bounded to one expectation as the next insertion sees
expect_count >= nf_ct_expect_max and fails, and nothing depends on the
count never exceeding the limit.

Add a 'pending' argument to __nf_ct_expect_check() that is added to
expect_count for the global limit check.  The pair function passes the
index of the expectation being checked, the single insert passes 0.

Also add a kdoc comment for nf_ct_expect_related_pair().

This was reported by an LLM review (sashiko); no actual bug or reproducer
was reported.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nf_conntrack_expect.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_conntrack_expect.c b/net/netfilter/nf_conntrack_expect.c
index 3b8ed7ada163..4ab661e2275e 100644
--- a/net/netfilter/nf_conntrack_expect.c
+++ b/net/netfilter/nf_conntrack_expect.c
@@ -506,7 +506,8 @@ static void evict_oldest_expect(struct nf_conn_help *master_help,
 
 static inline int __nf_ct_expect_check(struct nf_conntrack_expect *expect,
 				       struct nf_conn_help *master_help,
-				       unsigned int flags)
+				       unsigned int flags,
+				       unsigned int pending)
 {
 	const struct nf_conntrack_expect_policy *p;
 	struct nf_conntrack_expect *i;
@@ -560,7 +561,8 @@ static inline int __nf_ct_expect_check(struct nf_conntrack_expect *expect,
 	}
 
 	cnet = nf_ct_pernet(net);
-	if (cnet->expect_count >= nf_ct_expect_max) {
+	/* pending: expectations already accepted but not yet inserted */
+	if (cnet->expect_count + pending >= nf_ct_expect_max) {
 		nf_ct_expect_gc_kick();
 		net_warn_ratelimited("nf_conntrack: expectation table full\n");
 		ret = -EMFILE;
@@ -582,7 +584,7 @@ int nf_ct_expect_related_report(struct nf_conntrack_expect *expect,
 		goto out;
 	}
 
-	ret = __nf_ct_expect_check(expect, master_help, flags);
+	ret = __nf_ct_expect_check(expect, master_help, flags, 0);
 	if (ret < 0)
 		goto out;
 
@@ -599,6 +601,21 @@ int nf_ct_expect_related_report(struct nf_conntrack_expect *expect,
 }
 EXPORT_SYMBOL_GPL(nf_ct_expect_related_report);
 
+/**
+ * nf_ct_expect_related_pair - insert two expectations atomically
+ * @expect: array of two expectations, both with the same master
+ * @flags: NF_CT_EXP_F_* flags, applied to both expectations
+ *
+ * Takes nf_conntrack_expect_lock and checks that both expectations fit
+ * (per-master policy, clashes, global nf_ct_expect_max) before inserting
+ * either one.  Either both expectations are inserted or neither is, so
+ * callers do not need to unexpect the first one on failure.
+ *
+ * The two expectations are not checked against each other for clashes;
+ * callers must ensure their tuples differ (e.g. RTP/RTCP ports).
+ *
+ * Return: 0 on success, negative errno otherwise.
+ */
 int nf_ct_expect_related_pair(struct nf_conntrack_expect *expect[],
 			      unsigned int flags)
 {
@@ -613,7 +630,7 @@ int nf_ct_expect_related_pair(struct nf_conntrack_expect *expect[],
 	}
 
 	for (i = 0; i < 2; i++) {
-		ret = __nf_ct_expect_check(expect[i], master_help, flags);
+		ret = __nf_ct_expect_check(expect[i], master_help, flags, i);
 		if (ret < 0) {
 			if (i == 1)
 				master_help->expecting[expect[0]->class]--;
-- 
2.56.1

