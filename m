Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757310;
	b=Jgqb0j3qkMSEOu+AB+UrGq59aRLH2dvv8ViXZoxLSqi8c2Q0BDqlTi/2nyMA7CM6WIVQ
	 T9NUgMWhh0KYKfZ6ExKm5/TlAE3Xn6C+bES/ZrLoY3Ss1Eu0uakWjaseMhzQMZxvAL4+t
	 Fi8oAhge+F2a8KLFxkVApnPL4YLQLBk+LAGRd30h3pgspzT3kAPJooboNcMF/H8hpqFvR
	 PyeomikB42pNYVRiRFIArF9roun9qSrNacfQyAeF2Y03F1x0n1fGmPu5qxM6OOGCIhMA7
	 FzDOemmK8rbcO4FcOKKMVkFYr7UIlvNZHUFtKE0161PpVMIMAOtwntbPdwEtI1+v0FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q44p0RO+AEJuQqvnExFLL7qGjHSy6jQe4Q0zM90GJ9M=;
	b=rijSG4wxtSnQQH5ZUK2lGkwrW0kQ0TxLgT9JwSwe9hDeO/LQe/8MYdr/hcQhrSEcr4xh
	 FaMojmdg27QApHHhSH5JwCXvIL5tZHC8pqBg7Z3f8UC53womnpkcAb3r95tGBqaXURyug
	 xML6gTr3Olef/xphN9CInjz7tf6+GbzMqxD5q9pkLoKE+1aG7baG+pg2hQNirCNxsg0G8
	 9ESEnqSzBAz4yhKpOzf00Lr6hyH/y1d4fjkzUjfJ/Pbo3yCaph4QXKJAi4pBI45sqLY3R
	 czcEWRuRF2cLCnFiYl3GNmkN39okOUnDJSQF/CdBXftRBeFlN9kHSEEN+MRX8OR6MzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeYFeY2I;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A0D606A687
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 22:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A0D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeYFeY2I
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22973cad1so4249408b3a.2
        for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 14:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757309; x=1799362109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q44p0RO+AEJuQqvnExFLL7qGjHSy6jQe4Q0zM90GJ9M=;
        b=DeYFeY2IYnt5u0vFQLGVrNKIljozb5TkzfDPJq/lVPPnZVQ5z0kgbAm+Uy7US2xfOU
         AgReEZxHQ6q6bLdJ21notlBxcIz6pHFFxUeNik9GL9jOMydlCEynH9QrerpWsyIQ9sDz
         24ycu825UaGG8gZUbQZBWUbJ19ZPNMsLtfKiYQ3foYZ02l5hByXOtOqLRjsVnu8iNJbU
         i9qopvYMcVXaKdf/AFxgHDyXc8MLBfZCNYhI1qngR+9ILWGU60iY2X3JdZHJ1lK59KdF
         rtiYdIM6pcym5CL4Pf1L20G6LJXdPFV5IDm8d01IAxFQLgPt3/Un9DidReXZu0Xx8hfn
         sGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757309; x=1799362109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q44p0RO+AEJuQqvnExFLL7qGjHSy6jQe4Q0zM90GJ9M=;
        b=nfiTUPrhutCyUYjkb273OX4rQWFlmUorzkyR7KxHmxzST2J+mxypS+3EKToYlE3hwI
         OAOBRMecVT/0Y+C7TOrV+rmChBi3VApDbCEzX+KXma6RLPutUTSWAXNYWVVtx6puelS0
         aS0gcuMPMl+XsVWwmf3JcVpZi3x0pHxbkvqV+1T8R2BKoksgxCNLSXjtpOccp8OI5vh3
         Ux5K0jQgsd7jjgaelkST/Pvpseh0GmrF1r59AHKeP8veqB9tYXACpBJwfBrS8NLPT3U7
         qunpZRmX03yp+NlgzhSOxvhobAqMPoI8RrGrw7GqpmjxYgD+8N+0jpodHuutyHrbvfjq
         jK1Q==
