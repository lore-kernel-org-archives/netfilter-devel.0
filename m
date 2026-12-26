Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276815;
	b=MWmJ64IR0ZtsMGwMx40EoCKEkUYNuFXNLBV8+Q0aWzKKDLjiou/No9JQv4VfnLLaU+P8
	 Z3Rq58fqkM4KBuvnwZR1nFtHNgc6aC7aR6dK/KPHBDQSWXts47pSPsQj2sRYpurq2p/b5
	 6bHkdJL4oskbreAsrT/+PH/S+n1NPIVbhpRpfkSEuEksUv4zh8QaNv9oNxcraLJuT87cm
	 CxOb/EM3H6KRBnhnY1FF+3dODF6e1JsrsPeKotJNrUbLVEjN9V6R26AJZSoq0kqYSkjus
	 /MZ5Bqp/xQ99PxZO7EupTQ7cl4eB7NQjsLvZsQ4NfmU2M+XLvg6zjaehvefGTcilrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QCw2R9zsoSg+V+1jlahD9ezHyBPP32M+fYt5Tz77hZY=;
	b=US7hrz4qSidajm4ujrJMjzkPaFgrIOKIivqkI420RpzDErUJ9nmm1EJy+WBmVang/qos
	 H6hRkfzzyBsqUt0zNNcCT75FfMBnlgEsdD1ZYcEwex8h3Df2yuOmI/t9hLFAf8+rXYQyn
	 mGJPfq6ejEMR0CXFSYnRNg52uKNU6jmycVfdPe6vNeeb5CmARqazvfSYjb5MCfLtY3e1z
	 sMTsJfdM2KMDWmzmhpomajiiYNKqoNPoiQCGtfdqtv+g2eHJxzusklm6zGQ1eNElu551G
	 FeJuOyfrnGBcwfc7nO2lls0tvelcBMU2mzhbr7c7mdlTHTm+XPwna3doXmB2KqHbnuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWt8ubjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BYxSnfS0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D08606A323
	for <netfilter-devel@vger.kernel.org>; Sat, 26 Dec 2026 09:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D08606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWt8ubjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BYxSnfS0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7bDxP3881918
	for <netfilter-devel@vger.kernel.org>; Sat, 26 Dec 2026 09:20:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QCw2R9zsoSg+V+1jlahD9ezH
	yBPP32M+fYt5Tz77hZY=; b=VWt8ubjkepM17xA1QJu9lDWd2NCtDhdSr/2W0ZuF
	LwRCTe8OOKcoy1BV9k4aL8KyP2eszd99lboTLqyLcPYZLXcDFUCDAzcUgTKEFB9Z
	IXm7afHZWlxheMriXPz5vIC+T7bKG2SpNehiMFbT3zTouRfDP8SdBUeiKOpshl+D
	Sc8vo982KHwa6puxr1E3PMlrMtusocAtPdi7rQLGxFVpvWehUXpRf1RxyY6IoqwF
	uEzlPWQw1n/S8jeiOr+MwBkHryj6gfZU7omuGZtipC72nuDWYAefUBANZEIQT97x
	HAS8Xht3MoYlX9rh8E4U6dDMrF/hx0UxpOzLLMPk2MUhFA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9raud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netfilter-devel@vger.kernel.org>; Sat, 26 Dec 2026 09:20:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so789849885a.3
        for <netfilter-devel@vger.kernel.org>; Sat, 26 Dec 2026 01:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798276813; x=1798881613; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QCw2R9zsoSg+V+1jlahD9ezHyBPP32M+fYt5Tz77hZY=;
        b=BYxSnfS0bPdoykpobg+fZdgS/aIXWRGpVyFnMb9R3ejRTF4OktBlSdqQ8LZtJ9mtCt
         p3KRmkiZKMDbRlFqTC9Kc556pld5Cy2jc+ZFscbIxufZvqYVDSgwxW0BnBmGDEx6aZRr
         MgSUslxa9TMZQTsoM2V5LZcZ8EJy0IQ/+tJd3z56ST/gvTiOjyUXzUEMrojyIYHstdsq
         h5GMFtJGeFfkOt+SVqzuRV596I78MVTcthcHd5pHqCpXT2SER3HorD2hDXfY8VhDYV9y
         3Pj3gAwcHW1Fol+mKfkPtl4nB9zPEN/NkDMnp/HqPS91eSWkeC7vBBbcSG0DW8AJ2Czy
         JuJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276813; x=1798881613;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCw2R9zsoSg+V+1jlahD9ezHyBPP32M+fYt5Tz77hZY=;
        b=2FJQR8xdZxMX/Me19OlsF9Q5ahaQyO0RzmSRJ4UGeXew6VOSJzbIaGuRb90MwrkAL5
         KL4Anm2Tg9R/BdBzP4iGQGCXXdN/+ENzhGV7JWF3awYoZocGMjtzG9DdyEu3hN4mtm9i
         23hnr9dmAk//SbzoYx8JxRNtfX+TtIcEVabpOS+U06S8yNwqGK7IacM7/jeWdJbpKBQD
         isAVZ9baa7yjqIX59Bnwf8LbFrMHwuiAVzmWVN+yqiSmMo5FKdPXqnlvGVrIjLYrQfps
         sT9991n7vSfLclxkSaFqqhjwgu2h98CEWuSe0ydXnNebH7MtOWYXzfz0uVcdC0z0l4ir
         JU5g==
