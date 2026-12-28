Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.209.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798443422;
	b=zVmukIhvTfgfLXkSZy+rKnxiHfvZMEk6pEsmvac01AS4vQq8e5H4bqVbn1E0yPkh4qdr
	 MFhjvCjBGXeiRzmbvqEqQObI9Tvh2ArmQy4mrLQ1Pb3VC+1ZSHwY0qKY2EEjcu71qusvp
	 PjcjUmJVowhftuPr3vOIHnS9E5VQih6scGfZiAXxO7nZuL6rFLUSgcEMIx6P9P3UyXB3T
	 kFAcZqxrI8/g347Dcfnvb2NOxuKsI3fGFEkyL+Yc4kkqcwg9+vj1hLiNNaFpfag69LkKI
	 tZcyHEZxlYoBz7JR0a3y23Mqi75mH593M9rG7Ub4VxOIEE/pmiHD5/Sv9eNhxePRekQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443422;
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
	bh=/l1BC+UZu5RHEmx5ibX4MMoSj4hcnlTukLVidrLzea4=;
	b=QdGPzMp1OENVo6EIXhpHRZ1NHat5YKmrLqPoFQZpQToSdDvcBfRpc+B0aeqQoadHDzjI
	 /EY5kzlnmC9mG/DnI98CM33ByMzmeRRTz1XAch29IKYn9Zsi05RaydaLiyvBjhR6tf9yv
	 ioFBbH3gse91ueg6axw/OHMfzGA6kGRXv5JKbJpP7lZ3mQTNmoopeZnf7Oq1JrGMfDHtE
	 gwqqSM1+6xJ04bZD9NLoZ2i2PkiE7d62xWPMfbR0ix8Nlc8cSqnn8fdloMBbOv81gSc56
	 +lH4tutIq4W0jU/GuQsjjEUM/v55kRbhJT02nVyLobeYv/zX/jG0Tv++NtiNJuEQxYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=dWh73QZe;
	arc=fail smtp.remote-ip=40.107.209.119
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11022119.outbound.protection.outlook.com [40.107.209.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82CC606A682
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 07:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82CC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=dWh73QZe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MjW9I+9XrAbX+QMH4rMGzD1twBfnSwr6kOo1bQtW3UXQ4K2bNurovjGJR29cjAh6x9dZ+8w9tPutHdRXaTYESTLGZH8J4Xm1cflyHh18j+nf+A+0R295pMniWdkyXBkqwdW6gsl0mX/QB2fBAIsWd5fI9UL38urlPZWGvBa2TdnLw8u2mI+xgW2ZzQeL8q40c8enFlemdYKkSe7NELAk0TB17FqGcBAppKXADnr7NtY1EbN1bGKgmBQ4ZKRyDeLuTlEm4+psycKdTWbYUHqmyNS5KEHQUgYo4sWWN3PKfm/taPzoHfMhnhlx35Ua0LQdkside59BXMdKAWh+dYJDbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/l1BC+UZu5RHEmx5ibX4MMoSj4hcnlTukLVidrLzea4=;
 b=K12iaBZrOqcBzYhTvC2Z4fTe4X7+7lXbImSjLXklSvL2gmg/VCBrrEJKc2hIzJhOIEKNeRl+BzmYUkboBfewdC/NLGDCp/QmIFwzqp1MX3a3PSkgEuHkKnlLgzj6gN7P70hCvoGDSUlX26vvWgsIzmNSTs4xOZiI9Ftf8Rqdv3FSXooOoOJ3sgWeaAfgrjsA7jCEqswh6uZKw9CqDUHqolkHKFjTgNHoAYydCHOVOqB8H1RAQpUNH6ZYkzOVQQP0BfT49p0GVdZSjiwsAEGeQvcQnGXEae5Igb/h/ASac/0IDWLcQq6aWe0Yoc1/kKNAPWQpeDIqXOl85W3YkapnvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/l1BC+UZu5RHEmx5ibX4MMoSj4hcnlTukLVidrLzea4=;
 b=dWh73QZebwLnaX0VIVWnGfN7kgRa53DfbsdCGYilKeWO8+Wt8hMi6LbLaMaQmtOgyILCAPAGfbtWQe6g8lk43lPY3qGVArwkbHv95XKytK9W63etHIr5VxRnKLsrxWXAW8fb8k/KrGJ2vr+lcOn2NAuxIGZSZ0Q2L/U7taHub1kXrrL13caf7gVTeqDmADxVSHUEKFraM0k5ZmI7GVYqhcGvFQh/mnznHMLWWaGX8WuFDm0l30zWcBuOM3p3O5yUs4q2p/mfI5yCtcJ2srfakcSYEChtoOhk3z497lqqMYeCpDg/q6+UcvCzEVyT6vU1pMBbrWqW78Ar0LWH2OvV9w==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by SJ0PR12MB6928.namprd12.prod.outlook.com (2603:10b6:a03:47a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:36:58 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:36:58 +0000
From: John Morkel <john@morkel.me>
To: Manuel Garcia <1904cruz@gmail.com>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PATCH nf,v2] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Topic: [PATCH nf,v2] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Index: AQHdle/nHRe3Hn+Kwk6vq+/AeJcvobdyEHuA
Date: Mon, 28 Dec 2026 07:36:57 +0000
Message-ID: <20261228073644.19624-1-john@morkel.me>
References: <20261224170845.440649-1-pablo@netfilter.org>
 <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com>
 <20261227104839.90717-1-1904cruz@gmail.com>
In-Reply-To: <20261227104839.90717-1-1904cruz@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|SJ0PR12MB6928:EE_
x-ms-office365-filtering-correlation-id: 12619e8e-e047-4242-0a33-08df64b55a78
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|39510400006|34096008|23010399003|1800799024|366016|376014|586017|261223233116899003|18002099003|22082099003|38070700021|10067099003|7055299009|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|5023799004|4143699003|56012099006;
x-microsoft-antispam-message-info:
 OMewzvNo1vW9Bhrom2zPD4p5XEK+BE5PMPuSRdY1HUp4GsQ3FLM6xjfwDhA2BDtOPegB6R76beWm2oxKBNznhPtKvNX/p7HRBjuL81JK4oQgevERmACrOy3Pu+NxN46iacDiFi76iNojbrcu3a5QU4T+8gHIxUPERSuNd3V5bN6r1ARgID91BEU4FyiSW+6Jyx5hwTcU/AlIf1IuZhmLXEjeMGi8SOf9NU4dl3FKvJYmdU/luMhH0IqK51Gd2QmPJF5fkS5iJGHfkZm2ZTe6V5b+ulhy6hO4bxHmrltCrb8WI5iHpKyiqz9K/bBrSUksEIBExYzU/He2SmiYNYsE3JT3XCmrH0gSVw4mPlbfsZDrfKpMcpHFPph1f5E0TbKbBazn70ofVC9CHOau8tvDMKOIhlye4b/MKRCNwdBhHTIXkafL/td0xSEiYTtmdd2/v1665AsFzmkn6wTz9AEqikAdEbil7X1gMrPk19uM+I1DCwsy9D7G0ZyTZG1Ra4ewZDqTeUaDJEPFZb7cLP+gnVgSiI1vQx+GsuMfjeU2x0lWa7NykErq8uh+2kxsmc/57AWHLLwu/Q4QQM3W4vdmekp3TRp8IK0tfe6g7X+yDC4PkA3acXugMLrtdKuiLjAJAfAJsasTwmlnBRqt+L5uHCjMiNRc+CV24ifdWL+o23X6L84pkIs203qxs7sGtiXoBQsEvGcPoXqSV+BeRrvoENFft7emgZLKxi3aV0xZkUgDSCWQg3ramc00O1pN8p4u
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(39510400006)(34096008)(23010399003)(1800799024)(366016)(376014)(586017)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(7055299009)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(5023799004)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dmNrYnpsdWV0L2xnRVRYQVlGOXhOL2lCYWp1dkY4eEg3eW9JVVdxYk1QR2Qz?=
 =?utf-8?B?bjFMcyt0Z25RaVBOSTNKWXIzQU9ZUFEvek1TWHkrUk9uWHZsMWl1V0JRSlFp?=
 =?utf-8?B?eWFiWE1WUlNrcFVIMFhYUEJWam9tdFM0KzBrSm5RNHNmYkpyTktFNzRqaExm?=
 =?utf-8?B?ZmtOTGhlZ0dQZWxPcXQvdGw5ZHhFd3JXM0xqTGlLNWlycmV3L3dtcTh6cTJ6?=
 =?utf-8?B?U0EwcDhxNE9ES21teERUQWxadEUrV2VMaXFCS2Z0TUZDeVlicmt3Y0cwU05r?=
 =?utf-8?B?bHFBdnRPdTJyRG9IdXZRcFVIQ2paSkpuV3J6MW81bUlDVnYzL1J0VUZtK3cz?=
 =?utf-8?B?N2VuRktqWEFhaEVoYU9QdkwxL2R1K3dPdU93b01rK0U3L1RXa3pmTE1oMUlZ?=
 =?utf-8?B?TEVuMjB5ay90S0UrV2ZCY0Z6TkZtajZLWFJya3BzRy80aHNiUWhhWjNka29T?=
 =?utf-8?B?NkN2ejdENWVmR29QWDRpWjQ2eUtjYi95WUtiVFRkSTFiOE8vS1JwNFdOakl4?=
 =?utf-8?B?S24vMXcrRWs5OVJYTU1rdUhCZjlFMG9ZZERvL0duaUJLbVJzdGFaNmNkK205?=
 =?utf-8?B?eEZLNGswNUdESS9YM0tVMXV5aWhDbHFpK1NHbXgwNFZmVTZnWTVkbUxsMlBi?=
 =?utf-8?B?cVpkZi9VV295Tk9KbGZLZlEwc1FvZUp2U01OUEZGMWRzeVpReFNZNElJQ1Iz?=
 =?utf-8?B?U3lmRUNZaGJUZXBTN3U4bHJ6VTFPUWMycUpPenlCL0FDTytuZ3puUGI2WEky?=
 =?utf-8?B?aXp3RzB2UlI5b3kwRGxSUS9WYmNoZHYxNVByTmhQKzFaZjR0SDM3ZU1jOWVa?=
 =?utf-8?B?akVOaHFYRit2SnQyZnVkYTZ5aUtBTnVjZnVNY2lWaHlnWFFlak85ZkhEY00r?=
 =?utf-8?B?U3BWMzdvT2wxdkFlT0JzMUZpT2VrZXZoZUc4VjlPS2hOWXpoSkg3N1diWUhs?=
 =?utf-8?B?VEQycXZqckNIaTRabnoxSWpjdmZnU2lNNUh4UkE4VUx3dzhCMmExeFdCdkFh?=
 =?utf-8?B?VzdKVWY0K29UZzI4dzEyVWNQeDdTNWVMb05nR0pxdGd5L3I2STNUUytBNFl4?=
 =?utf-8?B?bFFwd3Y4Y0ZaN1FYRXBUS1ZLY3N1WVBtWDhHa0NOYjlWdng2emVZVmlzOEVz?=
 =?utf-8?B?cnZtNDZlRUNKcEN2bGVwMDNDdGNsdDZhNjQ0eG9vT0RUQTQzZlZuMW5yN29l?=
 =?utf-8?B?M21TOElaYWk0aTlaZ1M3Y0dXT3FoMnJ2NXRkektKU0VVMXh0S0pDVk9peG8w?=
 =?utf-8?B?U0lzNjZnVktWRlhmQ1NnbDkwWDBtRHpOSmRMd2pkTFJGeEI1NkJFK2tYaTh5?=
 =?utf-8?B?TEpVNGJsYVV4bDZIZGJ1T1BZa0NueGJlRmhHV0xYSEh0VUF6eEk1UVBFMi9m?=
 =?utf-8?B?bFEwTjNJenFBd0Nib0pxK2VXREJSQlNXNFllZlBDSUF6NWpSMDRMQm1oaGVW?=
 =?utf-8?B?SU1nRGJlc0EzSlI4bVRXekNqK1IveHcvWERTWHFwMHdpUGdnVDE5Qy9YWkQ4?=
 =?utf-8?B?c054YXAyNXpvQ3FqZ1c2UkkwNndTVzByVzRlVXVrNW96K3hQVmN4aU5kbmVk?=
 =?utf-8?B?bW93VnRaY0hNcCsxZ2lDaE9uNzNOWUtSN1B4bytCSVFNWEdLWCt5NHJIaENt?=
 =?utf-8?B?VW9KRWhVSUplczFKT1ZzdFJOMXpycGlsOURuck5rQWp2Z20rczFaZHlaRnR5?=
 =?utf-8?B?N1h1WTAyQThxZHM2K1ZXNW9OcW5tWXJ0a0FQVmIrZUZhNzZkYU5hTnNtdS80?=
 =?utf-8?B?a0xITWFZN3g1eStCUHBBUGtBcmJjWGNsZkNBSmFMdEhpQ2ZyY0dGQ3Eydyt1?=
 =?utf-8?B?b05FVnNnS25JUGUwemlVa0NHUE5IRkdqZlV2ekRRMXFaVGNqdUh6eDV5aUdr?=
 =?utf-8?B?empXQisvY3RrMnltOWdudUZlcCtmRDRKVGdFTGVNOFQrd2dEdmRieHVRUlhT?=
 =?utf-8?B?MTB6bXoyaTFsRUx1V1VlWUNXUUJPR0RLbkcyL2RUSXovQ3VhNlRMYU1hSnVG?=
 =?utf-8?B?OFM2T0ZGTnVFckhyM2w5dnY4N1R2NlhtSE5GUExJTE9CdFVZQjVVYWhCTGhp?=
 =?utf-8?B?ZXc4SDZwU3lXYVFCOHZjc0tGSzZ5MlJ1QzZ5aVFDeDZWdUdKb21FOHJTZmtU?=
 =?utf-8?B?djRZUkRtZS9VZUpNTlpxUGdCTEY0M3Q1YW9sSHZMVnZ3Z3ZHSlh0NmM5QmIx?=
 =?utf-8?B?QmRncXNIQXBZMEFidUkrNHdseGJTcHNxZWZXc0dDcW1JWlVXQm1LVUo4cHVM?=
 =?utf-8?Q?0lg8MFxZ41hYpr6w4xFJ4OalnIqxYJkUe+sOi6A8TY=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 12619e8e-e047-4242-0a33-08df64b55a78
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 07:36:57.9439
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2IyV8z9p+iEQJhVF0zhKbTGeiSblZLIR1JpqupqE8YR9Rc1Pwvn1RHnT+dhf2Y6J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6928

SGkgTWFudQoKVGhhbmtzIGZvciB0ZXN0aW5nIHRoaXMgb24gdGhlIE1UNzk4OEEuCgo+IEEgZmx1
c2hlZCBmbG93IGlzIG9mZmxvYWRlZCBhZ2FpbiByaWdodCBhd2F5IHRocm91Z2ggYSBkZXZpY2Ug
dGhhdAo+IGlzIHN0aWxsIGJvdW5kLiBJZiBub25lIG9mIHRoZSByZW1haW5pbmcgZGV2aWNlcyBp
cyB1c2VkIGJ5IHRoZSBmbG93LAo+IG5vdGhpbmcgZmx1c2hlcyB0aGF0IGVudHJ5IGFnYWluLgoK
SSByZXByb2R1Y2VkIHRoaXMgd2l0aCBhaXJvaGFfZXRoIG9uIGEgUUVNVSBtb2RlbCBvZiB0aGUg
QU43NTgxLgpJdCBhbHNvIGJpbmRzIHRocm91Z2ggbmRvX3NldHVwX3RjIGFuZCBzaGFyZXMgb25l
IFBQRSB0YWJsZSBhY3Jvc3MKYWxsIHBvcnRzLgoKSSB0ZXN0ZWQgbmYgNGZjZTEwYTE4YTQ2IHBs
dXMgdjIgd2l0aCBlaWdodCBiaWRpcmVjdGlvbmFsIFVEUCBmbG93cwpiZXR3ZWVuIHR3byBWTEFO
cyBvbiBldGgxLiBUaGUgb3RoZXIgZmxvd3RhYmxlIGRldmljZSwgZXRoMywgd2FzIGlkbGUuCkkg
YWRkZWQgYWJvdXQgMTIgbXMgcGVyIEZMT1dfQ0xTX0RFU1RST1ksIG11Y2ggbG9uZ2VyIHRoYW4g
eW91ciAxMDAgdXMuCgpQUEUgZW50cmllcyBib3VuZCBhZnRlciBkZWxldGlvbiB1bmRlciBsb2Fk
IChvZiAxNiwgb25lIHJ1biBwZXIgY2VsbCkKCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICB2MiAgICAgIHYyICsgICAgIHYyICsgICB2MiArCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIEhXX0RFQUQgICBkZXYgPT0gICBib3RoCiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY2hlY2sgICAgIE5VTEwKICBkZWxldGUg
dGFibGUsIGV0aDEgdW5ib3VuZCBmaXJzdCAgIDE2ICAgICAgICAxNiAgICAgICAgMCAgICAgIDAK
ICBkZWxldGUgdGFibGUsIGV0aDEgdW5ib3VuZCBsYXN0ICAgICAwICAgICAgICAgMCAgICAgICAg
MCAgICAgIDAKICByZW1vdmUgZXRoMSwga2VlcCB0aGUgdGFibGUgICAgICAgIDE2ICAgICAgICAx
NiAgICAgICAxNiAgICAgMTYKCldpdGhvdXQgdGhlIGRlbGF5IEkgcmVwZWF0ZWQgdGhlIGZpcnN0
IGFuZCB0aGlyZCB0ZXN0cyBvbiB2MiBhbmQKb24gdjIgd2l0aCBib3RoIGNoYW5nZXMuIE5vbmUg
bGVmdCBhbnkgZW50cmllcy4gUmVtb3ZpbmcgZXRoMSB3aXRoCnRoZSBkZWxheSBidXQgbm8gdHJh
ZmZpYyBhbHNvIGxlZnQgbm9uZS4KCj4gSSBjYW4gc2VuZCBib3RoIGFzIHBhdGNoZXMgaWYgeW91
IGFyZSBpbnRlcmVzdGVkLCBhbmQgSSBhbSBoYXBweSB0bwo+IHRlc3QgYSB2MyBvbiB0aGlzIGJv
YXJkLgoKSSdkIGJlIGludGVyZXN0ZWQgaW4gdGVzdGluZyBib3RoIHBhdGNoZXMuIEkgY2FuIHJl
cnVuIHRoZXNlIHRlc3RzCmluIFFFTVUuIEknbGwgYmUgYWJsZSB0byB0ZXN0IG9uIHRoZSBBTjc1
ODEgbmV4dCB3ZWVrLgoKRm9yIGRlbGV0ZXMgdW5kZXIgbG9hZCwgeW91ciBjaGVjayB0aGF0IGJv
dGggZGV2aWNlcyBhcmUgYm91bmQgaXMKYmV0dGVyLiBNeSBkZXYgPT0gTlVMTCBzdWdnZXN0aW9u
IHRlYXJzIGRvd24gdW5yZWxhdGVkIGZsb3dzIGFuZCBzdGlsbApsZWF2ZXMgYWxsIDE2IGVudHJp
ZXMgd2hlbiBJIHJlbW92ZSBldGgxLiBJbiB5b3VyIFZNLCBkZXYgPT0gTlVMTAphbG9uZSBsZWZ0
IGVudHJpZXMgaW4gMiBvZiA2IHRhYmxlIGRlbGV0aW9ucy4KCk9uZSBjYXZlYXQgaXMgdGhhdCBh
Y3RfY3QgZmxvd3RhYmxlcyBoYXZlIGNhbGxiYWNrcyBidXQgbm8gYm91bmQKZGV2aWNlcy4gRm9y
IERTQSwgdGhlIGNhbGxiYWNrIGJlbG9uZ3MgdG8gdGhlIGNvbmR1aXQgd2hpbGUgaWlmaWR4Cmlk
ZW50aWZpZXMgdGhlIHVzZXIgcG9ydC4KCkknZCBrZWVwIHRoZSBORl9GTE9XX0hXX0RFQUQgY2hl
Y2sgdG9vLiBJZiBJIHJlbW92ZSBhIGRldmljZSBmcm9tIHRoZQpmbG93dGFibGUgYW5kIGFkZCBp
dCBiYWNrIGJlZm9yZSBhIHF1ZXVlZCBhZGQgdGFrZXMgdGhlIGxvY2ssIGJvdGgKZGV2aWNlcyBh
cmUgYm91bmQgYWdhaW4uIFRoZSBhZGQgY2FuIHRoZW4gaW5zdGFsbCBhIHJ1bGUgZm9yIGEgZGVh
ZApmbG93LiBHQyBmcmVlcyB0aGUgZmxvdyB3aXRob3V0IGFub3RoZXIgRkxPV19DTFNfREVTVFJP
WS4gSSBoYXZlbid0CnRlc3RlZCB0aGlzIGNhc2UuCgpJIGFsc28gc2F3IHRoZSBzdGFsZSBJUFNf
SFdfT0ZGTE9BRC4gSSBkZWxheWVkIGVhY2ggRkxPV19DTFNfUkVQTEFDRQp3aXRoIGEgNTAwIG1z
IHNsZWVwIGFuZCBkZWxldGVkIHRoZSB0YWJsZSB3aXRoIGFkZHMgcGVuZGluZyBmb3IgZm91ciBV
RFAKZmxvd3MgYmV0d2VlbiBldGgxIGFuZCBldGgzLiBXaXRoIG9yIHdpdGhvdXQgdGhlIE5GX0ZM
T1dfSFdfREVBRCBjaGVjaywKYWxsIGZvdXIgY29ubnRyYWNrIGVudHJpZXMgc2hvd2VkIFtIV19P
RkZMT0FEXSBidXQgbm8gUFBFIGVudHJpZXMKd2VyZSBib3VuZC4gV2hlbiBJIHJlc3VtZWQgdHJh
ZmZpYywgYWxsIGZvdXIgcmVwbHkgZGlyZWN0aW9ucyBib3VuZAp3aXRoIHYyIGFuZCBub25lIHdp
dGggdGhlIGNoZWNrLgoKSSB0aGluayB0aGUgb3JpZ2luYWwgZGlyZWN0aW9uIHN1Y2NlZWRlZCBi
ZWZvcmUgdGhlIGZsdXNoLiBUaGF0J3MKZW5vdWdoIGZvciBmbG93X29mZmxvYWRfd29ya19hZGQo
KSB0byBzZXQgdGhlIGJpdCBhZnRlcndhcmRzIGV2ZW4KaWYgdGhlIGNoZWNrIHNraXBzIHRoZSBy
ZXBseSBkaXJlY3Rpb24uCgpQYWJsbywgd291bGQgaXQgbWFrZSBzZW5zZSB0byBpbmNsdWRlIHRo
ZSBORl9GTE9XX0hXX0RFQUQgY2hlY2sgaW4gdjM/CkkgY2FuIHNlbmQgYSBwYXRjaCBpZiB0aGF0
IGhlbHBzLgoKSm9obgo=