X-Forwarded-Encrypted: i=1; AL+hErHDx0xKcYG5PsGQWBfmQZHJKG3TkL0YyGKcUukS5ECNbnoakM2qvJ18qMkHh7jItkfL+In2U4DT1GvJE2J1MYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjjqPW/7zzNgaoMjAVcvNQQoyCKkrAyJxHT6dDx1YKB6bZ6Fro
	AbKDENT80A1/eYjKWQgFOI4XVRWodGZyf860Mz1m4wxqIdQCuItUrrXG
X-Gm-Gg: AZFdTZdqSDU11Ib1vmpsahflmWG2SK/UvcvNo9ZgnBoznAL4BHtooqlKLNFByOXDSJ0
	amKRh8wtKuHeASWQs1tQJDzZ7HdiNMCarZbMgAL48QYMqsGk2TMmelTSTDgvGDNtloIATSFZmsc
	E/HpFD9i7NMpJhDXR/bORWyuE+AAwYOZo5Fr8Zwq7YB0qxZyGXmhg/Kv/IP15VoJZTW1ohjzzNj
	p0ujx5RUa2e1VU+stQGpN3qlpq8rXpb17Sc3rbCarzsxIouYEJdq7CXFrIoJTueD4dWIRtUJBLQ
	Dl+U153W03YHlsSaLkl45au9RQo+gI3RGBHdnyIlNQN0sY6GzBFBvdaYcd9oeu8PuLT1VDjVKAN
	E3FGfXT25jqAdhQxtDfuukTFsoJKQgucpaxNIJ6HNnXl66BoU26DC5zt6zmwq10I7TRnusvbhLZ
	a87oLnC+H1JCVnmFuzZ0QQK9xcdUNZhfKFZBhP4p7m0PODho/7yCAWq03UlLpTpD6WgkeziqqbM
	vTH4NVgLuAaLy9rZTyFoMMrRs4apTDbqb/G/yjqtBUsDz5nFZYh7HeFqzObHsoFMZ4rgM+hwP+t
	72H6lZsPWc1iyJCV7mmc75K+K8IGQSugxhE+R3XQQeMtRuYw8S5evWD9gTSl8HebHA==
X-Received: by 2002:a05:6a21:8201:b0:40a:59b6:1e5a with SMTP id adf61e73a8af0-430dd613ecbmr29610371637.31.1798757308835;
        Thu, 31 Dec 2026 14:48:28 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bfeae626sm2908933a12.23.2026.12.31.14.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:48:28 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Antonio Quartulli <antonio@openvpn.net>,
	Ralf Lici <ralf@mandelbit.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	ipsec@lists.linux.dev,
	bridge@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: apply the xmit recursion limit to devices with a qdisc
Date: Fri,  1 Jan 2027 07:48:18 +0900
Message-ID: <20261231224818.317-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

__dev_queue_xmit() limits how deep a packet can nest in virtual devices,
but it only checks and counts devices without a qdisc. A qdisc can also
call the driver on the same stack, from __dev_xmit_skb().

