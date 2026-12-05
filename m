Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796479065;
	b=BNGbhCEKxdm51E0t0fxKB1ijYkcdyFrb2iA9mxrf5We8/VwiWY7XT17Du+mR4DVsqgOZ
	 uXuTIWvS2zjhQN30ewBPMRzRrc5dhqUuTVnZPVtsgC+UsUNAaSM5lipivjm5VSlG6S62X
	 bUTmRy+S51CG5+sutvcWbwZP2fPcbF7mnU2kv5Lu/XAFSILE6GHefMrok/82PbkMfIU9L
	 +c5CkDXczBMdgnQ2m81YwD7Bi+BQsXP/FiAYlp48K20XlePBuee5iyuDou+aQ/9fsFDNI
	 9VgBGRIR6LzgKTBunt+JYGcgn4BLpMsvXmbaYvAD0cOoT+/pisOMW7Te8lLPmEpYsPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479065;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Ed0j/n2sYq0A7Kys4HOQjb9lN+/cjsLYFnbB1UAXzDw=;
	b=MT0UhgVKcioLq3wmd+yUMdVEU7P6Aa/J5CQR9v1JJXOMPlgycYiUOn8NgqBaU0YuXv+F
	 7nlcx0jpo8Rj4oBxV6GzncWqSp6Da8s0mu5bbuuT+LCZk7vtoeE1gSaKCMzhwOt49bOTj
	 1v/hARn5ooAtkyFyHzacGU+R3kI/bAz9x/0TQxVcB2u8N+ObhdleAePo5OzyRpmqGiQoS
	 8+sKAIe4thv5bF1o0sIn/Qv8cAN56q89yLHUQrN1m3gdKo8rr+fwFbwf7HFXaZ+gi729X
	 22cB9P5VmyjH1B3BvCVu8sniIT38lQGtg2bdHxjktU9vq4KqDWZhfgtTRafQmz24WtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=logics.de;
	spf=pass smtp.mailfrom=logics.de;
	dkim=pass header.d=logics99.onmicrosoft.com header.i=@logics99.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-logics99-onmicrosoft-com header.b=jIomb8rD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.128
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020128.outbound.protection.outlook.com [52.101.69.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF960606A322
	for <netfilter-devel@vger.kernel.org>; Sat,  5 Dec 2026 13:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF960606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=logics.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=logics.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=logics99.onmicrosoft.com header.i=@logics99.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-logics99-onmicrosoft-com header.b=jIomb8rD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wOW+sqbec71a5a+LXH368ssIg0ZJllLA/K8S3fVHlDdLlbpFnlcp+fC4DQu7R9QZ1SLdCsJr2gKeJq2AXD7JhQF5ZXho9nwZ6l454iWNiuG2su3HHWM2kbjWtZH6BLH0qCQbQvDAqDn40DIYpqZRexbKC/jR5J2D/Y5ISQA+ZzJ25t1LTsGCp00AWVNpuvtNkTydefwLnUXzhoWTpm7AMArBQykOUNJkALuq3i4Eu2GeTgzLuO2ZGgErjW46eNr04E5cSXsqtXQ883LnJDX3C8EkKsLTbCVBf9hDZLW7HRGubjAmDEuq6LtUOcOmq9IcTUNGtzPgDb3KGc+bykvxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ed0j/n2sYq0A7Kys4HOQjb9lN+/cjsLYFnbB1UAXzDw=;
 b=GQUTKUp9VP34oTeQAaKahDw8b8jJj3uIJf3icQ1dbGihOdSnZOi1FyfwlMAklXs7eoXdxUf1w5F6P+49VeG0nFBI1DFkuP4pE9uZWugKa41m6Bvkd2F7xlQ/50QP1IGJtaaOB92s1WagqwFi4EswEfq0TDeYjr/zDYdTwPdna2cf/0tVasQzV6Y5bMqnMt+0VpOgGbNCk16z1JlaDdSGnHU5eDsuO3issKYJz/NiBz/u4CwXjteaY3A3QkckYC9lYrjrKnzYLB3xNWPTojTZUj3JORKr8fhXZw4ZRlFA6DXr1zS0nim9pqJ6TA8WgXVNpbRmRrhCJzkItsIpevHisg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=logics.de; dmarc=pass action=none header.from=logics.de;
 dkim=pass header.d=logics.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=logics99.onmicrosoft.com; s=selector2-logics99-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ed0j/n2sYq0A7Kys4HOQjb9lN+/cjsLYFnbB1UAXzDw=;
 b=jIomb8rD6btNvi6KnEwFisoMgvNQInoA9tMMlYcobctBncearRe8KqGm7bgXB3Zz6Kvy2hP/x0DfqaR4IS0SbDqh907mWunx+oUT5swYAK+JVauiK/cMF1wE0C4dLnSvJOJ0opyP34Xk3HXC6XbwdnLHfuxL2fmRurNAEIBqQdA=
Received: from VI1PR09MB4319.eurprd09.prod.outlook.com (2603:10a6:800:15a::16)
 by ZR6PR09MB709058.eurprd09.prod.outlook.com (2603:10a6:910:e0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 13:57:39 +0000
Received: from VI1PR09MB4319.eurprd09.prod.outlook.com
 ([fe80::815e:4c37:9c86:215]) by VI1PR09MB4319.eurprd09.prod.outlook.com
 ([fe80::815e:4c37:9c86:215%4]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 13:57:39 +0000
From: Niko Fellner <n.fellner@logics.de>
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>, "pablo@netfilter.org"
	<pablo@netfilter.org>, "fw@strlen.de" <fw@strlen.de>
CC: Phil Sutter <phil@nwl.cc>, "netfilter-devel@vger.kernel.org"
	<netfilter-devel@vger.kernel.org>, "coreteam@netfilter.org"
	<coreteam@netfilter.org>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Thread-Topic: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
Thread-Index: AQHdhMCWhI4vR8X8Siq3RbC0nqkjeQ==
Date: Sat, 5 Dec 2026 13:57:39 +0000
Message-ID:
 <VI1PR09MB43198D7C7620BC4ABBE47D10F2492@VI1PR09MB4319.eurprd09.prod.outlook.com>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
In-Reply-To: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=logics.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: VI1PR09MB4319:EE_|ZR6PR09MB709058:EE_
x-ms-office365-filtering-correlation-id: 0267db30-52d5-4783-7dc6-08df52d7b965
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|10070799003|5023799004|3023799007|18002099003|22082099003|56012099006|261022075727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 F47/xrlYb7MWQRLCoeNJsGT+27uBs/SkfjonTR/LiI/IPj7ZuCNV1BjLS2D9ZmkinRHtq+cXhEmWazGtiB7entrazqYvhZbMJ2unlObMQ99iql6g8VNdhfvgI9ASYr8DtCt3PhXdZV4WS0QiCK1jgAs7/lMlAf5wYGpEvRMjb8tI9yW7u+n1oVCEED1fMo+XcsTJBC2Y5jbqavt2zIDJvI66dMas6d0UQMHe+YrOfaioPM+5gbmxFRyJ9a8Fn/pGvYn3D8Fe8ZTFm9Vl5aE1ho78P07Cvexdgiq24tSURxjFQAcoirf9T3mxWPEwN8OXz77IOOpt8QiT8Zm7apL3iWGmnduerYBk6BBXmagur8DO/pqL1DAXwkLH1bFXCfh08CqpcwSXdpsP3FUpDgMf91OP63VLyVvu5DVJ4msgjeH2m8L1yD5v7zcZZcgzSblUh/dI2MeCkiqjtNk0OWA8Q9DjNezqAbrUzvCi5Ouxi4cUeyAO4qsQBOP6xmK9SkMUB3VWNUTZOOF4x3/1jdj1/blB79widx8YTgJ436kxrT8ohpQ3//mHsX7Srf7So+ySiKCj33vp5WEa+wwPI4L52w+Yf7JAkUfLo+wpcTQcRH0+C1NbT32nzrm5WwxvS0EOpeD1G4VjVBK1GPkGzHII4+eHgLVQRHQA7TtMYFHGnfO4IH8VPLNyFeTKF1RUR+blKK4DogaRs1MgDYRmaPLtfSuy7OjUWUBpMMFCr2CizL8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VI1PR09MB4319.eurprd09.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(10070799003)(5023799004)(3023799007)(18002099003)(22082099003)(56012099006)(261022075727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?a2U0NzFKMVozc0JXTmllQ3F1NWRWYjBFK3l0aVdYaUdieDlJMndDZys3NWlS?=
 =?utf-8?B?U3kwUmxvYjZ6RUpzdnBGc2FYWXI2Vno3T3F0eFNyb2h1OVVrS0p5MDc5UUFv?=
 =?utf-8?B?MkNWRGFQaFFHeDc2a3FqeVFVYU1qTTBGcm5PSzRmeWx5cmd4U0xCWE94VEt0?=
 =?utf-8?B?eUV2QjhEL1doS29KeFdxelhFOG5kRjByYVNYM1loZ0N3ZWFvRUM5ZjcvQWRr?=
 =?utf-8?B?cS91dGVKdkY4c0xPVzZuV1Vjd3Y2Yk43bE5Id24vUjlzLzVMbFdlWS96OFJN?=
 =?utf-8?B?YnJ3TmIzNDh1OExFNEUrOFVBNkVRUU1IRG5FdWNScmVyL0lRNmtFWlBEa2Vt?=
 =?utf-8?B?Q2pWMytXVDJuK2RGTm1GZXY0a3pSUjdLajlYdmV0VGtvNVQzMGlCZkprcElR?=
 =?utf-8?B?SVlDRWZZOUhuVUxoUk5CdEt2VzhtakFsUlRFR2ZrRDFKVzhzMlY4YmV6TEV6?=
 =?utf-8?B?cklwOS96QlpUcm1iMzQwK1RHR2czRUpvSTFqdTVLbHBFMkR2UVNRM3c5Sm5R?=
 =?utf-8?B?ZHBQYXc4WXhUNEVjNFhFYnN0Yy8zRmI4OWFzTUQwQytnZHFOa0FYL1V6cUZs?=
 =?utf-8?B?NG9CcmliRHlGYVVpbXY0Nlk5N0lKWnVKS0tYK2dLRFFsaXpFMGFnTVFRY2N1?=
 =?utf-8?B?dXBVbXQzbVBKeUZjWmRkazFrYXFLYWcvNUZQKzAzcWVzcnk2Z0F5a3Q0YkpB?=
 =?utf-8?B?VlJrYmcxNE1YMWQ4Z05GUHV4eWJTU2Z5MXhxRlVHNnZwcU5SVFNZdlZ3NVIw?=
 =?utf-8?B?SzBUSHhib1ZrcHROSG9NRUtKUGx6MDlqVDRIM0szdmFXQVVZa1d0dkczaDRN?=
 =?utf-8?B?dHl1bDhHeExzTjEvQml2SlVQa0VnZDdFaUlYUDZNN0lxRlltM0lyck9naXFG?=
 =?utf-8?B?aVVpWVNPeDV5dURNK25RTVpLbUdZVVViUWFVOEhtb0QzWWFML0xKVlJOWDJZ?=
 =?utf-8?B?WlVNYlQrL2c5ejQ2c3c1U0VmT3J5SnZIVGtEQi8yck1sc0xVeG5pUVhBVWJu?=
 =?utf-8?B?dmxyRlFkcUpzaVFCc3lmS2F1Q1lONHBFb2J2UzFJSGlmaHhoMDllTmxkcmQ0?=
 =?utf-8?B?eUZSR2xuNzB0bGlmaFZ2NHcvcUd4QWtmU3g0ZjhZVDhZUW1iMW1WYlZCM2Fw?=
 =?utf-8?B?QTRBYXV2dm5Lbzl6TWpKZ3ZIdm1sUVNaK0lpL0tvVXB6TkZWNHFsMURaOG5w?=
 =?utf-8?B?czlLMDYwbmN0Sk5zb1h4SUxEZXJDOStjWmQwUktVRjR0eFBNUUxOcEtDYzlx?=
 =?utf-8?B?R045N3NhQ2pFWS9YczlDN1NsY21WOEVrSkc0MlhTR3hrR0ZuWTN6LzAzb0F1?=
 =?utf-8?B?OEhaY1VCeGlNSFhyKzJSSWpqczlLTEY2eXdoeUkySmhzcStSUENrMno1OGI1?=
 =?utf-8?B?OGNQc2RhNGJ4a0NPaU1UcGYzQzBOcDFkK2tmMXRWN251ZVRNZG1OUTJSd2Vz?=
 =?utf-8?B?Sk5RRE41YS9jNThxOHFoNW9FMHJKVGFWdlZudjU1QXQ4OXI4MXEvdHp2cXlz?=
 =?utf-8?B?VzZsYjN0clZTdTF0bkphVUE4ZzVrNEtJWmpjN3V0QmtBVkR4OVZ2akpBRTZi?=
 =?utf-8?B?VHF4OVM0b2RsaW9VU3hkYnZPZ0RoMEl4Q0Mra2JJRDA1SHQ3dWJVWUtKWEZx?=
 =?utf-8?B?YjduQ3ZaSmJEcjhnVGMraTBQQlBiMHJCZFRWbWdUWHRwSVJESEVENmVWdTVa?=
 =?utf-8?B?akdQNW9Ld3BtOWwvUmdvNUwzL2tTRmNOdzJPWjRJOU9JbXkyYUswY2M5Uyts?=
 =?utf-8?B?VFNUNzk5STY4VStOMXYrUVJXazNhQldQVmdQN094VUVPYVl1TDNZQVlKcDRo?=
 =?utf-8?B?YVE3SVl1WkY4T21Kek5ydWpWRUZaelF5dVRuVTc0QzRvNlRBQnlaekxUZVUy?=
 =?utf-8?B?NmRVNWFlN0FTcXNiM1BRKzIxR3NVWkRGTDUrc1ZaL0FqQnFPZlh4TmRGR0RZ?=
 =?utf-8?B?ZFlqclJiTjZ2ZlhxM2tmeGluSWhNenJDR2JMbGRlbjFiVndudlFsa3U3Y3NT?=
 =?utf-8?B?cnpOSFc5VXJFQXB2eEhLbWpETkVRQUR5WXZydE42S1dwY1c3aXR0TG0rMlc3?=
 =?utf-8?B?YVU1RnYvYm15TVdBTExyR1RUcDNYNm1VbTNMQ3BMbnI5b2kxeGVRcnV3RWFN?=
 =?utf-8?B?MGdFbnh6MlBHUit4SkMxY2RMNndkY1laWDdNMHlMRDNHWWlUaVA5WWJlY0la?=
 =?utf-8?B?czc1WnBIdW5uZkZWS0MwWWR6OVRsenNDb284Y2txMmRkTHRpR1h2alZkUEI3?=
 =?utf-8?B?dU9uTVVzSHI2SFdZV3FJNUZKV2RweWNSSlVUL1BudFZ2c1ZITkE4RXdwVU5L?=
 =?utf-8?B?aXVEbnMrTDQvMG94aEllVHZDS3pEa2E2N0hIRWhTR1FjZ3ZETXAwdWQrRXVO?=
 =?utf-8?Q?aALGmG4yzJ9FqLp17kl90tYGduTbu+F5o2MDvubmFTacM?=
x-ms-exchange-antispam-messagedata-1: n+ePYmNX8gM8wg==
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
X-OriginatorOrg: logics.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI1PR09MB4319.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0267db30-52d5-4783-7dc6-08df52d7b965
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 13:57:39.1545
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fdfa9215-653f-430f-b8ab-a8728140f97a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zsB+gnLz9ORgxogjg9NxsabmjqAa/UyCeFYmlRvFT3tpXKVrUVIOpyeMBIU6p7tY9vHcTk5Kk6Oq31oywxzOiw1GIYfpJceRLVRog9uGcXI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR09MB709058

SGksDQoNCkkgZm91bmQgdGhlIHNhbWUgYnVnIGxhdGVyLCB3aXRoIGFuIEFJIGFzc2lzdGFudCwg
YW5kIHRlc3RlZCB2MyBvbg0KdG9wIG9mIDI4YTIzMzA5YzhlNCAoQVJDSD11bSwgbmZ0YWJsZXMg
YW5kIGlwNnRhYmxlcyBydWxlIHNldHMgd2l0aA0KY29ubnRyYWNrKS4NCg0KV2l0aG91dCB0aGUg
cGF0Y2gsIHBhY2tldHMgd2l0aCBhIERlc3RpbmF0aW9uIE9wdGlvbnMgaGVhZGVyIGluDQpmcm9u
dCBvZiB0aGUgRnJhZ21lbnQgaGVhZGVyIGFyZSBub3QgZGVsaXZlcmVkIHRvIHRoZSBwcm90b2Nv
bA0KaGVhZGVyIHRoYXQgY29ubnRyYWNrIGFuZCB0aGUgcnVsZXNldCBldmFsdWF0ZWQuIFdpdGgg
dGhlIHBhdGNoIHRoZXkNCmFyZSwgYW5kIG15IGNvbnRyb2wgY2FzZXMgKG5vIEZyYWdtZW50IGhl
YWRlciwgbm8gY29ubnRyYWNrKSBhcmUNCnVuY2hhbmdlZC4NCg0KQSByZXByb2R1Y2VyIGlzIGF2
YWlsYWJsZTsgSSBoYXZlIHNlbnQgaXQgdG8gdGhlIG1haW50YWluZXJzDQpwcml2YXRlbHkuDQoN
ClRoZSB0ZXN0IHNjcmlwdHMgYW5kIHRoZSBBUkNIPXVtIGtlcm5lbCBidWlsZHMgd2VyZSBtYWRl
IGJ5IGFuIEFJDQphc3Npc3RhbnQgKENsYXVkZSBNeXRob3MgNS4yKTsgSSByYW4gdGhlIHRlc3Rz
IG15c2VsZi4NCg0KVGVzdGVkLWJ5OiBOaWtvIEZlbGxuZXIgPG4uZmVsbG5lckBsb2dpY3MuZGU+
DQo=
