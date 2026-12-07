Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634510;
	b=kT7NNu3f69aBdfTPwmoL2QA0+9eWE6dciXQzOrxxKp4AOrMRzvIuGvSZ1PawYqlth/2S
	 nYMIYvkD5TjPw6BELSGkAOUFloRwjIU/gWMw7F5a7pPurylnnOC3lIpf0p+uq4tDkO6KU
	 xbfPz1bmRQx5ko6py08x2McKO4thI5LJk0Qjd9mrxq6oYOXYUixTQTG/L1VzJnG443Egx
	 CskpqCQfFvJC2D9odHsCwSKrGgukCjWvaH3ckjXV3u0f7c2562Zg2AX3SXloXe51eaoLh
	 tQcRve8mQS7M65Vx118hgQCAtBYnnMsaO/mJJqsttq1Q3It8mBnyFNBtcjQ/gxm/IZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
	b=Pxx05gG9d9tOitJr1HqQwOXKL110U/2KTeVJVXabD+wmZR/5zaFa5cvI/+q0pC/WBUZP
	 B1ZDfo83dQiiF2SmVm2sv1UgwXO/KzzDHhZghdvCYZDZNgeK1+Tq46NcwXEvuLtUJXwpt
	 GNTmL05unfbsDsJEnypQOUmhBOGy19ejUKpC1PASp8GO8TFL1VMKKV/nTyREi6rvijL2v
	 K6V+ofuWMzLDIkAESRtA9wSnK7H7pSJfKMaTNMu+JyWnK++frvzWRcSaJMGmtdpw6Q9Hr
	 o3u59uNS5SHZY+ujPsQ2wCykIoQgf6C8fcMNNG0md2fEbu8ND4sSlF33neKU6bO0ZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YM5WkU48;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbaVRXE7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CECE606A334
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CECE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YM5WkU48;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbaVRXE7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jx4P1026210
	for <netfilter-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=; b=YM5WkU48sTzYjA4Z
	faylI0JKWRIlPU2weqDNj1yqnkKFV2vd5MMaZXjLWS50LzSQORKzaclo6Vk+p96L
	0sU+1On0a6eHoxjEFA7APj8mzHXw+G0xYHWNwsIO10oT/aknP9Oh3Gxlsf/LC5Ed
	8Of4mTvuiYr24mbwckgFnl80VKPQrILyHqAfT1boM0e9IjYzVAskszlhrmDj4UK0
	4leVM9qgqyPeXWi/UTh8wDaVpZ+qJsAMGgzUdvbvf4ptbP8C983A1Oy6oeK2VSMA
	UyZ9RUycp6W0LwP4KhMcPVBsU2GqXvoW+H8QqMlp5QPvGeBlZI4xACtBNjxUvzKk
	lHLNKg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpkcb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:08:28 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so2388691241.1
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634507; x=1797239307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
        b=cbaVRXE774CjwFk7RvLuUPu5XvaOk8PePr2RcVE9wyGHq2NqVJdQLMHbZh9q4TAC0/
         1c5n5l5VLMWZNc5DAft8vwmx7QxRLHbLgtt/ZKZ6gh31eyMUnOh1daOtnPP64N42rHBS
         7cEUkMqPYtZIJvkbxHuZBuejwWxa2reZoNe3TCqLslXbi+xwATYT054yLo2jq752zlis
         z4oaPi1DiiXoOTaQmpQ0nBaIhAEgQs9OkY1n1IB++cd5ZbXRLWyXfFZxEpVrBiTFrxej
         yE+ENialJU6DEUaQAvsKkDz+9/ut1n3ZlK/jZa0QT8+tSQLFWBPhYKec0K+UuIUvjXwn
         y8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634507; x=1797239307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
        b=V2ztkdMw5qjFlFotXgzxEO3IPPk7x57elFAg3Tao1/pe5Sfsqxb9AUhTeBfcxrMDIk
         sGYLHmVyuFNjAmfb76vIj4kGVXfGsohinDKTdP0NJyloEI9/z/DYGgQgjoC2vQc6fvPF
         gvI84Expr9lZiuJpKyhCT7MMiJtTGEbc2ly91OWljDH68UQPJ3dDDtYsb6gjvkmHUWKk
         6DLOdUKdiM7hd5DOC4IpdLkknW9aDZeYzsHSpZxxoz4XlL6Mw7A3ILJ8csuC4K0pcM6+
         LGb/BWHWGFQlnv6J4/9DUeFK9FnaE8Yr/NiCxeC6LXW30r2lw+COdp3zyyoTbhOYrkQD
         sIlg==
X-Gm-Message-State: AB4q+uGWdIEA/MVeirtXqvwoJeha1tdTqz/vfwXH0ZmSQjWUgXAal7XV
	l/ac9IPTx36o+KAl296Kjs0yLO3kYrihuVp3EmoyUni+w3yX2WAwRlzjxhWGm6W2DwrTACmyPP6
	DEzJJhZj08t/HzyfDxv8SXetitvZvNb0ZxsqOmHmKBSRUDVdaxC3jne6XgHHUUQlsnjfefwtGvI
	5HmhY=
