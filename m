Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954026;
	b=sMNbQgkOWNqFA4CkFkhQeRE9I5vLVaNtnucnemi8mC9I6cTcpOLXb5G8XqrdTuV5nthp
	 emfsmRQWC+xg75Jc+5UZOmXSIuh7gd6lL+xc1cy1250JtpobECzg9O+5HnaNmE2ULv+QU
	 +PcfpzTGzxgcncmKHEGiQedVAYhFVqtSAYpqYRba5DNrRsGXVzKLbeOIqn8582ercxbSa
	 RwtYiSWWsHPZHUFU2JePSL3POO2uwrovD/VPhyZ/qK3YrUVN2e5yWLVwd1CMEtwTePXuo
	 azF+1AIdQxphc26WgY3E6LwmYmCt5Vjj3yP8QkkQ2ts2JArswBKenOn7V/kPqnpH7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xrUg51yy148q4Fhvymn3XMLh04DiO8SZEBfaw6L3r9A=;
	b=tlZxBzUFhWCWYysc7nUXFIW79Lw2uTU35Zl7KGSqjJgsjyZVwsLklcUIScr3YnBBYw5r
	 iDHgDdMkG6zGr4oIqKG4V0nE4Wtq26fsMbfu8ThxbcAoDbNVVMV8PlcM5L2O1Wl2pk80X
	 JJRnPoV58V/JFhzTrxA5Ve2oJQ5juU+EK4xPHKFwp2BVXJ2Zbs4Me9Dx0gbXtivCMZvfH
	 S9ltZxSyf6UjXekClRcmvZPr+lbbOHXdwkMnfWgye0AzoscqC4zjx9AIz5CZH2NolLeym
	 bSKmxY5LsrPEEHu9buiU5THXMG+pLJaGmAvnp4dMUlGyu66iYj5ddQMlF6kV7+aQ0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WgoDBwYx;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23515606A6A6
	for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 12:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23515606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WgoDBwYx
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso666867666b.2
        for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 04:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795954021; x=1796558821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrUg51yy148q4Fhvymn3XMLh04DiO8SZEBfaw6L3r9A=;
        b=WgoDBwYxd7dSFIdyCW93gt7NfFRSiTnmMxtHUTgLSoMnIwFT3N/y9vA4zQjAxNIb7H
         nlRGvcYxPBEe04r6+eaaRXMIV1b9/H8262Tr+kEqKrek84SZXkf0rkJlWTPGIQ0Ryh2R
         /oVx+2GgVlTbjJogZFzSOVZktR35sgeH4QhmCq5pZfedKN+oBYovOff9Ghb6wYH7uqJE
         Pvb6ZPZQHeN3QMVAdHi36JfUKwoMypW0R394BSaVRHGAlA8gJd5EqMVms8nPBqWg5rS1
         D72P4uEqryY3qPro28Z9M9Yu32cCZipU9skYU7K2mgtFVn97QsHWVeXFZ8WZTegd0P8x
         A3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954021; x=1796558821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrUg51yy148q4Fhvymn3XMLh04DiO8SZEBfaw6L3r9A=;
        b=hoV4JzlMeXi00QJVXZqypZ89fkEvyPewkdATckSPpzA6MNSd2MNqcf8g5T3c58akbW
         OntG3JvY6cEvk9DG3GKglRlGkapxVTTeTiC5PfffHzfFPQXnEpUxd+6BczBrjjfH3jp6
         CblggkZG6pwo9njFIj3EZNuC3nWXO/PR3ut99p+qRpO7fiuQnnY5eM23Q/SHalBmfRkq
         HyCxK/dvx8tcYZ44vL/03WO2xxqjbufbzarEv40CQM9IBsKTQEIuICXKofTt/niiPysz
         OjZ+LzRH6p6UkjvN5PpL8GXV3tkpBlf4i/Hw4w88sRkqSBA4Yaj9zpOhoU9pmtPZWY6x
         btxQ==
X-Gm-Message-State: APuU4Z8jKE3dD/Attzj5gnUfsYbJerDs0YsZg9YnNGluiWx+YJlN3Vdu
	qqXymmZCISI808P2ZMaByVBI9p89vyVmAe3lvHJyaxmTZdLGjBrKOcu/QzqGCgi5VmplvLYmjtw
	T7psqQiCU
