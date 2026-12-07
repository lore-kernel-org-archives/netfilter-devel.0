Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634516;
	b=CN/qEsp7sZKHO7F5nh1/B9XisAHzCdJFCtZU4aubIrCG/PBnlabLiIsQ8nTORB7blWH+
	 doHNMAgBezzdso4ykDA4APhuHGu1KG8oExPRwFAujaOQcTw/frgTUzD/VjsjojTbqrz1G
	 /5VfNoaByGemhibQQW4MRVQLww+NXGAVKki9XT9hGrNB4x3aSj2TE3fFVD2zxeQtUqWQ0
	 PFGcimOOK3AVs1iBaQw6rO+Zeo50HRGDOun8opl0Uqreb5W9SqM3rXbSRfwUOgfc47YH2
	 zCpCMYWCzuRnf4V0+ZcYfryGpgsDQ7Dejn7wpDHiZp97sy/XaDbx6Bxdz/XfrykgeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=;
	b=PKAedZ2iuxPCchekdP8KvEn/oeXZymJDn4NdxkTHTvM1rBKX1ggmMHjZ567+hVYYlEW/
	 Mp6QcMOFVjUFPElULbyP/1wgnbx4wHHvusimYCIQnA8LGul+xaiBH5MZHi4bnUuJwJObu
	 8Rw9/VPd71fm5Urcz0TRqTfBMikRXmRtyDr/IlusTJmk+S45SXaJbjo8faJ5IqHUEf673
	 jiRc3kbp/6m00qJXGOZna76tB210kn2Y4KWsaR724EbTsdywVcH9mvIpoUoPaFbgsM4EW
	 u6LkcPQIiSwdkLgkQEq879ykTI+mlN8/dbjxbkvMcHhjo8KKZjCwpN48Bdgo0ve6ZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRWelxHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKlOSbQW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F85F606A69A
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F85F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRWelxHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKlOSbQW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791Vn04066938
	for <netfilter-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=; b=jRWelxHka5Fi0i/i
	ZiT+hgJOa4fUNAKBlDJEzArPHxqbollhMe+5279LNPGcPYuhlrkWSXpq2UzxZfuH
	318DG3AruYBQig/of1Zo/txlzzdrSKAl5xXZYDiCANJ0PhLwUTu3zA2LEXQlJwhx
	hAN3wqpKEB/LVmUHqARi1OWaJj4wQ36pGiJt4oCJj77UAnXrfB049JtVRVyjRPxJ
	RHzou/PLdE7buxRnOCXbBu8nHmI5K3FRP6ulU1DmtYYBlTBpvVyjeoqKjLnpk49g
	qhDXUN/Bp4DWL+pBshEVlPacikKCSwui6KSJ3XvSxApI8+tyj21pBDzxu538pVMK
	AdTcAw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g117-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:08:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3bf3so460349985a.0
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634514; x=1797239314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=;
        b=WKlOSbQWssol/qUN2MtHk/8yBZjZnfeUV9WfZodhcpAd92tX1gHIQ+r9qL6PY0g410
         ZqVS0p6c152XikTKM1sxRZc+f8LYZCfROw9rGRR2FeHZ8PIKWvkVz9Ydk/qEY4nybpCs
         yjVB0LlNL03TP8RgMcjYVm1095W8oIEvdXfPZf6+o1lsiaD8IxibHT+ycn7g4+nCLngv
         RO9/pTUe67M8WSWc/jwANv7eqYQY6hKMuPjOhcImJ/jQhvwpZQxYsgCax3sQW9BDNK19
         8qYhR0iPl+5d7WF9nXo18DhOAHhjER95/VH8EnKZHeYv/htpk4O7LFe6pXL/ADdEMg3m
         A/tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634514; x=1797239314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=;
        b=I/AxOZtrRxYLLBmZkXmuO/WWOMlOiZB108MOQUkyXPO387DSvSWJiiXFCVepsBKkyC
         g/+m1OkD+qy/ie9Xa/LycAXQpPJ29Bj2G7t3FIsSixJK/kJfxHc0G8LUEUx5WoXmxFhU
         JypvsJK0PkN2DuoVTeY4HMeQ5ykmEzCYzIZvkzoy3DranYhBHxTMfNCduFS33Cw9D0j5
         /HQi0lCo3RUHpulNrK1WrHOzoM3pcuz/AlTfVrOD4e8AY37gkgmiyU7sCB/uCrS0SORZ
         TM5y2vwiSxNWaH0h8s2DrUnF5xWQSemoQrtQIfG0rp27TQl8VVWbXef8q8qq+VYrfCXz
         u+Lg==