For upper and lower devices that is fine, MAX_NEST_DEV limits them to 8.
But some drivers and actions send the packet on to an unrelated device, by
route lookup or redirect, and another stack of devices can start there. An
unprivileged user can join such stacks in a user and network namespace,
until a single packet overflows a 16K stack:

  BUG: TASK stack guard page was hit at ffa0000000203fe8 (stack is ffa0000000204000..ffa0000000208000)
   ip_tunnel_xmit (include/linux/skbuff.h:1692 net/ipv4/ip_tunnel.c:800)
   __gre_xmit (net/ipv4/ip_gre.c:502)
   gre_tap_xmit (net/ipv4/ip_gre.c:844)
   dev_hard_start_xmit (include/linux/netdevice.h:5501 include/linux/netdevice.h:5510 net/core/dev.c:4078 net/core/dev.c:4094)
   sch_direct_xmit (net/sched/sch_generic.c:411)
   __dev_queue_xmit (net/core/dev.c:4433 net/core/dev.c:5072)
   vlan_dev_hard_start_xmit (include/linux/netdevice.h:3502 net/8021q/vlan_dev.c:162)
   dev_hard_start_xmit (include/linux/netdevice.h:5501 include/linux/netdevice.h:5510 net/core/dev.c:4078 net/core/dev.c:4094)
   sch_direct_xmit (net/sched/sch_generic.c:411)
   __dev_queue_xmit (net/core/dev.c:4500 net/core/dev.c:5072)
   ...
   iptunnel_xmit (net/ipv4/ip_tunnel_core.c:97)
   ...
  Kernel panic - not syncing: Fatal exception in interrupt

 - iptunnel_xmit() and ip6tunnel_xmit() have a limit since 6f1a9140ecda,
   but it does not see devices with a qdisc. Three VLANs with a pfifo qdisc
   on each gretap device are enough.
 - L2TP, VTI and xfrm interfaces, VRF devices, ipvlan in L3 mode, PPTP and
   OpenVPN over TCP have none. L2TPv3 Ethernet devices even have a qdisc by
   default: 16 of them overflow the stack, if the peer of each is routed
   over the next one.
 - act_mirred, nft fwd and Open vSwitch limit how often they redirect, but
   not how many devices there are in between. Three redirects between
   stacks of seven VLANs with a qdisc are too much for act_mirred.

Count what is missing in a second per-CPU counter, limit the sum, and check
it before the qdisc too:

 - Drivers called by sch_direct_xmit(), but only with dev->lltx. The
   drivers that send the packet on to an unrelated device have lltx, and it
   is deprecated for real hardware. So for a NIC, this only adds tests of
   dev->lltx, which HARD_TX_LOCK() reads anyway. Of the devices that an
   unprivileged user can stack, only vti6 does not have it. It sends like
   vti, so set lltx there too.
 - act_mirred, and the users of nf_recursion.h: nft fwd and dup in the
   netdev family, TCP resets from netfilter, and SYNPROXY. A redirect can
   also be in a filter of the qdisc of a NIC, so they check the limit
   themselves, next to their own limits.
 - IPsec. A policy on a device means one more IP output on the same stack.
   This also covers VTI and xfrm interfaces.
 - The IP output of L2TP and OpenVPN over TCP. They send through a socket,
   without iptunnel_xmit() or ip6tunnel_xmit(), which already count the IP
   output of the other tunnels.
 - Bridges in the receive path, as half a level each: a bridge takes about
   half as much stack there as a device with a qdisc. Up to four can nest,
   with VLANs in between, and again after each redirect at ingress. After
   three such redirects, VRF devices that follow overflow the stack. With
   PREEMPT_RT, even an ICMP error for the packet does, so check the limit
   there too.

bpf_redirect(), lwtunnel and segment routing already use the same check, so
they see the new counter too. dev_recursion_level() does not include it,
because it is also used for other things than a limit, and the limit of the
IP tunnels stays at 5. The limit for the sum is 8, like
XMIT_RECURSION_LIMIT. With KASAN it is 6 instead of 4, on a stack that is
twice as large: with 4, a mirror to a gretap device over a bridge and a
VLAN, as in the forwarding selftests, loses the packets.

A NIC with seven upper devices still works with a qdisc on each, also below
a VRF or a gretap device, or if it has to answer from softirq through four
nested bridges. But some setups that got through so far do not work any
more (without KASAN, with it a few more):

 - six nested gretap devices with their default qdisc. Without a qdisc,
   four are already too many
 - more than five L2TP, VTI or xfrm interfaces
 - one act_mirred redirect between two stacks of five VLANs with a qdisc
 - in the receive path, four nested bridges, and then eight VRF devices
   with a qdisc
 - three redirects at ingress between stacks of three or more nested
   bridges
 - answers with IPsec through four nested bridges, if the request came
   without
 - with a veth device in place of the NIC, a gretap device over seven VLANs
   with a qdisc, or answers through four nested bridges
 - SYNPROXY through four nested bridges, and TCP resets from netfilter, if
   br_netfilter does not send them back to the bridge port

