Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.220.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668437;
	b=ZZn8UVBpGusjxpCt9zO53AfLKkPuZKabZQbLp26McRiwWIEYHXA3sDu3UYaGPAA1OTkw
	 turBp5e3j/4oCa7Nq3ft6XoWlYvkygqqpnggo4H0CG66rPxsJo849P52RjRRfmQ8GfLKB
	 YFd+OyJkikSX7ifI9CsEI/69njPyqLdQhINTblNCjYFe/2IjBciB3M4zoX0Tws6ZHcCeA
	 XnxiRAxfPHGf8448OG7DbicQYEDDOs8Pu1RkYt8q37o3MQahSwuR8WTTZ+Pmli/EWP0I6
	 93Q6YM0z8/+qYe1YKB3On0BM7nrnLQ2ZNcjDS2wtKBqQSVnFPP4FM9Xnw6FdBG5YGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668437;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Slimy-Lettuce:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Analysis:
	 X-CM-Envelope:X-AuthUser:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bkxIGYTOHldTIEttFJvu0pBFhhhUGmCJRISu49JafEY=;
	b=jkRxdAhC5kYhoqKi+2kZgJI74RCh2kzsmuHUp/DjS0PCv3CHhDin5O1n70QBdUKD0KKe
	 pW/xiVec7ZmHGewd977evbWHRuW5CcWJabrHfM0jnBXHNLOjlHgtVRiEO496xs0L+0P21
	 +oZDfKQVlVdNgJ4pe6M7BLZgoPgtpGCa9cuIKxRQBKLIwklp/6EKYKy+bDoTPCQRmQ3DJ
	 24FZgSKJn9tfXpREAN9wjNRViqjkNCVq+NiIWcoA43p9sJ7cKJlobtUFXge7Ow8bEHphr
	 Rd30puvcGZ48tUW6DRxo0ECC5VapC4xxeRTqMY5NIgiHF1Gj9wqMSA3uAaEKZFsR0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=jIGTAUPy;
	arc=none smtp.remote-ip=23.83.220.35
