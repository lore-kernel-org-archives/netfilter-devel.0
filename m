Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634512;
	b=09G96lmsgjf+g1TIkSAPkY3o7qmPwwXdzGMD1p4wvfHKpZ9LqwNu7h0y7YD2syPccTrO
	 MeXYxApvphSLt6hCwzfp3oqh73eVAJTTRERz6hs/iw6FLkrr4lOmw9+X4PojidCzWh4yS
	 KiI8KDY1ZPsyXjI8Sy9XIx/pxt/6UwwVGXgtP82gs17+4KZtUzIqMv2y1jDznooonkClV
	 uGWIuPuJbOtJHHwjtTlU/JzhnADC5dW/PCDV7n8ewzmwYGnxye1SToSibdls8lPyxhhpW
	 7lk9LunI7d6+5VxFHhyb7+1DlNpDiF+ocTLGWeGt7TYFte3O0Bhk9aqRzDVe5Ne5PnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
	b=v1296G8QckaZkuCSQhwPfhzx6UzZxZoG2P8XhvKBGh0lXAeKq2vtryDB8VLAziIxIeqw
	 jJRvE+JPkYQEYwHGl5vI2wOCgucLziTEzYXvj9eqNvr3No1A699uUxwwOCY4r+nrDXeq5
	 tCMBfR8UiiEkIm7Ox/rmn77zed6rXxLNSfcdSOmoDa9FE2stzBg8vt6KlC4w7ESTdmbKd
	 HzpNm10utif977h2WzX62+Nhyw02C5ilorNH1HOMeaX4eGzH19nk7l8SLVZCBGoZTIbxt
	 W7Wk889XV9JzxsQMfwsetzDIhwmsrNUEdhN1Clp+cGU0Vewb/0uWA9E39f7yvxGOUDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCqpgXh5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FdPV/3km";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5323C606A688
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5323C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCqpgXh5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdPV/3km
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0qt2839653
	for <netfilter-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=; b=bCqpgXh5S8XeI2vi
	+nMxUCUgTEaOD1C3kE/wsQBvoqZd9RgSOkjaT97v8sqxOWm0ClIQkStxc0fir3bC
	1Kx7SBvnvq2QT0ha840FaOCtY5dO0yZoycbgDxO6wX7QTWtx57VzRUa67xVlZMlU
	3h5UQEyDmecmdFR/Nf+cIHA37AVaN8sOb7iNyGQooFDaLGOb+VC8jXGCrbQmrcOV
	85M1J75z3MwOld0YkkZP/XdDkd6bAEA9kLgq4bzB0dHIQkTVJqyJXopDogTEaoPX
	B8lYclrVnQh6rHuvkqUK4mqUMtBuRwFgbH8X4QF7xZLQKQdHRGD5zl6jrYyJu06l
	2FHllw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56kgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:08:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so557787385a.0
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634509; x=1797239309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
        b=FdPV/3km//xoazc81D6b+2J0XMHZVVJ5J2BO49rX4c8QbwlABw3aIgXE9dL0IWUJLm
         +9C8R7MwxWRYX3FG8PMbwf0Z3aqrI7IHf6l62Dd6vIxGvY+S5Bnvi74rqVVwtJ66bSWt
         L86RM9vxWVTMTnAHAO0TNmJzs6cp1kLcK1+LEu6is5W/FjIR2RycRIL/Gp0PejaEtaFl
         LewihvCXZUlhNzULcqqP6fuw8qKjKEr+PAlWSRPU31qDx3aKX8IlwSL3I7LegkifCk1c
         xgnBT+Fz98xV8XVHrjjkEQ1cMun+0FLvspS2ZivdbdpEp1kKZY91r7e+5unwv/IzX9Xt
         YVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634509; x=1797239309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
        b=q3LUg8BNPLvHUpOUslJMK7rQc/f8Ykmi4DDjs4yyXMF3fM0CJvINxn5i+50NU3QGUR
         fxjd5q7DZJAkWvBvTzVPUiAxCmqF8ZQv8BN2cFm/WhAk/gR2dE6BBcFEz5bgzMYgsZHB
         V06i4iABa7ys0h+ZtaTUK9M3xLQ096EQ/8jAD9h5BWQq0E4gVKZ38kWPbZkLOJ67fbuw
         /V+4eJPqLjADgAs6X3VQ52z7oz/ey1RO83aTZJ2DxDBIBdPn99xE6Vd82w+a+SRgdi6/
         Zg/jlbim5W8kWezeQVTvYb76A+x3NQwunkAfQBBrJDRePyDpV+92/0ztxT8Pbt829hZm
         M/wg==
X-Gm-Message-State: APuU4Z/q/uyemztUoOXRX1dVBQ+zUwpTyYeDA2Zxh4tIbseHtCkzyqDp
	KNYBETBMnuIrK/w1Ir+U4oX31vxdeZA42GEc+Bw9trsWoju4617OOiQt8c3p+gUHz9sP3J4D21Q
	HFvT5TulBFtn23S6TfuDlD6pT9Pn/LbfCqakPh4O2hqjHcymvdgUdncEvrN2oGnO0m8/wJqfUM6
	lKjHw=
