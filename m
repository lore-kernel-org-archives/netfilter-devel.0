Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634513;
	b=w4owoP6spP0n45uAkaDtRaLVMj8O+ZOx6HdUSa0RItHzVK1zQsGJTyP0lw+le7fi015Q
	 7sELwnYtgqtkJnue8LVD1i8VQN3ZLDijQFZP6vbBm6lyuuyRDrL1MFK//Zz8Fv5mI90vt
	 K87h0BpPoTEFiDneTsm8mgA/L0TAsHYPoHN59OQ+GrzpElCrhrSveRlFkjAp4es2klknH
	 ccTlmXu20bSvpSFY8nj5VweqF8QJVBKQYBaCFYp/k+SmQYUFfb7Q3MLGwL2Vl9gk9TdIs
	 qAmiCJwEYprd5rIkvvBXI1rwKGEPt1Zo1WErTt1s/iT7deD2LJrSLGzP+LsrWXD0o4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=;
	b=qq3CV/GVnXx+u9Jdws7qEAgx4NxIpshVKGUnoQGjKA+yToqfmuapfkcinPq64Xq0tBLc
	 +Mg3gSmQtQO36KIKfGQw4aVsYz+Kl+VKlsNYzBscp/CGNR0Kvsio8F3o09ZPBZRmmpznT
	 QJrnMPLY1yDBTFIBfS1OF7XQqfzyrTVsMpQ49VybKO14vpNvTG1CC7OkcmtjivX6fPCRd
	 3IDul51RMZzFO1tU5ltNqHdqALCKHwVoBazRnEKpbRZnxOAhS3FCZb5TLE/TMXQ3H34YI
	 R0R5sFQ5mqPaI6qA7qBg1ZkQAxfTIwyNS3HzHqYNeHGJAab7ume52BiJjRynq43csuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioA2EyYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtqsLcvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D696E606A322
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D696E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioA2EyYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtqsLcvG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jt4T2839545
	for <netfilter-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:08:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=; b=ioA2EyYJDG+nk4hB
	W/80S17W8NhNdS6vRKzvcGXtC4ceRPo6sL7CR5yD0ODgfu2hEXuMCI3wUOL9wqG0
	GPRCdBjJdEJF9yvysqwOzkdq47tNBvPcaDRjZSC+2qcSb/f3IWNKC5a+erPwyvbo
	5PWpx7C1a/umhPp1ypXO5iCeGBqzAq4jySxlio4mGJmHZgH3Dh/kUXGsLGYy62kx
	OYK8Dihfg/5OdoZR2byqND5vkQsob9AKWp2M43YDSfSDZpE6OePdZf28csmp3TXl
	4EqCWXqOiYsxxX5LdL0TX1Eu3oTyCTF7RxylW/F0IVXptvco/lReOX1zt7ni86hj
	zAz0/g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56kgr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:08:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so37896321cf.0
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634511; x=1797239311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=;
        b=JtqsLcvGxvZUOek5HbBKwnUXXaIS7pzEZo1k8cyzS+cbzXi1VIMmF0NopbTUcHw8gr
         HYznGpGj3T0KsGKjobN1NPHFvTEDjOHYrGnyPEATHpQkUAfKnQA4EmwMLw+3QM1q/N1l
         6q6YoC2XOAfcQWFcd0Vk0wycmsRj12J1T1TWEsRZEIQC5gSV2QxeYwYGC3HnPkXOizSY
         /VTLI+b5iBEYroMefwL2wCMNJdqQHqEEMxN26KM1FNuiBrJx2WRm/a9mRcl92tNrO3Kx
         LGv3/F9/j2YPZeLHxR4b6Or60CoPtQ9hrGOveshRkuHAphMSbFvU8FG3oMhlkMeFTqM+
         VswA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634511; x=1797239311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=;
        b=fw5+4/pK6ANF8+2EzjNFFVGMqv0r9mXqEkbMoIiH9kx6dyE927xTmTPZa6AhaNrneQ
         fR8EEkETWixXpqV43oVSMfa93swblOUNCKi9uAHRbU4bZ1njtz6uX7eWnyS5xK2psFaf
         PKP9LXabWkaEkd9KWKqyiq7eoGKSqqmDYEJAWJxRwmwSrv+xzlcZH53EUfAkuMwKuDm7
         5Df51ANFIcSl337yvRsMNFzMHed62bvIx/iPjtD7lF7hDgdGWbLfLVVOuV7O+Exz3dMC
         UNLYPVdUa+6gVq4wGraufj/lc2wbYxdDtv8DoYbT+/csSgPGDfszEwQztmPQEfs6HoGO
         nU6w==
X-Gm-Message-State: APuU4Z9EfeSg84GlKXXJqPVcb4wj9GzKaqm8dCBMEUj3x4/6mcWZJNZz
	wOriubPTYh/o5iFHv8dpNn/SGbRshz7mH+sPYzqno/a/dPh7V7qRpdIC0OCZZWODvnQ1fpzGFBj
	pC3uDNwMRlySYygxkRTBwgO8eVAX1D0KKinVXbjZmxXJoVsFV0BRx+ENPZ+XTm9iYDHDEmn2ZiK
	Bgsa4=
