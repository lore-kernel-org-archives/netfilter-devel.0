Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668442;
	b=39ct0XveHF7rt896gncrimXyVGM4nHkylahV64vSxenlHSIJIER0zKL+RqvkW4HSWM9Q
	 BIhxy0RtND56s9+CM6kZ/qw1LbdATO1p0YghX8EVjJUP/OQ0BD8N3M7zUuThlQQ1zjWMO
	 USPQCMy4l9M6XNFcgKPFQCos7KaoyqGVE56vLT8Q6AZ3+EH6ykmMBSirUHvN8ik1/aHRo
	 5DbMOipZK2iHQ3MNHzOlk/tSbFaSUOOCo3TWPE8lQ+I/ywIdy7s+1RmF9BHz1NIqyINWW
	 aL1iLU0wLTBIxNuTfyyumgBJBc1tv9FAOFDuxwicZWP5HpXnSlKSD+o4BxwS1jrXhxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668442;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Inform-Average:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:
	 X-CM-Analysis:X-AuthUser:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LOy2fkAmtf370kDhVaWZjbC4iDxL26PcW/DwFO0n4Vw=;
	b=LHGuWAtgXllsXWosTE1arozGgDc69JHoDm05/7/dMHFFCTeJwoEqTbRez6rZJcEf9KP2
	 92jsaSRQ/KYeKA0uhoqxTK/PXjv7qm3bl0mqUzhyKZvZlTZVkQ6WP5aCmXUA4XEwlhDTk
	 CmbO8DYxrZwjpRtcvGBNoujvQStOqNAxKpGDJpkpmZ9x4/osTzOF+0XNC+7Vt7aJBNsdt
	 IJnHZVfPA3NFcp+xbuNmKDyMt2BNPRJTh1pgknWPZfqiWtXRsSLuAtbrcvzVdk0e6vasd
	 cDejtAR7LfcdFDEwsyC5tknUFiGXDVD1y7+uCU+kIwni7mA4PdSlYlXvPuC8U8lCm0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=JFxoCZjW;
	arc=none smtp.remote-ip=23.83.223.101