Fixes: 745e20f1b626 ("net: add a recursion limit in xmit path")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v3:
 - Extend the check in __dev_queue_xmit() instead of the one in the IP tunnels,
   and count redirects, IPsec and bridges at ingress too. v2 said that only
   tunnels can lead to another stack of devices. That was wrong: the Sashiko
   review of v1 named L2TP, VTI, xfrm interfaces and act_mirred. I could
   reproduce these, and found the others
 - Count in sch_direct_xmit(), and only drivers with lltx
 - Leave the check of the IP tunnels as it is
 - Describe that in the changelog, decode the stack trace, and change the
   subject and the Fixes tag
 - Move the note about the AI assistant below the ---
v2: https://lore.kernel.org/netdev/20261229140131.731-1-sbfmt06@gmail.com/
 - Leave dev_recursion_level() alone and add a separate helper
 - Leave the limit at 5, and count in net_tx_action() too
v1: https://lore.kernel.org/netdev/20261228083536.578-1-sbfmt06@gmail.com/

A recursion check in the qdisc path was turned down in March, because of its
cost in the fast path, in favor of checks in the tunnels that look up a route
[1]. I tried that first. It took changes in 18 files, from L2TP to Open vSwitch,
each place that I missed stayed open, and mixes with bridges and redirects at
ingress still overflowed the stack. For a check in ipvlan, the answer in July
was to "fix the existing mechanism", and that "a workaround in every virtual
driver is not an option" [2].

So this version extends the existing check, but adds no counter to the path of
drivers without lltx, that is, nearly all real NICs. I looked for such drivers
that send the packet on from ndo_start_xmit(). Besides vti6 I only found teql,
of which there is one by default and only in the initial namespace, and some
that send to their lower device, like netvsc and virt_wifi.

I did not measure the speed. What a packet costs is a few more tests of
dev->lltx, the counter for virtual devices with a qdisc and for redirects, and
for IPsec the counter and disabling BHs around the last dst_output(), which can
run in process context.

The bridge only counts and checks packets that it passes up to the bridge device
itself, not those that it forwards. I tried it without: three redirects between
stacks of four bridges, and then VRF devices, overflow the stack. If the bridges
only count and don't check, PREEMPT_RT doesn't even need the VRF devices, an
ICMP error for the packet is enough.

This limits how many devices nest, not how much stack each of them needs, so I
can't promise that no mix overflows. In the worst one that I could build, the
packet comes through four nested bridges, VRF devices with a qdisc fragment it
again and again, and at the last device, nft dup in the ip family and an ICMP
error for the copy follow. That leaves 1.7K of the 16K stack with frame
pointers, and 1.3K with PREEMPT_RT. With KASAN, the mixes that I ran leave at
least 6.8K of 32K, and 6.2K with both.

6.18 needs small context changes in three of the files. I only compiled that.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64, also with KASAN and
PREEMPT_RT.

[1] https://lkml.iu.edu/2603.0/03799.html
[2] https://lkml.iu.edu/2607.1/08319.html

 drivers/net/ovpn/tcp.c               |  2 ++
 include/linux/netdevice.h            | 40 +++++++++++++++++++++++++---
 include/linux/netdevice_xmit.h       |  1 +
 include/net/ip_tunnels.h             |  2 +-
 include/net/netfilter/nf_recursion.h |  9 +++++--
 net/bridge/br_input.c                | 16 ++++++++++-
 net/core/dev.c                       |  3 +++
 net/ipv6/ip6_vti.c                   |  1 +
 net/l2tp/l2tp_core.c                 |  2 ++
 net/sched/act_mirred.c               |  5 +++-
 net/sched/sch_generic.c              |  5 ++++
 net/xfrm/xfrm_output.c               | 11 ++++++--
 12 files changed, 87 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
