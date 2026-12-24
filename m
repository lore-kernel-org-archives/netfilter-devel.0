Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798142019;
	b=deJZRwAf1Hi9nymIdOzYg53feVAZHPHfU3ORF9jnCOL3fvZaBUNrGwAH8cq1ZfVC12Jh
	 2f+KpRr+wzVO2p/6havAzo0qmpiIeFxWo/L96BTIjeRc4QEHPaYQngCASyIeruSn2xphX
	 qtBZi1T3ri4wV5Af0uvQ9HisqUc1PB5o6fJJhOvFSodVyRbo3B0tGmHBqsI/WEbWbxF1I
	 FohZmyfAEMQT6PaSKSP2G2D3GddRh9ktt0uM60sj+U+BW2tB05pKp37KhtN/hB0C+/pAE
	 Xih0iXbnwsSl5ltcnXaCBMcEv28ifX1U7TPso6sOo2b/oxAs8HbM5ah89y/aAbWQF7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142019;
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
	bh=ztoQmqevP1ZX3KZxmICeHQsPC+//zzruBrvq7sKXSO8=;
	b=zUzEW0gb0Ed9MiclUr+epX7H9AnSZ8Lve5lBHVIB5iR8ID4Hmw/FWeBmsRT1/O3pizL/
	 ovQdGLp0Vvmq7YHTQu54wVMdFufWkDm777vaF5uEqk9fFkytUa4Bf1N2PgVdgSfz+z8TT
	 Ab8Z5MnC9Lx/qVCIB/LQ5w9nBni0OCS4Jmtwk6sASOpJ3IAbMUKWmcizpvpavCrMuQ53+
	 e+Mflhj7Of93tJY2fydYglfGgWYg6ITHneIa+Gu/FJB8BENM6fpTVe6XYIHMkZFEeMY71
	 YmbfaGJAeQzHZ7Wz36j74twzbULILlKMUnkKH9q8M55pF3ciLeP6jepYEvmEN10N1UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qQVk9EG5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.11
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012011.outbound.protection.outlook.com [52.103.32.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3520606A334;
	Thu, 24 Dec 2026 19:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3520606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qQVk9EG5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FGpT5ypsCXNtJ/Xb1lXq80WFtw4hfR1tRZBUlvobVOQxoL/zb/7gpeSPb9yCE5V3BC2FyprnpGmqFVc8YtNazcLu/zYEQHR5Acgf7YNpV2SuvvIXz2pdYx7CKUNHGWat08+F1xaSMmKx8boyR0PdlSee9d1QHjIuN2DlAarjDetui/53NurmGQMkIoMV2Z8Nl5FGihWKiCkCyx1E2cf5vOzlmxUoUROYKWKD36/oe+4jgz2b7JlUdpIfVn+7Lzv3idyVwwU1Wlr/QW9Yr7jCqIfYeHFCoYG/jvj1RuziE9zkvX2nD2DWNFdigvyxrLhbpgMB/76I6KYkPFYLMmboAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ztoQmqevP1ZX3KZxmICeHQsPC+//zzruBrvq7sKXSO8=;
 b=DPU+tj2YhemnuNTbOtnJ+BE2bWp+lI4eRV0xEj693tZ2n5YTmB4amyIrwpxYI6/CRjVOjLemybyKNBp5+GyPD+ROp62BUPA8oAFoESLHcyPfu/kBYJjXlc1KuhFp52lZltXq1QwhX0DUW7R9tlaAzFG+Hf+RaqGeJcVtUh1lsIzQpH36kC+2s8BxedzRwsXRjkfHi5uqjUu+MRiDcuGCeoSZ9exIx3k82H0ly+QPUy73fFmePzcZK3ZgQQoH1zxl3DZNsf/02YCjD4gmHUKiHnpEUrgahOZHkkD/jy/VWqwf3xIbJoY47f0dFNRTmBDeWu9LSez6mk8VO6NFz+sqFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ztoQmqevP1ZX3KZxmICeHQsPC+//zzruBrvq7sKXSO8=;
 b=qQVk9EG5q+yaW3BcRdGZ4neBFMi/g7eWjwRsgzAxHoRmbvra36WUYtUGwadHsT9Q5YV135mwZNFQBY1sBFZz42wcYmOBh7tU5fKSSObD6UgfEfu2Wh3C2HbDZPBcN3O7mYqfhYjs4ZBDF2pTIU9cSSCoSRYCX6VVasHoCNHpCjWooxFFo/X2lHtseDfY8pc2m0FHkPAns5a6m4RUtDcQQyI0kk7lCKOMnzU4X3YbeD2+qV8XhtHQMsqCdNN8wP4h2mEDqgucpSK8nTFVNvscNOuzOZXXCxHKG0wLJgTF6WYg/CIisMl0pYkSZGPcfWObc5EHF8ktMmjnWZIkBTc6UA==
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM (2603:10a6:501:98::24)
 by AM0P194MB0497.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 19:53:36 +0000
Received: from MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9]) by MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
 ([fe80::cfc0:de72:c687:b4d9%3]) with mapi id 15.21.0755.011; Thu, 24 Dec 2026
 19:53:36 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Vladimir Vdovin <deliran@verdict.gg>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Fernando Fernandez Mancera <fmancera@suse.de>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"coreteam@netfilter.org" <coreteam@netfilter.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH nf-next v1 1/5] netfilter: nf_conncount: bound the gc walk
 by examined entries
