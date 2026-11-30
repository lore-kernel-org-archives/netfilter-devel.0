Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073948;
	b=H67iAzgdPXTa1jN1pH60ORXi+tQwA36Nbmo8v2DNwpflFrlbJmJT2996BE5oWWgsSmwM
	 nT9eXlNb9ANBuMiKhJvGdM5Y87YHbwaCcvS8MovbgXhSV64mn9CuObF96xCYHk6Bh5V8x
	 ljTwZX0pxFu8BYl2sslkNolhX+up+oxMBc/oZ4biK9AX5X2xcDaZVmIDXsXTGfmrK7t3y
	 q56PfpJdiGXqYSt2ppZnjg0lA6V5YN5nSHF6RMVQCVX2lJ0KJIC9bSqqNe/ts+iUr06YM
	 f6KPl7I8Jp6Vz4vMI3kMaIww09pzVjxfs2nNG8bDCKSsCnjA7sUeODQdDwHZLqAsxjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=Zw7+0a2kMLy/qv4gde0mGWY6hVId3DQX5svGNtOQ0Sg=;
	b=bQvCFWDwjz+OCF0WOI8VlTMMCsZy6liWLEG9pKs9Kpkx0XBz0dCQx+ptf4tjl0G2uX0/
	 O0t+KBSDou4ZEbuDyihQLEa2SUPQHHkHt9398jgaDRASEY62Qjl+clqZpiNgmEg3Y1YYs
	 YWxguuVyjHf7PwhYV+D7eCV23oI/T1R0OXjSM+w15cOzhLxvFx0oY7qbxQGzuSSGyxmE4
	 Cf2Ll8BOJ/VjRV4TQhe53VmS+U7oY3ZYnlPOKAKP9C/quzCGFl0JSFebQF9x19h5Y7kXt
	 ryCSdXWYIltDg1gWJMIlBE9GvjrR5/zgfRfF3PgUOsmTVj4hk4zD3C8wg+mb3Qhrtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Z+Fz1ggi;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E116D606A330
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E116D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Z+Fz1ggi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796073946;
	bh=Zw7+0a2kMLy/qv4gde0mGWY6hVId3DQX5svGNtOQ0Sg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Z+Fz1ggioSu043EXi+XwzExLf6vqyfoAtpdemOIHA3P+5LJ6sk3QjfzH/95dRhubY
	 5moVTccEB6D8BpFoVGbZ2qj+rVUismTLtMg41TaO0r16+DLSMkF3UIokjNJ2Yul5+H
	 ZdGZHGaMpWKhnXMaYn0yL+8av2SeUFHG+zGtPuP2Klbk1uImdh77pYC9jeMQ1rj0lz
	 vHtVAR1xZZD8ronTBvXi3BgYnatzgog6iJa6kUdkhiXo0gQ+8+YS9+04sNgaMjOowd
	 +sBPQlKMYF0b92C7c74RA9476TcXxHhUiS/YgC/RJcZYlqdDL3qv13br4Dw9IIq7So
	 kv38FFec79p8A==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 26FEE6008E
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 22:25:46 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 03/10] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Mon, 30 Nov 2026 22:25:32 +0100
Message-ID: <20261130212539.992130-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130212539.992130-1-pablo@netfilter.org>
References: <20261130212539.992130-1-pablo@netfilter.org>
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

