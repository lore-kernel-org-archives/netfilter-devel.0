Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969257;
	b=LdvUHUBe1QFXCQnaW8u1cHrf52VkBMsDQ3vXYO9iSWLV/qkhc2Af2+yVFmKBWdnBv0Xj
	 vvRo/s2AIv0qMpTTAiuSetFVn2KPDe6gPunMuHrWc4/lxm1IFIcm0M80EjOaUbE9KsEnq
	 QdW0jkDRDaSl8PqhOTFdlsYqBiE1upfIjGhQRywQX827aZ7RZbfI+nFE+NmpxLd+eIRcM
	 XomTnT9/kvX59gogMmqjjEhlyaLQO5cvRjXCvprRIrDPA8oF9LWewaSwuYh7ivdS11BC0
	 hbK+KHr4H3ToTV6jpdTJCO88YxnP8ufgmsGFg2AAbJ4TFW+tQ4fUyuozLOjNHQlNo5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Md9ASbSgEmjvr/lVikU2H+wCjlEfO8Ab3gcNhnvccVo=;
	b=PgfLtadL7b760nkbX/7qrXB4nxQLFsnt7UIDeEVf03Kw83c1bX+89t7kgysfzL4MtW7B
	 AQjEfJxHjex0fCgyrYNNraPjD0tcbhikGCWPbIzj4XtZmh+veYMXGczk4Gdir0R5LuWsN
	 HtEEA8GolOEWNbgQ+osEknt8OoWjHOSIU7J1cMBJpo2CGhMTulRoxombFuygSPcOCWgMO
	 NA83x+V2xilhadbxKcgfXvtRVmWcRxlCiKatCAZUXv13Pd2spblq7NgCFgHcBr9uqcrou
	 WsvdheotXmtoMr/Xw/wwpoLvsf7NP2Ev/0NmYd67lVzYQnRWmZEK7p7RRYAr2R94R4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2JCkOxj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B233606A335;
	Fri, 11 Dec 2026 06:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2JCkOxj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969257;
	b=X/ZU+fm1+WDwyw1CYmUlq8Av1fbZ5xjfCRyHMg5V/e9/xuCO/66hi952Pfpc1MwdAsyS
	 0B9t5jdes5WWNFHNEHjFsAx/hd4bKFtSVVa+p7FQ93GftAJ/P4yqizJmsCxqRBjR5lTmF
	 rVZIFpu3iR4zojJozEtZdU/7YTOAduu2+8xkaaLUGV38nXsR/uO0xWYXVZ22m7pPW5BLj
	 rY4Atidx27tY7GV8n9wZ+ef8C3gAZgRWnpjkq/epSCtm+3vNmXQ/Iw3mAnxbtWaOfgIib
	 spNtx8FjNa9dUVTpqBTKVLoBM6uyZB9nx5nlpfswcxOJc2dnpwloRogCtpkGaWYa7cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969257;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Md9ASbSgEmjvr/lVikU2H+wCjlEfO8Ab3gcNhnvccVo=;
	b=IWYy2rYV6UK/J3+WCQZ7JRNs1V3zcL0Kq06Fktsib70Ic1yzh9NF4nxUA22WE+Eq2XiZ
	 J0ycaGl346Iyi1Tj9vTZEgBJqnMbvsMq1J979+L9LHRJDo9BXcjrNr8fbF5pQ2i9IjJCt
	 yg7nNV3eotSVwp9yYjw5uDyIyMaDierjLk8BPYG1cSo6uSiBDFPFTLdkKBv00xcjntdfz
	 SYs8HTF3Mmg6BJ+mUkmPQlwXHF3VUtMYIiof0upupqjc+hPNSo6nlAKCYrLcqviWp79EF
	 dFOYECSqsSsrHEqpy7f3fVsMgNZBgTdhHQAvkMt5vUtHvXByKVu/Gk/z9QbRl+utEzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48F731F00A04;
	Fri, 11 Dec 2026 06:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969257;
	bh=Md9ASbSgEmjvr/lVikU2H+wCjlEfO8Ab3gcNhnvccVo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I2JCkOxjDHhPyUB8RencVTGK/iU6MAv2XtSEzEBaSFiYqqukMm2Dzn+PoC+4Dc78v
	 3RGnsZRabLxCE1Trlr/vD6Af9kCawbWy1iI+FxHZ8oRqqdZHwJW4HiLQYPo8taIwbI
	 wyZDTWSu+9yyYAzvWmUKX4qZ/5F069HQtsnIyTKfyOlO1oXPa5S8ZTwXpsnFxfgFXB
	 kDUGZtAiU604T+fL8S9ytqjxkgKelwYKgFAMdWY7psDz97IBCxm8SBe0o7XSlyAkuz
	 /P+z2BTks9bKY+mq0EVziaf7VKsv6qYPBOwvc3X6Qnt6TRs730bEPihgpGpGpL2A8G
	 Nkwle3OdQFKOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A162E5254A;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 05:46:08 +0000