Thread-Topic: [PATCH nf-next v1 1/5] netfilter: nf_conncount: bound the gc
 walk by examined entries
Thread-Index: AQHdk6q/iUhmNGuj50uxZs12tVbAdbdsXZoAgAA7/aU=
Date: Thu, 24 Dec 2026 19:53:36 +0000
Message-ID:
 <MRWP194MB2957686988B003AE6EF500CAA726A@MRWP194MB2957.EURP194.PROD.OUTLOOK.COM>
References: <20261117115308.95134-1-deliran@verdict.gg>
 <20261117115308.95134-2-deliran@verdict.gg>
 <DU4P194MB2971BF001962DD268C485FB7A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <AB495A84-B979-4E29-B0A3-35405DFF2BE0@verdict.gg>
In-Reply-To: <AB495A84-B979-4E29-B0A3-35405DFF2BE0@verdict.gg>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: MRWP194MB2957:EE_|AM0P194MB0497:EE_
x-ms-publictraffictype: Email
client-request-id: f0e61720-94d4-4c4c-84a8-324f1573fd87
request-id: e3f8c818-6baf-4e0a-84e3-08df61f7992e
x-ms-office365-filtering-correlation-id: e3f8c818-6baf-4e0a-84e3-08df61f7992e
x-ms-exchange-slblob-mailprops:
 hQngCdii+CaXRI1QpKWdRyX2ytSc3g6ji9lfoGID+w4kjaeNdwX5jo0ukgrfrmBOt0/Zn0sluVMHTdN7nbbbUfkMjjOjz3rw1IMxczwMK7JLSMyS0ePp0xFKfZu8bi5FMXg+8Tpbs1+6meCNGgQE0SqWEUr77FZSafRWD0gIXXX4AYmTsvg+DY5aPXeKRXgv1c+yP4YsAdD/eEmnYFsjIKGQd/vMOjdOVeN+Wm6gdfIBqodtYYHBUUq18d96xQijespMFCbGFEv7ZlG/l2oF9XmTS2Apaqv8VQydaGZICqdiMMRELhLIn7vSbyFCxFBZ2KrVHCDRX645UIjT7V8JGlvDSWlxpo8nGGG+G5z0D5g150zZiIGGvUGrEFuRw0oG2UEUMuYTfwJj+m2JkfmtD4W6ZdmRSWpROOPaHz8s2kBbFjhBMIpJC1V3qGHLV8cTm+10tFKp0oRpibU7Z/cWwCGpT/nZxZ2Oo1im0iMbySZbV89qVXVuXN0f5iLWwbX63L+NA38V1pS/z5RJMOTZWey5xfAIB9BmUkDzypGN51LxPuwMWzR5EH+LonuQKTNZbuHRZ3LdAuGNPlgzT8t3lnwfRvIPhMpzKAvCsihhsHOmEfgEa0Yjaph8qiKFHJD806bEgNjnHTWAzTmalJVXXaOw7/w6Bk9vy+rfOgHEaJRUes+Hku3KhA==
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|2604032031799003|19110799012|8060799015|8062599012|31061999003|38102599003|51005399006|24021099003|25010399006|37011999003|55001999006|25031999004|24121999003|22091999003|261223233016899003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?TkVhVnFTNVVuRG9BNVdvZHF6eVBoUE1EdlVhRXJNU2tYbm5XcGJwanhPM09H?=
 =?utf-8?B?QzV3aHdzaTlDN2oybDVDV3JmeGVsVFJCc1hZUVQra2xFK0prN2pjek9sOHNV?=
 =?utf-8?B?RlAxeWdoMnJWZEhscXJDWnBaRGNteFcwcGlQSHJTbFJCMU9Eb0g3dmt0UGdz?=
 =?utf-8?B?NWlKSDBVRHJtOFhFcW9jMzhZNWh3OXd3OWhNaWYzdWt0ZmVGU0VvTHZPei8x?=
 =?utf-8?B?Z0JqMFYvWEJVZ01DTngrSU4wNVlsQ2ZwV3h4SkVySHhDUW82dnA5cFhWQ1pk?=
 =?utf-8?B?cWV2a0tCelg3VVNmbTI5aW1nNTlzMTl0RS9DNm1ld09zdHB1dXY3aDNXcGNE?=
 =?utf-8?B?MFpHQnpicWRFMW52cDVyMjRxQk4wSWhMZElnK1NyS1lTSmdTaDQ1eFRPc2Fm?=
 =?utf-8?B?Ry9ta3JqdDlPWklMZEI1SHk4QThpNjN4dkUyUHlCelVIU2N0OHRGLzBpRFJX?=
 =?utf-8?B?bDhWeThKNzM2QU11ZWE1RlZSbGVOaVNZekg4WFN3L3lYVXAybUNaL1dQK0hG?=
 =?utf-8?B?dDRPODV3dUNUcEY1b09rSzJUMGVyQnpYalpRdW85MkRSZUtPTWpvTTZpVVdS?=
 =?utf-8?B?ZnIwVkp6TVY3bGRQTGxKU2tGT2ZNdUhCTTJ6Q2Q2YzdzR2JsZGZLREUvZkVl?=
 =?utf-8?B?MnE1VHdwbGp1WWJlT09xWW5IMGxyVFYwNlM1ZEpiY0dRL0lpdzM0NlpxNFVk?=
 =?utf-8?B?Z1BvWWErOGM1UzhnUndCWGtIc1JqVDN3My9VU3l0elgxR1EvQWJ4WlFRU0tl?=
 =?utf-8?B?bEpDejdNN2pIZzIxbFcrVGYzUHZuMGFYMnlSTERuVkZpcEcxM3hmYjVWcDdh?=
 =?utf-8?B?V1Y2RnROeXFOTWtYMjRGNktnY2dWalZMYjA4ekk1NnlyVHVuVTBBZHloSjlO?=
 =?utf-8?B?bXI1YmJZaW5DV0VIamZyTmMwSnlDL2kxak9xeGlmb1ZRSVJuRTJWUTVWR0pq?=
 =?utf-8?B?VjRHR1N1dklIeFZ0MTdLaU0rZW9lYjYxSTN2UWlxWjVPdEJJMittL2d6YXZu?=
 =?utf-8?B?M1djNm1IdmpXeENLK0JDeGxNd1A0eHdlTmJZK0ttazlLendtZXowT2lySHRw?=
 =?utf-8?B?dlAvU29GdGI5MVhaVzdObW9hSkF5MjkzTmZlclpKbzEzL0pwMkdYTXJuT1Vs?=
 =?utf-8?B?ZzBtbzVLMU5DNkV1ZThNcXdHa2hWMVFLT2lMaUFHQTVqTENiR0lUNkJUZGMv?=
 =?utf-8?B?dmlXL1p1UkJpd2l3QXpraTNySXNnZlgwTEJUbmo4eUtGaUpURzNocWdUT3Qr?=
 =?utf-8?B?Y0dnVEVZamg3b3JDN2FGSGFFWVhZd2xhS3lpOW1lRzVjQUhwbGRVN2ozVm9O?=
 =?utf-8?B?NEhzVlA5MUJ3VkFDRUFGUzdtSHJrOW5EaGV2eW8yRVNNTzhJSE5LUHpEVHlG?=
 =?utf-8?B?eThON1U0cDRGVzNYMWZZdHBVYzlIQVpudW5qeUF4cjZEYUZ1VFVxR0R5dGhW?=
 =?utf-8?B?cHAwbGdJQXhaYkRYL2dZSmY4a0RVWjFXNVEvVDhqOFBsZEMzREF6Q242VXhV?=
 =?utf-8?B?c3l0NXFFWmtxUE9JMkRXQXRLK3FlSit0TDFSSFcvQi90d2EyazhsMGZmUmdJ?=
 =?utf-8?Q?mphZjPohlZ70gY0bCa2N2+rZc=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SXlwTmFzd3hLNFJkVHpHZlEwV2xVbFdYM3pKcituQTdzVGFTRVhUZU15ZXFH?=
 =?utf-8?B?WGRlcXV1VEJwZU1KWHFTNjg0Y2I1a2tTZTNZMzlSQUNKTEFXOVRidEt0dHpI?=
 =?utf-8?B?UnJTS2xDSEtBRVZSUDA1QzVGUEVqaXRTejErczhwZm1mcFBWeHZQczBkSHJ4?=
 =?utf-8?B?elpxbVpEeU9wTUhGNy9aMGdJOWFUcmJCRnpxSnVldU9Oc0pFRXFzZFFBT3ly?=
 =?utf-8?B?djZIdGlzSG1LSFhCZ28rc285dDJXSWNNVGUwaUJ1LzJhVmtwNW9LdHQxUTFZ?=
 =?utf-8?B?alk0TTlOYW1UQ2k0R0h2NmF6OFBIM2h5N2p4bHJHSVhXOVA1dXQ3aHJxdVA4?=
 =?utf-8?B?OTdsZGFMODlERFRVZVZOOFF5TVdpRk9ma2hSVWpHOGgreFFkK2VqMDl0ejlm?=
 =?utf-8?B?RVFMNk0zUEc2MzN0Y0tLZzVsZGFTa2U4NHdtMSsxejdBekxaNTUveGRGZlBV?=
 =?utf-8?B?bjRGK0xHWDB1bWJYcEx2YVFhZ3V1UFFZUHNSN1g1ckQyU1d6dVMrSkpiZmtB?=
 =?utf-8?B?T1pjeW1MRTNHbXpPcC9FTmtJU000bW05S2ZiclFzWkt6NnB1SmplNTIxMVFU?=
 =?utf-8?B?dWVvYUZjNTl2ZFZ6L1VhV3dwL3RwWm1oMHZPYVd5NGRXT24ybEdPRS9wK2xr?=
 =?utf-8?B?bysvbkFEMkp5bnVCMTFQeGFST2tyUmxVT0VDZ1hxeFNrZjJWZ2VnWmh4TDd0?=
 =?utf-8?B?RmtVY0dDcTltVjFkQzVjcFV4cUVDakdHTEhkVFE0R0pramxzcTFZSEJsMS94?=
 =?utf-8?B?UmVzQW0zK0hXUmREYnFudnR4VnRUUUE2alRER3NUb0lualZzcmRXa204dmZ1?=
 =?utf-8?B?T0J0dVV5clNqQUp0djh0WmNFeGFGTkp5emtaK0R1TXVjbkFIckRzSmgwYysx?=
 =?utf-8?B?OGZ4WTNadU9MSE9sL0w5Z281QVptQUw3QXgzTGZJYlYzbCtBWlB3VSs5TGJu?=
 =?utf-8?B?cWkvNHFmaFhEcDROcDMwbm1OZWlFOUpKYlIvZXVRSVd3eGM1aUtQclZMUDJ3?=
 =?utf-8?B?REdldTRON3RjWi82QXZyMGdTTnpXU3JOL1lsS1pCZExDOElIMUsrNURLTTBv?=
 =?utf-8?B?djVyb1lwVzlhK1UyaVM3RXl0Mk5IdHdGY01tRWVzamZuT2R2KzBlT0ZzQzVT?=
 =?utf-8?B?TElUdi9oRm1SMlN4WmRYQ0MrRDFySkViWTM3QkxOYUZ0bDgxMzNlekFjYUJP?=
 =?utf-8?B?VkFmQVBnMllwY3gyUVdleVhtVUhvRnNwTDEwSUxVd1BpSHh0aGQwVzhvSTVo?=
 =?utf-8?B?RS8rMGNBUVB5UDRMVytna3hJcGxOUGZId2p1NVhnVVpLem9lWldUd2FUUXg1?=
 =?utf-8?B?RjB2TEpJS05kTjlIbmdiZnR1NzlnYTBxNGNIV1VPMCtyTUl1bFQ1N2ZhWTdZ?=
 =?utf-8?B?WlkrbzZta21uU3ZSOEliYmFQWk8yK21zV1g3SzZteDRiSkF5aE9zTXlWVllq?=
 =?utf-8?B?MjdLNi83TytIRnBxUW51VUxOR2dpeGxiVVllT1ZIQzhreWxJSXhlT2JqdUhQ?=
 =?utf-8?B?eWFiRVd5dDZYZVJ2RFBMNHBrRDQ3QU1aTmdzSHVIZ3dhaktJelUrdFF2WGhn?=
 =?utf-8?B?MjUvd0lFeFZ6eTBKWUR0RHhCYUw5MzZuVEV5VjRwWHdrRUVYZjVvdzlGK3M3?=
 =?utf-8?B?TGN6UEI2SW1peTNnSStQUGRudWlHUGJUTUZqdytNYm5jSklWaUZWK3ZOTVpP?=
 =?utf-8?B?YkVVdDUyRTI2bUlWZnBLbC81Z2hDcVpmbkJ2Z3VRdi9lbHN1TDhBdTV6cE9k?=
 =?utf-8?B?UnV4VmJEYURYTkZvMFdYbEp1bjhUdVpLT1ArODE1bnZ1N1dIUFJSR1JWU21B?=
 =?utf-8?B?N3VNUndEUWZYc2JIelVKb3FIVis2V3JIVjk3ekdYTmUzM2ZyVDloS2tpUkF6?=
 =?utf-8?Q?WS4EQqozvaDxt?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0D317BFAAC1C074D886026CDCDD8A991@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-AuthSource: MRWP194MB2957.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: e3f8c818-6baf-4e0a-84e3-08df61f7992e
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:53:36.4057
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P194MB0497