X-Forwarded-Encrypted: i=1; AL+hErGhHdhc2fbMmluV8iwvbzWjsJtR8Ya472p7GhkWXs52fu8LUhKgMxPMb9sAirhhXf68te6aIu8na9UkWTNyZcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvPi9XjKDb3VHV4AlC2/pITNGdl+WwjpGr42DstNvsjXD4Fl+N
	Nv4JkAKqtwhreDGD8Scb9ABCP8xqT5OnkdrDwHNB/oO+W4tne2EWlZsASPUronz/737c5bT0iEQ
	ufvZu3Z3o3xblwFXDSnkTvJCdA2Szctqjq0QOFa1oZkZOTwLvgkOOMsCxTvEMvJLa43WVJWI=
X-Gm-Gg: AZFdTZegIxzk0rwqyVITVrFIF6lBlmspDVFm6a77CLJuC0Xh94xnifvLipoXk3ZS7tg
	6nKxyDMWFTUfR9BcPQJQ9whmgDmomha/YDIQTy623Az3tDnZHJhenllIeZGuIaxM18d/kAXY8SF
	G/l/r1dYfLAoCVRvHjWK3xxOJzCDVf7p1rARYEwue6/1zWvdFcYnthgAfMQ3otdBdAlwM33rhQz
	wbn7KQaYhy9mKFWdR1391S9XPgnqEvcJInKwbwVLztqKzCz+D7i4tkuolmd8DyoZNexy8AAHH1c
	uhDp/xSg/otPq9dcYNr4l9pWVEVid1gsjan1D9RmqZvKKHJLXOEE/eQG6rdnA7m7wbY858kvD27
	5pUVyL9G7EFez45Z6rz6CO3tx+79311n2S9xgkQM9R01UoEARajAZa2fRuHsl8JgOHqMFf6yYyx
	IsBAYDPef3t6DIRB8FOk96
X-Received: by 2002:a05:620a:2985:b0:956:2e6c:5938 with SMTP id af79cd13be357-9562e6c741emr2566307785a.8.1798276812604;
        Sat, 26 Dec 2026 01:20:12 -0800 (PST)
X-Received: by 2002:a05:620a:2985:b0:956:2e6c:5938 with SMTP id af79cd13be357-9562e6c741emr2566304085a.8.1798276811897;
        Sat, 26 Dec 2026 01:20:11 -0800 (PST)
