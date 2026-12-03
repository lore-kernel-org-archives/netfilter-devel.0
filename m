Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259713;
	b=eA3OElKWSxWWr1bffRgk1iU3Tef9vdpTVraMvkTHw9kwwzGWqXR4a/VNXKmmhDScp/Y1
	 bMKU03zKlQgf8aKKx6GJQmvS4VI7jMsffvfCua0s3LkxxLi0Ap3UsyvFFpvhasfzJS9zx
	 baIbvDU/9BUcr9wh5v0i5Pr/mZzTQ5YwqC60b5L1okOwSPVh+tuWgjXEHBp9RZb1Kf6e1
	 sr32+ttH8otfptnWlVIPuQ2wVEStx12JMgJHs5WJGvRK8xs8gdj91zTJPDH4ekSoNf8Gc
	 JkLV3uEl+ypEIe7E8zM7eDBYMACtzyF619D8Iu2Y9GOPVXaJwiKSFNZG7L+MFRp/vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259713;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=a/RSHEyKdMPJEKe6DHgFc/DqjXNjan8ePUDHVyXiWho=;
	b=qxIUPxhZmqt1BWZoU1mUjoeZV5vpyKyd2o3dVZ0mW+TqcRt7xnwms7FVhmoCokgBcEpF
	 AxyoRAbct+oLacUYfhVug/EVU0P84TqcBRHzzMdSoTXvCdnlpj+zS179YzBq3tbWqREbP
	 4GSWbY/1AC2VlE2FvpOaddj57bYBDCL680xE8uSxyZV930TIRb43fPUqRH8o0TMDeXbdW
	 1U+gdRozPO4KbHsfuvfo28EQTV8MFSfINm+KH6BElv9Kjw12FLEHE+H6qQrECoK3Es8li
	 Z49qiLKCuW3EMG05YtfJQDpVT5vcXfxXgWKTQx2EP5bPjujbUgjDuPRK4yyOYCXQgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dCt3k097;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCAC606A322
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 01:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=dCt3k097
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796259703;
	bh=a/RSHEyKdMPJEKe6DHgFc/DqjXNjan8ePUDHVyXiWho=;
	h=From:To:Subject:Date:From;
	b=dCt3k09704Awgf2ADMg001d0WeySUcERp8YLqqN1R0vGNFoNv1Y2Zg7Y5PUoIVBGw
	 EQblEbJcASIbxhWN/hSkVSdHj+2xlri4OKfl6hlC53h1DgPgvC0UzCV5XHY3nI9ntm
	 Vwrb1LlB8CtPgl9Rs1q5zsEuHsDU07msUMi3H2aFcX/N49gXylLTsNc/J66YYZACiK
	 11PfQXRANGnfrvXiRSUBNflDDNQMOicIgMjKuV12TDPqggeT/gRF2vpw9TGMOzi3QO
	 wG7kM9hRtB0+HWWfTGZEtbO3ar+LeBH6nMTxRiSAr2m9iz1F6OOR8Wi72Kf/u8/iqg
	 BlQjFw15Tgtlw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 5E49B60058
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 02:01:43 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Thu,  3 Dec 2026 02:01:39 +0100
Message-ID: <20261203010139.1291510-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

When deleting a flowtable, the flow table entries in hardware are left
behind because the flow_block gets removed before the flowtable is
cleaned up, so FLOW_CLS_DESTROY commands are ignored.

Add a new function to stop flowtable GC and force a clean up of the
flowtable entries in hardware when unbinding the flow_block. Add a new
flag to discard addition of new flow entries in hardware while the
forced cleanup is going on.

This approach is slow and it discard new entries for other devices while
the unbinding happens, but it allows for reloading a ruleset without
hitting -EBUSY.

Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v1: this is exploring an alternative approach to delaying cleanup from the
    destroy_worker.

 include/net/netfilter/nf_flow_table.h |  3 +++
 net/netfilter/nf_flow_table_core.c    | 11 +++++++++++
 net/netfilter/nf_flow_table_offload.c | 13 +++++++++++++
 3 files changed, 27 insertions(+)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 9bb46457c192..604022963357 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -83,6 +83,7 @@ struct nf_flowtable {
 	struct delayed_work		gc_work;
 	struct flow_block		flow_block;
 	struct rw_semaphore		flow_block_lock; /* Guards flow_block */
+	u8				unbinding;
 	possible_net_t			net;
 };
 
@@ -324,6 +325,8 @@ struct flow_offload_tuple_rhash *flow_offload_lookup(struct nf_flowtable *flow_t
 void nf_flow_table_gc_run(struct nf_flowtable *flow_table);
 void nf_flow_table_gc_cleanup(struct nf_flowtable *flowtable,
 			      struct net_device *dev);
+void nf_flow_table_gc_cleanup_force(struct nf_flowtable *flowtable,
+				    struct net_device *dev);
 void nf_flow_table_cleanup(struct net_device *dev);
 
 int nf_flow_table_init(struct nf_flowtable *flow_table);
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index d5652e45ee04..3ca9f96f41c8 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -759,6 +759,17 @@ void nf_flow_table_gc_cleanup(struct nf_flowtable *flowtable,
 	nf_flow_table_offload_flush(flowtable);
 }
 
+void nf_flow_table_gc_cleanup_force(struct nf_flowtable *flowtable,
+				    struct net_device *dev)
+{
+	cancel_delayed_work_sync(&flowtable->gc_work);
+	nf_flow_table_offload_flush(flowtable);
+	nf_flow_table_iterate(flowtable, nf_flow_table_do_cleanup, dev);
+	nf_flow_table_gc_run(flowtable);
+	nf_flow_table_offload_flush(flowtable);
+	queue_delayed_work(system_power_efficient_wq, &flowtable->gc_work, 0);
+}
+
 void nf_flow_table_cleanup(struct net_device *dev)
 {
 	struct nf_flowtable *flowtable;
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 11434cfb105b..5d806202e88d 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1055,6 +1055,9 @@ static void flow_offload_work_handler(struct work_struct *work)
 	net = read_pnet(&offload->flowtable->net);
 	switch (offload->cmd) {
 		case FLOW_CLS_REPLACE:
+			if (unlikely(READ_ONCE(offload->flowtable->unbinding)))
+				goto out;
+
 			flow_offload_work_add(offload);
 			NF_FLOW_TABLE_STAT_DEC_ATOMIC(net, count_wq_add);
 			break;
@@ -1069,6 +1072,7 @@ static void flow_offload_work_handler(struct work_struct *work)
 		default:
 			WARN_ON_ONCE(1);
 	}
+out:
 	smp_mb__before_atomic();
 	clear_bit(NF_FLOW_PENDING, &offload->flow->flags);
 
@@ -1282,11 +1286,20 @@ static int nf_flow_table_offload_cmd(struct flow_block_offload *bo,
 {
 	int err;
 
+	if (cmd == FLOW_BLOCK_UNBIND) {
+		WRITE_ONCE(flowtable->unbinding, 1);
+		nf_flow_table_gc_cleanup_force(flowtable, dev);
+	}
+
 	nf_flow_table_block_offload_init(bo, dev_net(dev), cmd, flowtable,
 					 extack);
 	down_write(&flowtable->flow_block_lock);
 	err = dev->netdev_ops->ndo_setup_tc(dev, TC_SETUP_FT, bo);
 	up_write(&flowtable->flow_block_lock);
+
+	if (cmd == FLOW_BLOCK_UNBIND)
+		WRITE_ONCE(flowtable->unbinding, 0);
+
 	if (err < 0)
 		return err;
 
-- 
2.47.3

