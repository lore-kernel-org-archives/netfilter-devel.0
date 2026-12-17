Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514238;
	b=BWZRg/HE0drz74FCAqLjy5z4yjyCOkS+IsCV8KXlEQICQ+99u8AfzgGNJVSdsNlyBmzw
	 uI0O/CMS2fjzFPyxD/Nz6xwbNQQ1Z2swZ0juLxpxYj0hta1C0wpMIPt1H3qIMBddr8d6B
	 OTCpFvvWLR3B4BxVLsOvJ67fBMelJyfiK5GxvY5IZZhoIjCX3mMlbMBDQeHOy/EGq5j37
	 vIHJYmERJ0DeiUERsqo6m/DZuC7259krc6nAYIYIFfxFW2xE/VBqlFeCH3rIr2KcIvXe4
	 xaHZxFGXIumLATmzTGTZjSqmF/xGWH39pOSv1W+T5oAXeZ23Teew6cjTr0Y7oOGKFuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Xcm+k/KUd7f5bo4G+sxM2TIZFrwhWa8obeWLbtWxZ1U=;
	b=GXLRjuQCuZ4fAhxqTllJ172No6JaEf8IFWFTchL7dEDo5KrSEoO85xSjPekJpfJp22BV
	 s2UxA20eJqEquYswpCHhPVIAtIV0HHV1ftTAl2ApHhyAeaRzBqKmfQyhDmrKFFuHzU7uf
	 YTAhjjRA8kFQGlQ+4tGOSubqZocNLLUV1jlS+2wBuqM/MIYKZ/5862tY8TOxBvUk8jMRC
	 Kb/q9EDSGuSZY8MmHguG50wgyalc6d3G4+QIBqnUPb6t+a0VsHv7F6nXuae/7W+TLjyf+
	 wUpDHSzhiCpCyT3l0tb164qOhNUPUMobyz0t+N1HI33WY4e3Vo5e3CZ8WdLiyhR8T8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owpEs5du;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.7