Subject: [PATCH 6.12.y 5/5] netlink: do not free nlk->groups while lockless
 readers can use it
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-net-612-v1-5-e8e468317c58@certik.com>
References: <20261211-net-612-v1-0-e8e468317c58@certik.com>
In-Reply-To: <20261211-net-612-v1-0-e8e468317c58@certik.com>
To: stable@vger.kernel.org
Cc: Alice Mikityanska <alice@isovalent.com>, 
 Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Jozsef Kadlecsik <kadlec@netfilter.org>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org, 
 coreteam@netfilter.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796967964; l=6941;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=CIfKIRXm9gDdZA/sVKDCncHtH++A4hMtQbaRgHmgEi4=;
 b=Ty+YSgj7UoyNSewJhRwrvvl5rHHbrA0/79p+M6K8D7oWuSIcctSLWVHMLbKfI1zXWD/RmBcsK
 fWs8ijSkaqkB3ljVoNIfPQ0MbfXDNcmmRhv0uxs9UlDqeHpu9ZumIsA
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Eric Dumazet <edumazet@google.com>

commit ceac0de741bfb47ca255eee075257b3bb31f0651 upstream.

netlink_realloc_groups() uses krealloc() under netlink_table_grab().
Whenever NLGRPSZ(groups) lands in a different kmalloc bucket, the old
bitmap is freed immediately.

Two readers of nlk->groups / nlk->ngroups do not hold the netlink
table lock:

1) sk_diag_dump_groups(). Hashed (bound) sockets are dumped from the
   rhashtable walk in __netlink_diag_dump(), which only holds RCU.
   Only the mc_list part of the dump takes nl_table_lock.

