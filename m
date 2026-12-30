Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652516;
	b=4bzDI5ph//6w0VBJbwNpI8MHMS/L36YAEdp2WmkQlJ8XhGPrIhtdyQBMOgH2dT5aFr1H
	 4etW5YRH6Dnm3X0k2Fy6y6cVt3Y5iQI/aIrSMXQ+FsFSRCJMXhDNoTn8uHh4MYEBR7/Ft
	 snLJLbAixQKzaKg9vTg07WIYHo4BMK4BC1CzI3PShUQaa2MLD4Pc7LM/832JlDYJpwbYv
	 Hj0Gyf6/3M0ZVwPKC5EOeJmh8WkJrZkYTv32MeZu5z0vipXULkK8dTrd4j6eFbtphQxy7
	 5ziyE9FLpAB7gIsQmew7hJB9610wLAZVgSrx13WUFX66VF/MPORmkNBanZ/Ie7zRUNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652516;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=49tETpG3OqtuhnecG6R9btd08CaZDAIzsUwy2Wpqes4=;
	b=g2wuTMbPDMZZ9B69W8KtVJu7321tvR++d8ThnizEvl0yALdAnQjt2u22mKwT20T5zPpW
	 K1pL7oCllMAlR4hBVG8naDJtYmYb6gfdh5plbbKOQFvbmuqB1CkzdNRzABLXYuzyoxJsb
	 5cW/ncl5Wq5Y+YpKz+VP4gn39EHmehsg9lxtwxhfjaywYWBk9QvxPfXdw1xGnpptTrWvq
	 HQKAqC3GMJqCBi11II8EbksmbEXJBEk+L+fAlJyCR28nZM7KjHLrhGvFULUuyD6ANeZTH
	 4zYQJG+GQzVIWWOrlf2SZ6gfhxGpb6jUU2M9VBKD/oPCVnYQw78wfNVilMhtP0tGHcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=ujhbYOWr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.94
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11022094.outbound.protection.outlook.com [40.107.209.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C999606A31F;
	Wed, 30 Dec 2026 17:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C999606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=ujhbYOWr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kam7drseJ9h/tBeMYj7b6i2DINQB1uPC0IJoOGyv3E4n/v0kYIncW3/ptw6k2aMDWqSh0Hdubq24CAeH+tXGAisGGowmlvTct1N9x8MwFRSb6T2/V3jgNv4tHq5oJYVPCWwdCQFsq61E/o/Hr+gRL7KGlVzxqGHODqlvFHp7AEyQBr4+mj119QtL8dPDzh/P5PTrBR3Q37rFpNOMiDoeQ/F2pwuDo+W/DVE8+xn/OQkxjjJ+U2XRZBBlQFJJcnYYICl8Q5QXmN5LoLuZ7slrwwnOVWcSX5skRFbMlZ8poGfPLPkTSDLqbfetAsyDxRBeCC6dtqeLrNm58ZpGyCDLsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=49tETpG3OqtuhnecG6R9btd08CaZDAIzsUwy2Wpqes4=;
 b=EDjjRRmkoRYsragNggyDqXobD4M9l67dyurnLD4zQ/KUfWb6oveB0Bvya4NMhbAXt8wceGyumcXcOrPjd83Xyj6+G/A3AdQDsvzrpcb5BgG/GZEAdvBnfAqWeqs6Ygng/u/pIwxnaflCffBB0xoFHUipzMs188FiyVsVg37j2uYfyQ5Qwwvifpm79KIg4BXGffLYixxix9oe4TbppO5n4iXH0SnW/dzr9U9fwitXfYRoQW5QGmmWSdKcXbpC4OgVvbENDIGb1SGbShOncklm2fhv2OuTggAUsjtDNWrujpGyI8meO08j93ZNTLPki0W/tfCjfQz47VQY6wS4LXoCLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=49tETpG3OqtuhnecG6R9btd08CaZDAIzsUwy2Wpqes4=;
 b=ujhbYOWrgQDBxzj+f05YU+6iAfhVKK6J8LrcqsHxqmjb9mlwQ8EDtMdkjDuUyv/aIwWY263ARGfNwsGQiS2Yye837kVAWvjFQs35Xc8VQRLgdVleb2DJTx3O9wmNDvbwnXTvHIbaxJOPWhGcCBK6t0jNNZy/JuwKFu5tCb3HEtMxB0xXlY2PUzSsRE0bghJRwjTOsRmYHXuPivKpOoFcu6/UuzHvZu5O569rgWb/gQ42BVOEebBLO/m+Xvqvyf6CPr34Muwrdi8pYOylTqDffH1Gb3Imdyx6ZxXiQFFC2z6CU5XetRfmrevuI3gi/OxlwoqkoBkLbNIWu96ldreyJQ==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by LV8PR12MB9181.namprd12.prod.outlook.com (2603:10b6:408:18d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 17:41:48 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 17:41:48 +0000
From: John Morkel <john@morkel.me>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, JohnsonRan <johnsonrano@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, David Ahern <dsahern@kernel.org>, Ido Schimmel
	<idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"coreteam@netfilter.org" <coreteam@netfilter.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kselftest@vger.kernel.org"
	<linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Thread-Topic: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Thread-Index: AQHdk83kWob5XfETCU2ELipO8NQXdrdvDQkZgAMTgACAAym2AIAAmDcA
Date: Wed, 30 Dec 2026 17:41:48 +0000
Message-ID: <20261230174145.6078-1-john@morkel.me>
References:
 <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
 <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
 <ay1ZGQI2_qd0BVi6@lore-qca>
 <010101a2a9bcbd54-ff4dca94-5856-4122-beb1-3391e1ce4081-000000@us-west-2.amazonses.com>
 <ay-GyG8uqw-aCaA0@lore-qca> <20261228081853.51591-1-john@morkel.me>
 <azTCqNvWzBTTdESu@lore-qca>
In-Reply-To: <azTCqNvWzBTTdESu@lore-qca>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|LV8PR12MB9181:EE_
x-ms-office365-filtering-correlation-id: 6196ecc3-353d-489d-699e-08df669c2e1c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|586017|376014|7416014|34096008|261223233116899003|39510400006|366016|1800799024|23010399003|5023799004|56012099006|4143699003|3023799007|38070700021|22082099003|18002099003|7055299009|261026121527099003|261021135927099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 AplfeceYpKbJazGuB21uwZbSYwQRFFb+5naUJZznHSPgyB3D9b9yonDkeUAoumsANfNGtLq2J6P2Z3jDu32SqP9iHmEo02/5vSmtnWEhfcaKyW54NRsFciwxXgOSOGzUIH9LwPJFUUhkyg72qbBcsk9lEBlpOcEoJAacwh3XojMw6m4GN/XKJPOwMIBdgb6nNRnNcSxqr5goWk7s9UNA3Y/Rs6IWTeeOBTjzslB+2ScdGlCGYjEXgrhIAUImLtXuIAW0d9tRQ4pe9Y2Lcyk+uYT1NpTSiMjofoiJwGh9L2eKWWMD2Yw6JPJ67qoJUDGmqrETBy124ou7Nd5oli/s84k4CpAwuCZe7CoiDSDrWcfDfEzS9+ILWmA+dEPLy9fIYPzt4GBIelbXK9fNpc8rUBO/yMmdEVMtEXJTflKsJ4vScGEVAfXQzA0SA9ylRu4+GvjhFEfLXfgoTFXd3GUxUz5GWB354EdPgi2vxAKqB4htuamJOSR2qciN2JwiWl8wxIePaZ1s15i7XAFr4ka0vp6DShS2/mmNrMHJI8cX5xLxt8hbXdmEOHy99q3nmKav6e/LVJgZff6lcLoHZSYNrAT6qJT6GYUQgEPFLllSJP3H6oVmdYAbqLovxsBtyb3rwbMAq3+heiHi4ACdk9pPKmostVswCyI76zHY9jV7Qit38FDuIg80zd0YSS4aiDUlTKJ8XODbw7BYoCNXs0/BeVq3YKjIVIBNXsKGdXyXZtjdIsqpM6sUGBdX0dFMENox
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(586017)(376014)(7416014)(34096008)(261223233116899003)(39510400006)(366016)(1800799024)(23010399003)(5023799004)(56012099006)(4143699003)(3023799007)(38070700021)(22082099003)(18002099003)(7055299009)(261026121527099003)(261021135927099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UWlxYzVIUmxtNTdjMEt0dXJleDlXZ0RGeWtjM0tMY2trUG52NXNiTTYwbXhx?=
 =?utf-8?B?SW9KMGh6TnBtSzhXcjM0L0lzNVVST2xFNHJPOUg2N3JMeGJVdjN0YmpObk1J?=
 =?utf-8?B?aGV3RWtnZmZJMGFReHUycnpHRkUvbjFZcTROU3paT3Z5ZzlDVUh2MHlQUHk5?=
 =?utf-8?B?SDhYcjJZVEdJYVZGaXYrdzVWS2JUbkp2RGtCNjhwcUxBUlkzQjdpa2UzM0xr?=
 =?utf-8?B?dmxPenppdkxxOU5QTlV4dXo1RHZWdml6SUtGaS9YNDhOMHh6djVEMU5EZ0JB?=
 =?utf-8?B?VXJUVFFHOC95UGtUR2gxRTVYKzFuTXBIK0NDLzN4cFJlTzR2cXBLdXpWaDkv?=
 =?utf-8?B?OXRNS3dnRmdWTGZYdWg4VnNTRS9aU2lyOG94Q3EyaFRBVVhSa3c5NWphaTFi?=
 =?utf-8?B?U1RxbldLVFhNMkM4WFU3TGxwT2dXUlUrc3BLSnNYbENLcE1iT2ZKZExWVFVB?=
 =?utf-8?B?cEovTnhLTmZ1dGVjVWlnekZ2aDZybTNCYnRpbTgxRzNrSjJpdGpoOWFadXFE?=
 =?utf-8?B?Vlh6RFNGV2R1NzhtbHZtYk1ickxXWi93TzRwSGlkVlp0aVYxT1JENEVqVGNl?=
 =?utf-8?B?dnJMbE5hL0dJdW5MVjRndkY5Q0FQbGxQUG5FVzJ2Qk15ZU1JOWVmRkF1R01K?=
 =?utf-8?B?UGtMYTlTa3djWVFaMU9lK3huZ0xHSXlVczVHZnRyYUxDNC9DR3hLU2Ntc0xJ?=
 =?utf-8?B?WXVVbVpYZW84TThXTkFLN3hsdTZMYWpHY2YzL0tZUk8yN2dEbmxBaXBnVDZG?=
 =?utf-8?B?QjdyM1hMU3FyeDEycG1uenhuV1Rib0FabUxPWUF0Y2habW1tT0Q1VTJKUzhU?=
 =?utf-8?B?Ni9BbUpoMHhCTTVIbVozZzVsVVZkeGdZaUVGOTl2QnRKa0NqbXNGMnI1QStD?=
 =?utf-8?B?MVZFTkg0UThIaCtrUXh0eDBnV1UwOGIwNnFDd1E4dWlSMiswTHc2ME5HY1BO?=
 =?utf-8?B?K2UvUlk0L1habFhHczZhOEVBUmdMeUU1Z2VjSmMxWFMzQ3BlbW5PT2hrLzlE?=
 =?utf-8?B?YmVCVkR1ZENoOSsxVllrWkpjTmJWUTlTWHk3NmdER2wzdzhOTnJDKzFaQWFI?=
 =?utf-8?B?ZzRPSXkrY0dLR1pMYjJrSHFSWG9hcmtxTSt6OCtLUDd0eXpBS0d1ZzhDc2NJ?=
 =?utf-8?B?RU5lQ1UwQjk4MWtSamJnR2d0Q25teFFuRHVpeUhGdWJNdk5sU3UzdDljb1pX?=
 =?utf-8?B?UXhtbGdBNDhHOGhBL2hiK3Q1SXYzVldvZGxhRU50bkZvdXlUSFhyVDFBcjVx?=
 =?utf-8?B?YjZ5K2RlM3RIdmdJU09SbHE1b0gwYkRnNENwZ3hsQzd4UE9KSytnNVVEd2xh?=
 =?utf-8?B?Q2ppV0drQ3JYaFBmaDlpekpRWUVMWUVWTVlkaVBmU2FwdStuZCtDMXd4aWU2?=
 =?utf-8?B?VG5tanpmd1YrZXpkbVRHUEN6MCszSVRKckgwd0FLdTZPeHRpVEJCRVNTWkNF?=
 =?utf-8?B?aE4xandndXV6c1R4SWJJS1RUNXFLQUFQMjBjd0pHU1BpTHhxN1pTZTdkY3ln?=
 =?utf-8?B?V3FiUjB0YmhDSUdJcDQvaEtmV0JUSWtyMmpZa01JUTFIMFY3endRRWlyU1Jm?=
 =?utf-8?B?TEVJZnJPRWc3MVJEUnZSVmQvOGluZlV6TkhFVjNrOE9CVFJhdGxVakZEK1lk?=
 =?utf-8?B?SitTVm1zU2FOdElBbGFYc1dyTjhMS3dSeFFTbEEwQVFpS2pKYndnVitqdkhL?=
 =?utf-8?B?VnpnbHFyUmRrM0d0Z1VoOWNpUEx3Y1hFUWJleXpCVUROV1hQWWxnREZvUG5S?=
 =?utf-8?B?cUxsL0JSeEFUTS90d0w4aUc2VGVHVk51eVZiakMxdThDeHUvcjdjUStFUElm?=
 =?utf-8?B?bHNyWnFRNmsyMlU0Q3p6c0xPejFkN1VYQVRhdWNscGJYd2xMbVU4eitkVzZR?=
 =?utf-8?B?OFJBSXhTZWFxTGRmM29ld2xLckRnNzNOQnorU3FSa2p1d0Vic2VxSnlQVjBw?=
 =?utf-8?B?cVB0ZEQySlN5VG5aVmdaek5LTzJQZHFlRGVhTVR1RGhJYXQvTFIxSWwzL1V3?=
 =?utf-8?B?OW93dzhKcHY4dktWUE9kRlVvQlJnUVBab21TV3ljcTZUNHNHS0dzbHFZYll6?=
 =?utf-8?B?cnlaU3ppaDRWUTRHYXBmNEJ6MVZKb1p6YVU0QzIwRUpmM213bERaOVFKcUND?=
 =?utf-8?B?N0FmYW1QaWVuS0pPRkFkZUNNd1B0emlpbWVFSjVQNlROV2JsK205MFQ5elZB?=
 =?utf-8?B?am1FMTZ4RUNieUxreWl5SGJlZ3lBNi9sR05IL3pSd1Vxd2tLRmJtNkpYT0s5?=
 =?utf-8?B?Q0d2OHM1WDB3N0hoRng5YTk0S21JblBBTEgwUUMxckozZ0VDeGhOQjFzcXRX?=
 =?utf-8?Q?YwMnbjkDdFQ11Fgue4?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: morkel.me
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB7696.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6196ecc3-353d-489d-699e-08df669c2e1c
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 17:41:48.4022
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OeQjbFjTqC5nncwMUyUmb4tARJAcvjEZLprOX7l91HtKHIvMgSVQhaiQu5Eg51EQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9181

SGkgTG9yZW56bwoKPiBJIHdvdWxkIHByZWZlciB0byBrZWVwIGN1cnJlbnQgc2VyaWVzIGFzIGl0
IGlzIGFuZCB0aGVuIGFsaWduIGFsbCB0aGUgdHVubmVsCj4gaW1wbGVtZW50YXRpb25zIChJUElQ
LCBJUDZJUDYsIFNJVCwgZWNjKS4gaW4gYSBkZWRpY2F0ZWQgc2VyaWVzLgoKRmluZSB3aXRoIG1l
LiBJIGhhdmUgcGF0Y2hlcyBmb3IgYWxsIHRocmVlIGFuZCBjYW4gc2VuZCB0aGVtIHRvIG5mLW5l
eHQKb25jZSB5b3VyIHNlcmllcyBpcyBpbi4KCj4gTW9yZW92ZXIsIGFyZSB5b3UgbWVhc3VyaW5n
IGFueSB0aHJvdWdocHV0IHBlbmFsdGllcyB3aXRoIHRoZSBjdXJyZW50Cj4gYXBwcm9hY2g/IEp1
c3QgY3VyaW91cy4KCkkgaGFkbid0LCBidXQgaGVyZSBhcmUgc29tZSBudW1iZXJzIGZyb20geW91
ciBicmFuY2ggYXQgZjAwOTBjYjhmOGU4ICh2NQpiZWxvdykuIFRoZXJlIGlzIGEgcGVuYWx0eSwg
YW5kIGl0J3MgbGFyZ2VzdCB3aGVuIG5vdGhpbmcgbWVyZ2VzIHRoZQpwYWNrZXRzIGJlZm9yZSB0
aGUgcm91dGVyIGZvcndhcmRzIHRoZW0uIFRoaXMgaXMgaXBlcmYzIHdpdGggZm91ciBUQ1AKZmxv
d3MgdGhhdCB0aGUgcm91dGVyIGVuY2Fwc3VsYXRlcywgY29tcGFyZWQgd2l0aCBuZXQtbmV4dCAo
NTJlYTc4OTVjNTM3LAp5b3VyIGJyYW5jaCdzIGJhc2UpLiBUU08gaXMgb2ZmIGV2ZXJ5d2hlcmUg
YW5kIEdSTyBpcyBvZmYgb24gdGhlIHJvdXRlcidzCnBvcnRzLiBUaGUgY2xpZW50J3MgTVRVIGlz
IDE0MDAsIGFuZCB0aGUgaW5ldCBmbG93dGFibGUgaGFzIGJvdGggcG9ydHMKYW5kIHRoZSB0dW5u
ZWwgZGV2aWNlLiBUaGVzZSBhcmUgbWVkaWFucyBvZiBzaXggcnVucyBvdmVyIHR3byBib290cywg
YW5kCiJ+MCUiIG1lYW5zIG5vIHNpZ25pZmljYW50IGRpZmZlcmVuY2U6CgogIFRDUCB0aHJvdWdo
cHV0IHZzIG5ldC1uZXh0ICAgICAgICB2NSAgICAgdjUgKyBteSBwYXRjaGVzCiAgU0lULCB0b3Mg
aW5oZXJpdCAgICAgICAgICAgICAgICAtNDElICAgICAgICAgICAgICAgICB+MCUKICBTSVQsIDZy
ZCAgICAgICAgICAgICAgICAgICAgICAgIC00OSUgICAgICAgICAgICAgICAgIH4wJQogIFNJVCwg
NnRvNCAgICAgICAgICAgICAgICAgICAgICAgLTQwJSAgICAgICAgICAgICAgICAgfjAlCiAgU0lU
LCBJU0FUQVAgICAgICAgICAgICAgICAgICAgICAtNDQlICAgICAgICAgICAgICAgICB+MCUKICBJ
UElQLCB0b3MgaW5oZXJpdCAgICAgICAgICAgICAgICB+MCUgICAgICAgICAgICAgICAgKzg4JQog
IElQNklQNiwgZGVmYXVsdCBlbmNhcGxpbWl0ICAgICAgIH4wJSAgICAgICAgICAgICAgICArNzMl
CiAgSVA2SVA2LCB0Y2xhc3MgaW5oZXJpdCAgICAgICAgICAgfjAlICAgICAgICAgICAgICAgICs4
NSUKCk1haW5saW5lIGFscmVhZHkgbGVhdmVzIHRoZSBJUElQIGFuZCBJUDZJUDYgY2FzZXMgaW4g
dGhlIHNsb3cgcGF0aCwgc28gdjUKZG9lc24ndCBjaGFuZ2UgdGhvc2Ugcm93cy4gVGhlIGdhaW4g
aXMgd2hhdCBzb2Z0d2FyZSBvZmZsb2FkIHdvdWxkIGdpdmUKdGhlbS4KCldpdGggR1JPIG9uIHRo
ZSByb3V0ZXIncyBwb3J0cywgdGhlIGRlZmF1bHQgZm9yIG1vc3QgTklDcywgdjUgaXMgYWJvdXQg
NCUKc2xvd2VyIHRoYW4gbmV0LW5leHQgaW4gdGhlIGZvdXIgU0lUIGNhc2VzIGFuZCB1c2VzIGFi
b3V0IDYlIG1vcmUgQ1BVIHBlcgpieXRlLiBXaXRoIEdSTyBvZmYgb24gdGhlIHBvcnRzLCBidWxr
IFRDUCB0aGF0IHRoZSByb3V0ZXIgZGVjYXBzdWxhdGVzIGlzCjEyJSBzbG93ZXIgb24gdjUsIGFs
dGhvdWdoIHRoZSB0dW5uZWwgZGV2aWNlIHN0aWxsIG1lcmdlcyBpdCBieSBkZWZhdWx0LgpNeSBw
YXRjaGVzIGdhaW4gbGl0dGxlIGluIGVpdGhlciBjYXNlLiBTbyB0aGUgcGVuYWx0eSBtYXR0ZXJz
IG1vc3RseSBmb3IKdHJhZmZpYyB0aGF0IEdSTyBjYW4ndCBtZXJnZTogZm9yIHRoZSBmb3VyIFNJ
VCBjYXNlcywgdjUgZW5jYXBzdWxhdGVkIDM4JQpmZXdlciBzbWFsbCBVRFAgcGFja2V0cyB0aGFu
IG5ldC1uZXh0LCBhbmQgdjUgd2l0aCBteSBwYXRjaGVzIDYlIGZld2VyLgoKVGhlc2UgYXJlIGFy
bTY0IFFFTVUgZ3Vlc3RzLCBzb2Z0d2FyZSBmbG93dGFibGUgb25seSwgd2l0aCBhbGwgb2YgdGhl
CnJvdXRlcidzIHdvcmsgb24gb25lIENQVS4gVGFrZSB0aGUgcGVyY2VudGFnZXMgYXMgYSByb3Vn
aCBndWlkZSwgbm90CmFzIHJvdXRlciBzcGVlZHMuIEkgZGlkbid0IG1lYXN1cmUgNGluNi4KClBs
YWluIFNJVCwgd2hpY2ggdjUgZG9lcyBvZmZsb2FkLCBmb3J3YXJkZWQgYWxtb3N0IDUwJSBtb3Jl
IHNtYWxsIFVEUApwYWNrZXRzIHRoYW4gbmV0LW5leHQuCgpXaGVuIHRoZSByb3V0ZXIgZGVjYXBz
dWxhdGVzLCB2NSBhbHNvIGFkZHMgYSBjb3N0IG15IHBhdGNoZXMgZG9uJ3QKcmVtb3ZlOiBuZl9m
bG93X29mZmxvYWRfaXBfaG9vaygpIGxvb2tzIHVwIHRoZSBpbm5lciBoZWFkZXIgb2YgZWFjaCBT
SVQKcGFja2V0LCB3aGljaCBuZXZlciBtYXRjaGVzIGZvciB0aGUgZm91ciBTSVQgY2FzZXMgaW4g
dGhlIHRhYmxlLiBXaXRoIG15CnBhdGNoZXMgYXBwbGllZCwgdGFraW5nIElQUFJPVE9fSVBWNiBv
dXQgb2YgbmZfZmxvd19pcDRfdHVubmVsX3Byb3RvKCkKbWFkZSBUQ1AgOSB0byAxMSUgZmFzdGVy
IGZvciAidG9zIGluaGVyaXQiIGFuZCA2cmQsIHRoZSBvbmx5IHR3byB0ZXN0ZWQuClRoYXQgaXMg
ZnJvbSBhIHNlY29uZCBydW4sIGFzIHRoZSBmaXJzdCB3YXMgdG9vIG5vaXN5IHRvIHVzZS4gUGxh
aW4gU0lUCm5lZWRzIHRoYXQgbG9va3VwLCBzbyBJIGhhdmUgbm8gZml4IHRvIHN1Z2dlc3QuCgpD
b3VsZCB0aGUgY29tbWl0IG1lc3NhZ2Ugb2YgdGhlIFNJVCBwYXRjaCBtZW50aW9uIHRoYXQgInRv
cyBpbmhlcml0IiwKNnJkLCA2dG80LCBJU0FUQVAgYW5kIEZPVS9HVUUsIGFtb25nIG90aGVycywg
bG9zZSBzb2Z0d2FyZSBvZmZsb2FkIHVudGlsCnRoZSBkZWRpY2F0ZWQgc2VyaWVzPwoKSm9obgo=
