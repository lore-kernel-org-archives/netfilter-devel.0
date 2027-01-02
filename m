Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855046;
	b=ZbuBQxeYTU/0cHn6yCcGiEioll+w8+/vBKT8OaBjOpUGM6y2spY4S7aRv/T1nlV2sYbk
	 9dnwm+5cY9T8ggf97KJTfOAmUJjpHpch5LP/wawK9f8vnruS8cnhPoE6YLiMcO5+yaNBr
	 B+iK26RLdvDic2hrQFB25sQpp+5cCjwOR5808BVYUxojpPDY17Vs2GnB83LfnsQ/44lj3
	 cdrDB2seb4kH6EfZCjmkDMVIChuPCxV5f6RBqyyns3e9WdiMahijgOxB88Lx15ROIO/id
	 6I8oo7SXn0PB9QqGn+DttLDJ04BipLpEkvtlG8poRqBP1D/zpJZjRvZ+ekWquBLfhag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855046;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GhIRgjicMiWnvhwXPtOOXZ5DCmlwgj4f+9xdNFW2lsQ=;
	b=EGppSMo2CFOWya8+LCqLcC8poXeykQATw8NLF5AvxwS93NjDZQDdLYIjoW1gIC3/mUU5
	 6n/cw/iEuqfyN36qFCuoXRfzICfbEc0M6s9o1MDI2T8l7tqI6BMDulryfahtJcHhUJQz2
	 0IAYXX36DWsqjk1VK80cZKKRCKfMvISD8epLcrLieV8ufYROHk/57OjpGp0QBPFKMtcqh
	 GrmCHboOsLzpOoVoUlcUhrIGoD0Hf2A6bDg2ZTCyj281m/fjZ7/iD1YfyVCZ8aeq9f4DD
	 dWuBG90Le4hE/0zjyNEH7iRGwF0kWxTYoOWZiKyiaL5noDpbu5KEJjJNl7iuRMCTm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QJi14Xhy;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED746606A31F;
	Sat,  2 Jan 2027 01:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED746606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QJi14Xhy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Gh
	IRgjicMiWnvhwXPtOOXZ5DCmlwgj4f+9xdNFW2lsQ=; b=QJi14Xhy2/dz39alTZ
	/WLZJ+atTMUMYDIW1YCfzUObkyGX935M8HgA072Ftc1AHMc/8sag5Hn9Su0Me2IR
	yn7I2Vy0tKmKbmZH2eOPd6Y/F2KJeTA3c1/LXY8sz8yAGrXCNoLrRTJajXT/LWyS
	MW8sQZW0V1+ojW0TOFJewLAj0=
Received: from kylin-pc.tail4fe88c.ts.net (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXcJ9SWThru_AEPQ--.36819S2;
	Sat, 02 Jan 2027 09:56:35 +0800 (CST)
From: luoqing <l1138897701@163.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 1/5] netfilter: nf_socket: use RCU-safe socket lookups
Date: Sat,  2 Jan 2027 09:56:30 +0800
Message-Id: <20270102015634.119841-1-l1138897701@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgBXcJ9SWThru_AEPQ--.36819S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WryrXF4fWF48GrWxKw17ZFb_yoWfGr47pF
	yqy3WfJrWFvr4S9w4rAFWDAr1Sgw10k3y3C3s8A3sakwnxKr1rXa10kFW7A3WYvrWrJrW7
	XFn09w4UAwn8JrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlNt3UUUUU=
X-CM-SenderInfo: jorrjmiyzxliqr6rljoofrz/xtbC3RRUmGs4WVRiHAAA3l

From: Qing Luo <luoqing@kylinos.cn>

nft_socket and xt_socket run under rcu_read_lock(), but
nf_sk_lookup_slow_v4()/nf_sk_lookup_slow_v6() use refcounted lookup
helpers and callers immediately drop the reference with sock_gen_put().