index f6a64e04d9a..cff629a21eb 100644
--- a/drivers/net/ovpn/tcp.c
+++ b/drivers/net/ovpn/tcp.c
@@ -404,6 +404,7 @@ void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
 		return;
 	}
 
+	dev_xmit_nest_inc();
 	if (sock_owned_by_user(sk)) {
 		/* flushed by ovpn_tcp_release() */
 		ovpn_tcp_enqueue(peer, skb);
@@ -416,6 +417,7 @@ void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
 	} else {
 		ovpn_tcp_send_sock_skb(peer, sk, skb);
 	}
+	dev_xmit_nest_dec();
 	spin_unlock(&sk->sk_lock.slock);
 }
 
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index fa95ce92fab..f549f4f5d09 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3710,10 +3710,15 @@ struct page_pool_bh {
 };
 DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
 
+/* XMIT_NEST_LIMIT is for the sum of recursion and nest in softnet_data.xmit. It
+ * is in half levels, because of bridges in the receive path.
+ */
 #ifdef CONFIG_KASAN
 #define XMIT_RECURSION_LIMIT	4
+#define XMIT_NEST_LIMIT		(2 * 6)
 #else
 #define XMIT_RECURSION_LIMIT	8
+#define XMIT_NEST_LIMIT		(2 * 8)
 #endif
 
 #ifndef CONFIG_PREEMPT_RT
@@ -3724,8 +3729,16 @@ static inline int dev_recursion_level(void)
 
 static inline bool dev_xmit_recursion(void)
 {
-	return unlikely(__this_cpu_read(softnet_data.xmit.recursion) >
-			XMIT_RECURSION_LIMIT);
+	unsigned int level = __this_cpu_read(softnet_data.xmit.recursion);
+
+	return unlikely(level > XMIT_RECURSION_LIMIT ||
+			2 * level + __this_cpu_read(softnet_data.xmit.nest) >
+			XMIT_NEST_LIMIT);
+}
+
+static inline void dev_xmit_nest_add(int half_levels)
+{
+	__this_cpu_add(softnet_data.xmit.nest, half_levels);
 }
 
 static inline void dev_xmit_recursion_inc(void)
@@ -3745,7 +3758,15 @@ static inline int dev_recursion_level(void)
 
 static inline bool dev_xmit_recursion(void)
 {
-	return unlikely(current->net_xmit.recursion > XMIT_RECURSION_LIMIT);
+	unsigned int level = current->net_xmit.recursion;
+
+	return unlikely(level > XMIT_RECURSION_LIMIT ||
+			2 * level + current->net_xmit.nest > XMIT_NEST_LIMIT);
+}
+
+static inline void dev_xmit_nest_add(int half_levels)
+{
+	current->net_xmit.nest += half_levels;
 }
 
 static inline void dev_xmit_recursion_inc(void)
@@ -3759,6 +3780,19 @@ static inline void dev_xmit_recursion_dec(void)
 }
 #endif
 
+/* For what else can nest on the stack, but is not in dev_recursion_level():
+ * drivers called from a qdisc, redirects, IPsec, and tunnels over a socket.
+ */
+static inline void dev_xmit_nest_inc(void)
+{
+	dev_xmit_nest_add(2);
+}
+
+static inline void dev_xmit_nest_dec(void)
+{
+	dev_xmit_nest_add(-2);
+}
+
 void __netif_schedule(struct Qdisc *q);
 void netif_schedule_queue(struct netdev_queue *txq);
 
diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a6101..3e70254eb0a 100644
--- a/include/linux/netdevice_xmit.h
+++ b/include/linux/netdevice_xmit.h
@@ -11,6 +11,7 @@ struct net_device;
 struct netdev_xmit {
 	u16 recursion;
 	u8  more;
+	u8  nest;
 #ifdef CONFIG_NET_EGRESS
 	u8  skip_txqueue;
 #endif
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 9881fcf57b6..6a62ecb444e 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -28,7 +28,7 @@
 #endif
 
 /* Recursion limit for tunnel xmit to detect routing loops.
- * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
+ * Unlike XMIT_RECURSION_LIMIT (8), which counts devices, tunnel
  * recursion involves route lookups and full IP output, consuming much
  * more stack per level, so a lower limit is needed.
  */
diff --git a/include/net/netfilter/nf_recursion.h b/include/net/netfilter/nf_recursion.h
index 1ac65f7793f..a29bab5bfa2 100644
--- a/include/net/netfilter/nf_recursion.h
+++ b/include/net/netfilter/nf_recursion.h
@@ -10,32 +10,37 @@
 static inline bool nf_dev_xmit_recursion(void)
 {
 	return unlikely(__this_cpu_read(softnet_data.xmit.nf_xmit_skb_recursion) >
-			NF_RECURSION_LIMIT);
+			NF_RECURSION_LIMIT) || dev_xmit_recursion();
 }
 
 static inline void nf_dev_xmit_recursion_inc(void)
 {
 	__this_cpu_inc(softnet_data.xmit.nf_xmit_skb_recursion);
+	dev_xmit_nest_inc();
 }
 
 static inline void nf_dev_xmit_recursion_dec(void)
 {
 	__this_cpu_dec(softnet_data.xmit.nf_xmit_skb_recursion);
+	dev_xmit_nest_dec();
 }
 #else
 static inline bool nf_dev_xmit_recursion(void)
 {
-	return unlikely(current->net_xmit.nf_xmit_skb_recursion > NF_RECURSION_LIMIT);
+	return unlikely(current->net_xmit.nf_xmit_skb_recursion > NF_RECURSION_LIMIT) ||
+	       dev_xmit_recursion();
 }
 
 static inline void nf_dev_xmit_recursion_inc(void)
 {
 	current->net_xmit.nf_xmit_skb_recursion++;
+	dev_xmit_nest_inc();
 }
 
 static inline void nf_dev_xmit_recursion_dec(void)
 {
 	current->net_xmit.nf_xmit_skb_recursion--;
+	dev_xmit_nest_dec();
 }
 #endif
 
diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index 74f8436dd90..d628bbae547 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -26,8 +26,22 @@
 static int
 br_netif_receive_skb(struct net *net, struct sock *sk, struct sk_buff *skb)
 {
+	int err;
+
 	br_drop_fake_rtable(skb);
-	return netif_receive_skb(skb);
+	/* A nested bridge takes about half as much stack as a device with a
+	 * qdisc.
+	 */
+	dev_xmit_nest_add(1);
+	if (dev_xmit_recursion()) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
+		err = NET_RX_DROP;
+	} else {
+		err = netif_receive_skb(skb);
+	}
+	dev_xmit_nest_add(-1);
+
+	return err;
 }
 
 static int br_pass_frame_up(struct sk_buff *skb, bool promisc)
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415e..3e2e9a723ce 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,6 +5069,9 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		if (dev->lltx && dev_xmit_recursion())
+			goto recursion_alert;
+
 		rc = __dev_xmit_skb(skb, q, dev, txq);
 		goto out;
 	}
diff --git a/net/ipv6/ip6_vti.c b/net/ipv6/ip6_vti.c
index c7902783915..4e77dd2b747 100644
--- a/net/ipv6/ip6_vti.c
+++ b/net/ipv6/ip6_vti.c
@@ -920,6 +920,7 @@ static void vti6_dev_setup(struct net_device *dev)
 	dev->max_mtu = IP_MAX_MTU - sizeof(struct ipv6hdr);
 	dev->flags |= IFF_NOARP;
 	dev->addr_len = sizeof(struct in6_addr);
