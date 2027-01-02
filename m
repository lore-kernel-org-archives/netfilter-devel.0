Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855047;
	b=0gbNtPXGNa4cguZF8Uj8c7mLbgEbjExF9CoLzab5FaGnf4TYl2GxMYPQYTaSPkDO5TGw
	 F7Oz/2TI2H5pBFzJBh0blRTrTT0MczuuNjV/554WewznlZCQ+uAIIaIplU72GjRcXo7gq
	 r8e986O2EwqMHGFxUiAZws3wGt18xsy0NYb9J8s9HkToI2fdjJSmkUiG7pCS6JgKMbFsB
	 1mKCyy3FehCieqa21503APfvI9tHMDvBSQ3Zrlql3H5Qh5/zONxO4IVIKBmTRvsHAd4iM
	 Ese+vwkww0FGBaTWmhCF3yPNuS7AUYDfnCytAzGoi5eASsNrpZFh5hIHH0wLlso17jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855047;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EHvKPsZZv6iuSozkekZbCDDAYFThB0pQallt9IxcsHQ=;
	b=wMWLK5/oo/57w4kuocxIgFMM9zajpqDgCLCPEeUMOAXLOMKMMv4v/ZIg8+080fE2UISf
	 v6neDRCEvFoqpKip71uWE9Wx5TFzqExdlSOvlbjCOstAiwQFHZN9BiObbZitinL2hrOhe
	 h5LhELBLy4O1MUDLAaFqWG24VIdVMY51/qNOybvOBbdrCUrFxvraUvmLsSh3FXNWxLtyZ
	 Z+aRDX6GkinOm/mLnSBlI3omXB8aGVeHdK3gEH8g9fwQcrAErCMOi5hwR8bCksTr4GroJ
	 pDvvjoY7GlQtnGiYf2x8kD+LwIZsUHUm2vMnY5jq+0ZEagBl7dXx3/H23qVnGTXYDWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="LNm5zM/T";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB61606A686;
	Sat,  2 Jan 2027 01:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB61606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LNm5zM/T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=EH
	vKPsZZv6iuSozkekZbCDDAYFThB0pQallt9IxcsHQ=; b=LNm5zM/T3QD9ZWP9yg
	MJmMCJ5u7bSl0g/6LEu0riPP450JY3KzFcCEMGBEtRWINKCuN9bJsAgKqpJ11Y3S
	hOs1MiZzmLQc8llfPcRKUn7wVcnSzWM3p5CsYPMDZgWTritse1N6y1CxfZ6X95JW
	xjY7YVv8ZSBQYSVnhMDFLoaMo=
Received: from kylin-pc.tail4fe88c.ts.net (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXcJ9SWThru_AEPQ--.36819S5;
	Sat, 02 Jan 2027 09:56:36 +0800 (CST)
From: luoqing <l1138897701@163.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 4/5] net: udp: remove unused udp4_lib_lookup() and udp6_lib_lookup()
Date: Sat,  2 Jan 2027 09:56:33 +0800
Message-Id: <20270102015634.119841-4-l1138897701@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270102015634.119841-1-l1138897701@163.com>
References: <20270102015634.119841-1-l1138897701@163.com>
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
X-CM-TRANSID:QCgvCgBXcJ9SWThru_AEPQ--.36819S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxXry5uw4kAFW3XrykWF1xXwb_yoW5uw48pF
	sFya1fJrWYqr4rWFyrArWUCwnI9w4UKr1UCw1UXw1Skwn09r1kJFWjkrWa9Fy5urW8A3yx
	Xr909r15CrnxCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jVD73UUUUU=
X-CM-SenderInfo: jorrjmiyzxliqr6rljoofrz/xtbC3RVUmGs4WVViJAAA3d

From: Qing Luo <luoqing@kylinos.cn>

All in-tree users now call __udp4_lib_lookup()/__udp6_lib_lookup().
Remove the unused wrappers and exports.
---
 include/net/udp.h |  6 ------
 net/ipv4/udp.c    | 17 -----------------
 net/ipv6/udp.c    | 17 -----------------
 3 files changed, 40 deletions(-)