Use __inet_lookup()/__inet6_lookup() for TCP and __udp*_lib_lookup() for
UDP, propagating whether the result is refcounted so callers only put
when a reference was taken. TCP established sockets remain refcounted;
listener and UDP sockets are RCU protected.
---
 include/net/netfilter/nf_socket.h   | 10 ++++++++--
 net/ipv4/netfilter/nf_socket_ipv4.c | 19 ++++++++++++-------
 net/ipv6/netfilter/nf_socket_ipv6.c | 19 ++++++++++++-------
 net/netfilter/nft_socket.c          | 14 +++++++++-----
 net/netfilter/xt_socket.c           | 12 ++++++++----
 5 files changed, 49 insertions(+), 25 deletions(-)

diff --git a/include/net/netfilter/nf_socket.h b/include/net/netfilter/nf_socket.h
index f9d7bee9bd4e..759c628107b8 100644
--- a/include/net/netfilter/nf_socket.h
+++ b/include/net/netfilter/nf_socket.h
@@ -4,10 +4,16 @@
 
 #include <net/sock.h>
 
+/*
+ * Callers must hold rcu_read_lock(). If *refcounted is true, the returned
+ * socket holds a reference and must be released with sock_gen_put().
+ */
 struct sock *nf_sk_lookup_slow_v4(struct net *net, const struct sk_buff *skb,
-				  const struct net_device *indev);
+				  const struct net_device *indev,
+				  bool *refcounted);
 
 struct sock *nf_sk_lookup_slow_v6(struct net *net, const struct sk_buff *skb,
-				  const struct net_device *indev);
+				  const struct net_device *indev,
+				  bool *refcounted);
 
 #endif
