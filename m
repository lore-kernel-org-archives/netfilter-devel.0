Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144049;
	b=mqU+mAgSQcF95hR6txOYqcEOKYiJeknQk9kQkTKSKdydzzynT1oFTVWaqpjRvVWeEScH
	 KoFB2Z/3fkOqABOserkfqZR9PnTMcV7rn023G5IMEKAaXQZK1VkmscTVRvX8fyWBG8+O/
	 rli62K6+Tkj7kz0smMNJn4UtjwImaXHPFCXUS0CFYPaxefHy6qL1xEcdF1FuGRt4te0Lf
	 KLwcEMkXYXq4Mp6fdn6xMbo+mY7p/+BDBOUjaMClKtniQBTqfqeVZw5N49KYsdR96v8ti
	 ofR0RUpYS40G7RzLDlRmuy5rQl59SGK1X6Kdktf2GJeKB/WDmU2U/nUbDsLLHeBYz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144049;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=chaDZgcba25FHFE4xTdRuCS+xe0HiBSdXbFS4upjQ2k=;
	b=eNBnjU1KVP9xs+MpOB3r2Iia0VmrFgOpdL8SQKZIDtHliWSLxObUvanp37WVpwOgQPAh
	 Bkc2ne4AjrvHlufb89D6uvDh03gdMqEA+RDtcYzoKQTptEXdcm2tT5vfqE1uhbGPbGggr
	 OpowVvKXr+SPjnHaEz+plaI6Npg62rFZdJbJadmdsuu3wwk7ZgQHwm90t+gN4HK4BPJNc
	 p5usBo40DfOh633gTs6AlWMdvodhGhEWfgPBorPLyZY1e1vhWPd9pKE6EKYK+SSb7SOZe
	 43IyKPLfGpU8/4eNHJg0ppjjPH09Eprw0WFMTn28xvzIJaPtzaNmizBtrNFXSmG1boA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b="B6Z/mfoR";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4Z3iG3GE;
	arc=none smtp.remote-ip=54.240.27.14