SGkgVmxhZGltaXIsDQoNClRoYW5rcy4gS2VlcGluZyBpbnNlcnRpb24gb3JkZXIgc2hvdWxkIGJy
aW5nIHRoZSBvbGRlc3QgZmxvdyBiYWNrIHRvIHdoZXJlDQppdCB3YXMuDQoNClRoZSBuZXdlc3Qg
ZmxvdyB3b3VsZCBzdGlsbCBiZSBhdCB0aGUgZW5kIG9mIHRoZSBsaXN0LCB0aG91Z2gsIHNvIEkg
ZXhwZWN0DQppdHMgcmVwZWF0ZWQgcGFja2V0cyB0byBzdGF5IGFzIHNsb3cgYXMgdGhleSBhcmUg
aW4gbWFpbmxpbmUgKDY1MCAtIDEyMDIgdXMNCmF0IDQsMDAwIGVudHJpZXMpLiBEbyB5b3UgcGxh
biB0byBsb29rIGF0IHRoYXQgY2FzZSB0b28/DQoNCkkgY2FuIHJ1biB0aGUgc2FtZSBtZWFzdXJl
bWVudCBvbiB2MiB3aGVuIHlvdSBwb3N0IGl0Lg0KDQpUaGlzIG1haWwgd2FzIHByZXBhcmVkIHdp
dGggQUkgYXNzaXN0YW5jZSAoQ2xhdWRlKS4NCg0KSmFtZXMNCg==
