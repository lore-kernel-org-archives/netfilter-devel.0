Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075513;
	b=g2BN4TUC2+ANalk+PW5fQZ/HlhZApPJ7oits7lz0qKnHFqSFJLtbCVjherI/6sWo4L1U
	 0HoIGalZSCTMGuKyGAikU0NxHb2NY01mfzEFkVu9Vy11B6FP7IetrYK8nWKDwMco9pYgC
	 T5a1TRHEDELbvs3qq75333sKUF0+4vD22lYXUuZz6ilo0PclZSSebuWA5El0OANceYVLc
	 ePj1VY1zoxW0GX5H1/SaBnW3z++6DarImqcALReciNrPBtdJg/+OyAT0H8FVXLYyPzvRX
	 l8M/AKLSMhE9EtHXTld0VL02oMc7BptBm7EsnGTk+rG5CCBi84I3XKbC+U7Sqs4cLBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075513;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=Zw7+0a2kMLy/qv4gde0mGWY6hVId3DQX5svGNtOQ0Sg=;
	b=e4Fbd3cRYpm8GztSlEwq1TcmkI6ZIA3X0GisdaxUhUULc08fNnTHT82YhPD6GyVIMxRe
	 bf5nQwbVYZdVFez3ynVX+nJK1jIoo38Pshh9XGA7dkyGGogP/yxcU4/2bfuKUDVRxwEaL
	 x9Xeo0YvCMB2z7mLDRGflsjHbf1KdU0R8GLqQl2fenPzPS/W+FbrOJI9bA/lGNXz5hYaK
	 15xiZOyw69C0RmQb5nHjtgBgUlLuLO1JnLP151XnRmvahGfL6iP3+N+vcKsN3tk0S0CNv
	 L+K72qQI3ywF63qYA/nv2npwM6ADwBmfGmy63WqiOoeYuZWYSd2Wj64IR8to5T3bFnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=LhNNqE1V;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F4A606A689;
	Mon, 30 Nov 2026 21:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F4A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=LhNNqE1V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796075510;
	bh=Zw7+0a2kMLy/qv4gde0mGWY6hVId3DQX5svGNtOQ0Sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LhNNqE1V+07Xrf0jODYxgTjowPDp7Wntvgns0665qHJOLBRbyGRRGruVtycZuJBoN
	 3R39SArYa2n6wPN7AdFGQOhz6hORCWyiXx9PmBQGUUP3XQpGbh4Ymyx6Samnk6WGUX
	 WgMO4GXynhEOeCsHt5xSCoFhO9seUbH4q2XEKBB/OdjOQqR6Kqmvs4Y1K74lT6ho1R
	 tJ40xhzokjW9GhH9PV+yrWW+qRmQqfAFHFgDQXyjDnAcV10kxIOp7niJr4SQ7NWeEP
	 kyMt+NfU3cVE8zBlY6PsvKPbIc2LG4UcN91+QoKNEJSd8WLfTrb1Sf8A2s3+1Iusfi
	 gZLQlnfkKC7Kg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 0EB7760078;
	Mon, 30 Nov 2026 22:51:50 +0100 (CET)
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
Subject: [PATCH net 03/10] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Mon, 30 Nov 2026 22:51:34 +0100
Message-ID: <20261130215141.1009148-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130215141.1009148-1-pablo@netfilter.org>
References: <20261130215141.1009148-1-pablo@netfilter.org>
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

