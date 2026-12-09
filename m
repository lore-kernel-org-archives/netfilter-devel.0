Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810076;
	b=jymeiXH+/4fgndNMuBAMB2W4m4jN7G4Fjm4aG5A7QZqiOSn4Hp+v/H2zuftIwG6L0u/R
	 6XpnEga37IZ0dw6Xs6AX+y8sBBCLKF7U7OtRz7of/IZFHEq49vAE8IYwj1OyYwMemJnz5
	 faN82lIpUTK3SX7C+bH0qCg3XFbEzXyczUJMhMRyL4wUDRfFTvn2DEwNuqBlpKSYb9buq
	 v48yO7R61wONWneHPwgxFcpqtsDKtlXvduNf97YuoRDAjvDcT9nX18si2+DSl4cwMJMeP
	 fntpAcgFTiK6EFn+R+iAGaTCrY5ns1ZHIE1ucSY9DrYI7LwGWHRNzb9r3Ysfe1obnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810076;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fUf5SgpTLZk5N/Am7wTaUzzMlnS8ArHfrm/pMdcgpYI=;
	b=jpXFvDrG4jyiErRDsZ2Ml2GeycXWZr+U3DJBbXFaHZt634PfzfgbqYOScPEm9BXu4q2w
	 Z40YvAwZVWb6GrtwfEZIf90pRE577YrCIX9u/Wh5qt2Br/eMqvtz/X6u2VF+6tqrjM6jC
	 X4LvUuh37K+kJIMqoroYWHarumMNktWl7Wlel2OOwb2355ervwr9KWszl952+A2x29MwK
	 m/VTZjdGZCwvGyokEj3kdU66EwKzXhMlHk5GxReqqFbmlWsXMK15uBJxhribpyQdNEuek
	 XldJjwRPeXjPbC/CBFcMcJM0ZXpxY6LbLRP5EmDT6g+NU0KwjEIQRGbthTCNBcXqArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07FA606A31D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 09:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 582D960CC5; Wed, 09 Dec 2026 10:54:33 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next] netfilter: conntrack: do not let userspace clear IPS_HELPER
Date: Wed,  9 Dec 2026 10:54:28 +0100
Message-ID: <20261209095428.25717-1-fw@strlen.de>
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

The bit is not part of IPS_UNCHANGEABLE_MASK, so a CTA_STATUS update
via ctnetlink can clear it on an existing conntrack.  Effects:

- nf_ct_help_gc() and the gc_worker check are skipped for the entry.
  Expired expectations of the master stay hashed and accounted in
  expect_count until another reaper gets to them: a lookup in the same
  bucket, eviction on the same master, or the table-full work item.
- __nf_ct_try_assign_helper() and nft_ct no longer see the "helper
  already attached" marker.  They only run on unconfirmed entries that
  userspace cannot reach, so this has no practical effect.

Add IPS_HELPER to IPS_UNCHANGEABLE_MASK to prevent clearing it.  As a
side effect, setting it via CTA_STATUS is now ignored too.  That had no
functional impact before: all users of the bit check for the helper
extension.

Also update the IPS_HELPER_BIT comment and the ctnetlink comment to
reflect the new meaning.

Fixes: b8b09dc2bf35 ("netfilter: nf_conntrack_expect: use conntrack GC to reap expectations")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/uapi/linux/netfilter/nf_conntrack_common.h | 7 +++++--
 net/netfilter/nf_conntrack_netlink.c               | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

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
index 1f8d94a05240..26599e34a47b 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -2296,7 +2296,7 @@ ctnetlink_create_conntrack(struct net *net,
 			    helper->from_nlattr)
 				helper->from_nlattr(helpinfo, ct);
 
-			/* disable helper auto-assignment for this entry */
+			/* mark that this entry has a helper extension */
 			ct->status |= IPS_HELPER;
 			if (!refcount_inc_not_zero(&helper->ct_refcnt)) {
 				err = -ENOENT;
-- 
2.56.1

