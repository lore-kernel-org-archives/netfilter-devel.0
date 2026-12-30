Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798637041;
	b=KKk2rCu2kawL3eaa7no6bjYEdr+tDaV0ZlP86JtlFFLvAFBvsFHVq8SGGCfPCiHv2zIT
	 0Z27EnHRl1IXUkGsNde1mVVOvlN5LW+kH+MLPl+WUV3pFRCpfYs3gbmnUbHtnYPUix3RV
	 9+DK6H7N3RDXwFqTB2sxmEDCXGEU0KQZ2V5iS0PqJoDJD3CsadrCUR61uqcBEYAjHOHiZ
	 0RkLRS7GYHNvw2hkm7kQzze/tfa/ZiTLMmx/VOlON0Nm+JjJW0QRIPbPxxU1wso/KVabx
	 B84Dt+a8X7uY1FZV/YqHZo/K+fsPNmWt2oz9KOpCt4tyLKHZn+vgxK2Z8LxFYELf1vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637041;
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
	bh=nxbN7i5qmjIw3uyll6PyXFAEbzX3Ec2krSUSCgnxdAg=;
	b=pi2mT2l/9oTGNDiVUQA4nKSmKfQlReOzwZd4c0tQhdKYp45xQIJEoMAJaKKVV6WbidZD
	 txGA4yu2WXlu2xsX4tprZMooDRStoJau0JsD+fpoYSNg1VDs+zUYUsym+5h3zqq94e4V9
	 t29k/3MY8zJjEPqXE60/PQidsnCdVZbeZYhAYu+DsRnBZj4HIgEZvQkoKtWf19JjgS1Yc
	 bK3TkvHWiUlvkZ+ihYBrk+O3s73m5xeOe2/Ee+ne2OAbY3XMqcEU+qryiXbK3UoLQLENQ
	 nf29Rt6YbkdQn1/R29cwktQHgjvWxhDViPmiGHtG5uJHfJD+SvvE9H57yBOgkbECKXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=iYfTgWPq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.76
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020076.outbound.protection.outlook.com [52.101.201.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FC6606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=iYfTgWPq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ar4wDpf7/t2UAwTuVXiYIujHLL3Yc7iRvJbqPgdsW0gzlndrODpMQAvl6KU23whjqfFmVcjdpx7J0FCwE8GnOCKknfy42tsbQgfKwcTOoyG0VAdVrEKzctx2ltVgGiu3U4MPl0R/B+QQUs2WXkJXSVQAFoX2Le3Cc0vnlSz3i/Aa19fU9MveCE3kNSmXHd+wseZzwV5axFcShL+MNMDylKniUIDYGHwsjSHFlowem7wmtF4mQcrCMpkuQzeliWSOsLbZ4VLuoCR0thVL2IB3/f4JU5FhX8wpiCVzA8B2K/jOzSfc4BCbugRYCa30rxTBaCIaCXXYl9/7Hiio5aCKPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxbN7i5qmjIw3uyll6PyXFAEbzX3Ec2krSUSCgnxdAg=;
 b=cqbdcc+hHbTfvhgHeIU+CGraVqYX4IJ4f+P5f8OwFHDwmJXWT5xLH18+tSxKlhOtThygJxxwB2U5BywijCwRyzEB9Y5HhWhuFlbhoqEF1E0Nfy6pbHtFxvRoRwKvjE9PEmW4OgXyjulhx3AN3l+oTYLee8gh4qj/T5m6eR6dAggrQcm21t6ks4hjHdMFdsm3kpNgMuoDiFNak1sSp/+LIuOevoiLEVduVgvcjiFJyBPHDBxwmrztjLLzaE+dFKefLMvUcGwEauk/AyVGon2PnHxUXgUG/pflPQqnYwgc0XQG/v7mZwP1V6bcRhW1Xi5oUrorOc3EuK3HnypsVzSUgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxbN7i5qmjIw3uyll6PyXFAEbzX3Ec2krSUSCgnxdAg=;
 b=iYfTgWPq76VQIvXrHaUVv+7xF/Hrzzf0WJ1le+PLDY90WwBT4YLdTrHvjuYq8R88MXjU+rQnwTyT+Avw3Iy0GQbMgd2zAGwZKgrhKfD09Xrsoxvo9I2xlMi8VbP+pXVZnjtKf3/FQ10zcDBchCo0wyzWOU1yUXfjTu8LYHELycIc5qhaIVI+HyKGPS9BZxP+kd//+4vLDks0yk6hMauKGPdNy2wgGk1UtLRGbehtTOCEFmLqedGOgleNRkZ0UQwf8feeNhQbjYDbXC95xmqAh2uYEXImPWun+vYWPYl4BKD/WBDbBvPfvajD9F/VqE8BdzZO3oPC+4v7BY0QTVXLVw==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by CY1PR12MB9628.namprd12.prod.outlook.com (2603:10b6:930:105::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 13:23:57 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 13:23:56 +0000
From: John Morkel <john@morkel.me>
To: Manuel Garcia <1904cruz@gmail.com>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PATCH nf,v4] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Topic: [PATCH nf,v4] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Index: AQHdl4OD/gGT9nQFFEGb4l9kL+i4Yrd1kv2A
Date: Wed, 30 Dec 2026 13:23:56 +0000
Message-ID: <20261230132353.41091-1-john@morkel.me>
References: <20261228230337.983633-1-pablo@netfilter.org>
 <20261229105811.4420-1-1904cruz@gmail.com>
