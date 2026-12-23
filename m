Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048830;
	b=3sp1V/cZ+eAv/HRuhImyZSIAX6u80IdGXPyRUL54ni0r5F7Wd6cuEEfvvKgfRpL6ZSux
	 aAZ/U0zPchtQc8BrJ2LUd5F+MA6IkRl6OOzMTBxNLKg704eYoFHroaQoALkFdIFMJr88w
	 iBiwRqm1/t+BbzS9ZQzrdtQr6HBRHjzKYNDFDSx9bAGl+SlQUWPmaoOdB1+E5j1sURBge
	 5zrdzokgWXVBiFzc3Ddz4fGZeRRf31oMmMM6BlUtby8yTWz0BJJofB4fivsV0Ab5n4j1p
	 6Wd9fgQ4drqSz2OqWp3lF/7qmFl9k24yB+g2RjdlKomjRYPpQDZg2W5AGzrsY1vvaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048830;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=k+6zlbCkZmp/7C4PG4lel1JxrGMZJUvx9V5fSzl4LTA=;
	b=RFlDzCl5GP0a+3v37mDGzaQD/82PuznIgL+CvPXcXP0vPftWupQ8F1n8Slq5nYwzEHC0
	 1gLrMzVLae2v+BF8rtbHP8innWX3P1me4y64UIV9hrARtscwaYTyDToeyhGOhy3MxtzYZ
	 E6tDpyRXMcfvXmSIRlJZOb8y3bFVWA7ipgfmFk2qasN7gtVBsSp1/Jv+ZfBznzqEqdI5n
	 U/sUzd/ZezPsbUpQH1XvclfOKQjyhQi9ZNBYBXJqZQcZ6dLevjOGuavLdd7Bk7ZoMOVLD
	 C1QvgvU9JC485wOfJUMw1e0u4dha1gFf53vEg2pElwaNy5bKv3ZZZQx+aPAzhv0q7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=zuzuqRi1;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=A8tpBhdm;
	arc=none smtp.remote-ip=54.240.27.234
Received: from a27-234.smtp-out.us-west-2.amazonses.com (a27-234.smtp-out.us-west-2.amazonses.com [54.240.27.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E27606A333;
	Wed, 23 Dec 2026 18:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E27606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=zuzuqRi1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=A8tpBhdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798041897;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=m+rGCAVOz5WrwgwipFneag4Vf2Qbdga5mqb/dOVtf98=;
	b=zuzuqRi1MIeYV+vT8/uhVW9uqzxXgNzM9ikok90K8INa/yJpa0X4aNSk6yNOyh9W
	7WpZ5j0pinb5zpUc/5X3pKNk4RS5Ahy/XqhvSoW3Ca3WQahQR1ThLBX3pJisdOBN3YR
	ZnfDUAqIksI/0tY3SGPbMB1ptcQVmrVM2HQy6VEk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798041897;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=m+rGCAVOz5WrwgwipFneag4Vf2Qbdga5mqb/dOVtf98=;
	b=A8tpBhdmz5aace28zAIq0/gmg0ss6MebKrzBbTN/3pO3AF6cB3O6SMhL52yZ2cQY
	GhUGaKyoR/ChxdrADfO8+ZlFhUNMb8MsNWfz5/NBP/CNmCm0ceTEJt/IAfQVsTiaqIn
	6UyJOrYDKi61JUAbwEjTIDHd34w8voValjH0sGTQ=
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
Date: Wed, 23 Dec 2026 16:04:57 +0000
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
In-Reply-To: 
 <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
References: 
 <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com> 
 <20261223160438.24867-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdkvdZP80XY0QMQGqk/Lk9Gfkh8Q==
Thread-Topic: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798041895
Message-ID: <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.234

Hi Lorenzo,=0D=0A=0D=0AThanks for working on this. My ISP provides IPv6 o=
nly through 6rd, and=0D=0AI'm working on tunnel offload for the Airoha AN=
7581, so I'm keen to see=0D=0ASIT support go in. I tested v4 in QEMU (arm=
64, KASAN and lockdep), as=0D=0Aposted and rebased onto Pablo's v15 [1]. =
nft_flowtable.sh passes on v4=0D=0Aas posted.=0D=0A=0D=0AI ran into two p=
roblems.=0D=0A=0D=0A1) SIT and 4in6 lose data with "flags offload".=0D=0A=
=0D=0AI tried a 20 MB TCP transfer over each tunnel. With v4 as posted,=0D=
=0Athe receiver got no data over SIT and only 2,816 bytes over 4in6.=0D=0A=
Without v4 both transfers completed.=0D=0A=0D=0AJohnsonRan reported the s=
ame data loss on 4in6 [2]. With v4, h_dest=0D=0Astays zero for both tunne=
ls.=0D=0A=0D=0APablo's v15 3/4 fixes this for 4in6. SIT still fails becau=
se 7/8=0D=0Anever fills in h_dest. With 3/4 applied, SIT loses data witho=
ut the=0D=0Aflag too.=0D=0A=0D=0AThere's another problem when the flag is=
 off. The gc check in 3/4=0D=0Atakes the address family from the inner pa=
