Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945200;
	b=vN83pPmiXETaoMpHoQeDvJ5BzTxPPfIQ4cMWmFIHx7WI5RnJqhJIH984HqDN8iIOy3+h
	 T0v+jue87rYF+G1cXz/NHZvwMzLKrWBe2HvP1Waj+Kww9XZ6dUT+sLY1tteONmIS1CRKe
	 +KNgL0i8spC3aP5fAMBzqZXWESpHGs0ykngt5mtSOkLSHRgfYcPpVWHpH1bjg0n91KbvD
	 Nq9URiJZ7Seo0ai23h5ySPMt/fEQRMOOzdsOIu3HCR9IOVwgOyBM0U7p0IQiVZs10s+H2
	 ViaXANGSZ7XdTBLZUsy31dB6TDedXkV2LCxKVHlyGuW3b3+h0w73q3UmDI+XWvrIcdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Az6feh3vaQiHQF03t6gj5VPBAqDumz9aI/fpt8vyNAM=;
	b=hOQQXQN3+v+f/T7JTegWxPt+sYJ3q+403uB/dRmiKprN0TZNw9jT89xXamaXEmt7/rQS
	 GGV8gIs/KnoW2mjyFLx9a/P3/87YFvoOMp7KszuXjaiXCQuODAHA2jTfUvbV2uElXPgNK
	 gafLxN//ddJuWVC5PFEomNcZLyZkJvyGscwG66ClkBhngSdKSLhFN6JKe7QXEaZPkcewN
	 VXPNd7Fx7S9o4LfUS99ucHctuOdI+YhoFWWO3XQgqoiyLCJO5qc9VYJsERX+KCbFZPnUV
	 XgxABZ068GRNUpwuqnpGskRerKX0NJaZXR5VqScqj4MvMvpDt1ncU3e3M/+btwPZZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yutyfMWG;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA426606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 23:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA426606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yutyfMWG
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so66462eec.1
        for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796945199; x=1797549999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Az6feh3vaQiHQF03t6gj5VPBAqDumz9aI/fpt8vyNAM=;
        b=yutyfMWGDEA9RIJ/5Ss5UtzPeGb2tUhh9fd2EEpQ87Wf/CaRHAwA3mSYv/cSlAOldP
         Wvm/IohERwSxaFJf/+co1NJ3QOIwrfR4ds6Kd1NU7LtH6g1rfuSdD44zBtp9da0tIxgd
         cUPYWDnvbTLfR8sB771e32PvdfJUNBo2e6e5DWUdtoy7LcuzDHhs0CG3l+KttR5w2iAK
         QASl+J6w6uu/Qxj5ZdsSLF2V8s5U6zTcZww84ND8oC6n+735AJfGnmo5eI8JY6iHAcaH
         jJa+GX80I338S0+qMRMzTicEu2+JI5YWl9Y2Vx5rHVi9G2+3933MxtxMLk7fhieZFwcg
         mruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945199; x=1797549999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Az6feh3vaQiHQF03t6gj5VPBAqDumz9aI/fpt8vyNAM=;
        b=Sh9AJVROqrF5kL8QvNp5UIN8OgOj0UeA1DSQZeFvpQ0xmaGJfA9zvaunCD28OD5wHw
         4OCI3rqIrLAEFjuG3qD6W9Pr25GdiVPlmc/hPxinK0W9xCSwKku5/JigF9gvPgL9VGyQ
         AJztsIvsrNjrMwf6hiXszY7Ih4wbM6pLz5IGxHIlUNAuhh/vP8SuDzT/uU0XNCzbCOak
         ood7lT3B79So1PRfS41crM5s2FF8nKIWx+M6aui/0JO7wLEeComLEUtbV8HbC/yH5dF9
         qaHUUofrWto/uVcq9ccWx2QqRugE0za77aW4sb5I2iDG30oEmHk0aqeEY4qg0JufmmPo
         +baQ==
X-Forwarded-Encrypted: i=1; AL+hErGyJ7rMCE81EVW82+fVIwQe00lTTv2a31DA5gOJa77KDiQQDRBE8D1dTWVj4CyioUi2nYCDIIosnJbV/k1j7Pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwkUs5CN5cm6G7XVUVmgb4Q+qVMfjwKAp47vbfCDj9ARAPbUan
	kkHSjfuuypFCD9AFViFSWzPJVtwh8XzDehIVAQK95C7Bg+HP78VsqzxA
X-Gm-Gg: AZFdTZf66W3G55G1j0PMVmN8KoBsbnBpOjv4ZAa6ntB+K4BM78XKIuRwR4f6LX/rMqD
	c2oyXI7eJtEYI7ibsr6KW6HUu8PJKj+TmE7UDmEOMOlIppO7ufZgx3zGfK6wbtI2TXVOrLFRGSy
	zJR7r8lASrQUEhC8WTyOdXH5pObs/4hTLVtfMekDz9XK9BzVon4n4r8KB1bfE8j7pE4HYQ4aZIe
	f0VfPw+DrZDZjtLMcmnDf6I54phpeyA9+iJUuTNnRfpm5uOFWwyFaU52L5sB1ateXqHsPQgQ8GQ
	6aTluSVmPgMmPJgD9+/+IQBf0ziDA+AGp2T4vVRNEr4e4WDrp9yKgs8smNKyrUaLT4wrPFvtvpx
	LIk/V+JrScq3EVxZ9nvuSNGU/eRNTBYpFTgfgOIS21jwfC7cJNWsVYF151uJdpLyoXt7D8AYU/q
	Y9KCCcFT9DjR+1uS64JcJ0IjHtpoderQoec5Qxb3kyFjiTidooq08L8fwS2f470sCU7uNRDBbca
	165fHUXbOg9Yfa8/1WYAgWenhFkP1R+/S+6tkkUN+T33aVTTxttCzMLR3OHPYu7aijaeTt0H4RW
	BuELuKYWTILv8XIorztRHNRykTYeOAb3tx9/ZjjjiQmV4KkavaVGy/2C6asndFqY+nS4OyjUhuC
	+CHLoe56zRxaGqX6qodlylyNUxyzTtz3GcosCAPF8