diff --git a/include/net/udp.h b/include/net/udp.h
index 5bc25dcf25fb..ab4fc13f3428 100644
--- a/include/net/udp.h
+++ b/include/net/udp.h
@@ -434,17 +434,11 @@ int udp_lib_getsockopt(struct sock *sk, int level, int optname,
 int udp_lib_setsockopt(struct sock *sk, int level, int optname,
 		       sockptr_t optval, unsigned int optlen,
 		       int (*push_pending_frames)(struct sock *));
-struct sock *udp4_lib_lookup(const struct net *net, __be32 saddr, __be16 sport,
-			     __be32 daddr, __be16 dport, int dif);
 struct sock *__udp4_lib_lookup(const struct net *net, __be32 saddr,
 			       __be16 sport, __be32 daddr, __be16 dport,
 			       int dif, int sdif, struct sk_buff *skb);
 struct sock *udp4_lib_lookup_skb(const struct sk_buff *skb,
 				 __be16 sport, __be16 dport);
-struct sock *udp6_lib_lookup(const struct net *net,
-			     const struct in6_addr *saddr, __be16 sport,
-			     const struct in6_addr *daddr, __be16 dport,
-			     int dif);
 struct sock *__udp6_lib_lookup(const struct net *net,
 			       const struct in6_addr *saddr, __be16 sport,
 			       const struct in6_addr *daddr, __be16 dport,
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index ba87a6281e9d..9b0658daebc1 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -794,23 +794,6 @@ struct sock *udp4_lib_lookup_skb(const struct sk_buff *skb,
 				 iph->daddr, dport, iif, sdif, NULL);
 }
 
-/* Must be called under rcu_read_lock().
- * Does increment socket refcount.
- */
-#if IS_ENABLED(CONFIG_NF_TPROXY_IPV4) || IS_ENABLED(CONFIG_NF_SOCKET_IPV4)
-struct sock *udp4_lib_lookup(const struct net *net, __be32 saddr, __be16 sport,
-			     __be32 daddr, __be16 dport, int dif)
-{
-	struct sock *sk;
-
-	sk = __udp4_lib_lookup(net, saddr, sport, daddr, dport, dif, 0, NULL);
-	if (sk && !refcount_inc_not_zero(&sk->sk_refcnt))
-		sk = NULL;
-	return sk;
-}
-EXPORT_SYMBOL_GPL(udp4_lib_lookup);
-#endif
-
 static inline bool __udp_is_mcast_sock(struct net *net, const struct sock *sk,
 				       __be16 loc_port, __be32 loc_addr,
 				       __be16 rmt_port, __be32 rmt_addr,
diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
index 30e093ec063d..f5b3f9935a18 100644
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -429,23 +429,6 @@ struct sock *udp6_lib_lookup_skb(const struct sk_buff *skb,
 				 &iph->daddr, dport, iif, sdif, NULL);
 }
 
-/* Must be called under rcu_read_lock().
- * Does increment socket refcount.
- */
-#if IS_ENABLED(CONFIG_NF_TPROXY_IPV6) || IS_ENABLED(CONFIG_NF_SOCKET_IPV6)
-struct sock *udp6_lib_lookup(const struct net *net, const struct in6_addr *saddr, __be16 sport,
-			     const struct in6_addr *daddr, __be16 dport, int dif)
-{
-	struct sock *sk;
-
-	sk =  __udp6_lib_lookup(net, saddr, sport, daddr, dport, dif, 0, NULL);
-	if (sk && !refcount_inc_not_zero(&sk->sk_refcnt))
-		sk = NULL;
-	return sk;
-}
-EXPORT_SYMBOL_GPL(udp6_lib_lookup);
-#endif
-
 /* do not use the scratch area len for jumbogram: their length exceeds the
  * scratch area space; note that the IP6CB flags is still in the first
  * cacheline, so checking for jumbograms is cheap
-- 
2.25.1

