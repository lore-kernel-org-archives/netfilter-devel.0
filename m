Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798550203;
	b=iwzxj4dmK/TMZk5hFlk4J0A3WiYMNJ6l0qUAhMWNpoxKnE8PG+99lp+/jKOzoKm09kJ3
	 48iKWHwjrHHsTFI5mmszY4RDXSf9vIQuurtUZ9UHH51mHb0MXNDxCHje65zYN1DHRL7TC
	 CjiZFhNDhzShIAFG+RDMy9gRMqtLprbw86siZHvXhSNLTo6l9N+FOAyVC9ipA+xo0e0El
	 uOripkUvCSicnPP6nsTV1CbeQX/SNN17wJ9QOiJF21iEHwVMjEPRYKx7PFZoXwivs4AIh
	 C3hfU6rztsKPpWo2HSipmmqYp0RjdYunbkYUQdv3SRDVOkyBaJh61v/h5lbpj364iFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550203;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CRj2P4ESKhL9Z3BVK+/2cqJCnAPGe2il0S+/UX/UZcw=;
	b=Ea3kBHJ0/ZWY1T4Bn/OsgCLVpTULIq/sSAKW8V/fP7SM4nc6cr8VES3/gT7xRe079SJV
	 iJ4rfsjWSj9/fR0ug2D5zHaYDmTj3Gk7CNm1FkfceltszRqYtVcz2MT8xe/LUqOeXRSrm
	 nY4rdOwj5Bv7OuVPuEPcRGiIrtUsOjZOOHSRU/KpSMnAJ8J/si0Ug36dkD5CI1gCC1gw/
	 oUuLuLhMNTwq9HxLdKDTEW3fgtgDjcQ1xVB7J2OozVhTgaavbMsug7+4fuw27iTcNZUep
	 EGumMJVXyeiTz73PWXK9SfFmRV4LzZAK1tBhRIE2ZudgEpm8c1jBfyzQdEKku4deseg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WZnBjqWk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.9
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013009.outbound.protection.outlook.com [52.103.33.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D64606A68B;
	Tue, 29 Dec 2026 13:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D64606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WZnBjqWk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XYqVXlau0wjHcjcLcmuS7C63hLm3UxEpLKScDjWulB+A1iG7dPbrMB62H4+a+Ku3eJ/857mJi1msHqvMbtL2c6ZOI2C+eauf35N93YTpiUgWsnZaHY9jTAjyJVhTf915SehZfHXe1+vv9YHx5lPSDd3H2yxW72XLJoXrXWT09pSeVqJKIDYoBNuztXRRn66AR6qe1yVJlP6E3B3rMyHiHum6Z8Y86z9xyGLGdRoRtzaItfTv8UI4afaMYZxPF8+nvQlqFE+YG/UpFVVGD3a+BmBN9MHdy/95n9lAkOrFl8iKlkyevgF7sPEaN2L3+QOwi1g1nODP5MU06r6/r31VIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CRj2P4ESKhL9Z3BVK+/2cqJCnAPGe2il0S+/UX/UZcw=;
 b=nXcLPB8vq7+r1WobkA+unAX86m0iSZddBRNhmOWSoouNLBqu+LAzFqOZQppqe32yqBV87mVLv1Q+ygGtkZAUuV/6AAQYXlgh0H7evItaHjfJf/ESQ9lYAKB2w+vYnctqckJb+z0amz5fMTa0rWyOrj2qwg6fL6DQOug4uF2/mjv0AzFn8LDfsCFc9DS17J1NjdYc169OtBxY4a79TosSZAt8Si+S1CmpLZgSLaCvVyY1lIAMYdt5W+eJ7HXimeS8HnwDN5ixM/85wnSrSF9T01Xwpgpc/tlc7NfkmWN3+fOgqdn3pzAwRrPa3zN9938TFHIvBM/xGfA7VE5/x/Q10A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CRj2P4ESKhL9Z3BVK+/2cqJCnAPGe2il0S+/UX/UZcw=;
 b=WZnBjqWk8mgQWWOTtIlTaDemMY1ktwelqdYJwOU8bjziH2u4NnlnsH0+LH6i34aAY3hmIHZoI7G/8R2dgA/1wivSnhbM005MDPkJDRqDLLHBV7SQ+eUk9JkOZlALdQsQhOyVicu7jJPmTHixUseNPR4N8VUoHUuwW2a6PahILEFCoW23I8PMgeGhJepMo8DC0F1HnSo7HhVMl7vjvLT9eeudcmsP9mZTQJngp5aR3MknbUd4x2SPPqk+nWIUSfa52+0lyvi6BqXUUZw9j74j80vNng8rdPuZ/RUUOfiEUv72OJgWqlDB/jN1OrIg3YAzSjCE0Kxqpgli8k49d15klA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AS8P194MB1368.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 13:16:39 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:16:39 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Vladimir Vdovin <deliran@verdict.gg>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Fernando Fernandez Mancera <fmancera@suse.de>,
	Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, Ilya
 Maximets <i.maximets@ovn.org>, "netfilter-devel@vger.kernel.org"
	<netfilter-devel@vger.kernel.org>, "coreteam@netfilter.org"
	<coreteam@netfilter.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"dev@openvswitch.org" <dev@openvswitch.org>
Subject: Re: [PATCH nf-next v2 0/4] netfilter: nf_conncount: reduce list_lock
 contention at the limit
Thread-Topic: [PATCH nf-next v2 0/4] netfilter: nf_conncount: reduce list_lock
 contention at the limit
Thread-Index: AQHdlsCUqB39/w1etUe+4AHCyJNeUrd0ACwb
Date: Tue, 29 Dec 2026 13:16:39 +0000
Message-ID:
 <DU4P194MB29717615D30E5AF65566A121A721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261228114231.35807-1-deliran@verdict.gg>
In-Reply-To: <20261228114231.35807-1-deliran@verdict.gg>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AS8P194MB1368:EE_
x-ms-publictraffictype: Email
client-request-id: d41ff3af-845f-4024-889d-79adef155294
request-id: a13107a3-f97e-4865-5f77-08df65adf93d
x-ms-office365-filtering-correlation-id: a13107a3-f97e-4865-5f77-08df65adf93d
x-ms-exchange-slblob-mailprops:
 Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIHIEqSdoALasterq3TOQmGxrMBj6qnOrGDfeHbznPLL8dWyh3t0d/cF7xuncYU/BYUnwAE9hHdCkd25wmlnObU3RXGrQFquIZNZNZjfKl54fKN9ilpzhOwTaLlUe/x8P3vFwkJZYl9bg3HScux7vdMrurUYJ/JWiGPZ+ykF9in7lpmOHXlxNu9ptVxipysUlNsulwnYXHemr3ceMmnfmZYPi8FfFEdVE7qMFBmIvhYws5r9tldY1vN+p1i+jqOtVEiMP1zlatxCphR6mfPtbYfChFDmqoyAkgiUplmVVaH9ft5AW2ahN4D4YSw/R5lWUr5D2tGCGXK0xDl6E201X31GgDKAeuqV/9pSo5wb41bp4m4IuKFtSpOvGPep0QQISmot0MX2JZF4rRhqm9DqAMwGl3ioErIAv/5GdVbnF5YXz0MVllXxopqd2qG8nuDZdqCeP4h/S0SmbJbo/F2m63qulmweMTmH0Vsim4SzWm2iG7eZFLn5Oh2hkQGPhgM9RD1yaY6sMbYf9X6t8VGvmk5v7M5f/Z3UT6ShB+fL+ErqxJao1eJyFCtmek+JqHKgcVJV7u9ZbciQuSS+zQWYWgVBZl1ISXed5J5VwXpy7Y8V7aiPCMYUjjihRrSaYczzQ3dJdtg4a4Rpi9Pd3xdo9XQMfnz/+qtCFRVbV9dqdqspKss02N97mMsA4Wgz0kxPhqY57KovgVtNjGQ2uY68SeJs1WliXascNi/jaCrRYIf7E=
x-microsoft-antispam:
 BCL:0;ARA:14566002|8060799015|8062599012|31061999003|38102599003|19110799012|37011999003|25010399006|4140399003|24121999003|24021099003|55001999006|15080799012|22091999003|25031999004|261223233016899003|12091999003|40105399003|52005399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?NXIrTG51b3ZyRTFkTENacm1CZmk1UVZkalMxdkxPMlZmU0FTN2ZLVk03Tksw?=
 =?utf-8?B?VzhHQm9weG94TGhPbExMWU5Nc3VlR213aGtQb0NNT05taW8rTWhrMGpteVAz?=
 =?utf-8?B?RTkzWHZXTC9FT0lkVEZBd2kyRDVwOFo0Y3dvcDV3bUVnMXUvRmlweFpIV292?=
 =?utf-8?B?ZXhlaFBoNzFEYll4VlJvb3poRDEzdlZ4bDdYV0hHOEdLamY0dU5MODV1RnBr?=
 =?utf-8?B?MzVqenh4dXdmd2ViWkg1TlhzMkJvd2UwdEZLUDhMRFlJRG90T21oWURVNmht?=
 =?utf-8?B?bWVZRksvOU82VWFMU0x4QVcvMXlzTGszSThFV2dMYnd3M1pld0dPb3k2SEhK?=
 =?utf-8?B?WlRzdUQ2STNlVXF0eHpRTlVJTGdrVU83N3RzTHlQbGJETkwrdXM5KzBVemsx?=
 =?utf-8?B?NWEzcmc5VHVOa0hsd3FDZkFGRmdLZk85VTl2cE96RHJSdnJwVTdkV3VXeEFm?=
 =?utf-8?B?TWtpTWxRdjNFRFBKTnJXM09YNkFSQmVtR1hBM3dqVEVzODN1WXFpZm44ZVlj?=
 =?utf-8?B?NDI2NTVQODZ3RU5iUlJtUE5KbkRpNTZmbkhxYXREWWpHbzFyVGEzU3lJZzF3?=
 =?utf-8?B?MjhsY0xQTktUcWRpYWxBak5qcEQ2ZXljKzVuMXBQYy9jamtJT3oxdmJRemlh?=
 =?utf-8?B?cE1PSzBCMVgveUVHdmxMelpDSndpTzBWZVJtck0vb2NENnZZNUlyejdybFZh?=
 =?utf-8?B?bTMzMjNydVFrUEQwejFYTUFiekxmNGlhNVhiczVobkFPWnpETDdHVUR2UnBE?=
 =?utf-8?B?RG9RZS9QMVhESWxDZTlpempMVldKOHRDYXIrZVRQQlllZ3N3dmpJdHFhcVlv?=
 =?utf-8?B?VmRVYWZQYjRjNGVqR0xZUWQ4cFBKWWhkcWFkQ2t0SGhlQzRQWGh4amFNWWJo?=
 =?utf-8?B?Q2xQT2hsTlkvNVdoTlQrRENwNlVsaFNhR2tEVllJVHR3VVRyY0ZRMXZIQ2ZO?=
 =?utf-8?B?ekYxejhUd2VLL0Y1cmFFU2RBbmRRd0lXa0dWTXJwdUhxM1JZSnZ2NTVhbGt2?=
 =?utf-8?B?aEZpNkFaby9vZjIwL3FvYWdCTVZ2WVRtZCtaZ3NZNjVUb3RnRlpobS9QTzVR?=
 =?utf-8?B?T2lBZzFETmRxMGpEUnMzRXVnTTRhMmNzMklVK3pGOS9vYjZaNGp1OW5XcE54?=
 =?utf-8?B?TkxWZGRrWlhFRFdMZ2ZwcURsNVZMdmVyZTE3Y2RjczRzT2ppMjViQXhSZlJI?=
 =?utf-8?B?ZkZ0VTRpenk3bkFBeGNmZDg0MjRKWTJndUZsYWNMdFYxL1FPUmJXYndJVGd6?=
 =?utf-8?B?Nk1Vd20xZXNaK0dHRGFrNFhsOUZ1YXlYVmhSbEFoZFBpQ09EYzh6cUJ5QkNY?=
 =?utf-8?B?U0NIS1pQd2x4RlZrSVEwY1FJL2ZoQ2dRUmU0VFd2bkZrZ202NGsxRUJYMTRa?=
 =?utf-8?B?dzVybVJraldmYlVsd0FNemRPTGtuMFlnRm40dlQ2enVxYmx6a3AyT3pwa0hW?=
 =?utf-8?B?TmZ0QTV2UVN0YUlVdStkVE9sbnZVZGlrM1RGcDlPaExsQVdzNkRVU0w0RnJi?=
 =?utf-8?B?UXppM1pzOVpaYjRQVU1kc1BFOU4raTRsdU91eFQ0WHVEWFFSeFRtNjF6MmZV?=
 =?utf-8?Q?uBbgUV0tT4b6QOWNclYI3206o=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SXVEMkRBT0J5MWRQQ2lsaS9DS3dsZ29jMFc5ZHZ2QmxiUlBUS3NMdkhpcFdi?=
 =?utf-8?B?L1dzNGlWaDFsZnZ3TjN3N3lkVTR2eTNnU3RtMzVkL0pUMEFIWW1LQURaWWZ4?=
 =?utf-8?B?ZTQrNHZhRXpaUDNubnJ1dm4xR2ZUWkdubGxQOVBsRG05WURlNVRBYUVURll5?=
 =?utf-8?B?eU1XQzlHNEcwaWRQYTF1azdXS1hENGxxRjd3RlFnSU1KMWhzeXdEbU5Qd2l2?=
 =?utf-8?B?NVhzeFJZRVhZV2RsSGx5OTlRYlR2MFBqLzZnSUtseXhLNTN2bjV1eEU2bTE1?=
 =?utf-8?B?cjNqNVhlSHRDWlJrTFFjOU1pZHdMQjFSaTJocVpiNFZxdE1rZzV4TXgwbXZn?=
 =?utf-8?B?SUE5UmFjeHZRRWNPdy9mUG1Ma1hnZDJIcmtjaXBpdGVpNldiYk05aGNSOTJl?=
 =?utf-8?B?bDFHYVlSbGF2c0JKTUFUM1FPdHBPUUZFaFE2YVVkYmVWdDJMTVVRdUo1cGdn?=
 =?utf-8?B?cVR2ZE9tK0s1WGVRbzR5TWxGdzFLcEJ2NHpsSC9SRFpWbzNmNU95NzllSEIv?=
 =?utf-8?B?SGpxVWNFZEtOanhtdGVlU1cyVE91QkxzTFYxeEpHTUJPaXN0V3Y1NVFrQjQ5?=
 =?utf-8?B?ck5hVjd5akpRVGpzNXhkQW9raXdZandOY0tYNm1qVkFSYkprUTA4L1NsRjlY?=
 =?utf-8?B?S1dGNmhrREtrV2NlNHkwWUMvM1NFUkljcFZ1TzBuN2pVcEl0bE92UFoyOE9i?=
 =?utf-8?B?VHZ0VFk3eDFucHVQUC92SjZvVjEwSUkrUlVHcW9KbzZMRXhhWi9SZHhkTk95?=
 =?utf-8?B?Z1FCT3FEQUdlV1hia1hlQjBQSGxpNDRxVW9hdldBTW95M0xRQitrbDdjU1N6?=
 =?utf-8?B?U1cwakpRU2pha3lUYXdSNWlsUWthci93MWFRMWxvY2hTS3BwLzJmVEV5eVZY?=
 =?utf-8?B?OHdYTWxnUjR5UXFJTkNnTlJaUEhIZGdlcE9WWHVFUGZQZU5KQzRlVjFSZGdM?=
 =?utf-8?B?M3J5Si8wMXZSS0VCR1BHZ2Q1YlBhZmc1WTAwTmgvN2NRSVB3MlhQVjdES3By?=
 =?utf-8?B?TzcrT3VRWHNJOVlQMWIrVTJEMGljdzNwUi9ja0JUTW5VREhGWGttMW9vOEVw?=
 =?utf-8?B?OGY4REVFQ29CRitOTVdHdVcybDd5Mk4rbVJpZDliUzRnMTA3Wmd2cFJQSHdL?=
 =?utf-8?B?ZjUydEZyOFZVcE5QWk41L3d6eUx0eml4QTJEL0ZpSVRRS3NKNFJFLzRVZWc4?=
 =?utf-8?B?cFN4bzhnL0FoZWJTOS9zMFlSZ1hEczdxMmg5T3d0NkhURnRpTWRRQ1htUisz?=
 =?utf-8?B?c2pQcmpjZUNDSnVTelhxaEVWdWU4ZDFFOEcvRi9VYlFPUU0wY1pQWnQyZk5K?=
 =?utf-8?B?aGRmZ05nbEduVTlhcDFlQmtsNVhwekhuN002eHVOR0NlazJvNlNXUmVFbXlO?=
 =?utf-8?B?eEhnSkpoTjJGMjZGejNudCsrY085bi9pQUc0Q1ZHK0kyNjNpRzVHaWxBQjlz?=
 =?utf-8?B?Y0x5NUN0TkRGZkgxTW1FejBaOTJ5ZHh0YUZYTHQwemUzNStybzVVekxOQlU5?=
 =?utf-8?B?MUpwWlNpdThOcjFUYUlOU0taa2xOemVPQ2QxenhIWXZSazFsY2FQYTl3dGNU?=
 =?utf-8?B?S0trdTM0b003OHdscjNCT0RSWGdDeXBvaktMa1hWMXNQVzZxYUI5MGVzdkV6?=
 =?utf-8?B?OXVDNlZWbm1ydjdsV2pFYlRhTUxqem9kdU5YN2Y5ZHpwZ3J1VEJ4QnBqd3cv?=
 =?utf-8?B?L2lFUHFzOEp4bGhWZTdLZjA5VDRKQXVpdkVYT1NmV2JEMTc3QlpEVWwwVkxQ?=
 =?utf-8?B?ZENJZUpSRER5dHRvMzFGRWpqcjFmdyt3azUrdHR3aDJNL3ZRcmNkWHB2aTFt?=
 =?utf-8?B?WVAvV2hBTlhSTnlsUE83d1VhUTV3UDNWUDRWbDBHaTVKT3BPUHZUVG1oYVJa?=
 =?utf-8?Q?1Ha1XNDSG+ZyM?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <60D8E6D288FE2C4F9D5E3E123E117451@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: a13107a3-f97e-4865-5f77-08df65adf93d
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:16:39.4929
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P194MB1368

SGkgVmxhZGltaXIsDQoNCk9uIE1vbiwgMjggRGVjIDIwMjYgMTQ6NDI6MjcgKzAzMDAsIFZsYWRp
bWlyIFZkb3ZpbiB3cm90ZToNCj4gICogU2F2ZSB0aGUgR0MgY3Vyc29yIHNlcGFyYXRlbHkgdG8g
cHJlc2VydmUgaW5zZXJ0aW9uIG9yZGVyLg0KDQpJIHJlcGVhdGVkIG15IG1lYXN1cmVtZW50IG9u
IHYyLCBhbmQgdGhlIHNsb3dkb3duIGZvciB0aGUgb2xkZXN0IGZsb3cgaXMNCmdvbmUuDQoNClRo
aXMgaXMgYW4geDg2XzY0IFZNIHdpdGggMiB2Q1BVcyBydW5uaW5nIFVidW50dSdzIDcuMC4wLTU2
LiBJIHJlYnVpbHQNCm5mX2Nvbm5jb3VudCBhbmQgbmZ0X2Nvbm5saW1pdCBmcm9tIG1haW5saW5l
IHNvdXJjZXMsIHdpdGhvdXQgYW5kIHdpdGgNCnBhdGNoZXMgMS0zLiBJdCB1c2VzIHlvdXIgbmZ0
IHJ1bGUgYW5kIDQsMDAwIHVucmVwbGllZCBVRFAgZmxvd3MuIEkNCmFsdGVybmF0ZWQgdGhlIHR3
byBidWlsZHMgZm9yIHRocmVlIHJvdW5kcyBvZiAyMDAgcGFja2V0cyBwZXIgcm93OyB0aGUNCnRp
bWVzIGFyZSB0aGUgcmFuZ2Ugb2YgdGhlIHRocmVlIG1lZGlhbnMuDQoNCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgYmFzZSAgICAgICAgICAgICAgICAgICAgdjINCiAgICAgICAgICAgICAgICAg
ICAgbG9va3VwcyAgICAgIHVzICAgICAgICAgbG9va3VwcyAgICAgIHVzDQogIG9sZGVzdCwgcmVw
ZWF0ZWQgICAgICAgIDEgICAgNS4yIC0gNi42ICAgICAgICAgIDEgICAgNS4xIC0gNi4yDQogIG5l
d2VzdCwgcmVwZWF0ZWQgICAgIDQwMDAgICAzMDA5IC0gMzIxNyAgICAgIDQwMDAgICAyMzc5IC0g
MzU2OQ0KICBuZXcgZmxvdywgR0MgZHVlICAgICA0MTAwICAgMzA4NCAtIDMzNzUgICAgICAgMTI4
ICAgIDE0OSAtIDE2OQ0KDQpUaGUgYmFzZSBuZWVkcyA0MTAwIGxvb2t1cHMgZm9yIGEgbmV3IGZs
b3cgYmVjYXVzZSB0aGUgbGlzdCBncm93cyBmcm9tDQo0LDAwMCB0byA0LDIwMCBlbnRyaWVzIGR1
cmluZyB0aGF0IHRlc3QuIFRoZXJlIHdlcmUgbm8ga2VybmVsIHdhcm5pbmdzLg0KDQpJIGRpZCBu
b3QgdGVzdCBwYXRjaCA0IG9yIHRoZSBPVlMgYWRtaXNzaW9uIGRlbGF5Lg0KDQpJIHVzZWQgYW4g
QUkgYXNzaXN0YW50IChDbGF1ZGUpIGZvciB0aGUgdGVzdGluZyBhbmQgdGhpcyBtYWlsLg0KDQpU
aGFua3MsDQpKYW1lcw0K
