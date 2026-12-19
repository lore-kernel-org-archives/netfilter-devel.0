Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642297;
	b=Ep6i+tNAbIfpqbBz5xai+160RjCVSj0o4RAHh4JjNPaintxNqHSsX5EafOGTzgZ2Ds7F
	 4UGxwXMjeXm6gaPg8bc1SDLiCux2o9YGSB1I8ttk7OsugODDZe5yAESzIE48f3aoJ6XCR
	 vBNzfBLbx0wL8RptrozGNko7mpi/EKI3zl0TxujaMGgW6W67SQg2ox8juDqcj7XWW0WDc
	 G/aTImMQOQqCzeMtxYcvRT21HSa4sI0L75X0bbg53w4dR+z8u31zP3H83EpVIuOVPWDkl
	 K4pi4NtrfJPLFnyxU8ZiN91K5swC9+ibbg45eAxiM4zyNEBnsa83mw9RI2YVhFqtUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642297;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=bHpcYk2ClAenUViaPDzjoT8v/JVAZXNMTvXjnqb9Ad0=;
	b=2G6gLx5+9UJkO11/LuFHTpP/8a5nmeYNAlKVQ6LzG6ZB357USWz2eh1vcUjKUTe3N0Il
	 3y2+fLCTNINcs9jLsehWeGBt563OUKRAeP3nLb6dAJt4VZcTsJFQLvy4LA2qi7mtB+vwx
	 y14UsymdR6LTTsP7zIKwcSIEQPflrgmSqjTI76X8fHXqPJ+qGuv39uNLakc0rUDYv/u/d
	 8cH6LSHNRjPFbcNZuHKjPol/EWuC3l9O96TRDtRJ/4sYfvZ/SVAyDFf95o7tZ1EGRUskJ
	 kB1vcERH9WPmbPeI1V15bNzt4dfZbaWpoQDFUnjIHVMjk/jClLRdZYAZiXE1B9ixiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=bMdfd+zk;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33D1606A69F;
	Sat, 19 Dec 2026 01:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33D1606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=bMdfd+zk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642294;
	bh=bHpcYk2ClAenUViaPDzjoT8v/JVAZXNMTvXjnqb9Ad0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bMdfd+zkAn5y92Sf5Xkw9/2IbbQdKvlO2cU0guD/wFRJFWxKcZEkdlSziRPFsVwz2
	 0T9SjIB9YMU9IL6YvSMIdqlWczgS/btYSQHWugaJ4UmPSHrrlvYX3xN1to/2SJQ2nQ
	 vGQAix8+Uj/AP8YEIf3s4o1BgNfg4lhs+FG3uoB8txWQcIOU5mx7MFfu1VMCMa3Ih9
	 9UB6vvHVuTElOZ53jL7vTHvOTxbjgOo9IvWqmGKN8brHuP95lpxYH/PUlXff/h3A/f
	 RgdUAlTQ/BSUi4esyUKX+2fXg0lUpe7iCJqNJ7v1DNGSrxARpJtLIaE72eQoZo6aIn
	 mThm2I45VTdhQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 5E241603B5;
	Sat, 19 Dec 2026 02:04:54 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 07/14] netfilter: conntrack: do not let userspace clear IPS_HELPER
Date: Sat, 19 Dec 2026 02:04:33 +0100
Message-ID: <20261219010440.3670534-8-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219010440.3670534-1-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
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

From: Florian Westphal <fw@strlen.de>

IPS_HELPER is set whenever the helper extension is added and tells the
conntrack GC to reap expired expectations of that entry.  Its meaning
changed from "helper was explicitly attached, don't auto-assign" to
"has helper extension, run expectation GC".

The bit is not part of IPS_UNCHANGEABLE_MASK, so userspace can clear it
on an existing conntrack.  Direct ctnetlink CTA_STATUS updates cannot
clear bits (nf_ct_change_status_common() passes off = 0), but
ctnetlink_update_status() does, and it is reachable via nfnetlink_queue
NFQA_CT (nfqnl_ct_parse()).

Once the bit is cleared, nf_ct_help_gc() and the gc_worker check are
skipped for the entry.  Expired expectations of the master stay hashed
and accounted in expect_count until another reaper gets to them: a
lookup in the same bucket or eviction on the same master.  If
expect_count reaches nf_ct_expect_max, __nf_ct_expect_check() only logs
a ratelimited warning and returns -EMFILE.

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
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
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
index a553102745ed..1fd3c607c91b 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -2317,8 +2317,6 @@ ctnetlink_create_conntrack(struct net *net,
 			    helper->from_nlattr)
 				helper->from_nlattr(helpinfo, ct);
 
-			/* disable helper auto-assignment for this entry */
-			ct->status |= IPS_HELPER;
 			if (!refcount_inc_not_zero(&helper->ct_refcnt)) {
 				err = -ENOENT;
 				goto err2;
-- 
2.47.3

