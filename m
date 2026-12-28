Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445943;
	b=OJTciIH8VFdT7UE9WYh2PjSvur/3o1wZp4eVn6cGqSVo1PX4IPC8jBLjsrNdqOJvE58E
	 FclL2YoZrRzN83ZyZcG5MqFKKEhY+P3/LWN0njI+ZUyL4Q1pDbjMKsqALedvljTScOGzE
	 rWsTwIDJSxATFx1kcnAWchsWMpPKKnUGguQ+8CspjPWhdN1hYTEppOymaS9R+kBFqNGkK
	 aPGNAQAf+ci4fpnwzrFtpzo+eowdiyvoaDpRnKBgbopv8iFLjlryexpSXb3zIi8sfYUA5
	 QlsT2QprNNZGWdsuskNYn+gjMz696s2SQtWGuAHyIXvTkzW7mWySqBQ9wv/pUXHrW1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445943;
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
	bh=+NZZh5Yc0SoUs0DYwIk2WguNZxeAd0V+0J/a1/WBseQ=;
	b=mQODHydnRGOQjLx2DT/qY76mAWI9AMs1BQprqxrr+haqoisb577wGD5RNlu/uQ3OJ3ay
	 XxhFSR3RL2fGw/86wEqadUvJWR6WcTCi1AoLa1KkTEQyN2yKzdDi+fdIItDJKcTogUDmh
	 jMszF8VjT6378bY4y8jNKLsPyEe9YZfCCgQap3hB7T3Y6XsVGAv+GXGEG/Dwru3wmQYxg
	 4luQI53KOD9Gl9oZD5T+gq5vQ7FLaXK8FsoF8A6aRV1z5I0TWE1XISrM98A3SyYWH2/lA
	 OeA4LwMYD038dh0hZGHD65jPtuiz5U0bKKH70JgL91L5J93Jo9yc8WMqnD7S6j75KKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=NdjxjTwb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.78
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020078.outbound.protection.outlook.com [40.93.198.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD983606A31F;
	Mon, 28 Dec 2026 08:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD983606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=NdjxjTwb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W1VBHmpf2de1Tc8NKtt6UTS9T9xeJ+qCT1fuKZYlourDrHmOlLum5T8dM5+s73+WUXaUhQ957e2PDvOGUKl0HlHI8dflf12pAcwkpdfGz2e1auEJ6GKABIqGl6P20CZNveEwQoQPxLPEgUIYhwlad/gOQW6nsF6uH4PQbI9JZDP9gTcioEtTpTkIqnGs7bc2K9+I315NIRpCab0E80UXp5E5yrU1uUyvDXQthOdXA7c6jSZblH8vV6lsxfFujO/Yvwk+OpWfN2I9igzmrYZipAF8N7lfyhFWXQDTyrrfM0gVXHdTLPsqj3YZ3WGndRJgYRLURc1CPZ2y5YSDR80vyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+NZZh5Yc0SoUs0DYwIk2WguNZxeAd0V+0J/a1/WBseQ=;
 b=LaaI09CuqOsFq7q5VStwLbEoToyhVFPf3hYfwHeGt7mV2h+n57v108i1d62/okiqD0bSRu2Qbf9ezMnwg141KNssUvCEo7v/axkCyiNZ4Z/myu0SumfUdwf7AF+t3VcQyw+/ffafwrb22LPUZD1jQMGM9CjOkAL5Mf9EeJVTBPD6uSjHArZ51PeHjYqxdNfZOmGywxdO2jqXp0kjz+7kDHGK80y2VlVAkUKTft94gy9UWUezDSMPenk0Ay55T1HHztYPnfSrEMYYCOT5PhvAi98v1XZlSYShscPtTIJsrfTPAbpk8XSOWgDIl+4MqRh19M9rMcR6pfkkHHd2NvGyiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+NZZh5Yc0SoUs0DYwIk2WguNZxeAd0V+0J/a1/WBseQ=;
 b=NdjxjTwbwBKq0CLQgZL0zovJvEdLQLInMENdqato26hwhBuP9QHZ2nPEpadaDTDMuWz5kGYNknCb/Uz7Hvm1Px+q1NbzMXCyxJM4IjQqxFIb/CTBrX+XXt2fXtmzlyhVTSAm98I1z/bYs2r+n2xeMJ97wXoCellIhny3oaWqp//dY7wJSMEMKruY4dpfQyI+hI5PenNWFCy7YLu5T75tQ7ZoT6QA7sb9gZzq3/7N7e82APz4GAeCUhbFBnk0N+Ks+cPvAVYEdMsu8VYH0Vhe2nZaefTDeSB5azF5mQ/oHChGY34k7L6Nw1Ny/dKQtjGIW42x/qxckgt0WDxKKP9q3g==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by CH3PR12MB8536.namprd12.prod.outlook.com (2603:10b6:610:15e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 08:18:59 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 08:18:58 +0000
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
Thread-Index: AQHdk83kWob5XfETCU2ELipO8NQXdrdvDQkZgAMTgAA=
Date: Mon, 28 Dec 2026 08:18:58 +0000
Message-ID: <20261228081853.51591-1-john@morkel.me>
References:
 <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
 <010101a2a3a60889-c8f6fa1e-8d83-450a-a0f8-9b10a1de23c7-000000@us-west-2.amazonses.com>
 <ay1ZGQI2_qd0BVi6@lore-qca>
 <010101a2a9bcbd54-ff4dca94-5856-4122-beb1-3391e1ce4081-000000@us-west-2.amazonses.com>
 <ay-GyG8uqw-aCaA0@lore-qca>
In-Reply-To: <ay-GyG8uqw-aCaA0@lore-qca>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|CH3PR12MB8536:EE_
x-ms-office365-filtering-correlation-id: 84ad88e5-eca6-46a6-1273-08df64bb38e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|34096008|39510400006|586017|7416014|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|7055299009|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 +CnuKv+k+KsPWwCFHamtZVzb9Sj+qpYxEHpvSwv1fbxDRKHW1NBKp6PIr9nJGp5C0F22OJSsGblI/vrWL9yfhcQu7VTBJtR4Szi5ikWnLWnHRjqZWQ+pvUythKBF1lmVS9O2heDhdHuL2AmKSIQvRTqDTKUm2gkNLbKAe6Kv2nxs4FfFvrRyIb3DPi0t8uQo8vzD+wdlo/rCAzCsdb5GI83rOSyrj77aQ3eBlx+i23Y14PUkTtXsu8FQIwTuOUPnhllQnn5ORqaSaisbubCd6UFye4bE68dXRQoLKo/v9aF0OauGchFniS/UqnoUSb9Xhb0xom/mC+/IN4RGuShTRuahOdtrj2BaSe+6wtX3QviQWqtppHbBSOQMSVDPlNw9g0wby/ky0DdDN4kOnhhMKxn+uptVcOHPdqJsYgtye1gpLB+AiD86buouNwZJgK5+folGMUeOq/OR7sC0/btO9d6pQ0fCp6jZI+APXjewOufhgkI24XGSutwFcvPwA3DrsC7K2OoDXAXttZy/hZK7mmyNM0XMyE5UVI3kLA57BxubkHRzHD5JnCgW5O/AeHv/MbmES9P+5zyAfIo8xuJ65V8ytoeP6QzcWCH4kVY87t6wtNVJENIsFpt0J+1uzgYVRLaEmk0OFE6TtCaZUeoRfo2oL6GlFo4cJ5vmMznKS3IBMZrUzuwWDU1ystvUcsRj197S8f77k5iesyWUfe1wUg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(34096008)(39510400006)(586017)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(7055299009)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MnkrdjVqZ09LYkJmUnQzdUFKY1Y0ZDhBeE5Zd1FzakhMenJqckx1NFRwN09a?=
 =?utf-8?B?Y3hLYU8wNTVmalFrdTdiZzhXSDFMVUljMHBKZThEVWhQRDFabW4vaDBuZFdm?=
 =?utf-8?B?WHNCYllDRTQwOFkycUQrcEJQZDhmbVRVb3NJcWpYdGxQbERzeUdJVFZnNG8r?=
 =?utf-8?B?V1ByL0doSmVyVmtFOUZuS0IxdSs1NlBMV2dpVFhjQWhsTDlXZ0VZdlNyTm1L?=
 =?utf-8?B?MVR5NVczYzAzd3g2OXlQMVpTelliOFBvN0JpVnNoOW1veHRPNVRUdmxtTS9z?=
 =?utf-8?B?bmU5OHJOZ1dTT05kSG4zei9reGV4WFhWb1BmNEZNeGFldWhCRjh1NUdBSGph?=
 =?utf-8?B?Rldoa1UrU2lhTTB4d21NUnN6aFg5MEd5YkpzRkxTZDlsK3V1dWhDKzQyVEdK?=
 =?utf-8?B?UU96UXd5S0R0VkFoOWZVOUlOUk9CMnF4eHR0aDFyVEJUc2NLTUlzbTg4RmJN?=
 =?utf-8?B?bFpPbTUyRTYvbUlEQ1VlUFB2clIxU1lMdmNLd1d4dE9VQXFLengrRXhZd2FJ?=
 =?utf-8?B?T21tNmt1UVZsekNiTDBTSG41azRHdUhhYWV1TzBYSERYYms1akQrWWo4OVVT?=
 =?utf-8?B?WUpzQ1JEVmdFcE4wMGZ0aTdNeVcrSUI1UHZIVVBlOTcyd2E2YlA5bjZZaU9r?=
 =?utf-8?B?T1R2ZmxxbUgwL1dOdEIzdGtsaTRrWTVaOVFtUXc0dkpieWZ6Z093eGtPN3JM?=
 =?utf-8?B?Z1hPbWIyUTlON0FTY2I3SmZQS2NrdkJUbkxUMUkvOG1hQndObk1NajFUUHVx?=
 =?utf-8?B?dGE4L0U5V1djSWIzK1FxU3NRRkU2bDhudkdvMVhZeWVjeFpqZzdHQUltVlVB?=
 =?utf-8?B?ZEtOaVc2ZVZlQSt4d0svWnZNTERndm51L1E1MTMzWTVIWDJFRi92NFpPYVJR?=
 =?utf-8?B?czNoY2lLL0xaNXdRSnJzaUFCWFYxQk5uWXhSMFpWMHFoaXdRSklRSElleTRv?=
 =?utf-8?B?MURPa0l6c3FOd25DMDdwcFMwVVhVQzdsNW1KVGxPNjU0dmxpeVhWNVM2bC82?=
 =?utf-8?B?eW9wc3ppVFNjRWIzV3hKZm80a1pyaVZqR2V3U1VLbWhIK2xSdWZNWFhzQ3Rk?=
 =?utf-8?B?Zkh5MHVsWUl2VCtuUmR2dW44dTZ6NGZVVmNTTlo3NmJ6azhUM3IwTmtrZ1BL?=
 =?utf-8?B?N0ZjMHE0ZGR2Q2xHc0VVUzhnWTU5bm1FbkJlaVIxbzRqS0t6NlJWUU5pQnlk?=
 =?utf-8?B?SExkWDRvR2ZuajhQbGhoaVlDZkdQZ1V6NkJLMnJSTm1saDBFdjFTVStNZGF2?=
 =?utf-8?B?djAzOGR3ekFuUVFKd2RyZ1pQd0xRTWhYdWNMdjZYc1dDMnlyajNuNjBmZ3kv?=
 =?utf-8?B?aFFlRjBaRllYRG5xNEhxQWlpcFVkczJBMnlydTZHQklxcTZaQ1VXNlYzcUVN?=
 =?utf-8?B?aUMxRXZ2UnNxdkE5MVdFcEVqR2pzbjVXdk9YZFRrWEF1Q0xQeFIwOVJjU3ZX?=
 =?utf-8?B?M29IdFM1RDlFbm1PdjhWS3dxajFncE1KR1l3MVFwMHhwaU8xS1pJR3dqNDho?=
 =?utf-8?B?NlU1TnkycHdEN3JxOXk5SFllSUt4QUFoYVZWK0tkOEVSbWhOZXFQRmpWYzJV?=
 =?utf-8?B?ZFo3dGcwUDdlM0x0ZnFZdHh1YUZBK3p0RFdKdjFhdTFUdzVCOWpRU2lUYmdl?=
 =?utf-8?B?RVBDWVVHT3pKVUxKdnBYY21JNXE0YUZ6djlYR29iVWlub1lic210NHBVRGQ2?=
 =?utf-8?B?WC9BVC9mWmRFeGRjNUc4Z0Fjak9wTWRTdG5COUU2OGc1QWZ5dG1Jekwwb1ps?=
 =?utf-8?B?ZzlKUk5CaG9abUU4Yno0WWY3Mno2MnpGQzhZNGVlbVU3NE5vWk8wZGpLaE50?=
 =?utf-8?B?dTFFQ3BPVjVOd09weXVTRlFTWDVXYlcxR0pJRHpZTmhWUWtVeEVFTVlTdk9B?=
 =?utf-8?B?WTZrZEJDd3k2eWhiWDJlb2lHMHhhUVVIS204WHY3aUt5Q2g1cVE1aW9uSmt5?=
 =?utf-8?B?dFZ5ckxoRlRQblo5QjlZSld1UVZ4dDZHaXNadE9xdlE0cnQxQXVUdDJySkpt?=
 =?utf-8?B?ME1xeDdWNSsyOUNNeTZSTDBXZDB4V29SY2h0L0RtNER2ZlBGQWttYXBoVXJ1?=
 =?utf-8?B?dFlNT3N1ZHlYbnlNWDFtZ1NjR21USndTWllVZmFBSW5vTzU2bmdEQmlJVlFh?=
 =?utf-8?B?bEFkdXJJYTU3cndsbWpmRTU3cmVQNUhxcTJ2RXRaTmdkSDV6M0trbExQTHBQ?=
 =?utf-8?B?Ky9rMVJWTTZmcVlnQnFrOUhyUDZWS1hOcHI1ejRrNWpIdGduZDlYbHozRHhv?=
 =?utf-8?B?Q1VveXR5cDNoc1BIaDRiQ3hSVVdPQ3d3ZU52VEEvbzdzdVJTSmNIRUIzMW5s?=
 =?utf-8?Q?dxNE1pbUp5OgdWYE9n?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 84ad88e5-eca6-46a6-1273-08df64bb38e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 08:18:58.5997
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: a2FTHhXxfU9eHb2X+xq1bVw1AeYJ0mt0hOvdrGaUxpekAuwa3/PTpOLz3mS3FHv9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8536

SGkgTG9yZW56bywKCj4gVGh4IGZvciB0aGUgcmVwb3J0LiBEbyB5b3UgbWluZCBpZiBJIGFkZCB5
b3VyIFRlc3RlZC1ieSBpbiB0aGUgbmV4dCBpdGVyYXRpb24/CgpTdXJlIHRoaW5nLgoKPiBAUGFi
bG86IGNhbiB5b3UgcGxlYXNlIGFkZCBpdCBpbiB0aGUgbmV4dCBpdGVyYXRpb24gb2YgdGhlIHBh
dGNoPwoKVGhlIEdDIGZpeCBvbiB5b3VyIGJyYW5jaCAoNGRlZTA0ZTJhMDQxKSBtYXRjaGVzIHdo
YXQgSSB0ZXN0ZWQuIENvdWxkCndob2V2ZXIgdGFrZXMgaXQgY3JlZGl0IEpvaG5zb25SYW4sIHdo
byByZXBvcnRlZCB0aGUgMzAgcyB0ZWFyZG93biBvbiA0aW42IGFuZApwcm9wb3NlZCB0aGUgZml4
IFsxXT8KCj4gSSBhZ3JlZSB3aXRoIHRoYXQgY2hhbmdlIGJ1dCBJUElQIGFuZCBJUDZJUDYgaW1w
bGVtZW50IHRoaXMgbG9naWMuIEkgZ3Vlc3Mgd2UKPiBjYW4gY2hhbmdlIGl0IGZvciBhbGwgb2Yg
dGhlbSB3aXRoIGEgZGVkaWNhdGVkIHBhdGNoLiBXaGF0IGRvIHlvdSB0aGluaz8KCklmIHlvdSBt
ZWFuIGVuZGluZyB0aGUgcGF0aCBvbiB0aGUgdHVubmVsIGRldmljZSwgYSBzZXBhcmF0ZSBwYXRj
aCBmb3IKSVBJUCBhbmQgSVA2SVA2IG1ha2VzIHNlbnNlIHRvIG1lLgoKV291bGQgeW91IGNvbnNp
ZGVyIHRha2luZyB0aGUgc2l0LmMgZGlmZiBmcm9tIG15IGxhc3QgbWFpbCBpbiB2NSwgdGhvdWdo
PwpPbiBuZXQtbmV4dCwgd2l0aCB0aGUgU0lUIGRldmljZSBpbiBhbiBpbmV0IGZsb3d0YWJsZSwg
SSBnb3Qgc29mdHdhcmUKb2ZmbG9hZCBmb3IgInRvcyBpbmhlcml0IiwgNnJkLCA2dG80IGFuZCBJ
U0FUQVAuIE9uIDI1YzMzMTc3YmQwYSBhbGwKZm91ciB0b29rIHRoZSBzbG93IHBhdGguIFdpdGhv
dXQgdGhhdCBjaGFuZ2UsIHY1IHdvdWxkIHRha2UgYXdheSBvZmZsb2FkCnRoYXQgdGhlc2UgZGV2
aWNlcyBoYXZlIHRvZGF5LiBJZiB5b3UnZCByYXRoZXIga2VlcCBpdCBzZXBhcmF0ZSwgSSBjYW4K
c2VuZCBpdCBhcyBhIHBhdGNoIG9uIHRvcCBvZiB2NS4KCklQSVAgd2l0aCAidG9zIGluaGVyaXQi
IGFuZCBJUDZJUDYgd2l0aCAidGNsYXNzIGluaGVyaXQiIG9yIGFuCmVuY2Fwc3VsYXRpb24gbGlt
aXQgb3B0aW9uICh0aGUgZGVmYXVsdCkgYWxyZWFkeSB0YWtlIHRoZSBzbG93IHBhdGggaW4KbWFp
bmxpbmUuIEkgaGF2ZSBwYXRjaGVzIGZvciBib3RoIGFuZCBjYW4gc2VuZCB0aGVtIHRvIG5mLW5l
eHQgb25jZSB5b3VyCnNlcmllcyBpcyBpbiwgdW5sZXNzIHlvdSdkIHByZWZlciB0byBkbyBpdCB5
b3Vyc2VsZi4KCkkgdGhpbmsgSSBhbHNvIGhhdmUgYSBmaXggZm9yIHBsYWluIFNJVCBkZXZpY2Vz
IGluIGFuIGlwNiB0YWJsZS4gRW5kCnRoZSBwYXRoIG9uIHRoZSB0dW5uZWwgZGV2aWNlIHRoZXJl
IHRvbywgc28gdGhlIGlwNiBob29rIG9uIHRoYXQKZGV2aWNlIHNlZXMgdGhlIGlubmVyIHBhY2tl
dCBhZnRlciBkZWNhcHN1bGF0aW9uLgoKSSB0ZXN0ZWQgdGhpcyBkaWZmIG9uIDI1YzMzMTc3YmQw
YSB3aXRoIEpvaG5zb25SYW4ncyBHQyBmaXguIEFzIG9uCm5ldC1uZXh0LCBwbGFpbiBTSVQgd2Fz
IG9mZmxvYWRlZCBpbiBib3RoIGRpcmVjdGlvbnMuIDRpbjYgd2l0aAoiZW5jYXBsaW1pdCBub25l
IiBpbiBhbiBpcCB0YWJsZSB3YXMgb2ZmbG9hZGVkIGFzIHdlbGwsIHdoaWNoCm5ldC1uZXh0IGRv
ZXNuJ3QgZG8uIFRoZSB0dW5uZWwgZGV2aWNlIGhhcyB0byBiZSBpbiB0aGUgZmxvd3RhYmxlCmlu
IGJvdGggY2FzZXMuCgotLS0gYS9uZXQvbmV0ZmlsdGVyL25mX2Zsb3dfdGFibGVfcGF0aC5jCisr
KyBiL25ldC9uZXRmaWx0ZXIvbmZfZmxvd190YWJsZV9wYXRoLmMKQEAgLTE1MiwxMiArMTUyLDE1
IEBAIHN0YXRpYyBpbnQgbmZ0X2Rldl9wYXRoX2luZm8oc3RydWN0IG5ldF9kZXZpY2VfcGF0aF9z
dGFjayAqc3RhY2ssCiAKIAkJCQkvKiBpcCBhbmQgaXA2IGZsb3d0YWJsZXMgcmVnaXN0ZXIgYSBz
aW5nbGUtZmFtaWx5Ci0JCQkJICogaG9vayB0aGF0IG5ldmVyIHNlZXMgUlggcGFja2V0cyBvZiBh
IHR1bm5lbCB3aG9zZQotCQkJCSAqIG91dGVyIGhlYWRlciBiZWxvbmdzIHRvIHRoZSBvdGhlciBm
YW1pbHkuIE9mZmxvYWQKLQkJCQkgKiBjcm9zcy1mYW1pbHkgdHVubmVscyBvbmx5IGluIGluZXQg
Zmxvd3RhYmxlcy4KKwkJCQkgKiBob29rIHRoYXQgc2tpcHMgdGhlIG90aGVyIGZhbWlseSBvbiB0
aGUgdW5kZXJsYXkuCisJCQkJICogRW5kIHRoZSBwYXRoIG9uIHRoZSB0dW5uZWwgZGV2aWNlIHNv
IHRoZSBob29rCisJCQkJICogdGhlcmUgY2FuIG1hdGNoIHRoZSBpbm5lciBwYWNrZXQuCiAJCQkJ
ICovCiAJCQkJaWYgKGZhbWlseSAhPSBORlBST1RPX0lORVQgJiYKLQkJCQkgICAgZmFtaWx5ICE9
IHBhdGgtPnR1bi5lbmNhcF9wcm90bykKLQkJCQkJZ290byBlcnJfb3V0OworCQkJCSAgICBmYW1p
bHkgIT0gcGF0aC0+dHVuLmVuY2FwX3Byb3RvKSB7CisJCQkJCWRldl9maWxsX2ZvcndhcmRfcGF0
aF9yZWxlYXNlKHN0YWNrKTsKKwkJCQkJc3RhY2stPm51bV9wYXRocyA9IDA7CisJCQkJCWJyZWFr
OworCQkJCX0KIAogCQkJCWluZm8tPnR1bi5zcmNfdjYgPSBwYXRoLT50dW4uc3JjX3Y2OwogCQkJ
CWluZm8tPnR1bi5kc3RfdjYgPSBwYXRoLT50dW4uZHN0X3Y2OwoKSSB0ZXN0ZWQgYm90aCB0dW5u
ZWxzIGluIFFFTVUgd2l0aCBhbmQgd2l0aG91dCAiZmxhZ3Mgb2ZmbG9hZCIuIEkgdXNlZAphIHN0
dWIgZHJpdmVyIGNvbmZpZ3VyZWQgdG8gcmVqZWN0IGFsbCBoYXJkd2FyZSBvZmZsb2FkIHJlcXVl
c3RzLiBJIGFsc28KcmV2ZXJzZWQgdGhlIFRDUCB0cmFuc2ZlciB3aXRob3V0IHRoZSBmbGFnLgoK
bmZ0X2Zsb3d0YWJsZS5zaCBzdGlsbCBwYXNzZXMsIGJ1dCBpdHMgZmxvd3RhYmxlIGlzIGluIGFu
IGluZXQgdGFibGUuCklmIHRoZSBkaWZmIGxvb2tzIHJpZ2h0IHRvIHlvdSwgZmVlbCBmcmVlIHRv
IGZvbGQgaXQgaW50byAibGltaXQKY3Jvc3MtZmFtaWx5IHR1bm5lbHMgdG8gaW5ldCBmbG93dGFi
bGUiICh0aGUgdGl0bGUgYW5kIG1lc3NhZ2Ugd291bGQgbmVlZAp0byBjaGFuZ2UpLCBvciBJIGNh
biBzZW5kIGl0IHNlcGFyYXRlbHkuCgpJJ20gaGFwcHkgdG8gdGVzdCB2NSB3aGVuIGl0J3MgcmVh
ZHkuCgpKb2huCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbmV0ZmlsdGVyLWRldmVsL0NB
Sm9ieGlrTnF5dVAzNnVIM0JibVlfOTg0SlRVUnd4TzZTMzI1NXEzal9RUTJoZS04d0BtYWlsLmdt
YWlsLmNvbS8K
