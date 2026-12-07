Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634509;
	b=hlGik4TLaxFAdsei+g9eRlifJVDp6I1VI8+X6EfhQ9K0SRWGWFvZ9N0ry4YCVDx+B+LH
	 UucwbUk/BVr2zNGcZc3H9gGGEra9gr/g3Ors33obtXxb0spRjY1cWFm1tuyCAxPVINnUG
	 12Ya7rn1pUff+nPzXfQloU/jAAQHceQUnSV8NS3DbiUmWK3C5a4udJHonyAr6i+KBNnNF
	 /yvSWuh8ncfy0uaecsaxw7H5qQXgA8ftEvZSYy5W4NhJpJiLu/negfWVCGZkM0GuRLC8R
	 4hCdAeQ/IiuUGTHdzJkkdwYgOR1UBMpLAChyp9x8zneafKSX/Vah9zQWdqd9x7ls9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
	b=U6fGd2zaM3mBdpHrUJS2jiC07s49+sxvrUf9cdRoXxH9Eg8koGPU31BxBZfk4u/7BqYm
	 m9p2DfPkvn6Fr/NSxl35sX1fXu8SD/Lv5uUUPhIs4fUu9HjxokOlB1dFxIZUwJ0UJUAGQ
	 26tX0Ls1s8p26IqSZRWnd84fc5tIH7BFu8Va2s3RLnpsMytGsm7Qw0JQsbaREJuqSC5dv
	 X6zpfaph2BcTkzR8ikTJEZa2vdXFC+WzmpgbtcvHmt2MqO6kKTYH8LfoY0dfJWsdnpmj0
	 RcGEYvKjz+LCni2bMWZZQKw/57GNoKrsj2k6Oa+QjCRpJ1XMUGMLz0u+Bipygey20ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wu1qBky6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPlMiTRG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F014A606A321
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 09:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F014A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wu1qBky6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPlMiTRG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1Aw2543451
	for <netfilter-devel@vger.kernel.org>; Mon, 7 Dec 2026 09:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0O6pXpZs470HeRAxuZFz3
	YeZR6fuHkCsaBynlFCaE8=; b=Wu1qBky6XhSp+OhUxXOnaGLGowzj+pVEtr5O0C
	Wm/3QL4Tjl4lLAL7DnqH26NicQerLs5y+CnFYoH7XqqAU7/7IENCEWlrCHHbRL/d
	NHNhxhFKuHDonnU06NOjVNXJ9uJlthZInL/0H6mkwmmhmNvgYEgSK/eay5ICrZoO
	f+CFsg4g2fPA/WY+eee8I/7dce6igKt8o0TyxUvzQoITw3R2VllJhuxicw3WEKs2
	+io59/XjNUrsJ6vaPpOOjAL2VPCuL0Th1JnEBedcLtOBgVQkeOfiPIbAVNGQSj9H
	D1ca89r94+HTGa0VZN82npJvzZd2G+HfPKeS+5B7Vu9jezpg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtps7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 09:08:26 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso450149137.3
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 01:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634506; x=1797239306; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
        b=bPlMiTRGOJ1to1v0TSNIwqzjvY4XCudgRVGgQamLzuEEtqnxezjY6oz72emARXAAhw
         EbAOVcE9htS3mJVLjFIJBtpE1Vkq0oDkR/+DI9Qdi8KZWteXXrCivAAbsiYq1fa3Crch
         ggAU09oKe8hdeJUFZEd0OVRotICXNHOrjY64TmUFwLoZG5cjhp2qDf54HyFIct2uIWoS
         zf+voa2C6kMxql5oehjcKFevibf/t84yxRckrXLrD3+TV5vwDAVk5vyzkQ7kqP7CS3ay
         OSatsWxgzlWSXu8sHvh8JxKEwN0qmFm7RCUVJwVRXE5YcLWoJBkuqaCWrYS2qGKEA7Ob
         yw8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634506; x=1797239306;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
        b=QJ3SLnzuWik/5xokQOyQrpAeHy3qDkiStwugRRrZqQosg2r577xEW4+miU0lvs0d5y
         OH5YRIxhOqr0Ehc6eR2ORS4pN1GPynzbG54ed1/QcKVIHYJb8jHmX8JMAGYYPEZYw1VA
         tfkLlQCxVeIC94w9ytfMytDU8MBidhzMdI58eocVOdxWAvoJ3B/mkrkWczuS+7MxLJBH
         T/6KdJGzxXOKVn9gU45Jf5l9ydcDzbrhILHdtpUL/FjvKaoCohbJvpvfgSdBKubKnRxE
         8IDE1EEFdVtJmFIobmlOsaWPOxCfm1Db+mYyIgU0A0rMUgKufcqD0YD7ZVyoH/HOLJk6
         F5hA==