2) netlink_native_seq_show() (/proc/net/netlink), whose walk has been
   lockless since commit 21e4902aea80 ("netlink: Lockless lookup with
   RCU grace period in socket release").

Both can read a freed buffer, and sk_diag_dump_groups() can also read
past the end of the old (smaller) buffer if it happens to load the old
@groups pointer together with the new @ngroups value, copying the
result into a NETLINK_DIAG_GROUPS attribute.

This is the same class of bug that commit f773608026ee ("netlink:
access nlk groups safely in netlink bind and getname") fixed for bind()
and getname(); these two readers were missed. Simply grabbing the table
lock in sk_diag_dump_groups() is not an option, because it is also
called with nl_table_lock already held from the mc_list section of the
dump.

Make the lockless readers safe instead:

- Allocate a new bitmap and free the old one after an RCU grace period,
  instead of relying on the implicit kfree() done by krealloc().

- Publish @groups before @ngroups, both with release semantics, and have
  the lockless readers load @ngroups first. A reader can then never pair
  the new (bigger) size with the old (smaller) buffer, and a reader
  picking up the new pointer while still seeing the old size is
  guaranteed to see the initialized bitmap.

netlink_realloc_groups() is called from process context (bind() and
setsockopt()), so kfree_rcu_mightsleep() can be used, once the table
has been released.

Fixes: 21e4902aea80 ("netlink: Lockless lookup with RCU grace period in socket release")
Fixes: ad202074320c ("netlink: Use rhashtable walk interface in diag dump")
Reported-by: James Burton <jamesburton@meta.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260911160804.917099-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick; only the /proc/net/netlink context is older in
this branch.

Tested on v6.12.121: x86_64 W=1 build, base vs patched, no new
warnings; under QEMU/KVM the netlink-dumps selftest passes 3/3 on
both kernels. Concurrent group bitmap growth was not stressed.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/netlink/af_netlink.c | 42 ++++++++++++++++++++++++++++++++++--------
 net/netlink/diag.c       | 20 ++++++++++++++++----
 2 files changed, 50 insertions(+), 12 deletions(-)

diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
index 9cc71da6dd96..a59f85ef7067 100644
--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -922,9 +922,9 @@ netlink_update_subscriptions(struct sock *sk, unsigned int subscriptions)
 
 static int netlink_realloc_groups(struct sock *sk)
 {
+	unsigned long *new_groups, *old_groups = NULL;
 	struct netlink_sock *nlk = nlk_sk(sk);
 	unsigned int groups;
-	unsigned long *new_groups;
 	int err = 0;
 
 	netlink_table_grab();
@@ -938,18 +938,37 @@ static int netlink_realloc_groups(struct sock *sk)
 	if (nlk->ngroups >= groups)
 		goto out_unlock;
 
-	new_groups = krealloc(nlk->groups, NLGRPSZ(groups), GFP_ATOMIC);
-	if (new_groups == NULL) {
+	/* Can not use krealloc(), because the old buffer might be freed
+	 * immediately, while lockless readers (netlink diag dump and
+	 * /proc/net/netlink) can still be looking at it.
+	 */
+	new_groups = kzalloc(NLGRPSZ(groups), GFP_ATOMIC);
+	if (!new_groups) {
 		err = -ENOMEM;
 		goto out_unlock;
 	}
-	memset((char *)new_groups + NLGRPSZ(nlk->ngroups), 0,
-	       NLGRPSZ(groups) - NLGRPSZ(nlk->ngroups));
+	old_groups = nlk->groups;
+	if (old_groups)
+		memcpy(new_groups, old_groups, NLGRPSZ(nlk->ngroups));
+
+	/* Publish the new bitmap and its content: pairs with the address
+	 * dependency in lockless readers, which can pick up the new pointer
+	 * while still seeing the old (smaller) nlk->ngroups.
+	 */
+	smp_store_release(&nlk->groups, new_groups);
+
+	/* Then publish the new size: pairs with smp_load_acquire() from
+	 * lockless readers, so that they can not read NLGRPSZ(new ngroups)
+	 * bytes from the old buffer.
+	 */
+	smp_store_release(&nlk->ngroups, groups);
 
-	nlk->groups = new_groups;
-	nlk->ngroups = groups;
  out_unlock:
 	netlink_table_ungrab();
+
+	if (old_groups)
+		kfree_rcu_mightsleep(old_groups);
+
 	return err;
 }
 
@@ -2712,12 +2731,19 @@ static int netlink_native_seq_show(struct seq_file *seq, void *v)
 	} else {
 		struct sock *s = v;
 		struct netlink_sock *nlk = nlk_sk(s);
+		const unsigned long *groups;
+
+		/* Lockless read : netlink_realloc_groups() can change
+		 * nlk->groups under us. The old buffer is freed after an
+		 * RCU grace period, and this walk is RCU protected.
+		 */
+		groups = READ_ONCE(nlk->groups);
 
 		seq_printf(seq, "%pK %-3d %-10u %08x %-8d %-8d %-5d %-8d %-8u %-8lu\n",
 			   s,
 			   s->sk_protocol,
 			   nlk->portid,
-			   nlk->groups ? (u32)nlk->groups[0] : 0,
+			   groups ? (u32)groups[0] : 0,
 			   sk_rmem_alloc_get(s),
 			   sk_wmem_alloc_get(s),
 			   READ_ONCE(nlk->cb_running),
diff --git a/net/netlink/diag.c b/net/netlink/diag.c
index 61981e01fd6f..a18cdf09ad6b 100644
--- a/net/netlink/diag.c
+++ b/net/netlink/diag.c
@@ -12,12 +12,24 @@
 static int sk_diag_dump_groups(struct sock *sk, struct sk_buff *nlskb)
 {
 	struct netlink_sock *nlk = nlk_sk(sk);
-
-	if (nlk->groups == NULL)
+	unsigned long *groups;
+	unsigned int ngroups;
+
+	/* Hashed sockets are dumped from the rhashtable walk, which only
+	 * holds rcu_read_lock(), while netlink_realloc_groups() can replace
+	 * nlk->groups and nlk->ngroups at any time.
+	 *
+	 * Read nlk->ngroups first : this pairs with smp_store_release()
+	 * from netlink_realloc_groups(), so that we can not use the new
+	 * (bigger) size with the old (smaller) buffer. The old buffer is
+	 * freed after an RCU grace period.
+	 */
+	ngroups = smp_load_acquire(&nlk->ngroups);
+	groups = READ_ONCE(nlk->groups);
+	if (!groups)
 		return 0;
 
-	return nla_put(nlskb, NETLINK_DIAG_GROUPS, NLGRPSZ(nlk->ngroups),
-		       nlk->groups);
+	return nla_put(nlskb, NETLINK_DIAG_GROUPS, NLGRPSZ(ngroups), groups);
 }
 
 static int sk_diag_put_flags(struct sock *sk, struct sk_buff *skb)

-- 
2.43.0