Received: from chocolate.yew.relay.mailchannels.net (chocolate.yew.relay.mailchannels.net [23.83.220.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C298606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C298606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=jIGTAUPy
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 1640E8C1A32
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:10 +0000 (UTC)
Received: from fir7.relay.mail.hostinger.com (100-103-64-166.trex-nlb.outbound.svc.cluster.local [100.103.64.166])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id E9BE58C0B27
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:08 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Slimy-Lettuce: 7c3cdb1e1236b595_1798668429382_2204662942
X-MC-Loop-Signature: 1798668429382:17815098
X-MC-Ingress-Time: 1798668429375
Received: from fir7.relay.mail.hostinger.com (fir7.relay.mail.hostinger.com
 [148.222.54.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.64.166 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:09 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9
	yZyIsInRlbmFudCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eU
	Bpb2FyeC5jb20ifQ==
X-Hostinger-Mail-Id: 5a3d4476049d11f298aebc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5a3d4476049d11f298aebc2411963110 for <netfilter-devel@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bkxIGYTOHldTIEttFJvu0pBFhhhUGmCJRISu49JafEY=;
	b=jIGTAUPy9bgPNZFfami4mJhSswTm+no3+nOj9jcKpxaf0EgBqJdU9iEHwwWRXCfKvw4SPk
	NvF8oRqVZpZFSqsxYjF4f4bniChhf0T/Mqdxfz3rFmysHqjCpBQ2CswRqq1LnlOUxet6Ow
	kapFFnVtr6S8Vzb1Nn4UgaEQEVU217rFs1BlNDCP9TaTppzRregl8PH4ESrsbV/GZq38rh
	SJROklv01/yDQHoIJV1wy5+qejjrS65BrFEMnbkxDcAV6Rqyh0u9+lJEay8Vv6Es2LQph0
	KIGTEM6H1jc9GgyjHNEbAoQ3fzH28/RJalwU679Segkj0Srjtvostz9u7Y1kEQ==
X-CM-Analysis: v=2.4 cv=P6tohTAu c=1 sm=1 tr=0 ts=6b35808b a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=3HDBlxybAAAA:8 a=YyWad-C4AAAA:8 a=pwRBzN59ljh1qJMtwMkA:9 a=laEoCiVfU_Unz3mSdgXN:22 a=axF2gdSAH91XkHQ5xmYM:22
X-CM-Envelope: MS4xfL4aK16rHLBhXh/dizXrxgxG6b364jR9xHH2K4Gx/MjDQ8/RmFJiimsoP0DwwFMyd5I8lawyshjF6v71bzl58lHB3IHHs+7f189oPNvc1jPGEURSlNqm J1WA8t8I7YxYfxdPXhI0C3QWnIxqhXJ4fK4V4EkDEU4dWejNnhgNuAOub+EsDHVvb6b7Av3IN7z/NZd2Kx5g0g49Re344eNSVlBrCs9UtEZMJsZM8chhRlX1 RaXDKLcSMhP8jrU51PAdSHdpktv+L2dSlqBTtb+CZqS1dUqDGP22goSTBRLHD+WgDNpYRh5J9LXGGa1b5kc0u6V0LjZZV2hNN5nCDJTFOldn5QQUU5Lyri2z IUSjg2BhAFQh+92ifszd1CuOC6uKzMxGiU6237BaE2NW5VHMeHzdXM3mwJNsSKUfuf5ukRyW
X-AuthUser: security@ioarx.com
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw:T2
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:04 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 1/5] netfilter: nf_tables: move set_update_list to nftables per-netns
Date: Wed, 30 Dec 2026 17:06:03 -0500
Message-ID: <20261230220608.3513-2-security@ioarx.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230220608.3513-1-security@ioarx.com>
References: <2026123035-synopses-famine-8586@gregkh>
 <20261230220608.3513-1-security@ioarx.com>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

commit b343ededb3f961dd44b16d148b7ada697fe80c95 upstream.

This list is used to invoke the set .commit and .abort ops for the
rbtree and pipapo to run GC on expired elements and replace the current
datastructure view by the clone. For the rbtree, this also rebuild the
datapath b-search array.

From abort path, remove the set from the update_list if it is already
bound to rule, then the rule itself takes care of releasing the set and
its elements, otherwise, memleak is possible because set ops .abort
only deals with removing the set data structure, not the elements.

This is a preparation patch to call set .commit before processing the
transaction list for the rbtree, no functional changes are intended.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Ali Mohammadi Ruzbahani <security@ioarx.com>
---
 include/net/netfilter/nf_tables.h |  1 +
 net/netfilter/nf_tables_api.c     | 49 ++++++++++---------------------
 2 files changed, 16 insertions(+), 34 deletions(-)

diff --git a/include/net/netfilter/nf_tables.h b/include/net/netfilter/nf_tables.h
index ac04b4eb17d7..79bb21262f48 100644
--- a/include/net/netfilter/nf_tables.h
+++ b/include/net/netfilter/nf_tables.h
@@ -1948,6 +1948,7 @@ struct nftables_pernet {
 	struct list_head	binding_list;
 	struct list_head	module_list;
 	struct list_head	notify_list;
+	struct list_head	set_update_list;
 	struct mutex		commit_mutex;
 	u64			table_handle;
 	u64			tstamp;
diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index ae02d2591c5c..4f1bad311644 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -594,10 +594,15 @@ static void nft_trans_commit_list_add_tail(struct net *net, struct nft_trans *tr
 static void nft_trans_commit_list_add_elem(struct net *net, struct nft_trans *trans)
 {
 	struct nftables_pernet *nft_net = nft_pernet(net);
+	struct nft_trans_elem *te;
 
 	WARN_ON_ONCE(trans->msg_type != NFT_MSG_NEWSETELEM &&
 		     trans->msg_type != NFT_MSG_DELSETELEM);
 
+	te = nft_trans_container_elem(trans);
+	if (te->set->ops->commit && list_empty(&te->set->pending_update))
+		list_add_tail(&te->set->pending_update, &nft_net->set_update_list);
+
 	if (nft_trans_try_collapse(nft_net, trans)) {
 		kfree(trans);
 		return;
@@ -10831,11 +10836,11 @@ static void nf_tables_commit_audit_log(struct list_head *adl, u32 generation)
 	}
 }
 
-static void nft_set_commit_update(struct list_head *set_update_list)
+static void nft_set_commit_update(struct nftables_pernet *nft_net)
 {
 	struct nft_set *set, *next;
 
-	list_for_each_entry_safe(set, next, set_update_list, pending_update) {
+	list_for_each_entry_safe(set, next, &nft_net->set_update_list, pending_update) {
 		list_del_init(&set->pending_update);
 
 		if (!set->ops->commit || set->dead)
@@ -10868,7 +10873,6 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 	struct nft_trans_binding *trans_binding;
 	struct nft_trans *trans, *next;
 	unsigned int base_seq, gc_seq;
-	LIST_HEAD(set_update_list);
 	struct nft_trans_elem *te;
 	struct nft_chain *chain;
 	struct nft_table *table;
@@ -11080,27 +11084,13 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 			break;
 		case NFT_MSG_NEWSETELEM:
 			te = nft_trans_container_elem(trans);
-
 			nft_trans_elems_add(&ctx, te);
-
-			if (te->set->ops->commit &&
-			    list_empty(&te->set->pending_update)) {
-				list_add_tail(&te->set->pending_update,
-					      &set_update_list);
-			}
 			nft_trans_destroy(trans);
 			break;
 		case NFT_MSG_DELSETELEM:
 		case NFT_MSG_DESTROYSETELEM:
 			te = nft_trans_container_elem(trans);
-
 			nft_trans_elems_remove(&ctx, te);
-
-			if (te->set->ops->commit &&
-			    list_empty(&te->set->pending_update)) {
-				list_add_tail(&te->set->pending_update,
-					      &set_update_list);
-			}
 			break;
 		case NFT_MSG_NEWOBJ:
 			if (nft_trans_obj_update(trans)) {
@@ -11169,7 +11159,7 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 		}
 	}
 
-	nft_set_commit_update(&set_update_list);
+	nft_set_commit_update(nft_net);
 
 	nft_commit_notify(net, NETLINK_CB(skb).portid);
 	nf_tables_gen_notify(net, skb, NFT_MSG_NEWGEN);
@@ -11236,11 +11226,11 @@ static void nf_tables_abort_release(struct nft_trans *trans)
 	kfree(trans);
 }
 
-static void nft_set_abort_update(struct list_head *set_update_list)
+static void nft_set_abort_update(struct nftables_pernet *nft_net)
 {
 	struct nft_set *set, *next;
 
-	list_for_each_entry_safe(set, next, set_update_list, pending_update) {
+	list_for_each_entry_safe(set, next, &nft_net->set_update_list, pending_update) {
 		list_del_init(&set->pending_update);
 
 		if (!set->ops->abort)
@@ -11375,33 +11365,22 @@ static int __nf_tables_abort(struct net *net, enum nfnl_abort_action action)
 			nft_trans_destroy(trans);
 			break;
 		case NFT_MSG_NEWSETELEM:
+			te = nft_trans_container_elem(trans);
 			if (nft_trans_elem_set_bound(trans)) {
+				list_del_init(&te->set->pending_update);
 				nft_trans_destroy(trans);
 				break;
 			}
-			te = nft_trans_container_elem(trans);
 			if (!nft_trans_elems_new_abort(&ctx, te)) {
 				nft_trans_destroy(trans);
 				break;
 			}
-
-			if (te->set->ops->abort &&
-			    list_empty(&te->set->pending_update)) {
-				list_add_tail(&te->set->pending_update,
-					      &set_update_list);
-			}
 			break;
 		case NFT_MSG_DELSETELEM:
 		case NFT_MSG_DESTROYSETELEM:
 			te = nft_trans_container_elem(trans);
 
 			nft_trans_elems_destroy_abort(&ctx, te);
-
-			if (te->set->ops->abort &&
-			    list_empty(&te->set->pending_update)) {
-				list_add_tail(&te->set->pending_update,
-					      &set_update_list);
-			}
 			nft_trans_destroy(trans);
 			break;
 		case NFT_MSG_NEWOBJ:
@@ -11447,7 +11426,7 @@ static int __nf_tables_abort(struct net *net, enum nfnl_abort_action action)
 
 	WARN_ON_ONCE(!list_empty(&nft_net->commit_set_list));
 
-	nft_set_abort_update(&set_update_list);
+	nft_set_abort_update(nft_net);
 
 	synchronize_rcu();
 
@@ -12129,6 +12108,7 @@ static int __net_init nf_tables_init_net(struct net *net)
 	INIT_LIST_HEAD(&nft_net->binding_list);
 	INIT_LIST_HEAD(&nft_net->module_list);
 	INIT_LIST_HEAD(&nft_net->notify_list);
+	INIT_LIST_HEAD(&nft_net->set_update_list);
 	mutex_init(&nft_net->commit_mutex);
 	net->nft.base_seq = 1;
 	nft_net->gc_seq = 0;
@@ -12173,6 +12153,7 @@ static void __net_exit nf_tables_exit_net(struct net *net)
 	WARN_ON_ONCE(!list_empty(&nft_net->module_list));
 	WARN_ON_ONCE(!list_empty(&nft_net->notify_list));
 	WARN_ON_ONCE(!list_empty(&nft_net->destroy_list));
+	WARN_ON_ONCE(!list_empty(&nft_net->set_update_list));
 }
 
 static void nf_tables_exit_batch(struct list_head *net_exit_list)
-- 
2.53.0

