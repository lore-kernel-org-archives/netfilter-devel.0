Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636024;
	b=SysL/SPfjR/Sao/X6k9Tr+4lLL8kJp4cBwl8WVmyJrrUyTqUwT7eliYRxu4P+1WO/EzH
	 nwD9VCTu8kohwkbWt2rrCbJ3W39juwoKpCP9dLxtq2DpOiLr5sPxIiAomO7Jo0vd9ygOF
	 jaXJjPTNCNt1Dzw4j7bBTW2i3mBcwapKG2Uf5irY6nsV3PnLx0UJ/u33/tPm9nwLW7IjS
	 qY2qa07JMwtK1FzpKWgTJjdMbng/KaRVVucyc47Hk8HcQEehorFuZV7kZiF6phVci1SDQ
	 U9gX9PddzReCjs1OaOjY9R7ye0fkwfdbzp2FiKwABZlrz36nPJwgK3kAeyusQJEwpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636024;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=HenXefg/WVvKKO9PONrKs0sMjB5haawTh5kFezv04Qw=;
	b=uebtqXTfbHSzB/gpC61bw8M53b9EcPXpVlM2Jgi5u9VsEi1NVl82Knsm9tZtrDCMUDRO
	 39miuEKAHQoTRBogJSBKUijwuwbE0+OOwX2/Zvrc0teWgAH8xZt0B41JXGliNyb8+Wghy
	 2ZKwpXaqg8UMwvambKlIbKwuZLxSuv3sUDojv7klNAwmwlOahkISomz2tyxzZI+f9JXUc
	 qCtU9AiQVr0/kMzbTTiQ2Zl7sE3j2PtmNR5TUllc5g0i2MwOoEkgAlfBGYFpw4Rj1D/bn
	 IAPFyuo398hr7WBlVCJxts1/B7Unz67Q5vUCwCFi8+ZBC+KXfctIg8NgZXLzT4erThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LDWgzVpN;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B389C606A333;
	Mon,  7 Dec 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B389C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LDWgzVpN
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jjcNY5YTjzKmKN;
	Mon, 07 Dec 2026 10:33:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636013;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HenXefg/WVvKKO9PONrKs0sMjB5haawTh5kFezv04Qw=;
	b=LDWgzVpNYQFeb00cJgs0gar5HUIH/4nDm6jWoq4GssOWDEOUqejUMDsOjIBFMb0B4RxXmx
	3vZhZR0cv6JbHoQbOJqGoUNMOnmIePSk+Ht+qIxPRzGR4OVDscoHceAAnDMlKA0By9OEkQ
	qbxesxON1wMMJxz4DDpnV2UcDaloHZSPIAet4MkZMlBbsqtC0JAhC6vQz2WmdFgfWAku4r
	a4QkoEv/BNgNxblw2RUOoTcg+FRVAZh7bc95ZYI1kkj4r/Z26dwP3hLVgbf+IFnwswL6dg
	AgI9De8aVKcmZNzWaRZ56rQDa+hrBqtDp+4wn/XyauLzljofDsiRQa/zkz95aA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org
Subject: [RFC net-next v3 01/15] ipv4/ipv6: add helpers to inject packets into receive processing
Date: Mon,  7 Dec 2026 10:33:07 +0100
Message-ID: <3dac5511abf01b9419bf5e3e3f5c5264c80eca51.1796635693.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796635693.git.ralf@mandelbit.com>
References: <cover.1796635693.git.ralf@mandelbit.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jjcNY5YTjzKmKN

A stateless IPv4/IPv6 translator replaces a received packet with a new
packet of the other family, which must continue at that family's
PRE_ROUTING hook as if it had been received on the original device.
ip_rcv_core and ip6_rcv_core cannot be reused: they reinitialise the
control block the caller has already set up.

Add ip_rcv_inject and ip6_rcv_inject. They set the receive state the
core functions would otherwise derive from the header (the transport
header and, for IPv6, nhoff, which local delivery reads the next header
through), account the packet as received and run PRE_ROUTING with the
normal input continuation. ip6_rcv_inject still drops the packet when
IPv6 is disabled on the device, as ip6_rcv_core does, and applies the
same RFC 4291 address checks, which move into a helper both share. The
continuation remains in IP core, so it stays valid if NFQUEUE holds the
packet after the caller's module has gone.

