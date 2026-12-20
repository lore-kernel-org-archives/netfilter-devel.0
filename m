Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797731205;
	b=nW/vDiALuUOWa3UDzJqIl9HOIV4cq8eKaKBuxMMhDDlLqobbs5jwq7gnvwC+BoPmXV7K
	 IhYrKLXoy3zLbjfR/BNk8L0SQxc9G2wkRguGVuZHqBlB3JuGzDe4zL0f8pSYwLdL2gEkT
	 P4Htumy1W94vnz0yZPeMHh16rvG3CV0FC38jMLuDjI98+5+Y1NqHqxqtoYmXeRl+bCXsB
	 zztLNkrIYSXZvsGzvaqe/YceB1IiQapkpHPmrCRIKBx4zknjTbNcnCKcUUsicenla3pQ+
	 gemGFLHHv/T6X9QO7jWNGTwmnDapVEr5rjBckO5te64w+CDmvkf2qjvG0CETLG/mpqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731205;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7qQMDPM0YzkgSeZthz4E0FQ/SGTIFGvNI2TiNyDkBVw=;
	b=iR1tU5hgPRiAgRy5K1mCtSnG5NJrYnHeJiZzuMTAucIWxMwYfjkNbd/V/k61fET1+59/
	 LpTDsORH+AWzVY28ybL8HZ5DzDzJqpKdl/NZIGCYCSlIogx0aeTlT3GbYp2+g5R1z89RZ
	 +MPZsqFkhZrXmudP4JPh9hIxRLrXfpApM3RLqUTIQihk5ILWFOe4ghzBgHfIuXyryhc4N
	 LG/x3RZxF8NJCrPPEmPtui616ex7uMgQJff1M9PN3zuZDBCOn+zkmTbO9XzaNysi5ah8q
	 CdOjNVRNy3reJZod+X7aO/2loBHSaoTJARd4YyuWGGPSM4nv+4XuGMjM9hyM6NReutw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=occ1tmR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.22
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19010022.outbound.protection.outlook.com [52.103.7.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B035606A32F;
	Sun, 20 Dec 2026 01:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B035606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=occ1tmR4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vhk+V7qt0g1+BG0V9LVtREzI5Q2HTHttzxt0LFnOWVd2sOgJQGwbrE8vEVVAGSDoH7vIjv/cSNKHl9XQpmI4TBGSKn+kNjmCIvy7ns7SkD6kZzH9bTJRH52M6cmY/IdDxSsn4zaYgiY7wE0KxS2fPaU+JgnlmmFHx3AUXvUY/+W5t0ZNvLufAAkXDtMVxFk3u+U5B1TTXhexabhQEt6XvRKsi6zT7O5BSfi4Q6SJiPiOV1wRPsFVMvcCGNyE5tlR+ZkpvhmGsakXR3hKWSuzilrwUa89NQhLKxPyTLCBkZNqc+cCJCw1apb6SdOQnHJ7+Nj4ESDVuNMo3mtQF89Agg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7qQMDPM0YzkgSeZthz4E0FQ/SGTIFGvNI2TiNyDkBVw=;
 b=FMbbSTPY1BDGyRU4zsuiVHZ/x72vc9mJ6JDyXGeSqVI8K4VXDiPsg8rxRGEIXqQ9ssG+58FA1nCso2shRF5YjebWr6pK85OZXSamdeiAoCiZHIrcpYLCK4bijNVFHjS40ZWxMYfwpaMDOKwRIRnyGA1UdfgoV12tBP9INS77jJ2jHUvLSq+D6XQbl8Ue97LQc/vJIGUWhEIgkEGZKDHG27EEPuqBmmqTesDEPaoAGFxbBdNK4yILuraQjqZp+WIoaoCqWpxu/jnJ2BvflUR7GH0PXF8apxZ8/WCn/gIqOtvAWitwY6NVXeP0rEChbKTjqVSJuOL+gFojfwoss6/hyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7qQMDPM0YzkgSeZthz4E0FQ/SGTIFGvNI2TiNyDkBVw=;
 b=occ1tmR4ehgZvcmr+UajmIpXbqnp4pBKIdxzv2S+7lGf17vN6rdr+SD3YuY5UOboFV5amVWsDPs++7vYrj4aw4OK3BP/bOm54e4Lzcs7ihMmfLPaaxOREGU8HMG70Pep39RUX/g7WHC03MXyWm6ARMFKWQMFvNy8uj9PP37NxztKGlDv1Jyz5s5brb0HcbRgpg4lg5qzEzM+OsqeWtoRDmhPR4Iu01XsFZ5I08ikdTEV0xvIpAib64MCFugu07Slk6PxXl3o/d2CmJgM4QVZGAtw3IC8Gi+/quIHnSkQVQEUbuYDsBfKTty4zLx2E8ICxZo9yqfoMQTyo/tXquNzUA==
Received: from MW4PR20MB5398.namprd20.prod.outlook.com (2603:10b6:303:220::11)
 by CH0PR20MB6708.namprd20.prod.outlook.com (2603:10b6:610:18f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.7; Sun, 20 Dec
 2026 01:46:43 +0000
Received: from MW4PR20MB5398.namprd20.prod.outlook.com
 ([fe80::eeb7:e6c4:7436:61ba]) by MW4PR20MB5398.namprd20.prod.outlook.com
 ([fe80::eeb7:e6c4:7436:61ba%6]) with mapi id 15.21.0755.006; Sun, 20 Dec 2026
 01:46:42 +0000
From: =?gb2312?B?wfUg0+3D+g==?= <liuyuming918@outlook.com>
To: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: [CVE REQUEST] nf_tables hardware offload stats UAF - independent
 reproduction and fix verification
Thread-Topic: [CVE REQUEST] nf_tables hardware offload stats UAF - independent
 reproduction and fix verification
Thread-Index: AQHdkCPaelDlHU/zzEqsfD/xNBnaog==
Date: Sun, 20 Dec 2026 01:46:42 +0000
Message-ID:
 <MW4PR20MB5398544450C02A69C331C1E49D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR20MB5398:EE_|CH0PR20MB6708:EE_
x-ms-office365-filtering-correlation-id: 82d7fd1f-a99d-40b5-d943-08df5e3b18fc
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|19110799012|5062599005|31061999003|8060799015|25031999004|12121999013|15080799012|19101099003|25010399006|51005399006|3412199025|440099028|102099032|12091999003|40105399003;
x-microsoft-antispam-message-info:
 =?gb2312?B?dmthMktnWEIzeDFQc2hsZ3lvQnpGNnNPcUwyS25mSEdBNVNQaFZDMDNtYkhY?=
 =?gb2312?B?SGVnYm1yeS8vR25aKzBodWs3ckJrZ3A3RFJHYUI2K0pSQkVhQ1dDamVMQTdK?=
 =?gb2312?B?cHk4R04xL1FQSTMxczF0RVZ0T2U2SU51OS9CNkdnV25pODFIRlhuK3RuN0lS?=
 =?gb2312?B?YkdUVlRnNzFZeWdmUTg3RTkwYkJUMlNIMHp0NGhGcW9yKzMvNyt2Ukc2eEgx?=
 =?gb2312?B?aGZNMjc4YUwrRXE2dW9xODUxL2MrU1I5SzJuczFqQ1EyK1JPL1dOak5KZFIz?=
 =?gb2312?B?MU1HWlVGUlpncm1HZEs4OUV5RGQ5Y0lUSkdrUDdVNDlnRkJObEJlVWhTeUhr?=
 =?gb2312?B?WnJQZWx4dVo2OUdQazJWUXlmS1Q1aks3dVhDYjI3eDQ2bkVoTElnYThCN3By?=
 =?gb2312?B?NlhtWTlzd0xISmNPRXVYdkpXN3cyZUM2Qy9VSFpZOUNPYVF6MnAzVC9HZmdM?=
 =?gb2312?B?UmdkMkhHbG1HVW5HbXpYU2g5UlNXYmc5WmI4a2hYbWlBMGhQSVk5dEFNdklq?=
 =?gb2312?B?dTRQc2pKODRrcVI4TktmS3F5VitmWlBVZ2ZUTXpXb1Jqelhrb2JQVUdIOFFG?=
 =?gb2312?B?dDJQaWIyRHdibnI4R3MwN0JPUW4veG1BWWprOG5iMnlsOTZCNU5iSEdHRmVB?=
 =?gb2312?B?Q0pJSysxVGorWkMrMnMxSGVDSG5NcGt6R3BFaFlrVWRuaEdjWGplKzI5SzUr?=
 =?gb2312?B?UkM2U1MzYXRLMXYrWjhtcDY0YnIwOGVGMzBqdXpGZmZmYVJrQ3UwU0FKSkEv?=
 =?gb2312?B?OVhtaFVoRXAxakVrWFUvSDJLOFhwa0h4d0hZd05lWXZuaFhKVE1YSy85czYv?=
 =?gb2312?B?UnVPUUx0TDkwQy9pY2o2a3IxK2Y3N2IwdU5iSmNMOXhwdlp4ZUN5NjZnVXN2?=
 =?gb2312?B?dTE1T21NMXdqMnlmb1U3bVdGRzFiYk1PQzdxUnl2TlFCeVlucTVlazZ0NlNu?=
 =?gb2312?B?amhDaVl6OWdPRTNURmM4ZGpuNlM2OTQzZlA3blNCQWxVa3ZBemRDOU9ySjFr?=
 =?gb2312?B?SkN3WU9IZmN3eDQwT09ZS0FSUllNM1NxblJ2UHpoWDBubjZkR1JWbTVRNWF3?=
 =?gb2312?B?b3dadE1weUEwbU5WQXBueFV2bVdXV3ArNmUvbzlsckhJQWtLeTM0bGVma0tF?=
 =?gb2312?B?OXRJR2NOLzhyS2phT292bUQxcWE1QzNoTFpQT3Vqemw1WG4yVENtZDRaMzhK?=
 =?gb2312?B?NVpQWDRxbjRXOWk2K2RKVG1MR3hsSmlDSU1QZk1LNW5YSHFoTWFqeFUyZlJ6?=
 =?gb2312?B?ZjhEZVVrK0t4ZkRia2c0UCszZHFhZmEvbjFZdERPQ3ZjUDM1ejZhR2tyYmJr?=
 =?gb2312?B?NzNCQVNSejVXNXhhVjBRd0JpMnV3ODV5U3pCVjNxTUE3VGNkTHBHMEJtZGxm?=
 =?gb2312?B?cDRyNFZaKzFNWDZyMCtKLzNMYmoyVlpzYnJlWTFoYm5aVS90dm5oQkU5d3Nk?=
 =?gb2312?Q?dsV0ivXw?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?d2xUMUVlSXgrMFBXTmxBcnN3alcrbndDMDBmMWpYWmpRR3QwZjJsaHlmcHNK?=
 =?gb2312?B?emFuOXZZOGFIdzY2T3F6VXZmWDd3Vm9wdWVxWDdxNEt5bi9oL2tpL2s3QkJn?=
 =?gb2312?B?Ukhjd3lYSGlDTEJqazFNYW5GM1VuMVFjRXphM3VPRHZ1ODdRT0p3eGluMTB6?=
 =?gb2312?B?Ly9DMG9vN0FVQVg3Rm9iODhWSmR1RVBacFRQdldnUFZkYVZNYWp4a0l5RFVl?=
 =?gb2312?B?VmxiWkw5ckJpb2RWVU45bU4vYXYyRGVrZUo5c3ArUG5wU2NlUWVGZGZYakFD?=
 =?gb2312?B?UGNnTVJDMUcvYlJZK0ZxWFJ3THJZSll0cmpiaGVMeWxVWHFuU1E1aXJVVUNI?=
 =?gb2312?B?MkRWOHBZZE5HVXNIZFFibXc4WE5ySE1aV3VBaGU2R1hWRE5IVDhoOW16eGFF?=
 =?gb2312?B?NFEzOWMrMXc4OVdjdE56elhqbkdZdnU2VER3Ym5RZFVoaERlTlJEV25aWVBu?=
 =?gb2312?B?ekhRUEFNMXIxSEJ3MHJ6b0JqWGJGN0UwdlhhQkZiWEpnd01URzJBQ3RuWmNC?=
 =?gb2312?B?Qkkyc0ZLS29Ic1hlWVBOTHBFckI1REVyU05IVzZLS2MvOEN3eXBzUFN4M3oz?=
 =?gb2312?B?am85UVRGcEJEb2dZdjVEQUQzeEZ3dHJLU0E4aFRyZXZzZXM3T09uaVJUYXZB?=
 =?gb2312?B?RWtDdGZRdnljYTY3TGVTNHZOS0h1Qk5zWjJSc3lNNzlRQUl3YytweUFwbnN1?=
 =?gb2312?B?RXBtdFhob3JWbzE3cmMvYXl4Sml6bjNFMWlBTVNnS2dvTm9USkV1akovc1JS?=
 =?gb2312?B?SVpWZ1NHcTJqRHh2emdKU2hvNGkwOXQ2cHZTVWJSdUloSEdjdGNCdFhrd2tJ?=
 =?gb2312?B?bEc3NlhKajdtdlpzRkpZaFVWTmRyS0JPcXJXT3NqK0VYMXRVRUNOYTEwUmxQ?=
 =?gb2312?B?OWJCUnIybUJ4RHBZVi9oMWUvMGtZMlZlYnl0T1dIZTZpTnhSdTVrOURYaWJr?=
 =?gb2312?B?S0ZNYkZQRzNFajJlNmV5OUJSWGJJc09TVHN5MEppUzVaeTZmbk5sREs3Z2Vz?=
 =?gb2312?B?RVA3WmpYVm9GUEd0MmxzVzJoUVRGMVhxS0orM2lrempFYUZmTTE2RTJZT083?=
 =?gb2312?B?MExYOGhlTUVkYU5ab1RkaE5reWdIUmdzT00yTC9rWEp6NUpzUXJLRmlxbWs3?=
 =?gb2312?B?dElyeEkyeXpJMEF4UDBqOFc2TmhONjhyN3VSOXR6M2NpNjJTZHkrcEl6VU4z?=
 =?gb2312?B?R3JIQjF3UUpLQmdHdW1oeHFDT3FSL0lMQzlvL0ZBV200aUt0RHJ5SUtXb3hY?=
 =?gb2312?B?MnJmNjlXOWtjemsxS215d0QwN2taaDhiT2UzUmdDQXlEclZ1NDFmZW9MMUpw?=
 =?gb2312?B?TkZsT0xXZVpjb21iZ0tGUU5vc0tEdDNDYkRzWFVZRDE0eUhvMDlFMXZETDVu?=
 =?gb2312?B?NWhBZ1d0UnZPQUdjd2h6TjRLQzJEQUREMmdlcVc0NXdUSlhxdGZnOThLV3Az?=
 =?gb2312?B?ai92Nzd6YnNqR25CcDF3ZWVkaDNnK280NHN0dVduQzN2b0FyNjJoNHJEYkZ3?=
 =?gb2312?B?TU9pMUJQNFZKa2dKZWdPVGtOcVZtbDR1Mjk4dzA1ZytvUDRFQmlHNDd4SGZa?=
 =?gb2312?B?Qkg3azZGbVI5cUs0a0tPVzk3bEFlN2tScjlPOUdPbWcwbWxnZXFJWmRjZ25J?=
 =?gb2312?B?QXpjVG9LN29IcVNZcG9RUnp1L2ZKL01MQU5rdXU1S2JxdG5nd09rMUh3ZFEy?=
 =?gb2312?B?Q0RGNVRXazFudlV0Y1AzeGhZZVdseHZVVG1PeXVOZEJZaGM5YUxGMFByMG5Q?=
 =?gb2312?B?L1NtNFZCZEdYSGVPeU40WkoxZTQvSkFOVmF5RnVpcTVuN2FZeUZyUURRTEw0?=
 =?gb2312?B?SkNZVGxCR2pFNUkzVkFxTDIySHNJSldDSWVmeHhNRzgrdDE2R1BoODFvVmZE?=
 =?gb2312?B?Uk1EYVFkKzBUL0hsR2xNNzJsdFh2ejY4VHZxcUVNVEUxMC9UbFR6d0V2UWhv?=
 =?gb2312?B?SkliVXUwMUdZaXB5cnlnMWFBcUhwYlhwU0JJTXJNMmJqblo0RUtzRGtCQ1F3?=
 =?gb2312?B?OXhBcXFOdmN3PT0=?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR20MB5398.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 82d7fd1f-a99d-40b5-d943-08df5e3b18fc
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 01:46:42.5104
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR20MB6708

SGVsbG8gbmV0ZmlsdGVyIGFuZCBuZXRkZXYgbWFpbnRhaW5lcnMsCgpJIGFtIHN1Ym1pdHRpbmcg
aW5kZXBlbmRlbnQgcmVwcm9kdWN0aW9uIGFuZCBmaXgtdmVyaWZpY2F0aW9uIGV2aWRlbmNlIGZv
ciB0aGUgdW5maXhlZCBuZl90YWJsZXMgaGFyZHdhcmUtb2ZmbG9hZCBzdGF0aXN0aWNzIHVzZS1h
ZnRlci1mcmVlIGRpc2N1c3NlZCBpbiBDaGVuZ2ZlbmcgWWUncyAyMDI2LTA5LTI3IHN1Ym1pc3Np
b24sICJuZXRmaWx0ZXI6IG5mX3RhYmxlczogc2VyaWFsaXplIG9mZmxvYWQgc3RhdHMgd2l0aCBj
YWxsYmFjayB1bmJpbmQiLgoKT24gTGludXggNy4zLjkgYnVpbHQgd2l0aCBLQVNBTi9LQ09WLCBh
IHVzZXJzcGFjZSBQb0MgdXNpbmcgbmV0ZGV2c2ltIHJlcHJvZHVjZWQgdGhlIHNsYWItdXNlLWFm
dGVyLWZyZWUgaW4gbmZ0X2Zsb3dfb2ZmbG9hZF9jbWQoKS9uZnRfc2V0dXBfY2JfY2FsbCgpIGR1
cmluZyBhIGNvbmN1cnJlbnQgTkZUX01TR19HRVRSVUxFIGR1bXAgYW5kIGJhdGNoZWQgREVMQ0hB
SU4gdW5iaW5kLiBLQVNBTiByZXBvcnRzIHRoZSBmcmVlZCBrbWFsbG9jLTE5MiBmbG93X2Jsb2Nr
X2NiIGFsbG9jYXRlZCBpbiBmbG93X2Jsb2NrX2NiX3NldHVwX3NpbXBsZSgpIGFuZCBmcmVlZCBi
eSBuZnRfZmxvd19vZmZsb2FkX3VuYmluZCgpLiBUaGUgaXNzdWUgcmVwcm9kdWNlZCBhY3Jvc3Mg
dGhyZWUgaW5kZXBlbmRlbnQgY29sZCBib290cy4KCkkgYXBwbGllZCB0aGUgcHJvcG9zZWQgbXV0
ZXhfdHJ5bG9jayhjb21taXRfbXV0ZXgpIHNlcmlhbGl6YXRpb24gdG8gYW4gaXNvbGF0ZWQgTGlu
dXggNy4zLjkgdHJlZS4gVGhlIHBhdGNoZWQga2VybmVsIGNvbXBsZXRlZCB0aHJlZSA2MC1zZWNv
bmQgcm91bmRzIHdpdGggZm91ciBkdW1wIHRocmVhZHMgYW5kIG9uZSBjaHVybiB0aHJlYWQ6Ci0g
Um91bmQgMTogMSw3MDQsNTg0IHJ1bGUgZHVtcHMsIDU5LDQ3MiBkZWxldGUvcmVjcmVhdGUgY3lj
bGVzLgotIFJvdW5kIDI6IDEsNzEyLDY2MiBydWxlIGR1bXBzLCA1OCw3NTggY3ljbGVzLgotIFJv
dW5kIDM6IDEsNjgwLDIyNCBydWxlIGR1bXBzLCA1Nyw3MDAgY3ljbGVzLgpObyBLQVNBTiwgT29w
cywgV0FSTiwgcGFuaWMsIGxvY2tkZXAsIG9yIGF0b21pYy1zbGVlcCByZXBvcnQgb2NjdXJyZWQs
IGFuZCB0aGUgZ3Vlc3QgcmVtYWluZWQgYWxpdmUuIFRoZSBzeXprYWxsZXIgc21va2UtdGVzdCBh
bHNvIHBhc3NlZC4KClRoZSBmdWxsIHJlcG9ydCwgcGF0Y2ggdmVyaWZpY2F0aW9uIGxvZ3MsIGFu
ZCBDVkUgcmVxdWVzdCB3ZXJlIHNlbnQgc2VwYXJhdGVseSB0byBjdmVAa2VybmVsLm9yZy4gVGhp
cyBtZXNzYWdlIGlzIHBsYWluLXRleHQgb25seSBiZWNhdXNlIHRoZSBwcmV2aW91cyBIVE1MIGNv
cHkgd2FzIHJlamVjdGVkIGJ5IHRoZSBtYWlsaW5nIGxpc3RzLiBUaGlzIGlzIG5vdCBhIHplcm8t
ZGF5IG9yIGZpcnN0LWRpc2NvdmVyeSBjbGFpbTsgY3JlZGl0IGZvciB0aGUgcHJvcG9zZWQgZml4
IGJlbG9uZ3MgdG8gdGhlIG9yaWdpbmFsIGF1dGhvci4KClRlc3RlZC1ieTogTGl1IFl1bWluZyA8
bGl1eXVtaW5nOTE4QG91dGxvb2suY29tPgoKUmVnYXJkcywKTGl1IFl1bWluZwpsaXV5dW1pbmc5
MThAb3V0bG9vay5jb20=
