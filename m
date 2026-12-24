Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798118948;
	b=UEN4cFdxxoYQTObNsaCuiEG/pLK9PdYllKNX1n7jdCxQr+7ZOrNLatu2Dy8vWRx4Qiij
	 Lw5zoMqBVVgkgINOKHCyUXsd0LfnAS0TGMtsQxOcKR8m/haDsYeNm4qLRpy6M/BQwzvx8
	 /XT0Z8E959IocPQ2tBGw9YnrDfmdU7mb/Qhbff66xLTnrPGFVEPmqgopnVU5lequ5KyWu
	 qS97q7Hvg+aglXE1Ij7PFgQHdOjh+cVgnVU7JGx2X6UlbyDQ2G0/GAq8ifnWB2DAcCJdO
	 ZEHGgUy80fwEviEO5KnQvgdbk1MOaucPU7TPq97QHDtsEW2v2d13zF+yt4ytJh3bfVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118948;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=8e46oAMxjoF3hCtiNHwObiVsUxq2wohvaKp7/d/UCJ4=;
	b=Ly9FDeY5oJTvV1EU9Vu6pvRV6CbBpDwG38hUdUbTeGwMuAjvoMX/W3TANQCBbpYsWeqN
	 7CjL+DvcMp4jSx73MmCyBcuyzBssP+k97lmmIynjoUktMYHwERDEm77fPPUx974mlQEnF
	 PIj+6z9g3ySi4QqjmiDnG4Ihk9XhjJ6llEVFBEPkW36LUGHtUuZX81pP8/M+na3G+16tN
	 +le8SXEw6LEGMOQEa2JjZTON8+LVLaV7kTu80iVmdDnNFd5M/4FQQn+glAgyy3cCCH6FN
	 XQYV1ZrD1ua6jqLL+ETHDpnOorRNrmiz+H/vK9dN+4a7sBBqDed1FyPXMBlHNO1oajA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pmCsuSVI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.83
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013083.outbound.protection.outlook.com [52.103.46.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C47606A31A;
	Thu, 24 Dec 2026 13:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=pmCsuSVI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cz9L69Qvujind7EUz0k3E304vDh1viSN2+4iEVToeUOjiXOg//MXGet2dG3hxDvnGy4anC3jgtU+n0iFmOJ3jJZEhPuTJYVSxaMviFACZLy4M4wliyAisS/4HhALJSQ5ENfXSw+cujo3TDxBv/8NUkYycMFL6+zfuZ+1J9zHYjcxji2QbMWRgYLuGe43H2wKeDcWNTqlf5yK6ROvv6wWFi29FyM9cULPvCZZXu9rERImflKx0sEKtBuqU3NPBiKrWLHywydk2oq2YJ4QDHJH6C95MMIaNwuOaYfrTvaclXHmRK0oPlyfAoMrGahafkfTYUeoLrNkSXs4RnKNB6N8qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8e46oAMxjoF3hCtiNHwObiVsUxq2wohvaKp7/d/UCJ4=;
 b=Fvjpk57nigiUnUMJXKGwoKLLhws7ZSyzvthWVIf76iTXUXl8SZow8T/aZ5C0+3uVpnz8qUVRisYrwDTsr6kTFb4s+6fByTPuc8ggdXu9EoIW/LWx8D6LaPQl76k8rjW2CrCLezFigf3mLuSDMVRSzWrAXfgAOwYHNmUEX1rxhkTBPnKWOZgtpDX1BcNrZVhV2wR+SLooBXM+8DyFe+F4gYCM5O+EtFtsZhttp7UgoUarhxysZwLfAXEnJqXZ5mFYyEffvXzs4CPuyh/PsILuwt29o2vZ7zhXyw1J2BCuXf7K0GBW4AMpp8ijqRNBU0GofYlkgaOMBmNK2rMQp/5LeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8e46oAMxjoF3hCtiNHwObiVsUxq2wohvaKp7/d/UCJ4=;
 b=pmCsuSVIXEmsaLtCwBqwPiSzqGyPh9ehu5x0Jrotf9GQBVN6QFMXVOHpgTnOvWgJLx7JW0e3mWu2AuH8sxJ/VHteFVZzdyMhmcGtVPwgb8kfy89zrAkvejUZQ7z/XCTqONbZAVwPsMYClEdmIHmvj+hDP90J87ZVAmKhXcbLQfqGXIOPZx9PC4z82rRzfA9GGOmSF+8jKDonUVJsxtZeOphW0pRj6Mboepu2fvwLOPhxJGnhh2vbW8lkdzzW9WOfQlEnrXViWH55t/AYAv232O43WyIrOTFq4cw2tuHHJ/OxFPJCDXnatw+SyNnnXamhIc8E2hHlmjTPNU5om62h9A==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM9P194MB1489.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 13:29:05 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 13:29:05 +0000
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
Thread-Index: AQHdk6q/iUhmNGuj50uxZs12tVbAdQ==
Date: Thu, 24 Dec 2026 13:29:05 +0000
Message-ID:
 <DU4P194MB2971BF001962DD268C485FB7A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261117115308.95134-1-deliran@verdict.gg>
 <20261117115308.95134-2-deliran@verdict.gg>
In-Reply-To: <20261117115308.95134-2-deliran@verdict.gg>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM9P194MB1489:EE_
x-ms-publictraffictype: Email
client-request-id: f55b7761-8cc5-4e54-a212-4b046d06c230
request-id: 1a828794-6855-49df-f8e4-08df61c1e20d
x-ms-office365-filtering-correlation-id: 1a828794-6855-49df-f8e4-08df61c1e20d
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|19110799012|12121999013|8062599012|261223233016899003|2604032031799003|31061999003|8060799015|51005399006|55001999006|25010399006|15080799012|22091999003|24021099003|37011999003|24121999003|38102599003|4140399003|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?VEFicTBNWFE5ZVdhWndDeE1ORGZGQm5CZ0UxWW82VloxRmh4Tmk4NlVlUWN3?=
 =?utf-8?B?TlFnWXBtZ2VvTTR2RExxbGUrb2VFU1V1SUFhdmpaNmtaTFNBemRuUXZDR3Fp?=
 =?utf-8?B?WVZtRG1wbGtzUUdBdlBNazJ2eGtiYi84SUtHTUhvTzNvcnI0a0N1aVBvd29h?=
 =?utf-8?B?aUF4QWt1U1lIVHFMWkQ1dTIyM1UvaTN2cDE1K0FGNUpVRE9uYXdWWUh2SXYr?=
 =?utf-8?B?U212RzFuRW8rQ1E3R1JFWklkTkRGU2NDaGkrQUJSTWZVMkRkV0xyTUlqMVBS?=
 =?utf-8?B?VXBLaWRNc2dFRGtraXR2YVNqWi9Xbm8wbG03VVRITU5BRDcyaEhrdHVva214?=
 =?utf-8?B?WnFCL0dLSGRNY1dwMGE2Q0Z1bm5uaUpqdURwT213amQvMUtlT29ZZTh2ckdK?=
 =?utf-8?B?Q0VvME5BT2pyTWNIYS9yVk1uQTBxT3kzK2JkeExjN2FzVEY3NmVaejk0MWlO?=
 =?utf-8?B?TnB5N20rbDRmRlF5elFrZXRQV1ZKeWVkbFNsYXFPWjFRVXVvWEgwQTZnQ25E?=
 =?utf-8?B?THlQNlN4S0FtcVFLSll0ZHMrTXltQ0x4K2paMHRObG9xUnAzSU5EeG8ySE5P?=
 =?utf-8?B?Q0R0QTlCYlNIU2dxVURJSDFEWUk4VDRiMTJvM2lXZVNRZGRlbzM0V080ME1M?=
 =?utf-8?B?c2YvTllVYjVNVlRMYUNPK0JaV2M4MDZxdWVrOHpFbjZyMzNUUHErY0s0T1Uv?=
 =?utf-8?B?MUI0ZG1NZ3JEYXBBVm5oZGxScHJzM0JmNU95VStrU291ckg2ekxZZTI0MnBh?=
 =?utf-8?B?VnRLM2lCZVN2c2xZMHJWL3NwbllTOEp2cXJ6MXFYcWVTM3FFL2p2TlJaQUNl?=
 =?utf-8?B?Zi9VNzFUcUlwd2k5YzFoYU9FTCtoN1VtWVJiekZzTnpmK0tZK21CY05nYnA2?=
 =?utf-8?B?WXIwbmtJZzZiY0tPd3d5TnBUdU5oM09jTGtwdXJXdC9DeFM5TUNzdHQ1ekNo?=
 =?utf-8?B?akRheWxDQnZNTHYyTVVEM3U3d3VLOUVuc1B6WFlIcWtLbVBOaGdyWEsxREI2?=
 =?utf-8?B?aTRDdFV4aElZcjUzd0M3VUhhbGMrYUZ6WUM0TjVZNUtBQUh0YXhvZTVnRHR3?=
 =?utf-8?B?b1JzdTU0d1c3eVdpVVRYM1Roc08yTHR5TG9xKzFmekVud1JTZ002VjhMRWN1?=
 =?utf-8?B?citRbjZWVTFRVTB4TW5uOFI2RGhwSGRublc4SUcxbm5VMmRvM2NOTlVGMk55?=
 =?utf-8?B?QnRFU0FDV1licGlWRVpmdEJuRkh2YjBieFdBN3BzQnBXMm1Pdkk0OHFhQlA4?=
 =?utf-8?B?aHBwc0Zmd3dWZ0FmZ0NVVXltYUdqazgvMWpCaElhbDZlL2FZWUZhczYvQUZa?=
 =?utf-8?B?TmNvb00rV3h3Y3dDSGtqczJQZVBZVHpSQWhkN0hNZVZyamhETmswdEN6TG0v?=
 =?utf-8?B?QWV4OW1rRmVuR0hPM3ZWR1NSUEwvWmdLZUxSQkZleUREVTZ6MTZQMllZTnZS?=
 =?utf-8?B?ckZCNUJXNVRxSkhDdW4xZUpJeXNJbGI0am1OQ1FRcFYrQ0FaNGRkNE56T2g5?=
 =?utf-8?B?dUNnOElzclI5YURVOWVCY3V1TGFRRUZCbE9uVVZZUzNsVnltRFliM0wwNXBm?=
 =?utf-8?B?SnFWWUc4UnNoMmV3N2M2akl6eC9ta1hNbU5ITVlpY0d3ZklCcGI3cEV6SFdm?=
 =?utf-8?B?UVNXeUh3dElsaDBjaVROT2dCL20va1E9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TTlBdkNXZkg5bHFlZkQ3RVY4YkgxSVR4emZBUUZpU2lsQ2xCYmM1U29INzZm?=
 =?utf-8?B?RHIyNm5HQktSQUw5ZkJPSTd1UFdCbmdOVEwrQTE1Ui9tWEZubldhWFZGMzhJ?=
 =?utf-8?B?cEtqN3NjeW5TL3lUWkZHc2k1VmhHdmdQZDg0OFJVNnlEQWFYUkhTdnN5VEhN?=
 =?utf-8?B?akZDU2hTb041WW4vdklITXJCYTMvMUZGQk5CWEx2MFpGL0xoTzdjTTQrcnhH?=
 =?utf-8?B?R01XTEtYaDFSQ21IZy9DVk5sa09zdUFtVzJNSk1OcG5zeUZwV2ZSQlBjaGxE?=
 =?utf-8?B?eE5XckFib0o0SXB5MFVQV0xoa053UkVpVEkzVFdBdlE3clVrVGhDSEFZSkZ0?=
 =?utf-8?B?R3ZscTFLaGJUVXJKeHRFb2tRcXMzZCtzRE9OaEhaRmJ4RHZUV2NhQXBtaHNs?=
 =?utf-8?B?QldtLzhDZVlPVWxNTG9sT2dEdzhKckdxemk1NStLMk04MHJwNFNuTnNPdmdQ?=
 =?utf-8?B?RmYwL0VKYUlrQ3FoMi91ZXhjYUlraDRISEU2SGpCL0oxeGFibENzTHRTNG51?=
 =?utf-8?B?NGhzVmRkT0d0NzNtRm5DMk1tbDk1QklnT3RQS05lSzhGQ3NRNHRSb2tvdnha?=
 =?utf-8?B?Y0cxT0IybmR1a2VVZUs3ZFM5eWlYSFYrSlkrcDVxODViSWtpSDRwZVhuMG5m?=
 =?utf-8?B?aTZhdXg1dUhwa2tZaGRGVkdZYXNWT2N3MktyY1VhS1UwbGFIczkwaEZmVTlE?=
 =?utf-8?B?RnVQTVJ4QWxPMnRUM2hWU2dmUytCblNteXlVZ2xLaFpEcXNna2dhd04zRmhR?=
 =?utf-8?B?ZnV0TDBxODQ5dTdaTWE0MTBHTWRRWUNwSmlZUStIUk1IamFXdW85YWRNd2w4?=
 =?utf-8?B?SHNkdVUrTWpEVjNGOGFNblJHOGViR0oxM3pJcUNybVZxenVYZzBKaERZL0NO?=
 =?utf-8?B?QUtGdXJjZkxycmxVUXpPSzdpZ1N5bzFxTmlqclNhR29LbXJlQnZEMXJEWUhT?=
 =?utf-8?B?bFNJZUdxbDBBaVZMWUl2QmtWVVA1ZVc3VGp2azg4VTBVSXZ5SlllaS9jUThK?=
 =?utf-8?B?QlVEaDlaQ0hFUVVoQk5Xc3dFUkZCT0FwalhiVTdWTmRta2o0d0ZYMjllanlw?=
 =?utf-8?B?NllZQVFJVmZVMU1KVzBLZkRkcktBWDZKK1RFUEVBSFJ2L29WdFJmYVRYYjZo?=
 =?utf-8?B?WWQ0dlZwVlFBYzc3YSszS3c3Tnp4Y290dDF3Z0FFM3VJeDFIVTRUMVRrTE01?=
 =?utf-8?B?OStvMlE2dmVrRzFkZG0wbGRETElIMVlIUkxjYldMemxlcmFsRW5renRYeEx5?=
 =?utf-8?B?aGZPZ2RFeGpUcUtiTFV6NGdVLytKWGw3d2lQNmVaMERpWm9VT1NsR21VMXVG?=
 =?utf-8?B?aVQwVDA5TE5CekxKaWhlQkJmRWxYL2l5VFVyKzNHaUQyY1RERWZCSWo1VTFI?=
 =?utf-8?B?ZGRCbTFHbmJkM0Z1Q2RPcnNaZjM2NEw3bm01QmhNTzNrUnNnWUdaRVE2Nzdi?=
 =?utf-8?B?UVhyL2JQcTQ4NjJNdUdBV1NJWUdSQWdHdzNjcUVWTjFsTkF0NW5MK2hnN0Rh?=
 =?utf-8?B?aWNJVTlHMlE3UitmWE1GcDQ1akJiMFRkWlB5ZDFPalQvTzROYnhOMkY3c0Fm?=
 =?utf-8?B?RHZ3WFdsU0ZxOXhyRGRtNlZWaVNDSWtZRXp5TWFHTFpaK3hhaTl3ak9jUHB5?=
 =?utf-8?B?WXJLZUFQUk8wT0J6M1hZd2NnWHNSd0F5RmczSHlQRWx2cGlqZzFDbHZGK3lU?=
 =?utf-8?B?eGdteHVJS0prU3VIeUU0QjVOckFoWTJWN2x1ZHZFUWMwLzM4bENkVEdDMVNG?=
 =?utf-8?B?MFllQkZ1dGhPNnR2NDFBd3Z2OEpwVFEvVDhuR1Zja1dXa294ZWZqYzJZSmFE?=
 =?utf-8?B?Mkc2RGo4UmUrQXp3a1hBcHhNaE9KWVdwMTZoQkdZejhJckttbDQ4VjU2ZkpN?=
 =?utf-8?Q?awhijauKiZeD7?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BD46F5EFA738E14EB45C2D8F58A61326@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a828794-6855-49df-f8e4-08df61c1e20d
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 13:29:05.9031
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P194MB1489

T24gVHVlLCAxNyBOb3YgMjAyNiAxNDo1MzowNCArMDMwMCwgVmxhZGltaXIgVmRvdmluIHdyb3Rl
Og0KPiBUaGUgd2FsayBkb25lIGZvciBhbiBhbHJlYWR5IGNvbmZpcm1lZCBjb25udHJhY2sgbG9v
a3MgZm9yIGENCj4gZHVwbGljYXRlLCB3aGljaCBjYW4gYmUgYW55d2hlcmUgaW4gdGhlIGxpc3Qs
IHNvIGl0IHN0YXlzIHVuYm91bmRlZC4NCg0KSSBtZWFzdXJlZCB0aGF0IHdhbGsuIEEgVURQIGZs
b3cgdGhhdCBnZXRzIG5vIHJlcGx5IHN0YXlzIGNvbmZpcm1lZCBidXQgbm90DQphc3N1cmVkLCBz
byBldmVyeSByZXBlYXRlZCBwYWNrZXQgb2YgdGhhdCBmbG93IHRha2VzIGl0Lg0KDQpNZWFuIHRp
bWUgaW4gbmZfY29ubmNvdW50X2FkZF9za2IoKSBpbiB1cywgb25lIGtleSwgMjAwIHBhY2tldHMg
cGVyDQptZWFzdXJlbWVudCwgbG93ZXN0IGFuZCBoaWdoZXN0IG9mIHRoZSBydW5zOg0KDQogIHJl
cGVhdCBvZiB0aGUgbmV3ZXN0IGZsb3cNCg0KICBlbnRyaWVzICAgbWFpbmxpbmUgICAgICAgY29u
ZGl0aW9uIHJldmVydGVkICAgcGF0Y2hlcyAxLTMNCiAgICAgIDEwMCAgICAgMjQgLSAgIDQ2ICAg
ICAgICAyLjMgLSA0LjggICAgICAgICAgIDM4IC0gICA0NQ0KICAgIDEsMDAwICAgIDE2NiAtICAz
MTYgICAgICAgIDIuMyAtIDQuNSAgICAgICAgICAyODIgLSAgMzY3DQogICAgNCwwMDAgICAgNjUw
IC0gMTIwMiAgICAgICAgMi42IC0gNS4yICAgICAgICAgMTI1OSAtIDEzMDgNCg0KICByZXBlYXQg
b2YgdGhlIG9sZGVzdCBmbG93DQoNCiAgICAgIDEwMCAgICAyLjkgLSAgNS4wICAgICAgICAyLjUg
LSA0LjggICAgICAgICAgNC40IC0gIDQuNg0KICAgIDEsMDAwICAgIDIuOSAtICA0LjYgICAgICAg
IDIuNyAtIDQuOSAgICAgICAgICAyMjQgLSAgMjUwDQogICAgNCwwMDAgICAgMi41IC0gIDcuMyAg
ICAgICAgMi42IC0gMy45ICAgICAgICAgIDE4OCAtICA4MDMNCg0KIkNvbmRpdGlvbiByZXZlcnRl
ZCIgaXMgbWFpbmxpbmUgd2l0aCB0aGUgY2hlY2sgZnJvbSBiZWZvcmUgYzhiNmYzNmY3NjY5DQoo
Im5ldGZpbHRlcjogbmZfY29ubmNvdW50OiBwcmV2ZW50IGNvbm5saW1pdCBkcm9wcyBmb3IgZWFy
bHkgY29uZmlybWVkIGN0IikNCnB1dCBiYWNrLg0KDQpXaXRoIHBhdGNoZXMgMS0zIHRoZSBuZXdl
c3QgZmxvdyBjb3N0cyBhYm91dCB0aGUgc2FtZSBhcyBiZWZvcmUuIFRoZSBvbGRlc3QNCmZsb3cg
YmVjb21lcyBzbG93IGFzIHdlbGwuIEkgdGhpbmsgdGhhdCBpcyBiZWNhdXNlIHRoZSBsaXN0IGlz
IHJvdGF0ZWQsIHNvDQppdHMgZW50cnkgaXMgbm8gbG9uZ2VyIGF0IHRoZSBmcm9udC4NCg0KVGhl
IHJ1bGUgd2FzICJjdCBzdGF0ZSBuZXcgdWRwIGRwb3J0IDUwNjAgY3QgY291bnQgb3ZlciA2MDAw
MCBkcm9wIi4gVGhlDQptb2R1bGVzIHdlcmUgYnVpbHQgZnJvbSBtYWlubGluZSA4MmIyYTJlZWJj
IGFuZCBsb2FkZWQgb24gVWJ1bnR1IDcuMC4wLTU2IGluDQpWTXMuIFRoZXJlIHdlcmUgdGhyZWUg
cnVucywgdHdvIG9mIHRoZW0gd2l0aCB5b3VyIHBhdGNoZXMuIFRpbWVkIHdpdGggYQ0KYnBmdHJh
Y2Uga3Byb2JlL2tyZXRwcm9iZSBwYWlyLCBzbyBwcm9iZSBvdmVyaGVhZCBpcyBpbmNsdWRlZC4N
Cg0KRG8geW91IHBsYW4gdG8gaGFuZGxlIHRoaXMgY2FzZSBpbiB0aGlzIHNlcmllcyBvciBzZXBh
cmF0ZWx5Pw0KDQpUaGUgbWVhc3VyZW1lbnQgYW5kIHRoaXMgbWFpbCB3ZXJlIHByZXBhcmVkIHdp
dGggQUkgYXNzaXN0YW5jZSAoQ2xhdWRlKS4NCg0KSmFtZXMNCg==