Reported-by: David Härdeman <david@hardeman.nu>
Link: https://lists.sr.ht/~dxld/ipv6-monostack/%3C20261118163257.861432-1-david@hardeman.nu%3E
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/ip.h     |   1 +
 include/net/ipv6.h   |   1 +
 net/ipv4/ip_input.c  |  37 +++++++++++
 net/ipv6/ip6_input.c | 150 +++++++++++++++++++++++++++++++------------
 4 files changed, 149 insertions(+), 40 deletions(-)

diff --git a/include/net/ip.h b/include/net/ip.h
index 5035b313a26b..a04725264721 100644
--- a/include/net/ip.h
+++ b/include/net/ip.h
@@ -170,6 +170,7 @@ int ip_build_and_send_pkt(struct sk_buff *skb, const struct sock *sk,
 			  struct ip_options_rcu *opt, u8 tos);
 int ip_rcv(struct sk_buff *skb, struct net_device *dev, struct packet_type *pt,
 	   struct net_device *orig_dev);
+int ip_rcv_inject(struct sk_buff *skb);
 void ip_list_rcv(struct list_head *head, struct packet_type *pt,
 		 struct net_device *orig_dev);
 int ip_local_deliver(struct sk_buff *skb);
diff --git a/include/net/ipv6.h b/include/net/ipv6.h
index 13fba0628f62..20891c5c2982 100644
--- a/include/net/ipv6.h
+++ b/include/net/ipv6.h
@@ -1016,6 +1016,7 @@ static inline __be32 flowi6_get_flowlabel(const struct flowi6 *fl6)
 
 int ipv6_rcv(struct sk_buff *skb, struct net_device *dev,
 	     struct packet_type *pt, struct net_device *orig_dev);
+int ip6_rcv_inject(struct sk_buff *skb);
 void ipv6_list_rcv(struct list_head *head, struct packet_type *pt,
 		   struct net_device *orig_dev);
 
diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index c74886b1f445..7cc443fc18e9 100644
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -499,6 +499,43 @@ static int ip_rcv_finish(struct net *net, struct sock *sk, struct sk_buff *skb)
 	return ret;
 }
 
+/**
+ * ip_rcv_inject - inject a locally built packet into IPv4 receive processing
+ * @skb: IPv4 packet which replaced a packet received on skb->dev
+ *
+ * Let a caller which replaced a received packet with a new IPv4 packet, for
+ * example by translating it from IPv6, continue at IPv4 PRE_ROUTING as if
+ * @skb had been received on skb->dev.
+ *
+ * The caller owns the packet contents: it must provide a complete, validated
+ * IPv4 header at the network header, set skb->protocol, initialise IPCB,
+ * including iif, and leave no dst attached, since input routing reuses a
+ * valid one. This helper sets the receive state that ip_rcv_core would
+ * otherwise derive from the header, namely the transport header, and
+ * accounts the packet as received. The remaining ip_rcv_core checks are
+ * skipped.
+ *
+ * Context: softirq, under rcu_read_lock.
+ * Return: the result of the PRE_ROUTING hook or of the continued input path.
+ */
+int ip_rcv_inject(struct sk_buff *skb)
+{
+	const struct iphdr *iph = ip_hdr(skb);
+	struct net *net = dev_net(skb->dev);
+
+	/* account the packet as ip_rcv_core would */
+	__IP_UPD_PO_STATS(net, IPSTATS_MIB_IN, skb->len);
+	__IP_ADD_STATS(net, IPSTATS_MIB_NOECTPKTS + (iph->tos & INET_ECN_MASK),
+		       max_t(unsigned short, 1, skb_shinfo(skb)->gso_segs));
+
+	/* the transport header follows the IPv4 header and its options */
+	skb->transport_header = skb->network_header + ip_hdrlen(skb);
+
+	return NF_HOOK(NFPROTO_IPV4, NF_INET_PRE_ROUTING, net, NULL, skb,
+		       skb->dev, NULL, ip_rcv_finish);
+}
+EXPORT_SYMBOL_GPL(ip_rcv_inject);
+
 /*
  * 	Main IP Receive routine.
  */