X-Gm-Message-State: APuU4Z/AMcK3CUes/chCP//Hg2wdwYXL5lXMU/nD1ccKzt6jIEYfjnaq
	cOghbos2fIqgoKibHn6Rl2tVOa4U7virgjneSN59sYX1Jb9LrVWMZEp9GQtU+PrkJd2JGji+ZQJ
	6KRpyktarRrciS+f/BEXiBkhyJYYAwFBTm+MYA4GAtfvitrPtVIt0NjxpwXU5J8ZlKQqt4esopr
	/5baI=
X-Gm-Gg: AZFdTZcKaGFFCcwmvPA/fH8p6FGawv8Ag0tGMUoaYyc9NhLEIgt7TVRaI1hgQih1NKE
	m+gj07rpkIKfp7gF69F/zfbiXut29gsGBu84TbnsI/6GxKbiSASKgu9CuFV71BuwTiMa/8hyihy
	2cTjL7wyQ2pWDCK0nj6OHHjdYNanuEireju97U0x0R2QwTMfCfIjP4wDPosneO4VScQIAgVFt3E
	oVygePR3WywJLm/eAE8Goq+ckPeq+Ay4RrOLg/iKvWPi8u5erdjgPfnJpPUGP0LBasFdlz+Dpcr
	SEuRtgobcY6vpO+JJ3TQiTe/ObGjpgMQZrKD+KYLr7ZNd7Zx6+YqRRDotUGWv3W4d8J3nDBKORk
	rCWzP1DaGA/71IqFTx3nBg0kaBlF74SXugFm4darlbZ9j8v8SCpcEW7Q06XugvG4=
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1510256485a.32.1796634514158;
        Mon, 07 Dec 2026 01:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1510253585a.32.1796634513567;
        Mon, 07 Dec 2026 01:08:33 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm278431705e9.5.2026.12.07.01.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:32 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:14 +0100
Subject: [PATCH nf-next v4 5/8] net: netfilter: add IPv4 over IPv6 tunnel
 flowtable acceleration
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-5-7c5cfc0eb94d@oss.qualcomm.com>
References: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
In-Reply-To: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
        Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Shuah Khan <shuah@kernel.org>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXxIW26XfcMkCK
 9wZnizFm4RNOTRHutI2RKiVadEP5r1GkEFGUwdTicDLGkZNYRd7VNq/ox5gzVyYxt5bWo43lVZo
 zWV1S8E3L7/qul5bxpqlVac7EGfwXfM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX3XCImI5CjNjM
 Qbkm21n8t5T68Upj5sqBpfZV1fkxbzVUhNcfGOlyYHs9AqoLWgqZjA6u1BlpfI7uu8tXyDnS6oa
 o7GOKC9g+CQuTzj9GGTM1zulz2uo1Bp2j7O5vm4zkOFshsSLUU3eGlzRnxIPUMUiBtlCIr7NCcV
 fAcOZFkEIm6XCIBG5JKTKH2UDUlfMXmGSaEIP80bAn1NXS2j8/C64UwX5oP1wbqFYev1o5Gbtjz
 5FxDeA4dpEYkR13hFiPBLFLl8tODDDQnms1Xc+sW8b7Aq8ZWemecOKeo8fj2D4xDzFxAAn3iHVc
 Egnywc2Ke08DWzNlos6dcUEHD0eFO4iKRF3BhaYnn86FwDndvmEh0ccWNE6qJCLsxysVMHtVjZY
 W4l7GwQjai3oGn3XNz9T6dVYUPK/JPQZwgIURqFxDo7a0BhoOtHFCvcbO5XaccFvQ51r1W1Wkmn
 JpMfEWmo3y5U1i98O6A==
X-Proofpoint-GUID: wzggB-_MWPBL4HT-oQMaDxAI_dP71xU0
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b167793 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=D7r3e7iHu4DLkCbRepYA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: wzggB-_MWPBL4HT-oQMaDxAI_dP71xU0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Introduce sw flowtable acceleration for the TX/RX paths of
IPv4 over IPv6 tunnels, relying on the netfilter flowtable
infrastructure.
The feature can be tested with a forwarding scenario between two
NICs (eth0 and eth1), where an IPv4 over IPv6 tunnel is used to
reach a remote site via eth1 as the underlay device:

    ETH0 -- TUN0 <==> ETH1 -- [IP network] -- TUN1 (2001:db8:2::2)

[IP configuration]