Received: from localhost (77-32-99-124.dyn.eolo.it. [77.32.99.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm25404856f8f.32.2026.12.26.01.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:20:10 -0800 (PST)
Date: Sat, 26 Dec 2026 10:20:09 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: John Morkel <john@morkel.me>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
        Phil Sutter <phil@nwl.cc>, JohnsonRan <johnsonrano@gmail.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Shuah Khan <shuah@kernel.org>,
        "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
        "coreteam@netfilter.org" <coreteam@netfilter.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Message-ID: <ay-GyG8uqw-aCaA0@lore-qca>
References: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
 <20261223160438.24867-1-john@morkel.me>
 <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
 <ay1ZGQI2_qd0BVi6@lore-qca>
 <20261224202702.35055-1-john@morkel.me>
 <010101a2a9bcbd54-ff4dca94-5856-4122-beb1-3391e1ce4081-000000@us-west-2.amazonses.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="JD1wYH8/eTzlr+mz"
Content-Disposition: inline
In-Reply-To: <010101a2a9bcbd54-ff4dca94-5856-4122-beb1-3391e1ce4081-000000@us-west-2.amazonses.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b2f86cd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=oN7owVyBLNHHe3W6XE6vpg==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=NlFq9mMKUdf1zA7Z6RoA:9 a=CjuIK1q_8ugA:10
 a=9Ds__mjdj6jpXScu3I8A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: frdLNjXYAd_y08tZzDc9YnRIsgXlriAK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAzNiBTYWx0ZWRfX4wZ45dJeyGXo
 hmVotFB99vEP4Js907I167ktjRbtYXmVhxCoYZ0oSibQ6ABYF1H5l/ttz2lH8HIHpZfw5RKgRqv
 yMAN4+pRgdj0hX+6bLHEppiHw2bIq7rRXuZ2WgPLXhnjOPLaWCfu/XGldhHydJofpSr9RkDKIAP
 gbxxBnK4IkXLi5ZunHgFFkIMzR3OEwittRWN34nh0/D/66qBmJ1u0q6v+iqwhN2ittnXi4R7PRl
 4Q0u19C7p916L6CxiK4FbiS309j0OkGZn0neYaAnlcOyKu+2pdQ1DZRQcW+xEuzvpYoqi4iUlvl
 mjSZkX0ywi6QWMiGgscCKQj2sNUcWQrWFafhrCviRA9j4NE/WBm1ksPO6U5Nxhfss5sve8RHPSy
 q+7cYFRQn2dwxMk1jXznW/4OLy7dmWnMgwM+Mb5h3JkETKZ9jDNfGh10jqSsblcxRWQ4TRsowjz
 eB5bct1y3nxEdlP7lRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAzNiBTYWx0ZWRfXxTR/yiua4SAJ
 gNH+FoWnPQ+I9idTkzm6D+H1Gpj0rQfWCeYa4x8oS6LTbLWu1T680E4phGKgFd0Nfg6rmrTgQyH
 1+nSrF1OxxbF7ASE0V/rkonXPwNuGzw=
X-Proofpoint-GUID: frdLNjXYAd_y08tZzDc9YnRIsgXlriAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260036

--JD1wYH8/eTzlr+mz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi Lorenzo
>=20
> > Can you please test this series on your setup? Thanks.
>=20
> I tested 25c33177bd0a in the same QEMU setup. The "flags offload"
> runs use a stub driver that refuses offload for any rule, so nothing
> was hardware offloaded.
>=20
> I repeated the 20 MB TCP transfer and both SIT and 4in6 now deliver all
> the data with and without "flags offload". The nft_flowtable.sh selftest
> also passes.

Hi John,

Thx for the report. Do you mind if I add your Tested-by in the next iterati=
on?

>=20
> Two problems are left for SIT and 4in6.
>=20
> 1) The gc check still uses the inner address family.
>=20
> Without "flags offload", SIT and 4in6 flows are torn down about every
> 30 s and then offloaded again. It takes a flow longer than 30 s to see
> it. With SIT, KASAN also reports this:
>=20
>   BUG: KASAN: slab-out-of-bounds in nf_flow_dst_check_neigh+0x1014/0x1064
>   Read of size 4 at addr ffff0000071a76d8 by task kworker/1:0/25
>   [...]
>   Workqueue: events_power_efficient nf_flow_offload_work_gc
>   [...]
>   The buggy address belongs to the object at ffff0000071a7600
>    which belongs to the cache rtable of size 176
>=20
> nf_flow_dst_check_neigh() switches on other_tuple->l3proto, so it reads
> the outer IPv4 route as a rt6_info. With JohnsonRan's fix from [1] on
> top of your branch, 100 s flows stay offloaded and KASAN is quiet. As a
> diff:
>=20
> --- a/net/netfilter/nf_flow_table_core.c
> +++ b/net/netfilter/nf_flow_table_core.c
> @@ -596,12 +596,19 @@ static inline bool nf_flow_dst_check_neigh(struct f=
low_offload *flow, int dir)
>  	struct flow_offload_tuple *other_tuple;
>  	struct neighbour *neigh;
>  	struct net_device *dev;
> +	u8 family;
>  	u8 state;
>  	bool ret;
> =20
>  	other_tuple =3D &flow->tuplehash[!dir].tuple;
> =20
> -	switch (other_tuple->l3proto) {
> +	/* dst_cache is the outer route of a tunnel flow. */
> +	if (other_tuple->tun_num && other_tuple->tun.encap_proto)
> +		family =3D other_tuple->tun.encap_proto;
> +	else
> +		family =3D other_tuple->l3proto;
> +
> +	switch (family) {
>  	case NFPROTO_IPV4: {
>  		const struct rtable *rt;
>  		__be32 daddr;
>=20
> 2) sit devices with "tos inherit", 6rd, 6to4 and ISATAP still lose the
> offload they have on net-next when the device is in the flowtable.
>=20
> This diff on top of your branch and the gc fix brings all four back, and
> nft_flowtable.sh still passes. I tested ISATAP only without "flags
> offload". From the code, the FOU/GUE, xfrm and cross-netns cases lose it
> the same way, but I haven't tested those and the diff leaves them alone.

I agree this is correct.
@Pablo: can you please add it in the next iteration of the patch? Please ad=
d my
Tested-by tag in the next iteration.

>=20
> --- a/net/ipv6/sit.c
> +++ b/net/ipv6/sit.c
> @@ -1495,10 +1495,18 @@ static int ipip6_tunnel_fill_forward_path(struct =
net_device_path_ctx *ctx,
>  	struct rtable *rt;
> =20
>  	/* NBMA tunnels (ISATAP, 6to4, 6rd) resolve the outer destination
> -	 * per-packet from the inner IPv6 address; not offloadable.
> +	 * per-packet from the inner IPv6 address, and "tos inherit" needs
> +	 * the inner DSCP: end the path here, the device adds the header.
>  	 */
> -	if (ctx->dev->priv_flags & IFF_ISATAP)
> -		return -EOPNOTSUPP;
> +	parms =3D rcu_dereference(tunnel->sit_parms);
> +	tiph =3D &parms->iph;
> +	if ((ctx->dev->priv_flags & IFF_ISATAP) || !tiph->daddr ||
> +	    (tiph->tos & 0x1)) {
> +		path->type =3D DEV_PATH_ETHERNET;
> +		path->dev =3D ctx->dev;
> +		ctx->dev =3D NULL;
> +		return 0;
> +	}
> =20
>  	/* Cross-netns tunnels need the xnet handling done by
>  	 * ipip6_tunnel_xmit(); not offloadable.
> @@ -1506,14 +1514,6 @@ static int ipip6_tunnel_fill_forward_path(struct n=
et_device_path_ctx *ctx,
>  	if (!net_eq(tunnel->net, dev_net(ctx->dev)))
>  		return -EOPNOTSUPP;
> =20
> -	parms =3D rcu_dereference(tunnel->sit_parms);
> -	tiph =3D &parms->iph;
> -	if (!tiph->daddr)
> -		return -EOPNOTSUPP;
> -
> -	if (tiph->tos & 0x1)
> -		return -EOPNOTSUPP;
> -
>  	/* FOU/GUE encapsulation is handled in the slow path by
>  	 * ip_tunnel_encap(); the fast path only pushes a plain
>  	 * IPv4 header and would skip the UDP encapsulation.
>=20
> A plain sit device loses it too if the flowtable is in an ip6 table:
> "limit cross-family tunnels to inet flowtable" refuses the path. On
> net-next both directions are offloaded there. The diff doesn't help with
> that, and I don't have a fix for it.

I agree with that change but IPIP and IP6IP6 implement this logic. I guess =
we
can change it for all of them with a dedicated patch. What do you think?

Regards,
Lorenzo

>=20
> Could you include both diffs in v5? I can send them as proper patches if
> you prefer.
>=20
> Disclosure: an AI coding assistant was used with this work, but I have
> reviewed the output.
>=20
> John
>=20
> [1] https://lore.kernel.org/netfilter-devel/CAJobxikNqyuP36uH3BbmY_984JTU=
RwxO6S3255q3j_QQ2he-8w@mail.gmail.com/
>=20

--JD1wYH8/eTzlr+mz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay+GyAAKCRA6cBh0uS2t
rC0WAQDFI9GwqxLcQt0mSZ9e5r5Ez6SZv/zb/2FKRwNckTMk/wEA9rFeHjgJRxVx
im56D/h0yXYnjVqbpWtzeoAKxv7pvg0=
=Yj5J
-----END PGP SIGNATURE-----

--JD1wYH8/eTzlr+mz--