diff --git a/net/ipv4/netfilter/nf_socket_ipv4.c b/net/ipv4/netfilter/nf_socket_ipv4.c
index f9c6755f5ec5..42d156c80b5f 100644
--- a/net/ipv4/netfilter/nf_socket_ipv4.c
+++ b/net/ipv4/netfilter/nf_socket_ipv4.c
@@ -67,21 +67,24 @@ nf_socket_get_sock_v4(struct net *net, struct sk_buff *skb, const int doff,
 		      const u8 protocol,
 		      const __be32 saddr, const __be32 daddr,
 		      const __be16 sport, const __be16 dport,
-		      const struct net_device *in)
+		      const struct net_device *in, bool *refcounted)
 {
+	*refcounted = false;
+
 	switch (protocol) {
 	case IPPROTO_TCP:
-		return inet_lookup(net, skb, doff, saddr, sport, daddr, dport,
-				   in->ifindex);
+		return __inet_lookup(net, skb, doff, saddr, sport, daddr, dport,
+				     in->ifindex, 0, refcounted);
 	case IPPROTO_UDP:
-		return udp4_lib_lookup(net, saddr, sport, daddr, dport,
-				       in->ifindex);
+		return __udp4_lib_lookup(net, saddr, sport, daddr, dport,
+					 in->ifindex, 0, NULL);
 	}
 	return NULL;
 }
 
 struct sock *nf_sk_lookup_slow_v4(struct net *net, const struct sk_buff *skb,
-				  const struct net_device *indev)
+				  const struct net_device *indev,
+				  bool *refcounted)
 {
 	__be32 daddr, saddr;
 	__be16 dport, sport;
@@ -94,6 +97,8 @@ struct sock *nf_sk_lookup_slow_v4(struct net *net, const struct sk_buff *skb,
 #endif
 	int doff = 0;
 
+	*refcounted = false;
+
 	if (ntohs(iph->frag_off) & IP_OFFSET)
 		return NULL;
 
@@ -146,7 +151,7 @@ struct sock *nf_sk_lookup_slow_v4(struct net *net, const struct sk_buff *skb,
 #endif
 
 	return nf_socket_get_sock_v4(net, data_skb, doff, protocol, saddr,
-				     daddr, sport, dport, indev);
+				     daddr, sport, dport, indev, refcounted);
 }
 EXPORT_SYMBOL_GPL(nf_sk_lookup_slow_v4);
 
diff --git a/net/ipv6/netfilter/nf_socket_ipv6.c b/net/ipv6/netfilter/nf_socket_ipv6.c
index 893f2aeb4711..f35719963639 100644
--- a/net/ipv6/netfilter/nf_socket_ipv6.c
+++ b/net/ipv6/netfilter/nf_socket_ipv6.c
@@ -79,22 +79,25 @@ nf_socket_get_sock_v6(struct net *net, struct sk_buff *skb, int doff,
 		      const u8 protocol,
 		      const struct in6_addr *saddr, const struct in6_addr *daddr,
 		      const __be16 sport, const __be16 dport,
-		      const struct net_device *in)
+		      const struct net_device *in, bool *refcounted)
 {
+	*refcounted = false;
+
 	switch (protocol) {
 	case IPPROTO_TCP:
-		return inet6_lookup(net, skb, doff, saddr, sport, daddr, dport,
-				    in->ifindex);
+		return __inet6_lookup(net, skb, doff, saddr, sport, daddr,
+				      ntohs(dport), in->ifindex, 0, refcounted);
 	case IPPROTO_UDP:
-		return udp6_lib_lookup(net, saddr, sport, daddr, dport,
-				       in->ifindex);
+		return __udp6_lib_lookup(net, saddr, sport, daddr, dport,
+					 in->ifindex, 0, NULL);
 	}
 
 	return NULL;
 }
 
 struct sock *nf_sk_lookup_slow_v6(struct net *net, const struct sk_buff *skb,
-				  const struct net_device *indev)
+				  const struct net_device *indev,
+				  bool *refcounted)
 {
 	__be16 dport, sport;
 	const struct in6_addr *daddr = NULL, *saddr = NULL;
@@ -108,6 +111,8 @@ struct sock *nf_sk_lookup_slow_v6(struct net *net, const struct sk_buff *skb,
 	struct nf_conn const *ct;
 #endif
 
+	*refcounted = false;
+
 	tproto = ipv6_find_hdr(skb, &thoff, -1, &fragoff, NULL);
 	if (tproto < 0 || fragoff) {
 		pr_debug("unable to find transport header in IPv6 packet, dropping\n");
@@ -160,7 +165,7 @@ struct sock *nf_sk_lookup_slow_v6(struct net *net, const struct sk_buff *skb,
 #endif
 
 	return nf_socket_get_sock_v6(net, data_skb, doff, tproto, saddr, daddr,
-				     sport, dport, indev);
+				     sport, dport, indev, refcounted);
 }
 EXPORT_SYMBOL_GPL(nf_sk_lookup_slow_v6);
 
diff --git a/net/netfilter/nft_socket.c b/net/netfilter/nft_socket.c
index 52d892e04261..6435f64e8948 100644
--- a/net/netfilter/nft_socket.c
+++ b/net/netfilter/nft_socket.c
@@ -80,22 +80,25 @@ static noinline int nft_socket_cgroup_subtree_level(void)
 }
 #endif
 
-static struct sock *nft_socket_do_lookup(const struct nft_pktinfo *pkt)
+static struct sock *nft_socket_do_lookup(const struct nft_pktinfo *pkt,
+					 bool *refcounted)
 {
 	const struct net_device *indev = nft_in(pkt);
 	const struct sk_buff *skb = pkt->skb;
 	struct sock *sk = NULL;
 
+	*refcounted = false;
+
 	if (!indev)
 		return NULL;
 
 	switch (nft_pf(pkt)) {
 	case NFPROTO_IPV4:
-		sk = nf_sk_lookup_slow_v4(nft_net(pkt), skb, indev);
+		sk = nf_sk_lookup_slow_v4(nft_net(pkt), skb, indev, refcounted);
 		break;
 #if IS_ENABLED(CONFIG_NF_TABLES_IPV6)
 	case NFPROTO_IPV6:
-		sk = nf_sk_lookup_slow_v6(nft_net(pkt), skb, indev);
+		sk = nf_sk_lookup_slow_v6(nft_net(pkt), skb, indev, refcounted);
 		break;
 #endif
 	default:
@@ -113,13 +116,14 @@ static void nft_socket_eval(const struct nft_expr *expr,
 	const struct nft_socket *priv = nft_expr_priv(expr);
 	struct sk_buff *skb = pkt->skb;
 	struct sock *sk = skb->sk;
+	bool refcounted = false;
 	u32 *dest = &regs->data[priv->dreg];
 
 	if (sk && !net_eq(nft_net(pkt), sock_net(sk)))
 		sk = NULL;
 
 	if (!sk)
-		sk = nft_socket_do_lookup(pkt);
+		sk = nft_socket_do_lookup(pkt, &refcounted);
 
 	if (!sk) {
 		regs->verdict.code = NFT_BREAK;
@@ -159,7 +163,7 @@ static void nft_socket_eval(const struct nft_expr *expr,
 	}
 
 out_put_sk:
-	if (sk != skb->sk)
+	if (refcounted)
 		sock_gen_put(sk);
 }
 
diff --git a/net/netfilter/xt_socket.c b/net/netfilter/xt_socket.c
index 811e53bee408..a4232744c13e 100644
--- a/net/netfilter/xt_socket.c
+++ b/net/netfilter/xt_socket.c
@@ -51,12 +51,14 @@ socket_match(const struct sk_buff *skb, struct xt_action_param *par,
 {
 	struct sk_buff *pskb = (struct sk_buff *)skb;
 	struct sock *sk = skb->sk;
+	bool refcounted = false;
 
 	if (sk && !net_eq(xt_net(par), sock_net(sk)))
 		sk = NULL;
 
 	if (!sk)
-		sk = nf_sk_lookup_slow_v4(xt_net(par), skb, xt_in(par));
+		sk = nf_sk_lookup_slow_v4(xt_net(par), skb, xt_in(par),
+					  &refcounted);
 
 	if (sk) {
 		bool wildcard;
@@ -79,7 +81,7 @@ socket_match(const struct sk_buff *skb, struct xt_action_param *par,
 		    transparent && sk_fullsock(sk))
 			pskb->mark = READ_ONCE(sk->sk_mark);
 
-		if (sk != skb->sk)
+		if (refcounted)
 			sock_gen_put(sk);
 
 		if (wildcard || !transparent)
@@ -112,12 +114,14 @@ socket_mt6_v1_v2_v3(const struct sk_buff *skb, struct xt_action_param *par)
 	const struct xt_socket_mtinfo1 *info = (struct xt_socket_mtinfo1 *) par->matchinfo;
 	struct sk_buff *pskb = (struct sk_buff *)skb;
 	struct sock *sk = skb->sk;
+	bool refcounted = false;
 
 	if (sk && !net_eq(xt_net(par), sock_net(sk)))
 		sk = NULL;
 
 	if (!sk)
-		sk = nf_sk_lookup_slow_v6(xt_net(par), skb, xt_in(par));
+		sk = nf_sk_lookup_slow_v6(xt_net(par), skb, xt_in(par),
+					  &refcounted);
 
 	if (sk) {
 		bool wildcard;
@@ -140,7 +144,7 @@ socket_mt6_v1_v2_v3(const struct sk_buff *skb, struct xt_action_param *par)
 		    transparent && sk_fullsock(sk))
 			pskb->mark = READ_ONCE(sk->sk_mark);
 
-		if (sk != skb->sk)
+		if (refcounted)
 			sock_gen_put(sk);
 
 		if (wildcard || !transparent)
-- 
2.25.1