X-Received: by 2002:a05:7300:7304:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-389e3605d8emr669398eec.15.1796945198789;
        Thu, 10 Dec 2026 15:26:38 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6166bad6dsm944141c88.4.2026.12.10.15.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:26:38 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Valentina Giusti <valentina.giusti@bmw-carit.de>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH nf] netfilter: nfnetlink_queue: report uid/gid in the listener's user namespace
Date: Thu, 10 Dec 2026 23:26:31 +0000
Message-ID: <20261210232631.29086-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nfqnl_put_sk_uidgid() always translates the socket uid and gid to
init_user_ns. If the queue is bound from a user namespace, userspace
gets the ids as seen from the host, not its own.

For example, with uid 0 mapped to 100000, a packet sent by uid 5 is
reported as uid 100005. A socket owned by an unmapped user is reported
with its host id instead of the overflow uid 65534.

nfnetlink_log already handles this since
commit 9eea9515cb5f ("userns: nfnetlink_log: Report socket uids in the
log sockets user namespace"). Do the same here: store the user namespace
of the socket that binds the queue and use it for the translation. The
queue is destroyed when that socket is closed, so no extra reference is
needed.

Fixes: 08c0cad69f32 ("netfilter: nfnetlink_queue: enable UID/GID socket info retrieval")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/netfilter/nfnetlink_queue.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index 862d2a762106..89aa4e06b9ab 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -74,6 +74,7 @@ struct nfqnl_instance {
 	struct rhashtable nfqnl_packet_map;
 	struct rcu_work	rwork;
 
+	struct user_namespace *peer_user_ns;
 	u32 peer_portid;
 	unsigned int queue_maxlen;
 	unsigned int copy_range;
@@ -139,7 +140,8 @@ instance_lookup(struct nfnl_queue_net *q, u_int16_t queue_num)
 }
 
 static struct nfqnl_instance *
-instance_create(struct nfnl_queue_net *q, u_int16_t queue_num, u32 portid)
+instance_create(struct nfnl_queue_net *q, u_int16_t queue_num, u32 portid,
+		struct user_namespace *user_ns)
 {
 	struct nfqnl_instance *inst;
 	unsigned int h;
@@ -151,6 +153,7 @@ instance_create(struct nfnl_queue_net *q, u_int16_t queue_num, u32 portid)
 
 	inst->queue_num = queue_num;
 	inst->peer_portid = portid;
+	inst->peer_user_ns = user_ns;
 	inst->queue_maxlen = NFQNL_QMAX_DEFAULT;
 	inst->copy_range = NFQNL_MAX_COPY_RANGE;
 	inst->copy_mode = NFQNL_COPY_NONE;
@@ -576,7 +579,8 @@ nfqnl_put_packet_info(struct sk_buff *nlskb, struct sk_buff *packet,
 	return flags ? nla_put_be32(nlskb, NFQA_SKB_INFO, htonl(flags)) : 0;
 }
 
-static int nfqnl_put_sk_uidgid(struct sk_buff *skb, struct sock *sk)
+static int nfqnl_put_sk_uidgid(struct sk_buff *skb, struct sock *sk,
+			       struct user_namespace *user_ns)
 {
 	const struct socket *sock;
 	const struct file *file;
@@ -596,10 +600,10 @@ static int nfqnl_put_sk_uidgid(struct sk_buff *skb, struct sock *sk)
 	if (file) {
 		cred = file->f_cred;
 		if (nla_put_be32(skb, NFQA_UID,
-		    htonl(from_kuid_munged(&init_user_ns, cred->fsuid))))
+		    htonl(from_kuid_munged(user_ns, cred->fsuid))))
 			goto nla_put_failure;
 		if (nla_put_be32(skb, NFQA_GID,
-		    htonl(from_kgid_munged(&init_user_ns, cred->fsgid))))
+		    htonl(from_kgid_munged(user_ns, cred->fsgid))))
 			goto nla_put_failure;
 	}
 	return 0;
@@ -947,7 +951,7 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	}
 
 	if ((queue->flags & NFQA_CFG_F_UID_GID) && entskb->sk &&
-	    nfqnl_put_sk_uidgid(skb, entskb->sk) < 0)
+	    nfqnl_put_sk_uidgid(skb, entskb->sk, queue->peer_user_ns) < 0)
 		goto nla_put_failure;
 
 	if (nfqnl_put_sk_classid(skb, entskb->sk) < 0)
@@ -2004,7 +2008,9 @@ static int nfqnl_recv_config(struct sk_buff *skb, const struct nfnl_info *info,
 		case NFQNL_CFG_CMD_BIND:
 			if (queue)
 				return -EBUSY;
-			queue = instance_create(q, queue_num, NETLINK_CB(skb).portid);
+			queue = instance_create(q, queue_num,
+						NETLINK_CB(skb).portid,
+						sk_user_ns(NETLINK_CB(skb).sk));
 			if (IS_ERR(queue))
 				return PTR_ERR(queue);
 			break;

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.43.0

