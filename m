Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910856;
	b=kNE/qyUzr3L/r2douOqR2y6db8pza4ntAVbF1k5ivGlP4CsIK8xOSV5uXidE1EhuPQdr
	 S2LnGUZTulGCSQRHHNiW0H5CUeDYLY0mn2/IhIzcRxVBGT9UvJRFa2YORayazd5MasIqh
	 /GhY388q5sKF8aTmgZTWu3uScb7Tn+dLFAWdR1O4htMsPkTWGZ/iPJ15NxWTXgH+0vc2b
	 73bgFS/3dBqoREFZycs67sM5OTChZzgrhbdjmi9y0efyalzhJJoqK3XF/HQnGUK4fFoLp
	 NX/p+y0psuD7jeM3AcEvtuoIiq/yxYymFNbyf7TEnC3F8s+JArs5YkHLFcXbGMoHXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910856;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=Zw7+0a2kMLy/qv4gde0mGWY6hVId3DQX5svGNtOQ0Sg=;
	b=bLXOAQB2qmvUNKXuK5RIzoaJFa368J8XVSGkdkaoqeGHtVBC3nUW5W9rnGUfc649GxJl
	 azFfAFF25hnNoRSD3TdtBne9qcUS7rBrzQLUQ9MEXI7ppQgp6m89YrfvuFRnk+UlNzlvp
	 vRctdn/yFEWJn3m0++r8DrUK65FkFgp22+DQCAXBfGbUEwL542WGC+JtlpiSzoyo0bXeR
	 N7ZxGpNcGtmV5Wl95br3Kma844E/ESfW5eYcfHd5y6W5/AEOPIzfZsha2JDVzBSbwtVaX
	 stAZ7z7oDBYi5niIbR91s//65qORcwmivok0NeLXRf/Z9vNYV6VQ974lgRqMCiVArdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=UEmM2jOz;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B8C606A326;
	Sun, 29 Nov 2026 00:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B8C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=UEmM2jOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795910854;
	bh=Zw7+0a2kMLy/qv4gde0mGWY6hVId3DQX5svGNtOQ0Sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UEmM2jOzUtVYgmS+Z7g11BYBSQibfAnCNCERCFd5IuhlomlkR/IG3z5wjpQDLPXIC
	 vtNmMDjbfrsp4AFbt4uIVr39gIY5OgKmVFcRt8GGQHGfHwscFB+AzI8FiFD1ewFezm
	 mp/Mlmd0WhpYCN97CdjEYaHG7Ggu3ExSk1ZFohS6uSbB3PzJERU3+7fe32UOadWk06
	 xWmZIZA25zefoovEc6jq16sp6GxV0p7wF53RbEEorO3IVL9dzP0tF/OFRDvvCiu1mq
	 FR+Q/uxZnGKZTSYkPcipQNlg8z74Pz3J5ex11BzdH8O5LFhWFn2Ecrdi3W6fVW8uzp
	 QJwm2ssPAwrzg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 6845D601B4;
	Sun, 29 Nov 2026 01:07:33 +0100 (CET)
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
Subject: [PATCH net 03/14] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Sun, 29 Nov 2026 01:07:13 +0100
Message-ID: <20261129000724.797425-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129000724.797425-1-pablo@netfilter.org>
References: <20261129000724.797425-1-pablo@netfilter.org>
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

From: Fernando Fernandez Mancera <fmancera@suse.de>

Packets generated at synproxy_send_tcp() and synproxy_send_tcp_ipv6()
are handled by ip_local_out() and ip6_local_out) which traverse
LOCAL_OUT and POST_ROUTING. As SYNPROXY hooks are registered on
POST_ROUTING, a payload mangling rule at OUTPUT with priority raw can
rewrite the generated ACK to SYN|ACK before conntrack sees it.

This leaves the conntrack state in SYN_RECV state and synproxy sends two
more ACKs repeating the cycle until the IRQ stack guard page is hit:

  BUG: IRQ stack guard page was hit
  Oops: stack guard page: 0000 [#1] SMP NOPTI
   synproxy_send_tcp
   ipv4_synproxy_hook
   nf_hook_slow
   ip_output
   ipv4_synproxy_hook
   ...

Fix this by applying the per-CPU xmit recursion limit. Note that this
cannot be triggered with iptables as it is not possible to modify the
TCP flags from raw priority.

Fixes: ad49d86e07a4 ("netfilter: nf_tables: Add synproxy support")
Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_synproxy_core.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/net/netfilter/nf_synproxy_core.c b/net/netfilter/nf_synproxy_core.c
index 401ce5a13f3f..9dd681596c70 100644
--- a/net/netfilter/nf_synproxy_core.c
+++ b/net/netfilter/nf_synproxy_core.c
@@ -21,6 +21,7 @@
 #include <net/netfilter/nf_conntrack_synproxy.h>
 #include <net/netfilter/nf_conntrack_zones.h>
 #include <net/netfilter/nf_synproxy.h>
+#include <net/netfilter/nf_recursion.h>
 
 static DEFINE_MUTEX(synproxy_mutex);
 
@@ -439,7 +440,16 @@ synproxy_send_tcp(struct net *net,
 		nf_conntrack_get(nfct);
 	}
 
+	local_bh_disable();
+	if (nf_dev_xmit_recursion()) {
+		local_bh_enable();
+		goto free_nskb;
+	}
+
+	nf_dev_xmit_recursion_inc();
 	ip_local_out(net, nskb->sk, nskb);
+	nf_dev_xmit_recursion_dec();
+	local_bh_enable();
 	return;
 
 free_nskb:
@@ -858,7 +868,16 @@ synproxy_send_tcp_ipv6(struct net *net,
 		nf_conntrack_get(nfct);
 	}
 
+	local_bh_disable();
+	if (nf_dev_xmit_recursion()) {
+		local_bh_enable();
+		goto free_nskb;
+	}
+
+	nf_dev_xmit_recursion_inc();
 	ip6_local_out(net, nskb->sk, nskb);
+	nf_dev_xmit_recursion_dec();
+	local_bh_enable();
 	return;
 
 free_nskb:
-- 
2.47.3