In-Reply-To: <20261229105811.4420-1-1904cruz@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|CY1PR12MB9628:EE_
x-ms-office365-filtering-correlation-id: 57618c48-8fb5-43ea-c552-08df667827f5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|34096008|39510400006|23010399003|1800799024|586017|376014|261223233116899003|18002099003|22082099003|38070700021|261102123227099003|10067099003|261028144727099003|261026140227099003|7055299009|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|4143699003|5023799004|56012099006;
x-microsoft-antispam-message-info:
 /5fNePBwr9vqm0IEV4vzWnUkPEd/zFmr5HBCRjsMO0hkUBCIz6jDXhdfqSgx58sFwf92NFLrUlMqzkSk9EfWzLKdg4Z02pIHHi6BjGULzh1xhfYp6MDtYeAe7q3csNKpGcJf+xHQdUaqG9J9lnE7AnQ7EHiyX5OYaCGO7Q7k7E1MU0sbZxwWiLTnv8yVDSbxxoApYqLO+iRAtbnvPqAIgJDe6Dbg1AAXUsEx/DdF6iUTsQh/wsnZJ/nZDd7yG84lH0sGX/pnNkb2zMLxvDRJtBFSJxuFUJJzfbhiTkr/orw058Kl2Y5NHnHvElg8wdMQ+ubPx36lReclXLp1L3EvzkEkA2ThfMA/Mqo/CDYQpjS5EEAIXW93DjucDNeBPqwaBTH1Fy61zVHtyEFRPc2duotr9m5PSfAPQEcT9Rf4zxsG4d2yZnBDfOD1rvfuRSWgllr8OchzRWSbjotq7CMss566uZ9UhL0nk0c0UlhWHK3zEWgWl07c6/lYcH2bdA7EawSuUse9XPKD2T4ffd/3jKStzRVndopQPQY9U3uJPrzEKuqkLY8lXQyE9/cRVabsRBa4tiA3RI0bF6RgcAxLuVz2K8x0V05S5L+o5xDHwj2VK1nbU1Vi2+FQFzrEGzVp+2+yAjkykF8uhuNJXdcqCG1JMJB1eN3ffi5ebf9RA1jnLmCW6AiXNk2Q0dYc2uHvhn/dyMXw156CLZh0iEdZcg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(34096008)(39510400006)(23010399003)(1800799024)(586017)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(7055299009)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(4143699003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZHFKOUg0RVlDN0pmajQzVWhNRTViWWU5WjEwa0IwWmJSNFpJUnZBNWsrWFJj?=
 =?utf-8?B?TExyeG1lTVJ1WHIzTnpHcDg2d1RnTDM2RDc1eDFTbDh5cE5zdnNlRS9MT1Rv?=
 =?utf-8?B?YkVkdFRZblYwUmVPY1ZnMitRNXV6Sm9aNGt6TmM0MnlLaGRxc05UeDV5UURB?=
 =?utf-8?B?MUpRMEc1OVVQeVVqbE1Cb3ltV0ZFYmprOU0zVW94STA5YlRhU0RiZEpJNlND?=
 =?utf-8?B?OTFiY0lNM3hTcEVZWitLdjJVUUlXYXd2aVNEb2c1eDA3MStxQlZBK2JMYlVB?=
 =?utf-8?B?bEtDRW9qdWplVm1rb0dKMzFJTFI0bmlDUHk3NXBCR0FzRnFyWEtsYm0yMnBL?=
 =?utf-8?B?OHlPbUJOaE5XU2dMVEp5SDloLzczZGFYVlR1KzQxczB5RlNid25sQzR3Q21F?=
 =?utf-8?B?bVVTQ3VFTUNORHY5eGJVc2tVWTh0VzlwR3F3WG0xR1FlK2pyMlpkNUxxM0Vq?=
 =?utf-8?B?YytlV2lzWHR6djhrOXJjSzVMbE9CTXN6RnJ5ZnJoQzVlYUI5cHgwZkx2VkJS?=
 =?utf-8?B?RHBrd2RSbUpHeHdiVm5WL0hhMC84YXNHSmhESzFpak51ZW0zck5yQnlSNGdJ?=
 =?utf-8?B?TmIzOXM5NThEOFg4SHRqZ2V6emE3M0I5N1V3bkpjZkcwTVVGdG9IN3RRaTZi?=
 =?utf-8?B?U3pvbVJwRHhKYUJoWjR4UUtLZDV3aWRCNVFsOEtBNjJzSy9UUGowUENSNjBk?=
 =?utf-8?B?WEdEb1hJNHlwVDhRR0xRWEZQSFo4MktRd0hFSGdQQ1FPMnUwZENtNVEwbSsz?=
 =?utf-8?B?TmIydGx0ZTJ1bzcwNGEvQTc3bVNkOGczK3p6aFdacFJPMysrL1Y0VGtnQjRp?=
 =?utf-8?B?QllTUFdZcTFJRFUzR1dUVzB6bEhWdzBvUjZFWGdVOG9Mc1Jmdkt0cGNCSlJL?=
 =?utf-8?B?NXltd3psNVZOUE84UFc0aU9pbVhPZ3gzVHN1VlgvR2ZlK3BIeXNNNjFwMzNx?=
 =?utf-8?B?RUxqd2RBenV4YjVKTjFRS2lJRHVkZWo0anhlNU13SXlrM0hDUG16aFJTWGhD?=
 =?utf-8?B?czhOMWl1TVk0L3g5UkJEdnp2UGtCL3oxcVhHM3I4QnV1MTN6cXBndEM3d2Fh?=
 =?utf-8?B?bHVaam5PRXF4UG9wK2tpMlZmanV4dW11RldNS1MyOTM1VEZLdFoxZHQ3SGlT?=
 =?utf-8?B?OUFwSG1WY1ozRTVXL1lhRFdEVDgwWjVhQnpmekljZW95T2FYS0FZSTJzNk0v?=
 =?utf-8?B?N2VITjE4bDEzbnUzbmRERnNZRjFzMVF6ek1TSHlSYmdIWUdiRm9sUE5XK0sw?=
 =?utf-8?B?b05XSC90bGFhVnRIR3AxaHBSVjMwM0JyWERLMVlzUDZYdTAyTmd5NElRWXVn?=
 =?utf-8?B?S0Z1VnhzMHFrMXhCMXFGWVpiYy9Pc0M0WlA3OTdSVy9OU0hRYnZoaWd2OUpE?=
 =?utf-8?B?a1VXOHAvQks5M3lrcUQ0UDJwWG1TN084ZGkvVjl3azNkSTVadVdjRkdqZFlx?=
 =?utf-8?B?MVJGMHJoa2ZucERmcDEzSjVPNjlscUl2S3FCRUtZanE5ZjU2c0QzRmZQb0tH?=
 =?utf-8?B?R25PZFZYeTRITzFQcDJMaFB2R0FOdUJQUThHWGJUL3FtT0oxR1hkdlFqbHJ0?=
 =?utf-8?B?MiticTFNS1cwRU1jRnJYZjlqZE56NmVvVTNEY250UU9BRVk5bVM2emNOT0lH?=
 =?utf-8?B?SFdDYlZ5bDhwbnBjOS9SSnhDQnJsZ3BiNXFzNGxpSkcyWkVtQWVSeE0ycSts?=
 =?utf-8?B?REpsNSt4VG10SHdqZjlSQk8wMkQ0UlZQRUNQZy9OTVNML3NoWktCL1EzZVB0?=
 =?utf-8?B?VTNtRFh4TWFtaXoyeklPd0s4VmtKOXFkMEJGQWt4NkVTb1BPbWpkQlRGZlIv?=
 =?utf-8?B?SkZXcWMybmNqNDlFNUV6M3FDb0xlc2tZdEJ2Qzd3NWJXZEc0QlRjTTRSVzRN?=
 =?utf-8?B?RGtmTG1kSVBqaGN4VkU4bFpZaElsSnRQSDgyTk9vZUxlU2tyWUxtNWxsNjVQ?=
 =?utf-8?B?SS94aVVEbVVxa3dJcnl1UlBpVlgzNTBXaGduWGJ5SUhNVHZZWWtVWExBYXJr?=
 =?utf-8?B?NXd1RnJaVDNEeitMaU5VMk93RTI1Qi9MQXZKcDA3aHBnODRGcDhBVlpVdFFT?=
 =?utf-8?B?L2s3V3cwamxYWXkyY1BrYVNhUTQrMXhTSUVyYW9KbW1JT0c4RkcreXdqTk92?=
 =?utf-8?B?NGR4T0h3OHJzR3BseU16OXNybXlTRDVDR1hlZ1A3MHl6blBORUwwOHRaTHM5?=
 =?utf-8?B?VjEzSnA1cWVPWG43clVuVXhSME9kb244d25jRXBsQVo0MkpFVUdzK01lYThD?=
 =?utf-8?B?bjVDV1l3YjRBVkx4MGhCb1hkT2NtV3hyUGlGSHFNekFXRFQxVXJSN2Y5OFdl?=
 =?utf-8?Q?8rfH0JJCbk0lVbhrCX?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 57618c48-8fb5-43ea-c552-08df667827f5
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 13:23:56.2261
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Fh5wm5U6EypMseuQ/EiqqLX2y8w2ipf1L1rIZwCeQwoBkyzx9TzB6lUezLKz/Jb9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9628

SGkgTWFudSwgUGFibG8KCldpdGggdjQgSSBzdGlsbCBzZWUgcnVsZXMgbGVmdCBpbiBhaXJvaGFf
ZXRoIGFmdGVyIGEgZmlyZXdhbGwgcmVzdGFydApvciByZWxvYWQsIGV2ZW4gd2l0aG91dCBhZGRp
bmcgYW55IGRlbGF5IHRvIHRoZSBkcml2ZXIuIEkgdXNlZCBhIHNtYWxsCnJ1bGVzZXQgYW5kIHJh
biB0aGUgbmZ0IGNvbW1hbmQgc2VxdWVuY2VzIE9wZW5XcnQgdXNlcyBmb3IgYm90aCB3aGlsZQox
MDAgVURQIGZsb3dzIGtlcHQgc2VuZGluZy4KCkkgdGVzdGVkIHY0IG9uIG5mIDRmY2UxMGExOGE0
NiBpbiBRRU1VIFsxXSB3aXRoIGFpcm9oYV9ldGggYW5kIGEKc3R1YiBkcml2ZXIuIHY0IGZpeGVz
IHRoZSBmb3VyIHByb2JsZW1zIG15IGRpZmYgZm9yIHYzIGFkZHJlc3NlZC4KSSBhbHNvIHRyaWVk
IE1hbnUncyBkaWZmIHdpdGggYW5kIHdpdGhvdXQgYSBwb3J0IG9mIGhpcyBlYXJsaWVyCjIvMiBb
Ml0uIFRoZSBwb3J0IG1heSBkaWZmZXIgZnJvbSBoaXMgcmViYXNlLgoKQSByZXN0YXJ0IGRlbGV0
ZXMgdGhlIHRhYmxlIGFuZCBsb2FkcyBpdCBhZ2Fpbi4gQSByZWxvYWQgZmx1c2hlcyB0aGUKdGFi
bGUgYW5kIHJlcGxhY2VzIHRoZSBmbG93dGFibGUgYW5kIHJ1bGVzIGluIG9uZSB0cmFuc2FjdGlv
bi4KCkFmdGVyIGVhY2ggY3ljbGUgSSBsZXQgdGhlIGZsb3dzIHRpbWUgb3V0LCBkZWxldGVkIHRo
ZSB0YWJsZSBhbmQgc2VudAphbm90aGVyIGJ1cnN0LiBUaGUgUFBFIGNhbiBvbmx5IGJpbmQgZmxv
d3MgdGhlbiBpZiB0aGVpciBydWxlcyBhcmUKc3RpbGwgaW4gdGhlIGRyaXZlci4KCkN5Y2xlcyB3
aXRoIHJ1bGVzIGxlZnQ6CgogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdjQg
ICAgICArIGRpZmYgICAgKyBkaWZmICsgMi8yCiAgZXRoMSA8LT4gZXRoMwogICAgcmVzdGFydCAg
ICAgICAgICAgICAgICAgICAgICAgMiBvZiAxMSAgIDAgb2YgMTYgICAgIDAgb2YgMTYKICAgIHJl
bG9hZCAgICAgICAgICAgICAgICAgICAgICAgIDMgb2YgMTQgICAwIG9mIDE2ICAgICAwIG9mIDE2
CiAgdHdvIFZMQU5zIG9uIGV0aDEsIGV0aDMgaWRsZQogICAgcmVzdGFydCwgZXRoMSB1bmJvdW5k
IGZpcnN0ICAgNCBvZiA0ICAgIDQgb2YgNCAgICAgIDAgb2YgMTYKICAgIHJlc3RhcnQsIGV0aDEg
dW5ib3VuZCBsYXN0ICAgIDAgb2YgMTYgICAwIG9mIDE2ICAgICAwIG9mIDE2CgpJIHJhbiB1cCB0
byBmb3VyIGN5Y2xlcyBwZXIgZ3Vlc3QsIHdpdGggZm91ciBndWVzdHMgcGVyIGNlbGwuIEVhY2gK
Z3Vlc3Qgc3RvcHBlZCBhdCBpdHMgZmlyc3QgZmFpbHVyZS4gVkxBTiByZWxvYWRzIGxlZnQgbm8g
cnVsZXMgaW4KYW55IG9mIHRoZSBidWlsZHMuIFRoZXNlIGtlcm5lbHMgaGF2ZSBQUk9WRV9MT0NL
SU5HIGVuYWJsZWQsIHNvIEkKd291bGRuJ3QgcmVhZCBtdWNoIGludG8gdGhlIGZhaWx1cmUgcmF0
ZXMuCgo+IEFuIGFkZCB0aGF0IHdhaXRzIGZvciB0aGUgbG9jayBkdXJpbmcgdGhlIGZsdXNoIGhh
cyBhbHJlYWR5IHBhc3NlZCB0aGlzCj4gY2hlY2ssIGFuZCBpcyB0aGVuIGluc3RhbGxlZCB0aHJv
dWdoIGEgZGV2aWNlIHRoYXQgaXMgc3RpbGwgYm91bmQuCgpJIHN1c3BlY3QgdGhpcyBhY2NvdW50
cyBmb3IgdGhlIHJ1bGVzIGxlZnQgYmV0d2VlbiBldGgxIGFuZCBldGgzLgpZb3VyIGRpZmYgYWxz
byBjaGFuZ2VzIHRoZSAtRUFHQUlOIGhhbmRsaW5nLCB0aG91Z2gsIGFuZCBJIGhhdmVuJ3QKdGVz
dGVkIHRoZSB0d28gY2hhbmdlcyBzZXBhcmF0ZWx5LgoKPiBUaGlzIGFsc28gY2xlYXJlZCBJUFNf
SFdfT0ZGTE9BRC4gYWN0X2N0IGNhbiBmcmVlIGl0cyBmbG93dGFibGUgd2l0aCBmbG93cwo+IGlu
IGl0LgoKSSByZXBlYXRlZCB0aGUgZWlnaHQtZmxvdyBWTEFOIHRlc3QgZnJvbSBteSB2MyBtYWls
IHdpdGggbmZfdGFibGVzLgpJIGRlbGV0ZWQgdGhlIHRhYmxlIHVuZGVyIGxvYWQgd2l0aCBldGgx
IHVuYm91bmQgZmlyc3QgYW5kIGFib3V0CjEyIG1zIGFkZGVkIHBlciBGTE9XX0NMU19ERVNUUk9Z
LiBBZnRlciBkZWxldGlvbiwgc2V2ZW4gb2YgZWlnaHQKY29ubnRyYWNrIGVudHJpZXMgc2hvd2Vk
IFtIV19PRkZMT0FEXSBpbiBhbGwgdGhyZWUgcnVucyB3aXRoIHY0LgpOb25lIGRpZCBpbiB0aGUg
dGhyZWUgcnVucyB3aXRoIHlvdXIgZGlmZi4gSW4gYm90aCBjYXNlcyAxNCBvZiAxNgpQUEUgZW50
cmllcyB3ZXJlIGJvdW5kLgoKSSBoYXZlbid0IHRlc3RlZCBhY3RfY3QuCgo+IE9uZSBnYXAgaXMg
bGVmdCB3aXRoIHRoZSBkaWZmLiBZb3VyIG5ldyBjaGVjayBjb3ZlcnMgYSByZWZyZXNoIG9mIGEg
Zmxvdwo+IHRoYXQgd2FzIGFscmVhZHkgZmx1c2hlZC4gVW5kZXIgdHJhZmZpYywgdGhlIHJ1bGVz
IGNhbiBhbHNvIGFkZCBhIG5ldyBmbG93Cj4gYWZ0ZXIgdGhlIGZsdXNoIG9mIGl0cyBkZXZpY2Us
IGFuZCB0aGF0IG9uZSBpcyBvZmZsb2FkZWQgdGhyb3VnaCB0aGUKPiBkZXZpY2VzIHRoYXQgYXJl
IHN0aWxsIGJvdW5kLgoKVGhhdCBmaXRzIHRoZSBWTEFOIHJlc3RhcnQgd2l0aCBldGgxIHVuYm91
bmQgZmlyc3QuIEV2ZW4gd2l0aCB5b3VyCmRpZmYgSSBzYXcgcnVsZXMgbGVmdCBpbiBhbGwgZm91
ciBydW5zLiBXaXRoIDIvMiBhZGRlZCBJIHNhdyBub25lIGluCjE2IGN5Y2xlcy4KCkFuIEFJIGNv
ZGluZyBhc3Npc3RhbnQgcG9ydGVkIDIvMiBhbmQgaGVscGVkIHdpdGggdGVzdGluZyBhbmQgcmVz
dWx0cwp3cml0ZS11cC4KCkpvaG4KClsxXSBodHRwczovL2dpdGh1Yi5jb20vbW1tb3Jrcy9xZW11
LWFpcm9oYS1lbjc1ODEKWzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL25ldGZpbHRlci1kZXZl
bC8yMDI2MTIyODEyMzAwNS45MDg3LTMtMTkwNGNydXpAZ21haWwuY29tLwo=
