Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634518;
	b=zyj4h6UFkde8pEN7mF17qMEwaFu7rd8OKbgi9XSeBqBaikFzFed11zKOQAKAD3sp9wu9
	 jyjCwp2SBYPdlGkgZNGdIhr/F2waSM34NAaDbvi2s9BgUl3eJvpNwIl+O8+Uf2PNAxHWW
	 8xtZZRcBqU0yqdw+Q5J7RHf5NiMVyO6X365WU1tdNHYlj54+Hb8OcJQzvu793egiwGhcH
	 +hc9AFEHd/+7Rt7D2hVbjFokYFmcpCDoQta4Ia8ye/4CvoLcNvU3FG59bwakDs0VYOTEs
	 saxdNWZmVT5PbZTguzbTTkz+deaEB/yfUVjQq4Pkgc9UoUp8kyd4giu1pjm4wBrKreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wH2cHkckAKuPM5iRUIdRc1N56h6XTji1h6XKOQQfnLM=;
	b=VFMz5g9g9hw4XBQ8XnRCqNcgBKUJf8MrbVVsHPF55D0bqNPSCrqiWBJP6JP1L7smHtgk
	 v3upqNj0PRmvfbtWd2WajGokEF23SGPZ13cyTCvogZE0WXdUause6fmG/3TvWXlz4A61a
	 zdnm5DG1VZyI34zyWXDLmVdjFpgxolmilXB7LXfH5zmHZCLdHTtGAsyPT02SXDyQ/qNw2
	 5+9+YaZXlRg+U4APePdbbPqHt/Y2A3Apoe5ZUbqAiDI9q/sLR+OLic+J/czVFgQfhGLmt
	 G2wmxjbL2WQSmD8FAO+GUMp+HYz1Vj9Jx842Q4uv2ROGV0uB6lmY9XzvnCgcK/VnpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huG6K+Au;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0Pvi4d1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72170606A6A0
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72170606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huG6K+Au;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0Pvi4d1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k2VH2373527
	for <netfilter-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:08:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wH2cHkckAKuPM5iRUIdRc1N56h6XTji1h6XKOQQfnLM=; b=huG6K+AuDr3Z4exZ
	3NpJM6E7uz6mJRFgB8ZY/dftNdNwJNchQIeVbjZ8obRUrbosyWIZHo21FcD8wMl0
	48dJm3R8pVsakPXuuis6Bm/SN+WI9NMk2m0IfwClXeMES+065sVlbSfxtrTh13YS
	MrePlfovo8dH6+pvakk3d3TVFE4vsOWzPOKKoZ5w3avCrp7aCgkmScZEbH0V6FV+
	SMoVd55bfuQf7f4BcMXUmYEflkf/Gr1Rr0cQBgrTqqOxG+ZVIO0CLY45UriPYUW1
	4HybQPhByY9rR0E+UQ9p/QHgNxHTQ2d/fxgHqgXt+PszC7lt7yfH3fAT0/gtBkFk
	nwVrSg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6my6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:08:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so585152285a.2
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634516; x=1797239316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wH2cHkckAKuPM5iRUIdRc1N56h6XTji1h6XKOQQfnLM=;
        b=J0Pvi4d1b5o14twFJK2De9Dm0sQl3P5w9aPrnU7yGr+Lh07+GnY8KfQlr2e1WWiWI8
         FWiPc41bzZfPqT63U4qkVbkXbOWzhQf7FMbADNXFV1XKqAMAEV6tZvZBxHhNwE4yEXvw
         cwfKKeED44JOV0Bev6DvU+Kawdf/90yV/1GY9y2bvRzcXZKWAqwDB1aaC+cXdS7mOz6j
         n+Fs2yG59T2xZzjDEuCGz8uhdGWBvZIGYMeGu/2Cu+Ygo32xBmeejoE+0S24RmV4wriW
         iUdJ2jlLhMzOWasdEYHFcJt74MMuLsCXaj0aWnPBH/iCQao/00UnJPoRDB0XBwpldzYG
         bwew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634516; x=1797239316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wH2cHkckAKuPM5iRUIdRc1N56h6XTji1h6XKOQQfnLM=;
        b=AfbtYi7nIdQrJDyFHYDzOWKKWNkHtmxpsnIMcO21556o28P+pUtVMRcQZafzCI51AN
         Fvv0Fxr1t/JjgTQNBlba22pHInOqZk+MdyTt4eln+elX7M8zBJex/kY+3uLw52Q/cu1C
         ANQJIPMc1dQmw/zkAF3hzRSvYJ8wnF7QV0EccB4Bhoq6QQ/rC0ph/N/5+37XNm7T7K0b
         U0vRqpEB9AmftLZKmFx+5mztVf5bGc26MfDNqfDafqSjgEZPENDIheD0zIjpDfXyiTq5
         gQIHQ+HYXeo4ktIEJadx+zVNBFH+KGmorRMwuUdQhqKhY/sUxwFmv2GhNv9dYgSwY79A
         VxcA==
