Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762889;
	b=yYi3nBzetG/NT0pqRDu+RXwTmWjVzz9F/bkvi70SiA4rraVYLRpNsPV4eBvlrnm/6QpA
	 CSJepxTZad3mTTUFQNTqcFOsYAj4MzPFnwaTy5MvMvZZWHTZfNF2FYQFGExtuR2NUCqkI
	 d0jp1jyNKXWWtANS1tHdlEQKZV2rxMzekDlIJq4rTWOeWr5Adxcg/bA9fQ08RUgkYd1RL
	 vImBBw3mmxxBciWdbN2sICX7mCp+oILEtploBSg58/my2ejSbzyQC/sHW5MqAPaaBdPJY
	 9b/rSJaoFKK2sGJQv+K9gPn1tB/LDZAi5tjsFXDV4udaQOPqtVS9tXtGF2aio6gR7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762889;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=I7GTDS6FRqm6bvffMOleLsusRx24Ncxp1kNLzzy8hOw=;
	b=wumPbbCiw95jCDe4C/HqCBNZwUC5hP/V4t9YkptKuxtnjyLTTuPVokB/11uQHKm03JKD
	 gjJLANi9lTNC8o30uQM+PEPgLtxI/hQMSid23mMr+gtlQ2dv/hKyXi5nOovCapHB9E5KE
	 bYWNDYbLnObaTAljQJuheqomyloF8hOSxpJRF0aEgk/PC4HB9zdgf3Cohy11GGEjZAVWa
	 2+F/+TvRsl++5EHkq3ZKaWrghDOp41cdzwTuHFTf4pkn13mXtcmIiaJ12jROzUa1aBS+d
	 TNp/66QncJOwNCMmuPDZtNUc5Bx4m7AfPMKheboqtjwzVmZDi4v1W/J3wVRsQ5HYyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="nB8/jkhJ";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F363A606A334;
	Tue,  8 Dec 2026 20:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F363A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=nB8/jkhJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796762885;
	bh=I7GTDS6FRqm6bvffMOleLsusRx24Ncxp1kNLzzy8hOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nB8/jkhJRmefeN9KLt216LeB8udqORdvjOWi4PWNCMyk5CG1wi3jKnE3s3RVjvs44
	 f+1mjkrdJ5QHovI8mFOVH7oFsJIVfu2n4gEaFdW16WAd1mtBVWrVUq/MyQTVK8yok0
	 4avkGzJnnfA7UpgDmHM11/6cNI+OGV5VNEnCDErK1AnP3BKoMbq3XoXOKn5oq385hw
	 nk30wBYf6mzSp6t3n5v9mK7WFhWemitjlC30pAIGMRTNnHWOneOq7LQWevv0119CzG
	 nKVQl5e/19cYhfkeyH875MFaot4fuToAKrmHyPbregsYXJYLKZebNmpvjxb76KY9fP
	 UdzwDbeHsjJHA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 4F8B560096;
	Tue,  8 Dec 2026 21:48:05 +0100 (CET)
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
Subject: [PATCH net 1/3] netfilter: nfnetlink_queue: drain cleanup work on netns exit
Date: Tue,  8 Dec 2026 21:47:57 +0100
Message-ID: <20261208204759.2493808-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208204759.2493808-1-pablo@netfilter.org>
References: <20261208204759.2493808-1-pablo@netfilter.org>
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

From: Junyoung Jang <graypanda.inzag@gmail.com>

NETLINK_URELEASE unlinks an NFQUEUE instance and schedules its
destruction through queue_rcu_work(). The RCU callback queues
instance_destroy_work() on nfq_cleanup_wq. Queued entries retain
entry->state.net, but nf_queue_entry_get_refs() pins only their
sockets and network devices.

A migratable device can return to init_net as the old namespace exits.
cleanup_net() waits for the RCU callback but not the work it queued.
It can free the namespace before instance_destroy_work() calls
nfqnl_reinject(entry, NF_DROP), which dereferences the old state.net
in nf_hook_entries_head().

A reproducer on unmodified mainline with KASAN and lockdep enabled
reported:

  BUG: KASAN: slab-use-after-free in nfqnl_reinject
  Workqueue: nfq_workqueue instance_destroy_work

The free stack included cleanup_net(). The trigger used
initial-namespace CAP_NET_ADMIN and a migratable virtio-net device;
it required no kernel modification or fault injection.

Drain NFQUEUE cleanup in the pernet exit batch. rcu_barrier() waits
for pending RCU callbacks to enqueue their work; flush_workqueue()
then completes that work before cleanup_net() frees the namespace.
The batch hook avoids a barrier for each exiting namespace.

Fixes: 936206e3f6ff ("netfilter: nfnetlink_queue: make hash table per queue")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nfnetlink_queue.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index a8aa7ad832c3..5eaa314ed59f 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -2201,9 +2201,17 @@ static void __net_exit nfnl_queue_net_exit(struct net *net)
 		WARN_ON_ONCE(!hlist_empty(&q->instance_table[i]));
 }
 
+static void __net_exit nfnl_queue_net_exit_batch(struct list_head *net_exit_list)
+{
+	/* Wait for RCU callbacks to queue instance cleanup work. */
+	rcu_barrier();
+	flush_workqueue(nfq_cleanup_wq);
+}
+
 static struct pernet_operations nfnl_queue_net_ops = {
 	.init		= nfnl_queue_net_init,
 	.exit		= nfnl_queue_net_exit,
+	.exit_batch	= nfnl_queue_net_exit_batch,
 	.id		= &nfnl_queue_net_id,
 	.size		= sizeof(struct nfnl_queue_net),
 };
-- 
2.47.3

