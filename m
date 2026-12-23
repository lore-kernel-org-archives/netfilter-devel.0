Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060958;
	b=jk+kydXjDN0WIWUp/sExkdscrdZmmrf3uESiumWTDoqL0YGNnZ1gEf2x40groemZMNKR
	 /QbkW2R1KaX2b0+836FnFwCdlqQ2sxHOPfH6KV0squs0SZFaaaUQStZTbmG9VbzLpumBV
	 wFeFXp2isEAcGeu6ZkwVj3mmIvr09bjfiRv4n+/usbjDdMSlRZh4Y9ENsBCMHcsv3wU8H
	 33rSaMLSOH3LIoioC8AM9RbuhxkHcXKFizKQAe3cpU1KaR5ItcU7ijP5Y31itBsrAulQf
	 lDPd7bxrUNiCViIl8AzZ8zGnVVIIw1FjVsU1ybCMALRGOty3WetWGfTnWN+WPKLw/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FhmolnkEJYGVta0Rs5wUE2pthL9a2Eq60V4+fyA1mvw=;
	b=4JSNZAzg0OUefKfa7fv6XgTIO5QaPP2wgJJOeQZRonFU99SqSXs1BIXAaxabUc1JByUn
	 AVZkIZR4zz7qaODlPBuSp5ptnxbSyvM0fTsy7DlDeECJrwfvS+utzlFsA6RjHpZpJJ6C1
	 Bw1SVxggndRi62N14MHAOKUT4372/VClm0rV4JkLhK5fBv3qB5h8XSdFMKqZVDi+5UZAm
	 ulcVBiYvJTbXK/kySySOxdwrazOXw6JlOt2rlSuuKdjtSG1wkz7C9qZlIsrxC0bNx31xn
	 VDSYZTfLJ4j/IxHQwnvafCYGAklLC4bil6VrWUXx2jGbABifQSGtP0EMvzntUYWPCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbYcR17m;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F863606A333
	for <netfilter-devel@vger.kernel.org>; Wed, 23 Dec 2026 21:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F863606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbYcR17m
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b90d6e5074so22056747b3.3
        for <netfilter-devel@vger.kernel.org>; Wed, 23 Dec 2026 13:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060956; x=1798665756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FhmolnkEJYGVta0Rs5wUE2pthL9a2Eq60V4+fyA1mvw=;
        b=SbYcR17m+dphCJYfBR8BsgjDlFQC9ygyuu5oVgjmYLNxos/U4KuUHAQSM1vt+leQTy
         8Z7R4LvT7Gs+xY7yNf9X6vJLgz4cyS/PdraR3grBqrkbEd7aQ9fPYhdy1BKuGH5AHmb5
         9iZFvAMI2gyU2ND4opuRov7v5o7IA5eoOzMhX9EId/3u6dZMO7gxR82/esV3QyLffsW1
         6X8O5rWDYncDgSGAnqZLLyOoSiSG2e2x8ElfRZiGvzK8osj1cs+aqTyU1MBfcnPWc9r7
         XeACBAAafRTqJC27DFoHtandY1lyrglGnodkrHW1HCE1fv47szOuQ49Z1CgmiBFT8r64
         9xGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060956; x=1798665756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhmolnkEJYGVta0Rs5wUE2pthL9a2Eq60V4+fyA1mvw=;
        b=26pUD+302CzSxJ0K7ifooKdDmdHCstiCecC+/1zS5Wemyd1jdcoIHRYhQ+CSGRzDqj
         McaQhjcME9amJs+//9in6kOlCi9qgx94GBUMKreXNEU0aGf4yfVJ5Dp/Tgp6wyJ9nvtO
         w3LbgkhI/uOCBdL3Qj+n0zarzdk2VONU80Iz/6NcSePmH127jcYvmDKCFNEvCMY72ee7
         H1Cf1pLy27xIwLrarlKytIhh0wSM3l6GiaVlzox9tk4Qyc94+QNH5QGA6ZrWEoZ2a9PQ
         idGe5qw9452M+ZeEOsNT3F4aYmGZEpgH3Zx08t5mhTdwcsex9V6kCsK5TskwbX5k3pPw
         yvSw==
X-Forwarded-Encrypted: i=1; AL+hErHhJCCIm0cFQS0G6uOnCyqKTZn+vNg/cALkiM/+NE/7hHEgrmQXvQ48c/OoPD5SwCFiSS0MdIYFe04EMHWxltI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE55W3GCKQEYC4LbIusfjXnIf0+DqWXdK5MoRSxG4EqsoA0EGjd
	NqGdrzKoB7JvqEuceTNmeLsGBcAkJoR56zLlrGhOInCrB77YC4uWIuc0