X-Gm-Gg: AZFdTZdfuPVkYJO2VRrNz6GypiKA0iRA3FmZoVEfnlvF8Zy/4vlKkqXbACtIII+/8dR
	C1R7vDiL1N9PSrh8WY1gSf7RE3t8uMDuJYblg+BZRG5ttXS+73FCqRoRCvTf2a5aXQloaqhaGiA
	rc0sBJv4O1puuOPpch9P66wAgfu9bWTbcwCPf7/KnQMPNm16NEOsSFyX/hCGfi+xMrgHmRq0YCR
	QxlIQrqOsGFA7tiRvUkEOl7WYY9JkckE04HU7CuntZYRoVTpDR8HFD6fvL/WTtQ5QsTdN0DDW4y
	NgVP1kVOuKsxZBg40K2jt6PpqyBo1bS/zzGfw97fgkMGeAdgZbFiYCeHHCpuvuIByggAStHGXHH
	HWNvxORzK29FEdOOCl/Gz0W+8/2Q0NsbL7nbhmIs85A9zb4Fdpx3RP7F6o2yrdTXuKve4sJ3kr3
	pbKTQwJkB21+nxBJETTIV7PVVQ6OaVg29lR/BwCgNN974FE1aSjSNv2RBDyIi/+KTo+sNybZ13z
	ch5UW7bsIn8sJKc+rHpwY5tzxRNoD4QZMAFhS3QG4KRYccpqaoxncA68MtedyPUGpfPsV+8I1ZA
	0nXkG+wrcn9E32vR/0c6Q0XvzN9vGLxVDh9aG5YOU3Z52enomKd4XOJVR7vUFzpq7F11AsIzHJv
	3ZDEZe0fmDkjqc0sDLJs2pDcJOZqipydUu/s0uWB/BUYpZJjFvgDGWGJrjWFeaGKL12ppwFS3Uw
	iUapZ5ix/Sz6hE2EawSiRkeCLTxGsJR4oJzFVYdOljeLShwS1DpUqqP2lzOcJcNrgGKiMx7XQwc
	odMW9Oo2YDqfmauKhT0wd0YeRhuIUPr9Q1BqEkhBsWNc+TxHrKqAixrQum3J6vcD7FYAsnKX/64
	N6Ui1OFbogV7iMSWbS7s43RLKzrE5lFicX+jFsc10fs=
X-Received: by 2002:a17:907:7295:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c51c6e14021mr895533066b.6.1795954021494;
        Sun, 29 Nov 2026 04:07:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff7aa.dip0.t-ipconnect.de. [84.175.247.170])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1071426566b.2.2026.11.29.04.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:07:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 1/2] net: pass the packets ifb hands back to the ingress flowtables
Date: Sun, 29 Nov 2026 13:07:02 +0100
Message-ID: <20261129120703.708338-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120703.708338-1-julius@bairaktaris.de>
References: <20261129120703.708338-1-julius@bairaktaris.de>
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

With an ingress shaper on ifb, as sqm-scripts sets up to shape the
download of a router, the flowtable no longer offloads that direction:
every received packet of an offloaded flow takes the classic forwarding
path, while the other direction stays offloaded. Users see this as
offloading that stops working once SQM is on.

A tc ingress filter on the device redirects the packet to ifb before the
netfilter ingress hook runs. ifb hands the packet back to
netif_receive_skb() with tc_skip_classify set, and
__netif_receive_skb_core() then jumps past both sch_handle_ingress() and
nf_ingress(). The flowtable's hook on that device is a netfilter ingress
hook, so it never sees the packet.

On that hand-back, run only the entries of the device's ingress hook
that belong to a flowtable (NF_HOOK_OP_NFT_FT), and skip the base chains
as before. A packet without a flow entry is accepted and continues on the
classic path as today. A flowtable transmits on the flow's output device
and never redirects to ifb, so nothing it does brings the packet back to
this point.

Running the whole ingress hook again on the hand-back is not done: a
netdev base chain that does "fwd to ifb0" marks the packet as coming from
ingress, ifb hands it back, and the chain would forward it to ifb0 again,
a loop. It would also show the base chains packets that tc redirected,
which they do not see today. With only the flowtables run, the base
chains still sit above tc and see nothing tc took, so how tc and netfilter
ingress compose does not change; the flowtable gets the same packet it
would have got had no shaper been there.