+	dev->lltx = true;
 	netif_keep_dst(dev);
 	/* This perm addr will be used as interface identifier by IPv6 */
 	dev->addr_assign_type = NET_ADDR_RANDOM;
diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..a321c87a8af 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -1328,7 +1328,9 @@ static int l2tp_xmit_core(struct l2tp_session *session, struct sk_buff *skb, uns
 		break;
 	}
 
+	dev_xmit_nest_inc();
 	ret = l2tp_xmit_queue(tunnel, skb, &inet->cork.fl);
+	dev_xmit_nest_dec();
 
 out_unlock:
 	spin_unlock(&sk->sk_lock.slock);
diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 6b142e8b678..49936cb9bc7 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -239,6 +239,7 @@ tcf_mirred_forward(bool at_ingress, bool want_ingress, struct sk_buff *skb)
 {
 	int err;
 
+	dev_xmit_nest_inc();
 	if (!want_ingress) {
 		err = tcf_dev_queue_xmit(skb, dev_queue_xmit);
 	} else {
@@ -248,6 +249,7 @@ tcf_mirred_forward(bool at_ingress, bool want_ingress, struct sk_buff *skb)
 		else
 			err = netif_receive_skb(skb);
 	}
+	dev_xmit_nest_dec();
 
 	return err;
 }
@@ -454,7 +456,8 @@ TC_INDIRECT_SCOPE int tcf_mirred_act(struct sk_buff *skb,
 	xmit = this_cpu_ptr(&softnet_data.xmit);
 #endif
 	if (unlikely(xmit->sched_mirred_nest >= MIRRED_NEST_LIMIT ||
-		     skb->tc_depth >= MIRRED_DEFER_LIMIT)) {
+		     skb->tc_depth >= MIRRED_DEFER_LIMIT ||
+		     dev_xmit_recursion())) {
 		net_warn_ratelimited("Packet exceeded mirred recursion limit on dev %s\n",
 				     netdev_name(skb->dev));
 		return TC_ACT_SHOT;
diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index b9442dff018..0639504476d 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -406,6 +406,9 @@ bool sch_direct_xmit(struct sk_buff *skb, struct Qdisc *q,
 #endif
 
 	if (likely(skb)) {
+		/* The driver may send the packet on, on this stack */
+		if (dev->lltx)
+			dev_xmit_nest_inc();
 		HARD_TX_LOCK(dev, txq, smp_processor_id());
 		if (!netif_xmit_frozen_or_stopped(txq))
 			skb = dev_hard_start_xmit(skb, dev, txq, &ret);
@@ -413,6 +416,8 @@ bool sch_direct_xmit(struct sk_buff *skb, struct Qdisc *q,
 			qdisc_maybe_clear_missed(q, txq);
 
 		HARD_TX_UNLOCK(dev, txq);
+		if (dev->lltx)
+			dev_xmit_nest_dec();
 	} else {
 		if (root_lock)
 			spin_lock(root_lock);
diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 63886ceb55b..71c1e004860 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -605,8 +605,15 @@ int xfrm_output_resume(struct sock *sk, struct sk_buff *skb, int err)
 		if (unlikely(err != 1))
 			goto out;
 
-		if (!skb_dst(skb)->xfrm)
-			return dst_output(net, sk, skb);
+		if (!skb_dst(skb)->xfrm) {
+			/* This is one more IP output on the same stack */
+			local_bh_disable();
+			dev_xmit_nest_inc();
+			err = dst_output(net, sk, skb);
+			dev_xmit_nest_dec();
+			local_bh_enable();
+			return err;
+		}
 
 		err = nf_hook(skb_dst(skb)->ops->family,
 			      NF_INET_POST_ROUTING, net, sk, skb,
-- 
2.43.0