X-Gm-Gg: AZFdTZelaLaabIWvRLXsYzw/KJr+GCltIFll7aDfm0BOe7wy8DeUM2fj/uNUXLJ0CcE
	Mo0KwEHpAt+42riHVFMBdzXhl1weHFiBaXo4iFC8KrKuiRNYDTYvPPigK8oE+tno7iNtPJjU9mt
	XHy6Q6hzsF0C8gCHt4Bin1o7vUbeK643hC29232ruM+V88pgJ0Lur65jzK6N1xwFgRxV6JYOL6o
	7FA/xsBjAqGHiBBjSodjMbZvVNZg7PgatwHrJ+W+0LVUy2KxpExiubaynQ7UkaeU0gXK51AjZvH
	RHSf+9O329xjgaDEYO9yhkYISV/fKTfpJzwg6sbSLP01pMHalYvFXL8Kid1TBQm3K7E20OLwOfw
	iwO74qZkcYpgh9oved7RmttZlzD2CMFFC/YsK32rfnN5RJNsrvqEidkIq7kIAtxI=
X-Received: by 2002:a05:6102:8695:10b0:7da:daa1:4725 with SMTP id ada2fe7eead31-7dadaa14d25mr5591032137.6.1796634507421;
        Mon, 07 Dec 2026 01:08:27 -0800 (PST)
X-Received: by 2002:a05:6102:8695:10b0:7da:daa1:4725 with SMTP id ada2fe7eead31-7dadaa14d25mr5591025137.6.1796634506968;
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm24927377f8f.57.2026.12.07.01.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:10 +0100
Subject: [PATCH nf-next v4 1/8] net: netfilter: nf_flow_table: recognize
 IPv4/IPv6 in tunnel proto matching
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-1-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXzZvrUVaJfucu
 u0fIMRZs2uTpWCo34FZqDpCDx5g4db7uV8moeQ5me2zckR11ha4Su6v/w46AXVc0p+Ky0Ml7hgU
 LftHbkAoMWr9vtO5KC2gIZzPq+Tu8DA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXyZ2U9+HtqwYm
 936G0U/Z/ASJANGnhfxnL2B5h6hde87UQ6e6MCm3NDOa5NdjTmlncfGfYV8u2IZeJNDzup1W2ii
 pR0YWEReBnzc4yGuTLSfYSu8o0FRqeAPcQXHspLW6bB5Q8+zZqmUOJ22jzvAxGHwDlFTquzImc5
 031HNdlrNKp5gHA/XfJpc6dswU4KNS1XisUmCCgbj9ThtacqDFX0X+AjdPmrpmDSPZZwOYgnQR6
 h80M7QEXDzZY7IYIZxQcDUfQkqrtL6vD6sCcg04GG1LXWCU/8hWxxDhT11ti/TN42lnERW5UMoP
 LHYuCIrBc5iLzD265x3YZVKS26QC7ujrnu9JwdWc6xNe3l4bRm3+QHpVfNnphNTeI68Jfe0o7BO
 tc+TvBJgpNpdidHF7hBUT7yoFVNalGwJMUZTRnhlZQRPrpnJN0qK4JLVvxR+Igkxz7/0eXbhhmg
 CwgVuEpx9xqx9RFHaIA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b16778c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=m99eJ5p7w77CmUfuVTAA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: METdjXUewarPlqHwhlKFaCaRPU5ybfQh
X-Proofpoint-GUID: METdjXUewarPlqHwhlKFaCaRPU5ybfQh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Allow the flowtable to parse IPv4-in-IPv6 and IPv6-in-IPv4 tunnels by
accepting both IPPROTO_IPIP and IPPROTO_IPV6 as the inner protocol when
walking the outer header in nf_flow_ip4_tunnel_proto() and
nf_flow_ip6_tunnel_proto(). This is a preliminary patch to support IPv4
over IPv6 and SIT tunnel flowtable offload.
Please note IPv4 over IPv6 and SIT tunnel flowtable offloading is not
enabled yet.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 78bba416dd5b..c3415f9da3a4 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -328,7 +328,7 @@ static bool nf_flow_ip4_tunnel_proto(struct nf_flowtable_ctx *ctx,
 	if (iph->ttl <= 1)
 		return false;
 
-	if (iph->protocol == IPPROTO_IPIP) {
+	if (iph->protocol == IPPROTO_IPIP || iph->protocol == IPPROTO_IPV6) {
 		ctx->tun.inner_proto = iph->protocol;
 		ctx->tun.hdr_size = size;
 		ctx->offset += ctx->tun.hdr_size;
@@ -353,7 +353,7 @@ static bool nf_flow_ip6_tunnel_proto(struct nf_flowtable_ctx *ctx,
 	if (ipv6_ext_hdr(ip6h->nexthdr))
 		return false;
 
-	if (ip6h->nexthdr == IPPROTO_IPV6) {
+	if (ip6h->nexthdr == IPPROTO_IPIP || ip6h->nexthdr == IPPROTO_IPV6) {
 		ctx->tun.inner_proto = ip6h->nexthdr;
 		ctx->tun.hdr_size = sizeof(*ip6h);
 		ctx->offset += ctx->tun.hdr_size;

-- 
2.56.1