6: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:00:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet 192.168.0.2/24 scope global eth0
       valid_lft forever preferred_lft forever
7: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:11:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet6 2001:db8:2::1/64 scope global nodad
       valid_lft forever preferred_lft forever
8: tun0@NONE: <POINTOPOINT,NOARP,UP,LOWER_UP> mtu 1480 qdisc noqueue state UNKNOWN group default qlen 1000
    link/tunnel6 2001:db8:2::1 peer 2001:db8:2::2 permaddr ce9c:2940:7dcc::
    inet 192.168.100.1/24 scope global tun0
       valid_lft forever preferred_lft forever

$ ip route show
default via 192.168.100.2 dev tun0
192.168.0.0/24 dev eth0 proto kernel scope link src 192.168.0.2
192.168.100.0/24 dev tun0 proto kernel scope link src 192.168.100.1

$ ip -6 route show
2001:db8:2::/64 dev eth1 proto kernel metric 256 pref medium

$ nft list ruleset
table inet filter {
    flowtable ft {
        hook ingress priority filter
        devices = { eth0, eth1 }
    }

    chain forward {
        type filter hook forward priority filter; policy accept;
        meta l4proto { tcp, udp } flow add @ft
    }
}

When reproducing this scenario using veth interfaces, the following
results were observed:

- TCP stream received from IPv4 over IPv6 tunnel:
  - net-next (baseline):                ~126 Gbps
  - net-next + IP4IP6 flowtable support: ~138 Gbps

- TCP stream transmitted to IPv4 over IPv6 tunnel:
  - net-next (baseline):                ~127 Gbps
  - net-next + IP4IP6 flowtable support: ~140 Gbps

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 90 +++++++++++++++++++++++++++++++++-------
 1 file changed, 76 insertions(+), 14 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 98c1ec3f8f6d..50d8c95063d8 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -856,7 +856,8 @@ static unsigned int nf_flow_queue_xmit(struct net *net, struct sk_buff *skb,
 	return NF_STOLEN;
 }
 