ifb's comment on the hand-back now says that it skips the base chains.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ifb.c                |  4 +++-
 include/linux/netfilter_netdev.h | 39 ++++++++++++++++++++++++++++++++
 net/core/dev.c                   | 25 +++++++++++++++++++-
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ifb.c b/drivers/net/ifb.c
index 43aa1bfd41cf..7f13336dc32c 100644
--- a/drivers/net/ifb.c
+++ b/drivers/net/ifb.c
@@ -102,7 +102,9 @@ static void ifb_ri_tasklet(struct tasklet_struct *t)
 	}
 
 	while ((skb = __skb_dequeue(&txp->tq)) != NULL) {
-		/* Skip tc and netfilter to prevent redirection loop. */
+		/* Skip tc and the netfilter base chains to prevent
+		 * redirection loop.
+		 */
 		skb->redirected = 0;
 #ifdef CONFIG_NET_CLS_ACT
 		skb->tc_skip_classify = 1;
diff --git a/include/linux/netfilter_netdev.h b/include/linux/netfilter_netdev.h
index 2a854a0bbd4b..5df4f59e3686 100644
--- a/include/linux/netfilter_netdev.h
+++ b/include/linux/netfilter_netdev.h
@@ -38,6 +38,40 @@ static inline int nf_hook_ingress(struct sk_buff *skb)
 	return ret;
 }
 
+/* caller must hold rcu_read_lock */
+static inline int nf_hook_ingress_flowtable(struct sk_buff *skb)
+{
+	struct nf_hook_entries *e = rcu_dereference(skb->dev->nf_hooks_ingress);
+	struct nf_hook_state state;
+	struct nf_hook_ops **ops;
+	unsigned int i;
+
+	if (unlikely(!e))
+		return 0;
+
+	nf_hook_state_init(&state, NF_NETDEV_INGRESS,
+			   NFPROTO_NETDEV, skb->dev, NULL, NULL,
+			   dev_net(skb->dev), NULL);
+	ops = nf_hook_entries_get_hook_ops(e);
+	for (i = 0; i < e->num_hook_entries; i++) {
+		if (ops[i]->hook_ops_type != NF_HOOK_OP_NFT_FT)
+			continue;
+
+		switch (nf_hook_entry_hookfn(&e->hooks[i], skb, &state) &
+			NF_VERDICT_MASK) {
+		case NF_ACCEPT:
+			break;
+		case NF_DROP:
+			kfree_skb_reason(skb, SKB_DROP_REASON_NETFILTER_DROP);
+			return -1;
+		default:
+			return -1;
+		}
+	}
+
+	return 0;
+}
+
 #else /* CONFIG_NETFILTER_INGRESS */
 static inline int nf_hook_ingress_active(struct sk_buff *skb)
 {
@@ -48,6 +82,11 @@ static inline int nf_hook_ingress(struct sk_buff *skb)
 {
 	return 0;
 }
+
+static inline int nf_hook_ingress_flowtable(struct sk_buff *skb)
+{
+	return 0;
+}
 #endif /* CONFIG_NETFILTER_INGRESS */
 
 #ifdef CONFIG_NETFILTER_EGRESS
diff --git a/net/core/dev.c b/net/core/dev.c
index 3a520c798d4a..cac4a284acc0 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6238,6 +6238,22 @@ static inline int nf_ingress(struct sk_buff *skb, struct packet_type **pt_prev,
 	return 0;
 }
 
+static inline int nf_ingress_flowtable(struct sk_buff *skb)
+{
+#ifdef CONFIG_NET_INGRESS
+	if (static_branch_unlikely(&ingress_needed_key) &&
+	    nf_hook_ingress_active(skb)) {
+		int ret;
+
+		rcu_read_lock();
+		ret = nf_hook_ingress_flowtable(skb);
+		rcu_read_unlock();
+		return ret;
+	}
+#endif
+	return 0;
+}
+
 static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 				    struct packet_type **ppt_prev)
 {
@@ -6294,8 +6310,15 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 			goto out;
 	}
 
-	if (skb_skip_tc_classify(skb))
+	if (skb_skip_tc_classify(skb)) {
+		/* ifb hands back what tc redirected there: the netfilter
+		 * base chains are above tc and do not see it, a flowtable
+		 * on the device takes it.
+		 */
+		if (nf_ingress_flowtable(skb) < 0)
+			goto out;
 		goto skip_classify;
+	}
 
 	if (pfmemalloc)
 		goto skip_taps;
-- 
2.53.0

