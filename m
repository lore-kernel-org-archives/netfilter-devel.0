Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900630;
	b=ezYFtcClKYLrZa796rukU0xuRQkOBlXr5jhBxOyXs3ZREha15hrve2b5enaNATxvNbXs
	 unypx09rtoGzLsxSHN7t4TEFPKc4swIrRX2/t6HJ6RtuHkXkLI7xe6xXcgYk6GiThHzAc
	 GQo7XsXrQKOkl9chaTn6jDp5QNBz2xTmlAbKs+3ERUvQOfvn/2dBt8NjbquW3S4ZNS7lU
	 DzpErnEeyLU2crkYciqF+9FLRSgkz+Br1+g/GBpzB3tbsxiqxwRpBjL+0HbvR9pOdyH2f
	 gKnPKuc1RJB32uVLUb0LBgj0EnFrXTPEB2yUC2JGXnFbvcA9sWw0333MwdaP/kYIwHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900630;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wSZAQ80KPZE2bdzNcuRDrIaJUkpfQVWlGaGZ2dS+zIs=;
	b=2OeX8tJF+gwj5c1hbcktl+eiTgcvixpGqWUhqBP2AsOES7B9crJehyLrUoHHw91vgwb7
	 qoHpRj/seAyJ/iYdvT7suZGtqqZPyCKPbdpp16A/CD5OxfkOXtW82MDGL0QdCeHIiRfFf
	 oelvAhIJ7W9+m+FoyGVFSazpGWrZIBah9IR2hK/4Cq9UYbWa2yEp1XxDcSVr1X3fNx0Lq
	 Rd64cdT/iH+84snDtJMK9RmVlOPH5gjE9Kwd14CFsPFBCoboVlKP1ZDnstwPpOEcnCz5T
	 D2IXUNvAvIoSvxJSO/QFuhtwgzRC+/HW/Pqz1/RaEvgd8L/TYnBfLOVaiQvY8V33TQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CF4606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 11:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2CF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id EBF2460286; Thu, 10 Dec 2026 12:03:41 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next v2] netfilter: conntrack: do not let userspace clear IPS_HELPER
Date: Thu, 10 Dec 2026 12:03:36 +0100
Message-ID: <20261210110336.30574-1-fw@strlen.de>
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

IPS_HELPER is set whenever the helper extension is added and tells the
conntrack GC to reap expired expectations of that entry.  Its meaning
changed from "helper was explicitly attached, don't auto-assign" to
"has helper extension, run expectation GC".

The bit is not part of IPS_UNCHANGEABLE_MASK, so userspace can clear it
on an existing conntrack.  Direct ctnetlink CTA_STATUS updates cannot
clear bits (nf_ct_change_status_common() passes off = 0), but
ctnetlink_update_status() does, and it is reachable via nfnetlink_queue
NFQA_CT (nfqnl_ct_parse()).  Effects:

- nf_ct_help_gc() and the gc_worker check are skipped for the entry.
  Expired expectations of the master stay hashed and accounted in
  expect_count until another reaper gets to them: a lookup in the same
  bucket or eviction on the same master.  If expect_count reaches
  nf_ct_expect_max, __nf_ct_expect_check() only logs a ratelimited
  warning and returns -EMFILE.
- __nf_ct_try_assign_helper() and nft_ct no longer see the "helper
  already attached" marker.  NFQA_CT can reach unconfirmed entries too,
  so userspace can make helper auto-assignment happen on an entry that
  already has a helper.

Add IPS_HELPER to IPS_UNCHANGEABLE_MASK to prevent clearing it.  As a
side effect, setting it from userspace is now ignored too.  Both
__nf_ct_try_assign_helper() and nft_ct_helper_obj_eval() return early on
IPS_HELPER_BIT without checking nfct_help(ct), so previously setting the
bit on an unconfirmed entry without a helper extension suppressed helper
assignment for it.  That is no longer possible; the kernel now alone
decides when the bit is set.

Also update the IPS_HELPER_BIT comment to reflect the new meaning, and
drop the open-coded IPS_HELPER assignment in ctnetlink_create_conntrack():
nf_ct_helper_ext_add() already sets the bit.

Fixes: b8b09dc2bf35 ("netfilter: nf_conntrack_expect: use conntrack GC to reap expectations")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 v2: address sashiko comments

 include/uapi/linux/netfilter/nf_conntrack_common.h | 7 +++++--
 net/netfilter/nf_conntrack_netlink.c               | 2 --
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/netfilter/nf_conntrack_common.h b/include/uapi/linux/netfilter/nf_conntrack_common.h
index ee51045ae1d6..4058adf40359 100644
--- a/include/uapi/linux/netfilter/nf_conntrack_common.h
+++ b/include/uapi/linux/netfilter/nf_conntrack_common.h
@@ -106,7 +106,10 @@ enum ip_conntrack_status {
 	IPS_NAT_CLASH = IPS_UNTRACKED,
 #endif
 
-	/* Conntrack got a helper explicitly attached (ruleset, ctnetlink). */
+	/* Conntrack has the helper extension; set by the kernel when it is
+	 * added, which also makes the conntrack GC reap expired expectations
+	 * of this entry.  Cannot be changed from userspace.
+	 */
 	IPS_HELPER_BIT = 13,
 	IPS_HELPER = (1 << IPS_HELPER_BIT),
 
@@ -124,7 +127,7 @@ enum ip_conntrack_status {
 	IPS_UNCHANGEABLE_MASK = (IPS_NAT_DONE_MASK | IPS_NAT_MASK |
 				 IPS_EXPECTED | IPS_CONFIRMED | IPS_DYING |
 				 IPS_SEQ_ADJUST | IPS_TEMPLATE | IPS_UNTRACKED |
-				 IPS_OFFLOAD | IPS_HW_OFFLOAD),
+				 IPS_HELPER | IPS_OFFLOAD | IPS_HW_OFFLOAD),
 
 	__IPS_MAX_BIT = 16,
 };
diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
index 30428d520e43..fd37b4ad9cf4 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -2316,8 +2316,6 @@ ctnetlink_create_conntrack(struct net *net,
 			    helper->from_nlattr)
 				helper->from_nlattr(helpinfo, ct);
 
-			/* disable helper auto-assignment for this entry */
-			ct->status |= IPS_HELPER;
 			if (!refcount_inc_not_zero(&helper->ct_refcnt)) {
 				err = -ENOENT;
 				goto err2;
-- 
2.56.1