Received: from a27-14.smtp-out.us-west-2.amazonses.com (a27-14.smtp-out.us-west-2.amazonses.com [54.240.27.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260D3606A31A;
	Thu, 24 Dec 2026 20:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=B6Z/mfoR;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4Z3iG3GE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798144048;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=q9W5H5VAYdoCbDOI/RoDhCye1p4oAha8xfQNryMmV3k=;
	b=B6Z/mfoR27JIikWz22z4spnXzZTwUeFzKaqi10KCQTOKRDY2U0X4Krp1YPHiPP75
	CSM2uNl+7H7R9SwhJ/05YrkxVikc569QPWcr8altIKOVt0a7KJDrF+Kyw9lnyRbZo1Z
	Hq8BRn0iAVg3+q/oZAjFf9K/q61NW1JGuLPn1V1w=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798144048;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=q9W5H5VAYdoCbDOI/RoDhCye1p4oAha8xfQNryMmV3k=;
	b=4Z3iG3GEO+tz6pXN4oio8B/UuMpZC0wxUlcI7v71o8iCRqSb0fAnOzDassaX5KMr
	AzLCYCl69K5NL+inHqqofTCntNjP/h/0JhtNRmU+U5yx1MGSrNTjPqmrwmLlx6u8Mhx
	vLv+fhbK78SG29M/JDLbsj5vr+43vTEJiH9Ni7Bg=
Subject: Re: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Lorenzo_Bianconi?= <lorenzo.bianconi@oss.qualcomm.com>
Cc: =?UTF-8?Q?Pablo_Neira_Ayuso?= <pablo@netfilter.org>, 
	=?UTF-8?Q?Florian_Westphal?= <fw@strlen.de>, 
	=?UTF-8?Q?Phil_Sutter?= <phil@nwl.cc>, 
	=?UTF-8?Q?JohnsonRan?= <johnsonrano@gmail.com>, 
	=?UTF-8?Q?David_S=2E_Miller?= <davem@davemloft.net>, 
	=?UTF-8?Q?Eric_Dumazet?= <edumazet@kernel.org>, 
	=?UTF-8?Q?Jakub_Kicinski?= <kuba@kernel.org>, 
	=?UTF-8?Q?Paolo_Abeni?= <pabeni@redhat.com>, 
	=?UTF-8?Q?Simon_Horman?= <horms@kernel.org>, 
	=?UTF-8?Q?David_Ahern?= <dsahern@kernel.org>, 
	=?UTF-8?Q?Ido_Schimmel?= <idosch@nvidia.com>, 
	=?UTF-8?Q?Shuah_Khan?= <shuah@kernel.org>, 
	=?UTF-8?Q?netfilter-devel=40vg?= =?UTF-8?Q?er=2Ekernel=2Eorg?= <netfilter-devel@vger.kernel.org>, 
	=?UTF-8?Q?coreteam=40netfilter=2Eorg?= <coreteam@netfilter.org>, 
	=?UTF-8?Q?netdev=40vger=2Ekernel=2Eorg?= <netdev@vger.kernel.org>, 
	=?UTF-8?Q?linux-kselftest=40vger=2Ekernel=2Eorg?= <linux-kselftest@vger.kernel.org>
Date: Thu, 24 Dec 2026 20:27:28 +0000
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <ay1ZGQI2_qd0BVi6@lore-qca>
References: 
 <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com> 
 <20261223160438.24867-1-john@morkel.me> 
 <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com> 
 <ay1ZGQI2_qd0BVi6@lore-qca> <20261224202702.35055-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdkvdZP80XY0QMQGqk/Lk9Gfkh8QA7dfSx
Thread-Topic: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798144047
Message-ID: <010101a2a9bcbd54-ff4dca94-5856-4122-beb1-3391e1ce4081-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.27.14

Hi Lorenzo=0D=0A=0D=0A> Can you please test this series on your setup=3F =
Thanks.=0D=0A=0D=0AI tested 25c33177bd0a in the same QEMU setup. The "fla=
gs offload"=0D=0Aruns use a stub driver that refuses offload for any rule=
, so nothing=0D=0Awas hardware offloaded.=0D=0A=0D=0AI repeated the 20 MB=
 TCP transfer and both SIT and 4in6 now deliver all=0D=0Athe data with an=
d without "flags offload". The nft_flowtable.sh selftest=0D=0Aalso passes=
=2E=0D=0A=0D=0ATwo problems are left for SIT and 4in6.=0D=0A=0D=0A1) The =
gc check still uses the inner address family.=0D=0A=0D=0AWithout "flags o=
ffload", SIT and 4in6 flows are torn down about every=0D=0A30 s and then =
offloaded again. It takes a flow longer than 30 s to see=0D=0Ait. With SI=
T, KASAN also reports this:=0D=0A=0D=0A  BUG: KASAN: slab-out-of-bounds i=
n nf_flow_dst_check_neigh+0x1014/0x1064=0D=0A  Read of size 4 at addr fff=
f0000071a76d8 by task kworker/1:0/25=0D=0A  [...]=0D=0A  Workqueue: event=
s_power_efficient nf_flow_offload_work_gc=0D=0A  [...]=0D=0A  The buggy a=
ddress belongs to the object at ffff0000071a7600=0D=0A   which belongs to=
 the cache rtable of size 176=0D=0A=0D=0Anf_flow_dst_check_neigh() switch=
es on other_tuple->l3proto, so it reads=0D=0Athe outer IPv4 route as a rt=
6_info. With JohnsonRan's fix from [1] on=0D=0Atop of your branch, 100 s =
flows stay offloaded and KASAN is quiet. As a=0D=0Adiff:=0D=0A=0D=0A--- a=
/net/netfilter/nf_flow_table_core.c=0D=0A+++ b/net/netfilter/nf_flow_tabl=
e_core.c=0D=0A@@ -596,12 +596,19 @@ static inline bool nf_flow_dst_check_=
neigh(struct flow_offload *flow, int dir)=0D=0A =09struct flow_offload_tu=
ple *other_tuple;=0D=0A =09struct neighbour *neigh;=0D=0A =09struct net_d=
evice *dev;=0D=0A+=09u8 family;=0D=0A =09u8 state;=0D=0A =09bool ret;=0D=0A=
=20=0D=0A =09other_tuple =3D &flow->tuplehash[!dir].tuple;=0D=0A=20=0D=0A=
-=09switch (other_tuple->l3proto) {=0D=0A+=09/* dst_cache is the outer ro=
ute of a tunnel flow. */=0D=0A+=09if (other_tuple->tun_num && other_tuple=
->tun.encap_proto)=0D=0A+=09=09family =3D other_tuple->tun.encap_proto;=0D=
=0A+=09else=0D=0A+=09=09family =3D other_tuple->l3proto;=0D=0A+=0D=0A+=09=
switch (family) {=0D=0A =09case NFPROTO_IPV4: {=0D=0A =09=09const struct =
rtable *rt;=0D=0A =09=09__be32 daddr;=0D=0A=0D=0A2) sit devices with "tos=
 inherit", 6rd, 6to4 and ISATAP still lose the=0D=0Aoffload they have on =
net-next when the device is in the flowtable.=0D=0A=0D=0AThis diff on top=
 of your branch and the gc fix brings all four back, and=0D=0Anft_flowtab=
le.sh still passes. I tested ISATAP only without "flags=0D=0Aoffload". Fr=
om the code, the FOU/GUE, xfrm and cross-netns cases lose it=0D=0Athe sam=
e way, but I haven't tested those and the diff leaves them alone.=0D=0A=0D=
=0A--- a/net/ipv6/sit.c=0D=0A+++ b/net/ipv6/sit.c=0D=0A@@ -1495,10 +1495,=
18 @@ static int ipip6_tunnel_fill_forward_path(struct net_device_path_ct=
x *ctx,=0D=0A =09struct rtable *rt;=0D=0A=20=0D=0A =09/* NBMA tunnels (IS=
ATAP, 6to4, 6rd) resolve the outer destination=0D=0A-=09 * per-packet fro=
m the inner IPv6 address; not offloadable.=0D=0A+=09 * per-packet from th=
e inner IPv6 address, and "tos inherit" needs=0D=0A+=09 * the inner DSCP:=
 end the path here, the device adds the header.=0D=0A =09 */=0D=0A-=09if =
(ctx->dev->priv_flags & IFF_ISATAP)=0D=0A-=09=09return -EOPNOTSUPP;=0D=0A=
+=09parms =3D rcu_dereference(tunnel->sit_parms);=0D=0A+=09tiph =3D &parm=
s->iph;=0D=0A+=09if ((ctx->dev->priv_flags & IFF_ISATAP) || !tiph->daddr =
||=0D=0A+=09    (tiph->tos & 0x1)) {=0D=0A+=09=09path->type =3D DEV_PATH_=
ETHERNET;=0D=0A+=09=09path->dev =3D ctx->dev;=0D=0A+=09=09ctx->dev =3D NU=
LL;=0D=0A+=09=09return 0;=0D=0A+=09}=0D=0A=20=0D=0A =09/* Cross-netns tun=
nels need the xnet handling done by=0D=0A =09 * ipip6_tunnel_xmit(); not =
offloadable.=0D=0A@@ -1506,14 +1514,6 @@ static int ipip6_tunnel_fill_for=
ward_path(struct net_device_path_ctx *ctx,=0D=0A =09if (!net_eq(tunnel->n=
et, dev_net(ctx->dev)))=0D=0A =09=09return -EOPNOTSUPP;=0D=0A=20=0D=0A-=09=
parms =3D rcu_dereference(tunnel->sit_parms);=0D=0A-=09tiph =3D &parms->i=
ph;=0D=0A-=09if (!tiph->daddr)=0D=0A-=09=09return -EOPNOTSUPP;=0D=0A-=0D=0A=
-=09if (tiph->tos & 0x1)=0D=0A-=09=09return -EOPNOTSUPP;=0D=0A-=0D=0A =09=
/* FOU/GUE encapsulation is handled in the slow path by=0D=0A =09 * ip_tu=
nnel_encap(); the fast path only pushes a plain=0D=0A =09 * IPv4 header a=
nd would skip the UDP encapsulation.=0D=0A=0D=0AA plain sit device loses =
it too if the flowtable is in an ip6 table:=0D=0A"limit cross-family tunn=
els to inet flowtable" refuses the path. On=0D=0Anet-next both directions=
 are offloaded there. The diff doesn't help with=0D=0Athat, and I don't h=
ave a fix for it.=0D=0A=0D=0ACould you include both diffs in v5=3F I can =
send them as proper patches if=0D=0Ayou prefer.=0D=0A=0D=0ADisclosure: an=
 AI coding assistant was used with this work, but I have=0D=0Areviewed th=
e output.=0D=0A=0D=0AJohn=0D=0A=0D=0A[1] https://lore.kernel.org/netfilte=
r-devel/CAJobxikNqyuP36uH3BbmY_984JTURwxO6S3255q3j_QQ2he-8w@mail.gmail.co=
m/=0D=0A