X-Gm-Gg: AZFdTZfc41+ubkr9ua/9lCOk+98l2ixvsYvWbnVnULw/dF/G1nKLPLAhtTLRMbc9mEO
	K9e9hPgViXvh/EoYYP/QzFN/Cs/0zagKiO/0NV4pPRulm5NQMMZJrMH2Z7yLY3uq96qTIrTOeOX
	yiMGqrv8/STjtjGmYc0xWDJzc5OdTRRpxnuCsUOjk7hKWwkutzMiLwts71sdzJJ7n43NTXiZgep
	1zt1M88xsZFtAVnR35LyUZHY9arB7V2Cw/v38PGnL73ZIXnVtajBHTV8hI+z+EWzKKa9YXi/mEZ
	4YQLGVCO/nJ0ec+xhyUwEcz3OyHJC+e+/fVIpT1eI05al16xwGb4L9r98ggvFXwGRPfBNm9hutJ
	s14gyjIX4vXTNp0U9Qs+lZnvbtoTNxd5JAc6n1GT17lZWb/i22kQEupfQKEoe1/A=
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1396077685a.5.1796634511041;
        Mon, 07 Dec 2026 01:08:31 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1396075085a.5.1796634510391;
        Mon, 07 Dec 2026 01:08:30 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm258561105e9.0.2026.12.07.01.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:29 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:12 +0100
Subject: [PATCH nf-next v4 3/8] net: ip6_tunnel: add IPv4 over IPv6
 flowtable tunnel offload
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-3-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6wrABUO+UmhC
 LTPF/9oZEDMM+4gBx3bzmGLtlWCkZdeLjVf4k1gtxZwGes591/SeRzBak5KdHTvCbDgTnY7XznG
 JOqR8lxCPpKeo3jwR1mBkIFgARZxIC4=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167790 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=j_WIp6COnZI3mYKyEBAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 31pwd9HSZKXHw60ye1L06zbhg3zwhOyF
X-Proofpoint-ORIG-GUID: 31pwd9HSZKXHw60ye1L06zbhg3zwhOyF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX8PeEX/thKuIk
 Gut3/XsvUMgzs0hucGRtTp87OcU2fXpiGwCERyg1IjdNskOfOWgvnUaNKfOxkMkZ3RsYsBcv60L
 kR19Zgw7ZAvM0/64qInbb8VW8pQG+EOQA2EwdFo0AsqyqHFU+dlLZC8uoyleZBIwrRygacY5MIW
 6oV/RbWTpiw6uigIXWGXIGwleAPgvx+WcVRv1ML1B/u7yMqDcuxnf7YZ2Bbf4zEpQfP+ewZsK4D
 c7qwguw250FeiS7UjG/oNFGPb9MEqB2qqOnLFvwfYoyjy0jkAKRRWmM0azni/ZLyvG6cuh/amb4
 xFQ0PSk1H/pfUomM3GSHLJ5h3kdurewVPWwCtL8FRxFfqA+XeGpMlPhI8lZt8D0+B/fkr0UzE5A
 c2YhO6GI77B/L33QwY085RWcPZ2uE9WTlx9cZVl2609SRSFihqUixa0xDyyMDy4tKdf/DsuejDa
 fjuYbxzpKiu/o7i52dA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Allow ip6_tnl_fill_forward_path() to set the inner protocol for IPv4
packets (IPPROTO_IPIP) in addition to IPv6 (IPPROTO_IPV6), so that the
flowtable can offload IPv4-in-IPv6 tunnels.

Return -EOPNOTSUPP for any other ethertype, and when the tunnel is
configured for a specific inner protocol (t->parms.proto) that does not
match the inner packet protocol, so the fast path does not bypass the
check enforced by ipxip6_tnl_xmit() and ipxip6_rcv().

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/ipv6/ip6_tunnel.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 64a184bca467..920eb231945a 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1840,13 +1840,11 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 				     struct net_device_path *path)
 {
 	struct ip6_tnl *t = netdev_priv(ctx->dev);
+	u8 tproto = READ_ONCE(t->parms.proto);
 	struct dst_entry *dst;
 	struct flowi6 fl6;
 	int err;
 
-	if (ctx->ether_type != cpu_to_be16(ETH_P_IPV6))
-		return -EOPNOTSUPP;
-
 	if (t->parms.flags & (IP6_TNL_F_USE_ORIG_TCLASS |
 			      IP6_TNL_F_USE_ORIG_FLOWLABEL |
 			      IP6_TNL_F_USE_ORIG_FWMARK))
@@ -1858,6 +1856,20 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 	if (!(t->parms.flags & IP6_TNL_F_IGN_ENCAP_LIMIT))
 		return -EOPNOTSUPP;
 
+	switch (ctx->ether_type) {
+	case cpu_to_be16(ETH_P_IP):
+		path->tun.inner_proto = IPPROTO_IPIP;
+		break;
+	case cpu_to_be16(ETH_P_IPV6):
+		path->tun.inner_proto = IPPROTO_IPV6;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	if (tproto && tproto != path->tun.inner_proto)
+		return -EOPNOTSUPP;
+
 	memcpy(&fl6, &t->fl.u.ip6, sizeof(fl6));
 	fl6.flowi6_mark = t->parms.fwmark;
 	fl6.flowi6_proto = 0;
@@ -1867,7 +1879,6 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 		path->type = DEV_PATH_TUN;
 		path->tun.src_v6 = fl6.saddr;
 		path->tun.dst_v6 = fl6.daddr;
-		path->tun.inner_proto = IPPROTO_IPV6;
 		path->tun.encap_proto = AF_INET6;
 		path->tun.dst = dst;
 		path->dev = ctx->dev;

-- 
2.56.1