X-Gm-Message-State: AB4q+uEvI7cztfxpigtYI/3Jo9HTjWsp9G9Nh9XnNT/XoGTVa8GlZRtZ
	U2EeKbgiIY2dGeYsfdI7DlBPSanzttNtTBPIirSsTnVu71isQfwmM5wxYq4fPaWYMBMQ95aNcjw
	yueUWpaoZqlmFAEEpV86D+Of9PkR4DxBCvjj2AphQ+IeEw8p/t1GRumkjvbYPO0nfYSiv99GM5M
	HUImc=
X-Gm-Gg: AZFdTZdzp74P7vy5y8Vu34MtcRSNRHroWQX7qVKoiVw9EHWcfBiGiT6YCwEE7Ma09Mi
	Tp/43qO6iLz1ETME99WFR3HQyPAe6zV84Qd0thY64XkqirAmp4XoyYFhk46V/wlIvQxNhCTsIrw
	elagRTk21zvDcQg2LMeGNAMWan/cc8N8tr9KzEzXpIgbWIqrPSfHruiLqpV1vE+puuGd8DvBAlL
	jJFVR+CKTtuCJI9aEwCTN1PxTgWKwj0lh4bfv9Ly58kp3Euhen3COzknjmiRP5OK5GWm93zmkrt
	SDynSFpSQF2NX0LNOFnb8nEOZSmeWkmOiCA4SpSoHCwniT/44JIVFOw2QBqVCXEIU33P/Y313BH
	WC6NNJrYPV17K9WzLV0bu3SdB7RmoPPOv6x/PM99ioLAGPwCURP+m+4JynwaIzxE=
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7daec8a2fd6mr8291152137.28.1796634506054;
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7daec8a2fd6mr8291131137.28.1796634505497;
        Mon, 07 Dec 2026 01:08:25 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm24129620f8f.10.2026.12.07.01.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:24 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Date: Mon, 07 Dec 2026 10:08:09 +0100
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43Oy27CMBCF4VexZp1BvhDnsup7VCzswQOWkjiN0
 wBCefeq2cCiFayP9P3nDjlMMWRoxR2msMQc0wCt2BcC6OyGU8B4hFaAltoqqRvkLl1m57uA+YK
 OKHQYRxtHzHFGNqYxVaXrWgYoBIxT4Hjd+E8YGIdwneFQCDjHPKfptmUXtc3vFRaFEq1TFZV7b
 thXHynn3de36yj1/Y5Sv/mLfphKqhemRolkSdeanC/J/2OaZ9O8MM3vT+lLltawOvIf5rquP/G
 2F0uAAQAA