diff --git a/net/ipv6/ip6_input.c b/net/ipv6/ip6_input.c
index 6dc1211eade6..74ad9fe0530b 100644
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -119,6 +119,115 @@ int ip6_rcv_finish(struct net *net, struct sock *sk, struct sk_buff *skb)
 	return dst_input(skb);
 }
 
+/* address checks of RFC 4291, shared with packets injected by ip6_rcv_inject */
+static bool ip6_rcv_addrs_valid(const struct sk_buff *skb,
+				const struct ipv6hdr *hdr,
+				const struct net_device *dev)
+{
+	/*
+	 * RFC4291 2.5.3
+	 * The loopback address must not be used as the source address in IPv6
+	 * packets that are sent outside of a single node. [..]
+	 * A packet received on an interface with a destination address
+	 * of loopback must be dropped.
+	 */
+	if ((ipv6_addr_loopback(&hdr->saddr) ||
+	     ipv6_addr_loopback(&hdr->daddr)) &&
+	    !(dev->flags & IFF_LOOPBACK) &&
+	    !netif_is_l3_master(dev))
+		return false;
+
+	/* RFC4291 Errata ID: 3480
+	 * Interface-Local scope spans only a single interface on a
+	 * node and is useful only for loopback transmission of
+	 * multicast.  Packets with interface-local scope received
+	 * from another node must be discarded.
+	 */
+	if (!(skb->pkt_type == PACKET_LOOPBACK ||
+	      dev->flags & IFF_LOOPBACK) &&
+	    ipv6_addr_is_multicast(&hdr->daddr) &&
+	    IPV6_ADDR_MC_SCOPE(&hdr->daddr) == 1)
+		return false;
+
+	/* RFC4291 2.7
+	 * Nodes must not originate a packet to a multicast address whose scope
+	 * field contains the reserved value 0; if such a packet is received, it
+	 * must be silently dropped.
+	 */
+	if (ipv6_addr_is_multicast(&hdr->daddr) &&
+	    IPV6_ADDR_MC_SCOPE(&hdr->daddr) == 0)
+		return false;
+
+	/*
+	 * RFC4291 2.7
+	 * Multicast addresses must not be used as source addresses in IPv6
+	 * packets or appear in any Routing header.
+	 */
+	return !ipv6_addr_is_multicast(&hdr->saddr);
+}
+
+/**
+ * ip6_rcv_inject - inject a locally built packet into IPv6 receive processing
+ * @skb: IPv6 packet which replaced a packet received on skb->dev
+ *
+ * Let a caller which replaced a received packet with a new IPv6 packet, for
+ * example by translating it from IPv4, continue at IPv6 PRE_ROUTING as if
+ * @skb had been received on skb->dev.
+ *
+ * The caller owns the packet contents: it must provide a complete, validated
+ * IPv6 header at the network header, set skb->protocol, initialise IP6CB,
+ * including iif and any flags describing how the packet was built, and leave
+ * no dst attached, since input routing reuses a valid one. This helper sets
+ * the receive state that ip6_rcv_core would otherwise derive from the header
+ * and accounts the packet as received. Like ip6_rcv_core, it drops the packet
+ * when IPv6 is disabled on the receiving device; the remaining ip6_rcv_core
+ * checks are skipped.
+ *
+ * Local delivery reads the next header through IP6CB nhoff and expects the
+ * first extension header, such as a Fragment Header, at the transport
+ * header, so both are reset to follow the fixed IPv6 header.
+ *
+ * Context: softirq, under rcu_read_lock.
+ * Return: %NET_RX_DROP when IPv6 is disabled on the receiving device,
+ * otherwise the result of the PRE_ROUTING hook or of the continued input path.
+ */
+int ip6_rcv_inject(struct sk_buff *skb)
+{
+	struct inet6_dev *idev = __in6_dev_get(skb->dev);
+	struct net *net = dev_net(skb->dev);
+
+	/* account the packet as ip6_rcv_core would */
+	__IP6_UPD_PO_STATS(net, idev, IPSTATS_MIB_IN, skb->len);
+
+	if (!idev || unlikely(READ_ONCE(idev->cnf.disable_ipv6))) {
+		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INDISCARDS);
+		kfree_skb_reason(skb, idev ? SKB_DROP_REASON_IPV6DISABLED :
+					     SKB_DROP_REASON_NOT_SPECIFIED);
+		return NET_RX_DROP;
+	}
+
+	/* the addresses come from a translation, not from a validated header */
+	if (unlikely(!ip6_rcv_addrs_valid(skb, ipv6_hdr(skb), skb->dev))) {
+		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
+		kfree_skb_reason(skb, SKB_DROP_REASON_IP_INHDR);
+		return NET_RX_DROP;
+	}
+
+	__IP6_ADD_STATS(net, idev,
+			IPSTATS_MIB_NOECTPKTS +
+				(ipv6_get_dsfield(ipv6_hdr(skb)) &
+				 INET_ECN_MASK),
+			max_t(unsigned short, 1, skb_shinfo(skb)->gso_segs));
+
+	/* any extension header starts right after the fixed header */
+	skb->transport_header = skb->network_header + sizeof(struct ipv6hdr);
+	IP6CB(skb)->nhoff = offsetof(struct ipv6hdr, nexthdr);
+
+	return NF_HOOK(NFPROTO_IPV6, NF_INET_PRE_ROUTING, net, NULL, skb,
+		       skb->dev, NULL, ip6_rcv_finish);
+}
+EXPORT_SYMBOL_GPL(ip6_rcv_inject);
+
 static void ip6_sublist_rcv_finish(struct list_head *head)
 {
 	struct sk_buff *skb, *next;
@@ -245,31 +354,6 @@ static struct sk_buff *ip6_rcv_core(struct sk_buff *skb, struct net_device *dev,
 			IPSTATS_MIB_NOECTPKTS +
 				(ipv6_get_dsfield(hdr) & INET_ECN_MASK),
 			max_t(unsigned short, 1, skb_shinfo(skb)->gso_segs));
-	/*
-	 * RFC4291 2.5.3
-	 * The loopback address must not be used as the source address in IPv6
-	 * packets that are sent outside of a single node. [..]
-	 * A packet received on an interface with a destination address
-	 * of loopback must be dropped.
-	 */
-	if ((ipv6_addr_loopback(&hdr->saddr) ||
-	     ipv6_addr_loopback(&hdr->daddr)) &&
-	    !(dev->flags & IFF_LOOPBACK) &&
-	    !netif_is_l3_master(dev))
-		goto err;
-
-	/* RFC4291 Errata ID: 3480
-	 * Interface-Local scope spans only a single interface on a
-	 * node and is useful only for loopback transmission of
-	 * multicast.  Packets with interface-local scope received
-	 * from another node must be discarded.
-	 */
-	if (!(skb->pkt_type == PACKET_LOOPBACK ||
-	      dev->flags & IFF_LOOPBACK) &&
-	    ipv6_addr_is_multicast(&hdr->daddr) &&
-	    IPV6_ADDR_MC_SCOPE(&hdr->daddr) == 1)
-		goto err;
-
 	/* If enabled, drop unicast packets that were encapsulated in link-layer
 	 * multicast or broadcast to protected against the so-called "hole-196"
 	 * attack in 802.11 wireless.
@@ -282,21 +366,7 @@ static struct sk_buff *ip6_rcv_core(struct sk_buff *skb, struct net_device *dev,
 		goto err;
 	}
 
-	/* RFC4291 2.7
-	 * Nodes must not originate a packet to a multicast address whose scope
-	 * field contains the reserved value 0; if such a packet is received, it
-	 * must be silently dropped.
-	 */
-	if (ipv6_addr_is_multicast(&hdr->daddr) &&
-	    IPV6_ADDR_MC_SCOPE(&hdr->daddr) == 0)
-		goto err;
-
-	/*
-	 * RFC4291 2.7
-	 * Multicast addresses must not be used as source addresses in IPv6
-	 * packets or appear in any Routing header.
-	 */
-	if (ipv6_addr_is_multicast(&hdr->saddr))
+	if (!ip6_rcv_addrs_valid(skb, hdr, dev))
 		goto err;
 
 	skb->transport_header = skb->network_header + sizeof(*hdr);
-- 
2.56.1