X-Gm-Message-State: APuU4Z/h84mmP094knneJxxm/E1CPDy516/tWDH7EHPSF/huDstCgoNU
	U80kf70Bl4jRA+akp+tjXt7lC//SHW44cbsY8XyGPj0IZ8vMPhKeOlGuaPe12GO9PmdfvtzTHpU
	VSWly88PZipms2imyR/CQbmf3UjWB1vs3hqBMZ9SveDYZCA+Xw1eRiDlPRjaHhdv8guFWF1qHfo
	sC6MM=
X-Gm-Gg: AZFdTZe76JjlB7b6Gp7+3RjLwC/Cq/oXH1g7dqsS7vhlvfdkkyXts8bgg/rreib1SXN
	q8nSOfDRiZuu3edAT62T8rvyQOnvR8BKgiejuIDiF9MO25gEmsLaqXeUx8KetxEoEOU5ItqHvVA
	fzvUmlGJgBo2B0G9nDUoBJTgIChnk8gxtROSA9A81anYoT/yBlSSzxG+gWTN3hX2gnk0XTs8Knm
	niscNU03XdOIKI5G5sUemojllzt4DzcL2koNDStIHFuoiY9w+IOZF8lX7e+txdoLzBfcxSHXpbb
	SvyntENzJa8A6/5bdXMElLa8cAx1AFPrjc3l4+PXMOujUoGq9v2R82UGlrblhuaPYDma/L6JA4i
	cn0Myscp8paFUryEwnrKNVUhHHUbM/InOkksC+s90e4E0IHX6GL3/p52RTU7rAP0=
X-Received: by 2002:a05:620a:4588:b0:93f:735:6c83 with SMTP id af79cd13be357-94a82f12d44mr1400412085a.56.1796634515714;
        Mon, 07 Dec 2026 01:08:35 -0800 (PST)
X-Received: by 2002:a05:620a:4588:b0:93f:735:6c83 with SMTP id af79cd13be357-94a82f12d44mr1400407685a.56.1796634515022;
        Mon, 07 Dec 2026 01:08:35 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm413833955e9.15.2026.12.07.01.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:34 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:15 +0100
Subject: [PATCH nf-next v4 6/8] selftests: netfilter: nft_flowtable.sh: add
 IPv4 over IPv6 flowtable selftest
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-6-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX/lCOTtoUa1jp
 OJ8SYIgrVcuMOqMynEWADUt6okyReUj3oV8rZPLPPMd9M5NH0VDfkZngA4BOuK/D8pcTsZg9LuF
 KtxhA+T4nVOSWxb1wKa1dQElDNdKZsM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX03hnJsmNxkz0
 eRbmr2lh2gNtr1d1vCtYWf2qG/zCBMniNad+ws/sFna33ARIx0RArKVOG6GpeZLth0JZIG3PX6j
 PasNIcl/snWvChTH2eUELs1S7WmnP8Nes8zG+CeE9hXvjZJoCnxyNyB48Fca8q9V2x7zHcU240X
 1eyELzG5QnixUYPDebYC4sUlweLZtvX89conc3T+u0Hlr1t5E2x3S1bg5pmpV+su6huc4AyUrfz
 ybQ7rpTHxPUKATTb+IkcDFcR69F51c45mAByNx4KtrStRr6EOQ5AnWmqPuhvPar31RmZJratzKn
 Ie37Kl6IRraL9pUb38Q/NrZDg7OG4//abdRam1RO/nwhn2yjr+aW8yw05e9Ug34dyh//V534UMN
 GjZzhG8x9e1rip9I496RRO1Eu1R+0p/VekOwCL8T3s/79YgzXb0mD6DmSDZgriLXt7R3WvotyPC
 SH4Uh1O7R/n1nUNHOoQ==
X-Proofpoint-ORIG-GUID: ns4mrA6k2Xly1bbTKCp5yupy_Tk9QTis
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b167794 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=bN0dAzVfwMEGxDOd9cEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: ns4mrA6k2Xly1bbTKCp5yupy_Tk9QTis
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Similar to IPIP and IP6IP6, introduce specific selftest for IPv4 over IPv6
flowtable sw acceleration in nft_flowtable.sh

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 .../selftests/net/netfilter/nft_flowtable.sh       | 33 +++++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947..dcbae9a3d92b 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -579,9 +579,8 @@ if ! test_tcp_forwarding_nat "$ns1" "$ns2" 1 ""; then
 	ip netns exec "$nsr1" nft list ruleset
 fi
 
