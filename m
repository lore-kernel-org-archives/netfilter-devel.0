Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226985;
	b=lEhEzuDGIFbUEUYJyjS5rPFPwNg2/pitsIZ4KaA8bjI3G7ZBdcKkhb8ebPYTiyT5FXEY
	 Z5xZdA8XCrccK/jOTg62c+SCSxshQXWHAHa4GmiccKUmvAT7Y2mJ9vMKsLqat7dG6QtJ8
	 l6QFE3EnkkNHEqKlhQj7n8KrPOUHvUUWWn8884B2aXd0ymzF39D0Wqdyfqzk11OoxEzFA
	 4b4Gf5mDIOtL5qk8hCSL1ytapvhKwA/4AuWIHZcARoUZeZAk/R1xZVUFCEI37CAp/zbxz
	 oEnusOgLivD//nANZCafD8zZj5gzZkaeU+/lVq0UAj/qroIoJYnZlJSvPSqjJ+zRouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226985;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=r1+2+6m9oM7CPibnZPirFiG4Jkb+rnPoJYhbW9phltM=;
	b=ncPoDkN3idrVV7dqJsrqT+81yg+UkDrtZcMk/GUoDoA45WrXJ9n2Mp0V5G+ork3Lfsfx
	 sCw6KkhMUDD9TPxXxxNrRB4Wpwt/qDmcixgGDttebU2Lc8ENmre+Le2BhGt6le2gEQjIk
	 H7G0l2X6kCTXSZ7Pl/pOolanTlXoH6EBDxWAXNPRe6p2jwX5fEltp27jbfSWNyAA9Y9Na
	 BT3xQ0Xlf9c9seWtiqpswuZZjYBojroaUA2oqI428+aznWXvfxunto+T6tCt8BmDfj6AS
	 xM9YybjohluG2WqYF+wZ9F/zH/+to5TnTMxrP2G5GOnJlsl50IjBRrDZ2ODupqgVP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oZr4Bjwv;
	arc=none smtp.remote-ip=91.218.175.29
Received: from mta0.migadu.com (out-29.mta0.migadu.com [91.218.175.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BAD606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 05:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oZr4Bjwv
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aqet/2jtowLS27DBDjJq4hKqSQxQ5uHLGXobo6wtvV0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797226982; v=1; x=1797831782;
 b=oZr4Bjwvjf9/xJCxnpeRrgtwFVd/uhAb5TcLQMzuUyYj5HevMgPXc6y9sYVAQ84ya0Chz6ok
 ZNAXIdkNDo6P0u/wST3Wzt8CnxuF9j50c6VYyZSINM0gdA0R2ymmTeTZ4aoKdrDFMMj15sCtgsC
 4p5fZ/wE1xU2iDsMcOSpBjBU=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef0174299133a81b;
	Mon, 14 Dec 2026 05:43:02 +0000
X-Mizu-Trace-ID: ef0174299133a81b
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 00:42:54 -0500
Subject: [PATCH nf-next] netfilter: nf_tables: flush destroy work only for
 table owners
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
Message-Id: <20261214-feat-nft-nl-release-flush-v1-1-ed4dc3b833f8@linux.dev>
X-B4-Tracking: v=1; b=H4sIAN2BH2sC/x2MQQrCQAwAv1JyNtCNENSviIelm7SBJcqmSqH07
 y49zGEOMzuENJOAx7BDk5+Fvb1LugwwLdlnQSvdgUbiROmKKnlF107FJlVyCGr9xoLlzjcetTA
 RQ+8/TdS28/0EV3TZVngdxx/XNMETdAAAAA==
To: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

When a netfilter netlink socket is released, nft_rcv_nl_event() removes
the tables owned by that socket (NFT_TABLE_F_OWNER). Before doing so it
flushes the per-netns destroy work, so that the release cannot race with
objects that pending transactions are still freeing.

The flush runs for every released socket, although only sockets that
own a table have anything to release. Every nft or iptables-nft
command that commits a change queues the destroy work, which waits for
an RCU grace period, and the command then waits for it when it exits.
Tools such as kube-proxy, docker and firewalld run these commands in
bulk and pay one grace period per invocation.

Return early when the socket owns no table. The table list is stable
under commit_mutex, which the notifier already takes.

Running each command sequence 40 times per round on a 32 vCPU VM,
three rounds alternating both kernels, wall time per sequence (median
of the round means, min-max in parentheses):

  commands                  before (ms)       after (ms)        change
  iptables -A, -D           19.2 (18.6-19.4)  11.6 (11.2-12.1)    -40%
  iptables-restore, -F, -X  27.5 (27.5-27.7)  14.3 (14.2-15.4)    -48%
  nft add, delete table     26.3 (26.2-26.7)  19.5 (19.2-20.4)    -26%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 net/netfilter/nf_tables_api.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index b184c739cb67c..6105f15cb9dc7 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -12134,6 +12134,19 @@ static void __nft_release_tables(struct net *net)
 	}
 }
 
+static bool nft_portid_owns_table(const struct nftables_pernet *nft_net,
+				  u32 portid)
+{
+	const struct nft_table *table;
+
+	list_for_each_entry(table, &nft_net->tables, list) {
+		if (nft_table_has_owner(table) && table->nlpid == portid)
+			return true;
+	}
+
+	return false;
+}
+
 static int nft_rcv_nl_event(struct notifier_block *this, unsigned long event,
 			    void *ptr)
 {
@@ -12152,6 +12165,12 @@ static int nft_rcv_nl_event(struct notifier_block *this, unsigned long event,
 	deleted = 0;
 	mutex_lock(&nft_net->commit_mutex);
 
+	/* Skip sockets that own no table, they have nothing to release. */
+	if (!nft_portid_owns_table(nft_net, n->portid)) {
+		mutex_unlock(&nft_net->commit_mutex);
+		return NOTIFY_DONE;
+	}
+
 	gc_seq = nft_gc_seq_begin(nft_net);
 
 	nf_tables_trans_destroy_flush_work(net);

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261213-feat-nft-nl-release-flush-d96860fd6226

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

