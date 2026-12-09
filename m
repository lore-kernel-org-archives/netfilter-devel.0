Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813128;
	b=z+KTJ7ESb1+F/HPkpc/7Mfz9Pc+J2DTbMgiFzEqQlppXfOYxIWA/Xzz23lJfUPn8Es+Y
	 zMtEkwCigKwSMBAY52kXd1u3AgL1jlkBy0T5U6D+FLTAIfc5vArveOEo/Hr/SrJEN2Xs/
	 lCEY3mCTm5AAa0bIk24DA0idbFONBSeikc4Kk0tcOQlU1beVh99WBQ3ET0s2BylHBNSvT
	 6IXCVaHTTvYe+8R+tv0NCcUsekzs9vmQWf5EwKj5b0Xw7RpVZAgoYk7zReF0E3oMabEZH
	 x+aoEsu0w7UHj/8jWbr7zu6l/PBGXphIUq4TJMoZv/XIRPWLWTZp92GGt1ObNrSjFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813128;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6b6+4fLD1VjC5gWolvkBHYbr6UeQmJxVfiz9lNgr4Ms=;
	b=JtEO8f2igyOviMrPeL/Om+l3nEi3G+vUN8PhnxXAiXRqH5fuorkMI06z0t7MqJg8NLsm
	 F2PDDWsMKFGtS+DGrt3JIW2R3bEZMTuLyszy1pca7A8boQQoKNo4P4yCCIIsZduULrzBY
	 phohckP+iVfONdxQIiXeA6VAHGtWjYvia2JxZ9vq5sFb6R3qzsCOPM4DiSTko9CvMhUo7
	 9rvfB+H+mnKeV3GMYLGa+rPIQF6pF8HzhCJJZzPoDBzVYnIWC0gAuLWRq3Ws3at5KircJ
	 uatdb6BjR0Uq92lu+TDXRD5UQe/hSgGbDtuEuTaM4YDxIKQcEccSCQGt+3jlUdUmF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7306C606A32F
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7306C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 0359660CC5; Wed, 09 Dec 2026 11:45:19 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next] netfilter: skip expired expectations when walking list
Date: Wed,  9 Dec 2026 11:45:12 +0100
Message-ID: <20261209104512.27707-1-fw@strlen.de>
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

Expectations are no longer unlinked from a timer when they expire, they
stay linked until the conntrack GC, a hash lookup or an insertion reaps
them.  Two walkers of the per-master list do not skip such entries:

- nf_nat_sip_expected() can select an expired paired expectation to
  derive the SNAT range for a media flow.
- ctnetlink_exp_ct_dump_table() reports expired or dead expectations,
  unlike ctnetlink_exp_dump_table() and the /proc output.

Skip entries for which nf_ct_exp_is_expired() is true.

This was reported by an LLM review (sashiko); no actual bug or reproducer
was reported.

Fixes: b8b09dc2bf35 ("netfilter: nf_conntrack_expect: use conntrack GC to reap expectations")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nf_conntrack_netlink.c | 6 ++++++
 net/netfilter/nf_nat_sip.c           | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
index 26599e34a47b..3f3a32cd40eb 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -3236,6 +3236,12 @@ ctnetlink_exp_ct_dump_table(struct sk_buff *skb, struct netlink_callback *cb)
 				continue;
 			cb->args[1] = 0;
 		}
+		/* Check expiry only after the resume anchor matched, else an
+		 * anchor that expired between recvmsg() calls is never found
+		 * and the dump restarts from the list head.
+		 */
+		if (nf_ct_exp_is_expired(exp))
+			continue;
 		if (ctnetlink_exp_fill_info(skb, NETLINK_CB(cb->skb).portid,
 					    cb->nlh->nlmsg_seq,
 					    IPCTNL_MSG_EXP_NEW,
diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
index 8c412bcf6cff..4f2a5ba07faa 100644
--- a/net/netfilter/nf_nat_sip.c
+++ b/net/netfilter/nf_nat_sip.c
@@ -366,6 +366,9 @@ static void nf_nat_sip_expected(struct nf_conn *ct,
 	if (exp->class != SIP_EXPECT_SIGNALLING) {
 		spin_lock_bh(&nf_conntrack_expect_lock);
 		hlist_for_each_entry(pair_exp, &help->expectations, lnode) {
+			if (nf_ct_exp_is_expired(pair_exp))
+				continue;
+
 			if (pair_exp->tuple.src.l3num == nf_ct_l3num(ct) &&
 			    pair_exp->tuple.dst.protonum == ct->tuplehash[IP_CT_DIR_ORIGINAL].tuple.dst.protonum &&
 			    nf_inet_addr_cmp(&ct->tuplehash[IP_CT_DIR_ORIGINAL].tuple.src.u3, &pair_exp->saved_addr) &&
-- 
2.56.1