X-Change-ID: 20261029-flowtable-sw-accel-ip6ip-sit-f3393772880e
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX2btGuP9KotOf
 ySHdmW3a/a4Bmkj/TT7fqari1T2sU4+RTqLsPWUNT4u96owi/zzNktcBzMgOEule/SA8W57f8KX
 IXoFbM26uz1NfDUycU1DxtZMh+zH6YHJlnWM1wEgGQMtPgTr+L54VCDzTaRv7eYgm6A9TbqLjNE
 hRPp+fCsIVVNPaVTdmuezzwOxLdJ1GQz0lqiex72yRov8dh4l+S6nYB4fQo05wz+OJUjWwRSISy
 l3Buryb4mKwGXEIdfUtL/Bg9BisDiOJKMcHtlfcrAtvreBdR9zpbVDolDXcTbw6LMfXKQusU2C2
 zUut8Bgx8mnN6/fL1E9Fub5uAqnasb2VQtZSwRz5y491CG2B9nelu6rE7+eaixcngnJ9CtW3kUo
 IrcJ/sjqUQvj+/0YAfYCT6mjWxhoZeCXYqa/edRJhjuELcQmKvdNoiQ+pPVKF2A+FLRbopgKF1E
 h1ASb3rVQqpveVpFODw==
X-Proofpoint-GUID: qpb_qKe9HBwPKa2fr4wDUt0zSLntgj6b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXzAn2Nf4yKgkr
 0lIZCbrR248FRYn1tuNG82Jb71QYzDAu2HlNV2pw0ngnAmmPgX5pkMdn54KUku1jE1KH6hJ+VJP
 M9uHKSvo8KwqwG3rF+AgCuMCArwyxkw=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b16778a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0NjSq69fhTiTEQ34yAwA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: qpb_qKe9HBwPKa2fr4wDUt0zSLntgj6b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Similar to IPIP and IP6I6 tunnels, introduce sw acceleration for IPv4 over
IPv6 and SIT tunnels in the netfilter flowtable infrastructure.

---
Changes in v4:
- Rebase on top of nf-next main branch
- Link to v3: https://lore.kernel.org/r/20261103-flowtable-sw-accel-ip6ip-sit-v3-0-60b5f063f1df@oss.qualcomm.com

Changes in v3:
- Fix FLOW_OFFLOAD_XMIT_XFRM for IPv6 in IPv6 and SIT tunnels.
- Link to v2: https://lore.kernel.org/r/20261101-flowtable-sw-accel-ip6ip-sit-v2-0-c6c282cab5cb@oss.qualcomm.com

Changes in v2:
- Fix skb dst configuration in nf_flow_queue_xmit{4,6}().
- Rely on tunnel->sit_parm pointer in ipip6_tunnel_fill_forward_path().
- Link to v1: https://lore.kernel.org/r/20261029-flowtable-sw-accel-ip6ip-sit-v1-0-6a17c54f9fb7@oss.qualcomm.com

---
Lorenzo Bianconi (8):
      net: netfilter: nf_flow_table: recognize IPv4/IPv6 in tunnel proto matching
      net: netfilter: nf_flow_table: refactor MTU check for tunnel offload
      net: ip6_tunnel: add IPv4 over IPv6 flowtable tunnel offload
      net: netfilter: nf_flow_table: use tunnel encap proto for route lookup
      net: netfilter: add IPv4 over IPv6 tunnel flowtable acceleration
      selftests: netfilter: nft_flowtable.sh: add IPv4 over IPv6 flowtable selftest
      net: netfilter: add SIT tunnel flowtable acceleration
      selftests: netfilter: nft_flowtable.sh: add SIT flowtable selftest

 net/ipv6/ip6_tunnel.c                              |  19 ++-
 net/ipv6/sit.c                                     |  72 ++++++++++
 net/netfilter/nf_flow_table_core.c                 |  18 ++-
 net/netfilter/nf_flow_table_ip.c                   | 157 +++++++++++++++++----
 tools/testing/selftests/net/netfilter/config       |   1 +
 .../selftests/net/netfilter/nft_flowtable.sh       |  86 ++++++++++-
 6 files changed, 310 insertions(+), 43 deletions(-)
---
base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
change-id: 20261029-flowtable-sw-accel-ip6ip-sit-f3393772880e

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

