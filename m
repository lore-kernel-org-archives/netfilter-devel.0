Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855046;
	b=wd14w8uw4G7tYy2lz3YOPAW8/ieKZZ3YupJRFMK3v9eHALPcnX7B3Y+qcBRhX6vJDRZN
	 mO4DkdapqHxpXtLeX1hC1vk+00oEcZmDTx5Z5kJflCJiZOZ3Sw2l0+G0u6LhWoitsBJd2
	 ajX45VnwhkEVzW3yUQadcEWElUxk6RgGiQj305NA1AN2V5lBxBPTIZxY6BrAM3ANVSh3W
	 ftreUnc+PO9DHOPqctYZjHlwICyEhAvuZcIc3lKJO6IpV/NzncKvrGDTTUIsnNZ44l3jq
	 Lg+a5QEnUGxfhdHg0EJyLfUoYJnFSOaBgCWr89DIYn3bBFTlUydiWBFTbNi9dxqm0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855046;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EpYxJCSpsOHHa7ZFQQXxrnQhW5RfiblXFf9rG2WEE9Q=;
	b=mtZLaO+ZgkY6CzoqrODqgzOZvXcPLP8vAys50ZcVezYQfcTONlFSqHQsCSAGBCMbNUUT
	 WKRbeeqAcIH9dYGNULmEpqqg0pes2eSVQ15RwdSmm8ZoUkaWjfXyRJIxhDZj/0BUfKl2L
	 MOLxJL7MvzVTms7jr0n8ilgGZtmWWJDN/aeM0mDbKmVEzuqggl6qBBTeIYtlr6TljWG8+
	 73ka1xhlEp5UG0vOTVSaHz+uRTK/jpUhGyGSNwljdDSVW+yN4eKlZn2HdocjtSsc3IxgT
	 U4RfpgY5UOThfdtMmAYYeo9lXj31N91tPTaefXrCQfKKMKJQL7+y0d9eYb1o2R9MoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NBRtDAzT;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8552C606A683;
	Sat,  2 Jan 2027 01:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8552C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NBRtDAzT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ep
	YxJCSpsOHHa7ZFQQXxrnQhW5RfiblXFf9rG2WEE9Q=; b=NBRtDAzTQ68lAAzSA0
	UCK4RdbbRqPoxqhYrBsS5AIoY4SXPNOrsiJ+Km/01lwlR61tInbWwAktpMSA8+PA
	w0uwu1ONASd5RlIxk7B7XMY9KbJAIubY2jsb8HNOGVK8CTLJQ5f1ODAWwXY9RD2X
	sEFnqwitDoTTE47DpC2SGObTU=
Received: from kylin-pc.tail4fe88c.ts.net (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXcJ9SWThru_AEPQ--.36819S4;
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
Subject: [PATCH nf-next 3/5] netfilter: nf_tproxy: avoid refcount for filtered UDP lookups
Date: Sat,  2 Jan 2027 09:56:32 +0800
Message-Id: <20270102015634.119841-3-l1138897701@163.com>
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
X-CM-TRANSID:QCgvCgBXcJ9SWThru_AEPQ--.36819S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxGryUuF47Kr45Jr4UWrWfXwb_yoW5GFWDpF
	12ka1fGrnrWr1Fkr1xCFWqyF1a9w4fKFZxC34rZ3s0g3Z5Wr18WaySkFyrt3Wakrs3Gw4U
	ZFyqvw4UA3s8K37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3mi_UUUUU=
X-CM-SenderInfo: jorrjmiyzxliqr6rljoofrz/xtbC3hRUmGs4WVRqcwAA3B

From: Qing Luo <luoqing@kylinos.cn>

Use the RCU-safe __udp4_lib_lookup()/__udp6_lib_lookup() helpers and
filter the result before taking a socket reference. Only sockets returned
to the caller are refcounted; accepted sockets are still referenced
because TPROXY attaches them to skb->sk.
---
 net/ipv4/netfilter/nf_tproxy_ipv4.c | 10 +++++-----
 net/ipv6/netfilter/nf_tproxy_ipv6.c | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/net/ipv4/netfilter/nf_tproxy_ipv4.c b/net/ipv4/netfilter/nf_tproxy_ipv4.c
index 5eab7a2dc8ef..804cae8e77c5 100644
--- a/net/ipv4/netfilter/nf_tproxy_ipv4.c
+++ b/net/ipv4/netfilter/nf_tproxy_ipv4.c
@@ -117,8 +117,8 @@ nf_tproxy_get_sock_v4(struct net *net, struct sk_buff *skb,
 		break;
 		}
 	case IPPROTO_UDP:
-		sk = udp4_lib_lookup(net, saddr, sport, daddr, dport,
-				     in->ifindex);
+		sk = __udp4_lib_lookup(net, saddr, sport, daddr, dport,
+				       in->ifindex, 0, NULL);
 		if (sk) {
 			int connected = (sk->sk_state == TCP_ESTABLISHED);
 			int wildcard = (inet_sk(sk)->inet_rcv_saddr == 0);
@@ -130,10 +130,10 @@ nf_tproxy_get_sock_v4(struct net *net, struct sk_buff *skb,
 			 */
 			if ((lookup_type == NF_TPROXY_LOOKUP_ESTABLISHED &&
 			      (!connected || wildcard)) ||
-			    (lookup_type == NF_TPROXY_LOOKUP_LISTENER && connected)) {
-				sock_put(sk);
+			    (lookup_type == NF_TPROXY_LOOKUP_LISTENER && connected))
+				sk = NULL;
+			else if (!refcount_inc_not_zero(&sk->sk_refcnt))
 				sk = NULL;
-			}
 		}
 		break;
 	default:
diff --git a/net/ipv6/netfilter/nf_tproxy_ipv6.c b/net/ipv6/netfilter/nf_tproxy_ipv6.c
index 12ec36a6be2e..8da20d850587 100644
--- a/net/ipv6/netfilter/nf_tproxy_ipv6.c
+++ b/net/ipv6/netfilter/nf_tproxy_ipv6.c
@@ -117,8 +117,8 @@ nf_tproxy_get_sock_v6(struct net *net, struct sk_buff *skb, int thoff,
 		break;
 		}
 	case IPPROTO_UDP:
-		sk = udp6_lib_lookup(net, saddr, sport, daddr, dport,
-				     in->ifindex);
+		sk = __udp6_lib_lookup(net, saddr, sport, daddr, dport,
+				       in->ifindex, 0, NULL);
 		if (sk) {
 			int connected = (sk->sk_state == TCP_ESTABLISHED);
 			int wildcard = ipv6_addr_any(&sk->sk_v6_rcv_saddr);
@@ -129,10 +129,10 @@ nf_tproxy_get_sock_v6(struct net *net, struct sk_buff *skb, int thoff,
 			 * listeners too
 			 */
 			if ((lookup_type == NF_TPROXY_LOOKUP_ESTABLISHED && (!connected || wildcard)) ||
-			    (lookup_type == NF_TPROXY_LOOKUP_LISTENER && connected)) {
-				sock_put(sk);
+			    (lookup_type == NF_TPROXY_LOOKUP_LISTENER && connected))
+				sk = NULL;
+			else if (!refcount_inc_not_zero(&sk->sk_refcnt))
 				sk = NULL;
-			}
 		}
 		break;
 	default:
-- 
2.25.1