-static int nf_flow_queue_xmit4(struct sk_buff *skb,
+static int nf_flow_queue_xmit4(struct nf_flowtable_ctx *ctx,
+			       struct sk_buff *skb,
 			       struct flow_offload_tuple_rhash *tuplehash,
 			       const struct nf_hook_state *state)
 {
@@ -869,6 +870,16 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 	struct rtable *rt;
 
 	if (unlikely(tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_XFRM)) {
+		if (tuplehash->tuple.l3proto == AF_INET6) {
+			struct rt6_info *rt6;
+
+			rt6 = dst_rt6_info(tuplehash->tuple.dst_cache);
+			memset(skb->cb, 0, sizeof(struct inet6_skb_parm));
+			IP6CB(skb)->iif = skb->dev->ifindex;
+			IP6CB(skb)->flags = IP6SKB_FORWARDED;
+			return nf_flow_xmit_xfrm(skb, state, &rt6->dst);
+		}
+
 		rt = dst_rtable(tuplehash->tuple.dst_cache);
 		memset(skb->cb, 0, sizeof(struct inet_skb_parm));
 		IPCB(skb)->iif = skb->dev->ifindex;
@@ -886,22 +897,38 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 		return NF_DROP;
 
 	switch (tuplehash->tuple.xmit_type) {
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rtable(tuplehash->tuple.dst_cache);
+	case FLOW_OFFLOAD_XMIT_NEIGH: {
+		struct dst_entry *dst;
+
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
-		neigh = ip_neigh_gw4(rt->dst.dev, rt_nexthop(rt, ip_addr->ip));
+		if (other_tuple->tun.encap_proto ?
+		    other_tuple->tun.encap_proto == AF_INET6 :
+		    ctx->tun.inner_proto == IPPROTO_IPV6) {
+			struct rt6_info *rt6;
+
+			rt6 = dst_rt6_info(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw6(rt6->dst.dev,
+					     rt6_nexthop(rt6, &ip_addr->in6));
+			dst = &rt6->dst;
+		} else {
+			rt = dst_rtable(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw4(rt->dst.dev,
+					     rt_nexthop(rt, ip_addr->ip));
+			dst = &rt->dst;
+		}
 		if (IS_ERR(neigh)) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
 		xmit.dest = neigh->ha;
 		skb_dst_drop(skb);
-		skb_dst_set_noref(skb, &rt->dst);
+		skb_dst_set_noref(skb, dst);
 		break;
+	}
 	case FLOW_OFFLOAD_XMIT_DIRECT:
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
@@ -948,7 +975,7 @@ nf_flow_offload_ip_hook(void *priv, struct sk_buff *skb,
 	else if (ret == 0)
 		return NF_ACCEPT;
 
-	return nf_flow_queue_xmit4(skb, tuplehash, state);
+	return nf_flow_queue_xmit4(&ctx, skb, tuplehash, state);
 }
 EXPORT_SYMBOL_GPL(nf_flow_offload_ip_hook);
 
@@ -1175,13 +1202,18 @@ nf_flow_offload_ipv6_lookup(struct nf_flowtable_ctx *ctx,
 {
 	struct flow_offload_tuple tuple = {};
 
-	if (nf_flow_tuple_ipv6(ctx, skb, &tuple) < 0)
+	if (ctx->tun.inner_proto == IPPROTO_IPIP) {
+		if (nf_flow_tuple_ip(ctx, skb, &tuple) < 0)
+			return NULL;
+	} else if (nf_flow_tuple_ipv6(ctx, skb, &tuple) < 0) {
 		return NULL;
+	}
 
 	return flow_offload_lookup(flow_table, &tuple);
 }
 
-static int nf_flow_queue_xmit6(struct sk_buff *skb,
+static int nf_flow_queue_xmit6(struct nf_flowtable_ctx *ctx,
+			       struct sk_buff *skb,
 			       struct flow_offload_tuple_rhash *tuplehash,
 			       const struct nf_hook_state *state)
 {
@@ -1194,6 +1226,16 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 	struct rt6_info *rt;
 
 	if (unlikely(tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_XFRM)) {
+		if (tuplehash->tuple.l3proto == AF_INET) {
+			struct rtable *rt4;
+
+			rt4 = dst_rtable(tuplehash->tuple.dst_cache);
+			memset(skb->cb, 0, sizeof(struct inet_skb_parm));
+			IPCB(skb)->iif = skb->dev->ifindex;
+			IPCB(skb)->flags = IPSKB_FORWARDED;
+			return nf_flow_xmit_xfrm(skb, state, &rt4->dst);
+		}
+
 		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
 		memset(skb->cb, 0, sizeof(struct inet6_skb_parm));
 		IP6CB(skb)->iif = skb->dev->ifindex;
@@ -1211,22 +1253,38 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 		return NF_DROP;
 
 	switch (tuplehash->tuple.xmit_type) {
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
+	case FLOW_OFFLOAD_XMIT_NEIGH: {
+		struct dst_entry *dst;
+
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
-		neigh = ip_neigh_gw6(rt->dst.dev, rt6_nexthop(rt, &ip_addr->in6));
+		if (other_tuple->tun.encap_proto ?
+		    other_tuple->tun.encap_proto == AF_INET :
+		    ctx->tun.inner_proto == IPPROTO_IPIP) {
+			struct rtable *rt4;
+
+			rt4 = dst_rtable(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw4(rt4->dst.dev,
+					     rt_nexthop(rt4, ip_addr->ip));
+			dst = &rt4->dst;
+		} else {
+			rt = dst_rt6_info(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw6(rt->dst.dev,
+					     rt6_nexthop(rt, &ip_addr->in6));
+			dst = &rt->dst;
+		}
 		if (IS_ERR(neigh)) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
 		xmit.dest = neigh->ha;
 		skb_dst_drop(skb);
-		skb_dst_set_noref(skb, &rt->dst);
+		skb_dst_set_noref(skb, dst);
 		break;
+	}
 	case FLOW_OFFLOAD_XMIT_DIRECT:
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
@@ -1267,12 +1325,16 @@ nf_flow_offload_ipv6_hook(void *priv, struct sk_buff *skb,
 	if (!tuplehash)
 		return NF_ACCEPT;
 
-	ret = nf_flow_offload_ipv6_forward(&ctx, flow_table, tuplehash, skb);
+	if (ctx.tun.inner_proto == IPPROTO_IPIP)
+		ret = nf_flow_offload_forward(&ctx, flow_table, tuplehash, skb);
+	else
+		ret = nf_flow_offload_ipv6_forward(&ctx, flow_table, tuplehash,
+						   skb);
 	if (ret < 0)
 		return NF_DROP;
 	else if (ret == 0)
 		return NF_ACCEPT;
 
-	return nf_flow_queue_xmit6(skb, tuplehash, state);
+	return nf_flow_queue_xmit6(&ctx, skb, tuplehash, state);
 }
 EXPORT_SYMBOL_GPL(nf_flow_offload_ipv6_hook);

-- 
2.56.1