X-Gm-Gg: AZFdTZcVKa6astcyCe8rfzbkUCvmghDPD1M6aA7Lh9vlCtwSKdZV4McwOjM57Y3o8m6
	w7zDgGnlkWtadQ4lDHpPFwlfbwd3D8GtFb3gTf0JTXY7k4/+qUHRrmFvwCrzYMVpKKHAu+0ROGA
	ZsGsumrCqJp7Id7Doyz5lPEBa8KILhtSbj9+5wowxFG89udtyyAJG04cOdxNvZhNXDJyUr8OtO4
	JUQJKReByV0LrYNRsuPCfkr/+2HZDG7E45XyU7hvQ5eQ8/xCyZtU0PRLb7X5Wg1wUDP5SrBxwVW
	80iiyNVik4MhjZWMVop3jFI1yiWD6se0SpamvdHADKOKlqJRf76ormjOU+Ch5ghRlDHAohK+GUv
	CcQwi20BxFmAmUfSWbREr3xdL4XowYpAZZkq3iCwHCtiyTrvIxRBIoUDrlwTNsJ9BVrqWOm8DNd
	l9QcCUy8hv5ExtzmGqaqdjoddArYKHmdqK7n/+D5GmM89kOaBUnLRqicixfdbuBjKeNtlBXwKGe
	l5tBndlV/pGYMCAiyHe87RjB9HZNUnD8tW567SQ9SKsVLQNW1o0kRmqUdElsaBMRJaaRnPqSr8X
	8RiDFTAYDQBaG2U/hzvbbqDA7VKRfrD2fcl6LFyfGZ9BjYUM4aXlwck/gLs/vkP4L2WtyvPKonC
	ai21ApfiAOuUG
X-Received: by 2002:a05:690c:7107:b0:8b9:335:6202 with SMTP id 00721157ae682-8b9192b9d9dmr20845927b3.83.1798060956371;
        Wed, 23 Dec 2026 13:22:36 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([131.247.244.156])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c50csm67470347b3.10.2026.12.23.13.22.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 13:22:35 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Simon Horman <horms@kernel.org>,
	Phil Sutter <phil@nwl.cc>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org,
	dev@openvswitch.org,
	Sabrina Dubroca <sd@queasysnail.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] net: drop wrong family routes to fix 43 type confusions in 14 subsystems
Date: Wed, 23 Dec 2026 16:22:09 -0500
Message-ID: <20261223212209.39051-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A packet can carry a route of the other IP family, because code that sets
the packet's type does not drop the route it already has.

14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
and ovpn.

I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
kernel BUG [1]. An unprivileged user can reach 36 of them through a
user namespace. There are both reads and writes.

Fix this by dropping a route whose family does not match the packet's
type. Do it once for every received packet, in __netif_receive_skb_core(),
and wherever the type changes on a path that can send the packet without
going through there.

Link: https://github.com/agusnicco/very-confused [1]
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
The reproducers are in reproducers.zip in the github above.
Maintainers can find the password in a reply to this email.

Tested on net c7e9456f54e0 with KASAN and KMSAN, using the 43 reproducers:
all 43 reports reproduce without the patch, and none do with it.
Path MTU updates through ipip, ip6tnl and gretap tunnels and ARP
with a route's tunnel key behave the same.

I measured the cost of the check in __netif_receive_skb_core() on x86_64
with gcc 13, by single-stepping packets in QEMU: 4 extra instructions for a
packet without a route (average case), and 17 in the worst case:
an IPv6 packet that keeps its route, for example over loopback.

There are more bugs of this class that need special logic to
fix and this does not address. I was planning to make this a
small series fixing all but it grew more than I wanted. This
fixes the 43 cases that the new function can address. I know of
8 more that need about 6 patches.

I found this during an LLM-assisted code audit.

 include/net/dst_metadata.h       | 23 +++++++++++++++++++++++
 net/bridge/br_netfilter_hooks.c  |  1 +
 net/bridge/br_netfilter_ipv6.c   |  2 ++
 net/core/dev.c                   |  4 ++++
 net/core/filter.c                |  3 +++
 net/core/skbuff.c                |  4 ++++
 net/hsr/hsr_forward.c            |  3 +++
 net/netfilter/nf_flow_table_ip.c |  2 ++
 net/nsh/nsh.c                    |  2 ++
 net/openvswitch/flow.c           |  1 +
 net/sched/act_ife.c              |  2 ++
 11 files changed, 47 insertions(+)

diff --git a/include/net/dst_metadata.h b/include/net/dst_metadata.h
index 02fffbb85099..8c223b1f7eb6 100644
--- a/include/net/dst_metadata.h
+++ b/include/net/dst_metadata.h
@@ -97,6 +97,29 @@ static inline bool skb_valid_dst(const struct sk_buff *skb)
 	return dst && !(dst->flags & DST_METADATA);
 }
 