X-Gm-Gg: AZFdTZcNxOXQ3NU0WlqYOG2tdOdfMZrBdjV8Vx01E7cIG/Iq2vUHX81PIbDGpCqLlfd
	QGYoj7djDb9qc/qmgHH2UJ0sLB89TsKAXbgSH4ZrU9NY4c1XrlfudfqGwFWhsMRRDqRiyBwBO/G
	5ATFkXNY3z29TYz3vJ5IA2REpyJidaHXEmwChJzJnVhJsPYsCFbFFkvfkXFP5ERby26MbE6Mqo0
	7bqKUcL9dK0kdPuVoM3GkqrnK5ioeSFt/QCC44KZQMqKElvGJKYsQG2PteEA39GiBQvcDym2agK
	zQ5Tn71sPSQy0eEdZJBf0POTGowgHqWgJqN1icMMDOJSpZtlHEs4wMq3mJypjVOHoY89jVOjhHc
	S1VcflIRnANW8Q6F9n971tBl9AAe4BU5h7aVtmwQ0f7FnjOz8MzwSr7r6+XucbNk=
X-Received: by 2002:a05:620a:3950:b0:949:70ec:7e7b with SMTP id af79cd13be357-94a82cd2aecmr1293845785a.34.1796634509364;
        Mon, 07 Dec 2026 01:08:29 -0800 (PST)
X-Received: by 2002:a05:620a:3950:b0:949:70ec:7e7b with SMTP id af79cd13be357-94a82cd2aecmr1293844485a.34.1796634508919;
        Mon, 07 Dec 2026 01:08:28 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm401767445e9.6.2026.12.07.01.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:27 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:11 +0100
Subject: [PATCH nf-next v4 2/8] net: netfilter: nf_flow_table: refactor MTU
 check for tunnel offload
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-2-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX9sQGnlOKssGL
 AeRqhKRgHQUPE2Hk084dthwiib28K5AZjeyOtZnxJhLPn+F2LMFAQqYeTy05TTg28tvXWBws/UJ
 PHxHuZF35Su+7J0UV/FXALL9AvXbIXE=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16778f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=9AI-LCzJV_BIknmlFlkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: xVlzfCSuQrCAz17ydqQ9zNABZltDcUVW
X-Proofpoint-ORIG-GUID: xVlzfCSuQrCAz17ydqQ9zNABZltDcUVW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX66ok54ywZuow
 9GLIcUMIomDErC4S2RiN1+wpU35ro+L5g7WgVgGPqB96/qSyi9pStbYN8t8FbKtDOArs8kWSDef
 GCPLHiOHwNQK44mcvPkvBv7g5kDX+pAOf0jDgi26/PlXdXXdGdwrqDXaKAFnnojpbRgqoMJPIfu
 xV7bV+DpX8N/k+aYZ7je+FaEcEYcEswycNI6viJ122LWo5xFZM8OfY4OqqV+ISvv3f2QKo4VAHQ
 R2NJEf5dAHjE6joIiHuhwlNvgdxuchUcqYt/BaX+yK75XK/2x7HDAlin6pUFIDD+wKJqSw5yhXg
 pQSDEPWJ+uVmjT0Ohd2WASXEwB+R73408jlkiWAKXG4Eo9IXtWdiYCAJsR0BscLqcb6BXbWkJGL
 DHNQM9W0h7vAyA5cGkM4qvjqZaOw/7em+85XHesGmK2BTJ0QLWKEAuF26naF8s/EG9ZcnuXb3//
 hL6DkizUil95yWefX8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Introduce nf_flow_offload_check_mtu() helper and use the encapsulated
protocol (tun.encap_proto) to compute the tunnel overhead instead of
relying on tun_num, so the correct inner header size (IPv4 vs IPv6) is
accounted for. Use it in both the IPv4 and IPv6 forward paths.
This is a preliminary patch to support IPv4 over IPv6 and SIT flowtable
tunnel offload.
Please note IPv4 over IPv6 and SIT tunnel flowtable offloading is not
enabled yet.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 41 ++++++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index c3415f9da3a4..98c1ec3f8f6d 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -472,6 +472,31 @@ nf_flow_offload_lookup(struct nf_flowtable_ctx *ctx,
 	return flow_offload_lookup(flow_table, &tuple);
 }
 
+static int nf_flow_offload_check_mtu(struct nf_flowtable_ctx *ctx,
+				     struct flow_offload *flow,
+				     enum flow_offload_tuple_dir dir,
+				     struct sk_buff *skb)
+{
+	unsigned int mtu;
+
+	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
+	switch (flow->tuplehash[!dir].tuple.tun.encap_proto) {
+	case AF_INET:
+		mtu -= sizeof(struct iphdr);
+		break;
+	case AF_INET6:
+		mtu -= sizeof(struct ipv6hdr);
+		break;
+	default:
+		break;
+	}
+
+	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 				   struct nf_flowtable *flow_table,
 				   struct flow_offload_tuple_rhash *tuplehash,
@@ -479,17 +504,13 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 {
 	enum flow_offload_tuple_dir dir;
 	struct flow_offload *flow;
-	unsigned int thoff, mtu;
+	unsigned int thoff;
 	struct iphdr *iph;
 
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 
-	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
-	if (flow->tuplehash[!dir].tuple.tun_num)
-		mtu -= sizeof(*iph);
-
-	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+	if (nf_flow_offload_check_mtu(ctx, flow, dir, skb))
 		return 0;
 
 	iph = (struct iphdr *)(skb_network_header(skb) + ctx->offset);
@@ -1108,17 +1129,13 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 {
 	enum flow_offload_tuple_dir dir;
 	struct flow_offload *flow;
-	unsigned int thoff, mtu;
 	struct ipv6hdr *ip6h;
+	unsigned int thoff;
 
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 
-	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
-	if (flow->tuplehash[!dir].tuple.tun_num)
-		mtu -= sizeof(*ip6h);
-
-	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+	if (nf_flow_offload_check_mtu(ctx, flow, dir, skb))
 		return 0;
 
 	ip6h = (struct ipv6hdr *)(skb_network_header(skb) + ctx->offset);

-- 
2.56.1