-# IPIP tunnel test:
-# Add IPIP tunnel interfaces and check flowtable acceleration.
-test_ipip() {
+# IP tunnel tests:
+test_ip_tnls() {
 if ! ip -net "$nsr1" link add name tun0 type ipip \
      local 192.168.10.1 remote 192.168.10.2 >/dev/null;then
 	echo "SKIP: could not add ipip tunnel"
@@ -594,7 +593,9 @@ ip netns exec "$nsr1" sysctl net.ipv4.conf.tun0.forwarding=1 > /dev/null
 
 ip -net "$nsr1" link add name tun6 type ip6tnl local fee1:2::1 remote fee1:2::2 encaplimit none
 ip -net "$nsr1" link set tun6 up
+ip -net "$nsr1" addr add 192.168.210.1/24 dev tun6
 ip -net "$nsr1" addr add fee1:3::1/64 dev tun6 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.tun6.forwarding=1 > /dev/null
 
 ip -net "$nsr2" link add name tun0 type ipip local 192.168.10.2 remote 192.168.10.1
 ip -net "$nsr2" link set tun0 up
@@ -603,7 +604,9 @@ ip netns exec "$nsr2" sysctl net.ipv4.conf.tun0.forwarding=1 > /dev/null
 
 ip -net "$nsr2" link add name tun6 type ip6tnl local fee1:2::2 remote fee1:2::1 encaplimit none || ret=1
 ip -net "$nsr2" link set tun6 up
+ip -net "$nsr2" addr add 192.168.210.2/24 dev tun6
 ip -net "$nsr2" addr add fee1:3::2/64 dev tun6 nodad
+ip netns exec "$nsr2" sysctl net.ipv4.conf.tun6.forwarding=1 > /dev/null
 
 ip -net "$nsr1" route change default via 192.168.100.2
 ip -net "$nsr2" route change default via 192.168.100.1
@@ -640,6 +643,15 @@ else
 	ret=1
 fi
 
+ip -net "$nsr1" route change default via 192.168.210.2
+ip -net "$nsr2" route change default via 192.168.210.1
+
+if ! test_tcp_forwarding_nat "$ns1" "$ns2" 1 "IP4IP6 tunnel"; then
+	echo "FAIL: flow offload for ns1/ns2 with IP4IP6 tunnel" 1>&2
+	ip netns exec "$nsr1" nft list ruleset
+	ret=1
+fi
+
 # Create vlan tagged devices for IPIP traffic.
 ip -net "$nsr1" link add link veth1 name veth1.10 type vlan id 10
 ip -net "$nsr1" link set veth1.10 up
@@ -661,7 +673,9 @@ ip netns exec "$nsr1" nft -a insert rule inet filter forward 'meta oif tun0.10 a
 
 ip -net "$nsr1" link add name tun6.10 type ip6tnl local fee1:4::1 remote fee1:4::2 encaplimit none
 ip -net "$nsr1" link set tun6.10 up
+ip -net "$nsr1" addr add 192.168.220.1/24 dev tun6.10
 ip -net "$nsr1" addr add fee1:5::1/64 dev tun6.10 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.tun6/10.forwarding=1 > /dev/null
 ip -6 -net "$nsr1" route delete default
 ip -6 -net "$nsr1" route add default via fee1:5::2
 ip netns exec "$nsr1" nft -a insert rule inet filter forward \
@@ -682,7 +696,9 @@ ip netns exec "$nsr2" sysctl net.ipv4.conf.tun0/10.forwarding=1 > /dev/null
 
 ip -net "$nsr2" link add name tun6.10 type ip6tnl local fee1:4::2 remote fee1:4::1 encaplimit none || ret=1
 ip -net "$nsr2" link set tun6.10 up
+ip -net "$nsr2" addr add 192.168.220.2/24 dev tun6.10
 ip -net "$nsr2" addr add fee1:5::2/64 dev tun6.10 nodad
+ip netns exec "$nsr2" sysctl net.ipv4.conf.tun6/10.forwarding=1 > /dev/null
 ip -6 -net "$nsr2" route delete default
 ip -6 -net "$nsr2" route add default via fee1:5::1
 
@@ -700,6 +716,15 @@ else
 	ret=1
 fi
 
+ip -net "$nsr1" route change default via 192.168.220.2
+ip -net "$nsr2" route change default via 192.168.220.1
+
+if ! test_tcp_forwarding_nat "$ns1" "$ns2" 1 "IP4IP6 tunnel over vlan"; then
+	echo "FAIL: flow offload for ns1/ns2 with IP4IP6 tunnel over vlan" 1>&2
+	ip netns exec "$nsr1" nft list ruleset
+	ret=1
+fi
+
 # Restore the previous configuration
 ip -net "$nsr1" route change default via 192.168.10.2
 ip -net "$nsr2" route change default via 192.168.10.1
@@ -847,7 +872,7 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
-test_ipip
+test_ip_tnls
 
 test_bridge
 

-- 
2.56.1