+/* Drops a route of the other IP family, which the packet got before its type
+ * changed. Call this after setting skb->protocol.
+ */
+static inline void skb_dst_drop_wrong_family(struct sk_buff *skb)
+{
+	const struct dst_entry *dst = skb_dst(skb);
+	unsigned short family;
+
+	/* The bridge gives IPv6 packets a fake IPv4 route on purpose */
+	if (!dst || dst->flags & (DST_METADATA | DST_FAKE_RTABLE))
+		return;
+
+	if (skb->protocol == htons(ETH_P_IP))
+		family = AF_INET;
+	else if (skb->protocol == htons(ETH_P_IPV6))
+		family = AF_INET6;
+	else
+		return;
+
+	if (unlikely(dst->ops->family != family))
+		skb_dst_drop(skb);
+}
+
 static inline int skb_metadata_dst_cmp(const struct sk_buff *skb_a,
 				       const struct sk_buff *skb_b)
 {
diff --git a/net/bridge/br_netfilter_hooks.c b/net/bridge/br_netfilter_hooks.c
index e15355ff215a..30fa7b5c3e63 100644
--- a/net/bridge/br_netfilter_hooks.c
+++ b/net/bridge/br_netfilter_hooks.c
@@ -535,6 +535,7 @@ static unsigned int br_nf_pre_routing(void *priv,
 	nf_bridge->ipv4_daddr = ip_hdr(skb)->daddr;
 
 	skb->protocol = htons(ETH_P_IP);
+	skb_dst_drop_wrong_family(skb);
 	skb->transport_header = skb->network_header + ip_hdr(skb)->ihl * 4;
 
 	NF_HOOK(NFPROTO_IPV4, NF_INET_PRE_ROUTING, state->net, state->sk, skb,
diff --git a/net/bridge/br_netfilter_ipv6.c b/net/bridge/br_netfilter_ipv6.c
index d8548428929e..8fc9fa361462 100644
--- a/net/bridge/br_netfilter_ipv6.c
+++ b/net/bridge/br_netfilter_ipv6.c
@@ -28,6 +28,7 @@
 #include <linux/in_route.h>
 #include <linux/inetdevice.h>
 
+#include <net/dst_metadata.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
 #include <net/ip6_route.h>
@@ -178,6 +179,7 @@ unsigned int br_nf_pre_routing_ipv6(void *priv,
 	nf_bridge->ipv6_daddr = ipv6_hdr(skb)->daddr;
 
 	skb->protocol = htons(ETH_P_IPV6);
+	skb_dst_drop_wrong_family(skb);
 	skb->transport_header = skb->network_header + sizeof(struct ipv6hdr);
 
 	NF_HOOK(NFPROTO_IPV6, NF_INET_PRE_ROUTING, state->net, state->sk, skb,
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..1da38baaa92b 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5787,6 +5787,7 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 		__skb_push(skb, ETH_HLEN);
 		skb->pkt_type = PACKET_HOST;
 		skb->protocol = eth_type_trans(skb, skb->dev);
+		skb_dst_drop_wrong_family(skb);
 	}
 
 	/* Redirect/Tx gives L2 packet, code that will reuse skb must __skb_pull
@@ -6299,6 +6300,9 @@ another_round:
 
 	__this_cpu_inc(softnet_data.processed);
 
+	/* A device may have changed the type of a packet that has a route */
+	skb_dst_drop_wrong_family(skb);
+
 	if (static_branch_unlikely(&generic_xdp_needed_key)) {
 		int ret2;
 
diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3da6..4c5593175226 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2228,6 +2228,9 @@ static int __bpf_redirect_common(struct sk_buff *skb, struct net_device *dev,
 static int __bpf_redirect(struct sk_buff *skb, struct net_device *dev,
 			  u32 flags)
 {
+	/* An lwt_xmit program may have pushed a header of the other family */
+	skb_dst_drop_wrong_family(skb);
+
 	if (dev_is_mac_header_xmit(dev))
 		return __bpf_redirect_common(skb, dev, flags);
 	else
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..af2a361a4b2e 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -69,6 +69,7 @@
 
 #include <net/protocol.h>
 #include <net/dst.h>
+#include <net/dst_metadata.h>
 #include <net/sock.h>
 #include <net/checksum.h>
 #include <net/gro.h>
@@ -6855,6 +6856,7 @@ struct sk_buff *skb_vlan_untag(struct sk_buff *skb)
 
 	skb_pull_rcsum(skb, VLAN_HLEN);
 	vlan_set_encap_proto(skb, vhdr);
+	skb_dst_drop_wrong_family(skb);
 
 	skb = skb_reorder_vlan_header(skb);
 	if (unlikely(!skb))
@@ -6931,6 +6933,7 @@ int __skb_vlan_pop(struct sk_buff *skb, u16 *vlan_tci)
 	skb_postpull_rcsum(skb, skb->data + (2 * ETH_ALEN), VLAN_HLEN);
 
 	vlan_remove_tag(skb, vlan_tci);
+	skb_dst_drop_wrong_family(skb);
 
 	skb->mac_header += VLAN_HLEN;
 
@@ -7182,6 +7185,7 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 		skb_mod_eth_type(skb, hdr, next_proto);
 	}
 	skb->protocol = next_proto;
+	skb_dst_drop_wrong_family(skb);
 
 	/* Clear the inner state when the last label is gone or the recorded
 	 * inner header precedes the current network header. Point it at the
diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index bcb0246cab51..734abf59a90c 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -12,6 +12,7 @@
 #include <linux/skbuff.h>
 #include <linux/etherdevice.h>
 #include <linux/if_vlan.h>
+#include <net/dst_metadata.h>
 #include "hsr_main.h"
 #include "hsr_framereg.h"
 
@@ -172,6 +173,7 @@ static struct sk_buff *create_stripped_skb_hsr(struct sk_buff *skb_in,
 	memcpy(dst, src, copylen);
 
 	skb->protocol = eth_hdr(skb)->h_proto;
+	skb_dst_drop_wrong_family(skb);
 	return skb;
 }
 
@@ -260,6 +262,7 @@ static struct sk_buff *prp_fill_rct(struct sk_buff *skb,
 	trailer->sequence_nr = htons(frame->sequence_nr);
 	trailer->PRP_suffix = htons(ETH_P_PRP);
 	skb->protocol = eth_hdr(skb)->h_proto;
+	skb_dst_drop_wrong_family(skb);
 
 	return skb;
 }
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e6f5..3b3a36dbdb51 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -11,6 +11,7 @@
 #include <linux/if_vlan.h>
 #include <net/gre.h>
 #include <net/gso.h>
+#include <net/dst_metadata.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
 #include <net/ip6_route.h>
@@ -454,6 +455,7 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 			break;
 		}
 	}
+	skb_dst_drop_wrong_family(skb);
 
 	if (skb->protocol == htons(ETH_P_IP) ||
 	    skb->protocol == htons(ETH_P_IPV6))
diff --git a/net/nsh/nsh.c b/net/nsh/nsh.c
index dd4de50fc38c..c7b6b2cc329c 100644
--- a/net/nsh/nsh.c
+++ b/net/nsh/nsh.c
@@ -8,6 +8,7 @@
 #include <linux/module.h>
 #include <linux/netdevice.h>
 #include <linux/skbuff.h>
+#include <net/dst_metadata.h>
 #include <net/gso.h>
 #include <net/ip_tunnels.h>
 #include <net/nsh.h>
@@ -70,6 +71,7 @@ int nsh_pop(struct sk_buff *skb)
 	skb_reset_network_header(skb);
 	skb_reset_mac_len(skb);
 	skb->protocol = inner_proto;
+	skb_dst_drop_wrong_family(skb);
 
 	return 0;
 }
diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5fbeb0cca9dc..b2763f402ea9 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -970,6 +970,7 @@ static int key_extract(struct sk_buff *skb, struct sw_flow_key *key)
 			skb->protocol = key->eth.cvlan.tpid;
 		else
 			skb->protocol = key->eth.type;
+		skb_dst_drop_wrong_family(skb);
 
 		skb_reset_network_header(skb);
 		__skb_push(skb, skb->data - skb_mac_header(skb));
diff --git a/net/sched/act_ife.c b/net/sched/act_ife.c
index e04c59291b3a..97972de3c989 100644
--- a/net/sched/act_ife.c
+++ b/net/sched/act_ife.c
@@ -21,6 +21,7 @@
 #include <linux/rtnetlink.h>
 #include <linux/module.h>
 #include <linux/init.h>
+#include <net/dst_metadata.h>
 #include <net/net_namespace.h>
 #include <net/netlink.h>
 #include <net/pkt_sched.h>
@@ -770,6 +771,7 @@ static int tcf_ife_decode(struct sk_buff *skb, const struct tc_action *a,
 	}
 
 	skb->protocol = eth_type_trans(skb, skb->dev);
+	skb_dst_drop_wrong_family(skb);
 	skb_reset_network_header(skb);
 	if (!skb_at_tc_ingress(skb)) {
 		skb_push(skb, ETH_HLEN);
-- 
2.53.0