Received: from lemur.cherry.relay.mailchannels.net (lemur.cherry.relay.mailchannels.net [23.83.223.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9581B606A684
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9581B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=JFxoCZjW
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 721B14C17BB
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:15 +0000 (UTC)
Received: from fir2.relay.mail.hostinger.com (trex-green-3.trex.outbound.svc.cluster.local [100.103.70.233])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id D70124C3335
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 22:07:10 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Inform-Average: 758cde413b983a80_1798668435377_2934071075
X-MC-Loop-Signature: 1798668435377:2964394924
X-MC-Ingress-Time: 1798668435377
Received: from fir2.relay.mail.hostinger.com (fir2.relay.mail.hostinger.com
 [148.222.54.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.103.70.233 (trex/8.0.2);
	Wed, 30 Dec 2026 22:07:15 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9
	yZyIsInRlbmFudCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eU
	Bpb2FyeC5jb20ifQ==
X-Hostinger-Mail-Id: 5b701093049d11f298ebbc2411963110
Received: from smtp.hostinger.com (136.159.30.183)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 5b701093049d11f298ebbc2411963110 for <netfilter-devel@vger.kernel.org>;
  Wed, 30 Dec 2026 22:07:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798668429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LOy2fkAmtf370kDhVaWZjbC4iDxL26PcW/DwFO0n4Vw=;
	b=JFxoCZjWmKoAqZxwCLKfBPiQm5fnOZKUPvTxxBQvP8NfauI0eou2Kmoxpe/uyxmq4YOZyp
	qb+1HvOR2EPPgaa9G5gCplRCGmSaOSDNG3DZe3MQQz6YVxtsVsDvTd71J4mQPLJbKoa7oh
	3ylBP/k4R1qM7h5Yj9A2j9LwUttDPw451DhYbxIbR+Lb1OjN9u5C6YWaeyXNMT3hHBBmi5
	zQ7q9hrZVFLsebr+KMvQUh4N3EyxCTJTwB1LUqOL8VaIPBOWErXIxuO9ne9sBs5gifF0IA
	3Ats5cv3nSmbr08RDSrTWYAUQpv0GRA3wrTJc/Zzrfj6jM20+nEKa0oFI5ezog==
X-CM-Envelope: MS4xfFoX5WCO+Pu+C1O+wMoiuKWXmP3lc9LDxiNIBPHHNxFXYb3QsyYQZACeB4OI8Y845LX/SDqVEXlDl0m6jzoXzh76yvXju+lRm3DFaa/ocevag5hSMCcE eA2pUaFTAZku/0eil1oNn25sUTUpaxb60Rlec1ruENDx59oUr81eAyz3uAXJjk9WbNSX3C+subC2k5X6hxxFx7yZckxQDGHhhSl0fOBQXw7UY1b25qkXsuB3 EMJTexhUKHCpZWzbJ5dwE7aYt4CSLiYTdMyjDJdMCwWLgmL4TojjVxMvDXXsZYgzTf+HYBpAs/AR7hQPUGZSbQzT/7JphQ/q+DvsNiRFG3ADzY9n0zjzxven 3JP/oa9yeqT44JGOeF1ZeRC0QUXO21WlvF6dfA7IJ9H+fK1cYCzVAZ6soD5zNxbZGe4Qebmo
X-CM-Analysis: v=2.4 cv=ZJmFmm7b c=1 sm=1 tr=0 ts=6b35808d a=E0bnLSsyYiZzMZiXWNkdgA==:117 a=E0bnLSsyYiZzMZiXWNkdgA==:17 a=pUM-KoujPXoA:10 a=3HDBlxybAAAA:8 a=YyWad-C4AAAA:8 a=QjBL81h1gtit5-heOHgA:9 a=laEoCiVfU_Unz3mSdgXN:22 a=axF2gdSAH91XkHQ5xmYM:22
X-AuthUser: security@ioarx.com
Received: from Ruzbahani.ucalgary.ca ([136.159.30.183])
	by smtp.hostinger.com with ESMTPSA
	id kCChMIWANWugDToA1MgVLw:T3
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 22:07:07 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Weiming Shi <bestswngs@gmail.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH 6.18.y 2/5] netfilter: nf_tables: call set ops .commit when building new ruleset blob
Date: Wed, 30 Dec 2026 17:06:04 -0500
Message-ID: <20261230220608.3513-3-security@ioarx.com>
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

commit 1e3b9e1c77fe262c6999c50f6f23c20f96faf5ce upstream.

The rbtree set only builds the b-search array after the new ruleset has
been published through set ops .commit.

This exposes an empty set for a short time span which results in a bogus
mismatch for the following batch:

 destroy table ip x
 table ip x {
	...
 }

The same problem also affects the pipapo set backend which also provides
a set ops .commit interface too.

This patch moves the set ops .commit call right before building and
publishing the chain blob. The commit path now performs an early
handling of the DELSETELEM command to remove stale elements from the
clone before it is published via rcu. Note that DELSETELEM notifications
are still delivered in order. NEWSETELEM commands are handled after the
set is published, since this clears the previous genbit to 1 to prepare
the element for the next control plane transaction. This comes at the
cost of one extra iteration over the transaction list.

Suggested-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Ali Mohammadi Ruzbahani <security@ioarx.com>
---
 net/netfilter/nf_tables_api.c | 56 ++++++++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 8 deletions(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 4f1bad311644..0d0d291d9e6f 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -7168,16 +7168,19 @@ static void nft_setelem_remove(const struct net *net,
 }
 
 static void nft_trans_elems_remove(const struct nft_ctx *ctx,
-				   const struct nft_trans_elem *te)
+				   const struct nft_trans_elem *te,
+				   bool notify)
 {
 	int i;
 
 	for (i = 0; i < te->nelems; i++) {
 		WARN_ON_ONCE(te->elems[i].update);
 
-		nf_tables_setelem_notify(ctx, te->set,
-					 te->elems[i].priv,
-					 te->nft_trans.msg_type);
+		if (notify) {
+			nf_tables_setelem_notify(ctx, te->set,
+						 te->elems[i].priv,
+						 te->nft_trans.msg_type);
+		}
 
 		nft_setelem_remove(ctx->net, te->set, te->elems[i].priv);
 		if (!nft_setelem_is_catchall(te->set, te->elems[i].priv)) {
@@ -7187,6 +7190,20 @@ static void nft_trans_elems_remove(const struct nft_ctx *ctx,
 	}
 }
 
+static void nft_trans_elems_remove_notify(const struct nft_ctx *ctx,
+					  const struct nft_trans_elem *te)
+{
+	int i;
+
+	for (i = 0; i < te->nelems; i++) {
+		WARN_ON_ONCE(te->elems[i].update);
+
+		nf_tables_setelem_notify(ctx, te->set,
+					 te->elems[i].priv,
+					 te->nft_trans.msg_type);
+	}
+}
+
 static bool nft_setelem_valid_key_end(const struct nft_set *set,
 				      struct nlattr **nla, u32 flags)
 {
@@ -10836,9 +10853,29 @@ static void nf_tables_commit_audit_log(struct list_head *adl, u32 generation)
 	}
 }
 
-static void nft_set_commit_update(struct nftables_pernet *nft_net)
+static void nft_set_commit_update(struct nft_ctx *ctx,
+				  struct nftables_pernet *nft_net)
 {
 	struct nft_set *set, *next;
+	struct nft_trans_elem *te;
+	struct nft_trans *trans;
+
+	if (list_empty(&nft_net->set_update_list))
+		return;
+
+	list_for_each_entry(trans, &nft_net->commit_list, list) {
+		nft_ctx_update(ctx, trans);
+
+		switch (trans->msg_type) {
+		case NFT_MSG_DELSETELEM:
+			te = nft_trans_container_elem(trans);
+			if (!te->set->ops->commit)
+				break;
+
+			nft_trans_elems_remove(ctx, te, false);
+			break;
+		}
+	}
 
 	list_for_each_entry_safe(set, next, &nft_net->set_update_list, pending_update) {
 		list_del_init(&set->pending_update);
@@ -10953,6 +10990,8 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 	}
 
 	/* step 2.  Make rules_gen_X visible to packet path */
+	nft_set_commit_update(&ctx, nft_net);
+
 	list_for_each_entry(table, &nft_net->tables, list) {
 		list_for_each_entry(chain, &table->chains, list)
 			nf_tables_commit_chain(net, chain);
@@ -11090,7 +11129,10 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 		case NFT_MSG_DELSETELEM:
 		case NFT_MSG_DESTROYSETELEM:
 			te = nft_trans_container_elem(trans);
-			nft_trans_elems_remove(&ctx, te);
+			if (te->set->ops->commit)
+				nft_trans_elems_remove_notify(&ctx, te);
+			else
+				nft_trans_elems_remove(&ctx, te, true);
 			break;
 		case NFT_MSG_NEWOBJ:
 			if (nft_trans_obj_update(trans)) {
@@ -11159,8 +11201,6 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 		}
 	}
 
-	nft_set_commit_update(nft_net);
-
 	nft_commit_notify(net, NETLINK_CB(skb).portid);
 	nf_tables_gen_notify(net, skb, NFT_MSG_NEWGEN);
 	nf_tables_commit_audit_log(&adl, nft_base_seq(net));
-- 
2.53.0