Received: from mail-vs2-f7.google.com (mail-vs2-f7.google.com [74.125.227.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34262606A334
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 13:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34262606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owpEs5du
Received: by mail-vs2-f7.google.com with SMTP id ada2fe7eead31-7dd76479f37so13857137.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 05:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514237; cv=none;
        d=google.com; s=arc-20260327;
        b=VFWfWJkWAOtAmbjCtzIISWKS8VtHg76wVbjFImCM+ne6xC9Hz6Y54VlTegF6mboCXl
         K6SL0Ig0UDY1qq3uc7Z7PomVGP3nSTAnysIvY0uHKZadMKsmkn3NAySQHgYnskIi7or9
         zOgqdRgd7caD3A/4bFiSDXYmLWV3D1dTwVaIKkl0KI03pnBFEk9rVi3a5p3wNsJSK32O
         gSDpbu2C5ZvFm5U0XqGIvfsV+f9NA4Vzfw++sWmRb8oiLKjal6/giCyydlZWpZ15ZplG
         BA5g82bdLsh/WMQNgGiCOdlXCHBVpO2ChTh9NIwVnaWZEum1ZO/0zh+wYqyLqdTn1cnM
         b8HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Xcm+k/KUd7f5bo4G+sxM2TIZFrwhWa8obeWLbtWxZ1U=;
        fh=JKT71z0+OuLqC1WVh5DPQ6MzMo3B4Ez2DHUuH/CtXXc=;
        b=UG6yzKpBXzvCE7uC8lTLqvKzLlTj3cgQjjy5gKzb1B2V8dQ9s36C5QIGfXHTp4VbT7
         XyiesSZCy/9DOIBbA7QezWyL35Fp2UYC+Xr3QNpO7QmruKs/2/Eummu3flWsNT7+mn9n
         w0fs2KBJ2CNn9i5VRw3D8dTMQDK4rkXL9TxKkLFqGt4hSydXINYbcEiZ1GGdztibdC6y
         lUgBuk/tPvc8U1G1k9CNRjehgqLFt12mW/V++Fpqr+TW9RSxwqEWPer9JwEHI9f+fePk
         vs11LDN8Y07KH9gG0IX4qM3eBheigXY7ZkTSD0Z+jmZbzuh3Ffx0IUP9tE/0sXjwf9qT
         incw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514237; x=1798119037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xcm+k/KUd7f5bo4G+sxM2TIZFrwhWa8obeWLbtWxZ1U=;
        b=owpEs5dum7HqM7hN2sPR0CdDB4RreHZ+j3gJoNH58MENmSguWnM28gkTAQ3bRZNZYb
         IdFGmRtJIdkk8KQXwNXQOw0VYJGgzfTwGPzCdjm4h3BDpaMvZYAqA+bTk2WPn6Y3LPaJ
         JnU6uVqHgPC/irgD0HiWiiyexyHjr+IvVp0bfGG5SQkjpsSFfqlRC1D9z17GQUJkUrX+
         hBTl3i6qlKcn8Iox5lLW7mNLhsI6i6jBwQUkOrGu6C7tEiLtT3P/bMaPhHb6mAvME4tZ
         qT0g195fQ1WU7TIdn3vBsV1wMZbEKoWRdNJnY4yuELv0ha+AXbWZk2DB4GKK9pGzcZX0
         S8EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514237; x=1798119037;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xcm+k/KUd7f5bo4G+sxM2TIZFrwhWa8obeWLbtWxZ1U=;
        b=QA8P5GCoLOsFaCa63X5bi1UTKgMXVN3qlQmP4tOV9S5xydrPeuL5zaqyGfDOELMVYp
         OmUlfKJdnpYCXW/oxxdXeKTCZcr6pBeTxqQEsFkQZ62A4l3txemzUCbZdsLeQfOsAhaU
         HysWUQBGQdu9R0zoY04gdf/GGH/UiIZiicNhUaNB4v4ksiLqHYCb0I1mIt1GfYduDF7o
         DBb+/EjU0FrUiWq5Rv1sEOdwramTU1mIa/W8eMd1seC7iIwnNSdFosx0Hij9j3zqrSum
         FKYxU0jXc0xqtsvrZ5w/ZuoFZiuVHd79r3FwX6Fhe6Q4IVKpOcb3g0WmcAMiIfTIDOZY
         Dtcg==
X-Gm-Message-State: AB4q+uGdp1HY90jcp9T3rUYO1ZAZsoh68cccEX6ENvtqeI36tcIMWked
	63ojELXnDtRbcGnB7Ucoxga6TsqDMOHNYo4bty1bmV7RTgity+NLiqEsr4BV3Tq0UQDaJFoFEFV
	m4UGcvLYZeH0w/o8hK4sHSzp7fgYNMqjei8tmtHUjx/xD
X-Gm-Gg: AZFdTZeqOvpiMF0h0AAOs2ckQwurk4MFq5soZU2baaOm6s2T+oDUzx6Uau+kx1INLjz
	T2krmQYlaYZyq/ewOMhg2L4xCaXhh7PkhfLZDKxBnCLyjrNtM+FRl0PmqENOeqEwSBgpUwDGAlt
	Vr7P3WvAH87KJGgFpdWRPK2uruFDoic6RDBhhFhWeizRdqQ4m66vT4XemxSlD600ft8Zsb8Bfu0
	3TLKIFizKRscbRiWSo+xqy4ycq82ocvc4uchLP4nmGQLALluXYZAoa6q0zMAY4PiBX+xuqWPedH
	RTg8aAeeB5d6qqnwzEnu+5Lxl4yl/KFMcz6oPI73u0VWJcBxQ41vtaEIYVTls+Wgbw7fgdAtzp2
	OfaxNqQd2WtEmew6jNwm5XcopIazEXDq6RAmbmk3M9u1Q0PQIUlJu2rs5Zxb9PL23h+x/ZSEF5u
	47/D9EpY2UzYMBznRM26+ZVHwzYmN44CbEPrysOsrbWkXbSjs=
X-Received: by 2002:a05:6122:3384:b0:5f1:9db1:1a18 with SMTP id
 71dfb90a1353d-5f1bfb91da3mr495777e0c.16.1797514236955; Thu, 17 Dec 2026
 05:30:36 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217004214.3393410-1-pablo@netfilter.org> <20261217004214.3393410-3-pablo@netfilter.org>
 <179751081706.6107.14132563313416466562@gmail.com> <ayPZzYq-K0964Bwf@chamomile>
In-Reply-To: <ayPZzYq-K0964Bwf@chamomile>
From: Ran Johnson <johnsonrano@gmail.com>
Date: Thu, 17 Dec 2026 22:30:15 +0900
X-Gm-Features: Aa3M54qNtn9Lv38TbcrHdNtZCOWFfRXmTaZqNsO_8qhov7LbPSSS5Gb-CnIQeXs
Message-ID: <CAJobxikNqyuP36uH3BbmY_984JTURwxO6S3255q3j_QQ2he-8w@mail.gmail.com>
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>, 
	Phil Sutter <phil@nwl.cc>, Lorenzo Bianconi <lorenzo@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 01:47:09PM +0100, Pablo Neira Ayuso wrote:
> The tweak to force FLOW_OFFLOAD_XMIT_DIRECT with NF_FLOWTABLE_HW_OFFLOAD
> should be removed IMO.
>
> With this 3/4 it should be easier to make so XMIT_NEIGH can be used
> for offloaded flows, it will be just a matter of setting h_source when
> XMIT_NEIGH and FLOW_OFFLOAD_XMIT_DIRECT. The nf_flow_table_offload.c
> will need an update too.

Thanks. Will you fold this into this series?

> The issue you describe happens with the beginning of the IPIP support
> in combination with hardware offload.

Removing the tweak depends on 3/4, so it cannot go to nf. Should nf get
the one-line !info->num_tuns check as a stopgap, or would you rather
leave nf as is?

One thing about 3/4 together with Lorenzo's IPv4-in-IPv6 series [1]:
nf_flow_dst_check_neigh() picks the neighbour table from
other_tuple->l3proto, but for a tunnel flow tuple->dst_cache is the
outer route. For IPv4 in IPv6 the check then fails on a healthy flow,
so the GC tears it down every 30 seconds and the next packet offloads
it again.

I checked this in a KVM guest on a 6.18 backport of Lorenzo's 1/8 to
5/8 and this series, without hardware offload: a 70 s UDP stream over
an ip6tnl tunnel was added to the flowtable 3 times. Taking the family
from the tunnel brought it down to once:

if (other_tuple->tun_num && other_tuple->tun.encap_proto)
family = other_tuple->tun.encap_proto;
else
family = other_tuple->l3proto;

nf-next has no cross-family tunnels yet, so this only matters for
whichever series goes in second. I expect IPv6 in IPv4 (SIT, Lorenzo's
7/8) to hit the same check, but I have not tested it.

[1] https://patch.msgid.link/20261207-flowtable-sw-accel-ip6ip-sit-v4-1-7c5cfc0eb94d@oss.qualcomm.com