cket, but the cached dst=0D=0Ais the outer route. As JohnsonRan reported =
[3], 4in6 flows get torn=0D=0Adown every 30 s. On SIT, KASAN reports an o=
ut-of-bounds read in=0D=0Anf_flow_dst_check_neigh().=0D=0A=0D=0AI applied=
 JohnsonRan's gc fix [3] and copied the next hop lookup from=0D=0Aipip_fi=
ll_forward_path() into ipip6_tunnel_fill_forward_path().=0D=0AWith both c=
hanges on top of 3/4, all these tests passed.=0D=0A=0D=0AIf 3/4 goes in f=
irst, could you include both changes in v5=3F=0D=0A=0D=0A2) 7/8 breaks so=
ftware offload for some sit devices.=0D=0A=0D=0AOn nf-next, a flow into a=
 sit device listed in the flowtable is=0D=0Aoffloaded, and the device bui=
lds the outer header. 7/8 returns=0D=0A-EOPNOTSUPP for "tos inherit", 6rd=
, 6to4 and ISATAP, so those flows go=0D=0Aback to the slow path. OpenWrt'=
s firewall lists these devices, so its=0D=0A6rd users would lose offload.=
=0D=0A=0D=0ACould ipip6_tunnel_fill_forward_path() just end the path on t=
he sit=0D=0Adevice in these cases=3F=0D=0A=0D=0A        path->type =3D DE=
V_PATH_ETHERNET;=0D=0A        path->dev =3D ctx->dev;=0D=0A        ctx->d=
ev =3D NULL;=0D=0A        return 0;=0D=0A=0D=0AI tried this on top of the=
 changes in 1) without "flags offload".=0D=0AAll four were offloaded agai=
n and nft_flowtable.sh passed.=0D=0A=0D=0AI can send patches for both iss=
ues. I'm happy to test v5 too.=0D=0A=0D=0AI'd also like to add 6rd and 6t=
o4 support to the tunnel path once=0D=0Ayour series is in.=0D=0A=0D=0ADis=
claimer: An AI coding assistant wrote and ran the tests and helped=0D=0Aw=
ith drafting this mail, but I reviewed all the output.=0D=0A=0D=0AThanks=0D=
=0AJohn=0D=0A=0D=0A[1] https://lore.kernel.org/netfilter-devel/2026121700=
4214.3393410-1-pablo@netfilter.org/=0D=0A[2] https://lore.kernel.org/netf=
ilter-devel/179751081706.6107.14132563313416466562@gmail.com/=0D=0A[3] ht=
tps://lore.kernel.org/netfilter-devel/CAJobxikNqyuP36uH3BbmY_984JTURwxO6S=
3255q3j_QQ2he-8w@mail.gmail.com/=0D=0A
