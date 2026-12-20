Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797763960;
	b=RadiOnRGNgu10bP9T2fHX8qDsNu1f/+Zqb+nHUdgg7qOjB3hgtMzw0uKTrm34F8q0fIJ
	 m36KQuFqdyz6VdnbFzy72G9a8PVr5KH7HSh9aiGCsi0hZn82fIJbUVwgnSpVy6IWsPubd
	 hUJ8TsTi5P8H4w2EDer4wLoFfmFpJqGbYoh6NkB9vT2typm5dBM7B8KFtGwfKlr+RefWw
	 Jw4cgypRXlJicakjxUBWZwLrb6hkeDbRcRiNwfGbbbgT0JtZkYrpxm8nOYB+1+Qg6QWob
	 epQXIb1CMbQUwL+/T7CvIYlFEP5HKg20wBJh3u0HucsOeHWD/wvVEZQRoApUlFDL2IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763960;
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
	bh=VGSwQ5hdDgTHb5/Nt5oQd+Vsi9lSRRy4fJMGw9Fwxwg=;
	b=yHY54x8UyIuI1+wPTnVDghsIt+EOXoftRwdkkO7VGs2nhsAnFd53rWIwkI8brX7WFeKL
	 vECeCun/GWdXXCimUdN8851iEg9v3LaJ69OLO34u1ld3TI4kqMwvChzz6OB2HbB9SXjbq
	 iGIzc5+O43kPBoutNTef/rGyvxBbA4P96xq18giftig6Pjdlcy4MURPbzfWisMgIgUiqA
	 IWekR0c3pMI7uLgwkw/Q4ccoX7oWgZ4/uSHxPDIGz6vkk2l/D4foReFUC7ohqRqzj8uq0
	 yXMT0atZAr6wK8OY5L68n4WJ9OmugWRRQbvkoLjZNdfJLHh+G0UG5915DZS2Gid0EWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qb79vZCI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.11
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012011.outbound.protection.outlook.com [52.103.14.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17361606A33D
	for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 10:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17361606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qb79vZCI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QlNlKGWuiTHTZYGLSeeqsuhlaCyFgNCO5QWX2bYZnDrauxcf9uj2FA7E7kJjHOnitT6NrlIb0GUvu8esNRykl/pFQRtFSk11N/HftE+VPCqeAS7FjBgDeuCpQU+yyhH5TH2YigOSX+Qufp5Y9j7q6g0aJAHKfxNeopppStnj0aZ++tB+EbisQtlQIAniwnnsc5gxtYuoDZLq+EOLeiObT+b29v/DGaCfFZE0LG8zB2P2kxJD/qM0MZZXLkh7aiRrdbhTCQvgsXMy0R4SHUKB76s9Uc15T0kRmrwYK95bLoYSDJ2kU40RSJkkg8sTk4viu4mwOF8HPqqQJgaBXTUo1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VGSwQ5hdDgTHb5/Nt5oQd+Vsi9lSRRy4fJMGw9Fwxwg=;
 b=clX+9kYH5b9t0YZJ6L8av/IWNzzPCLw3M3K2rF9c7YgZGpr0xteJFxThRK50xCXL9hF15qv1xGCIFd03K03S3wyEB6hB7aljLe232/WrrRGyP9X/yjA3uZzw83grG30hXXsXpFxeqCX1osMzpt15J5pZAtjxGQE1XbDHhCJDnyYFXugIHP5J7t/FTWe5d9hrQoUDwkVykEAp4ghEx3ghFt663IVGBajyPZcuKH3Fu6HTe4EBdK+mScDC3hYBEPjQp/I9zYmb8wcmLGVidwkYHCNZgOiMzAj//3LcbKgbnN2S7f/hgKV1tOZtqR6ah+MBc3jlaI5W/DgqcMXsCm+q+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VGSwQ5hdDgTHb5/Nt5oQd+Vsi9lSRRy4fJMGw9Fwxwg=;
 b=qb79vZCIrayqP74b4ZpJ8F/D9i0x/DzgwmGNc9WWOa9fBDM2LjBXh4pV4xsPn0LfuIkcwLr6CX7lXbFCjcjU4ypAfLkyfgPT35b7a+5WtPg76ozJ/PJlp9VgznxgIjyHEGpx9loRdyggNe57gE/puuTeQS5OfTdjgyESt25dCULdf7unJjCIDxrP5O2BbAji4mfHbsNvK9vSrZu6po1MRiLfzQymx3K0u67E+4aiquPew1OObedklCKoPyFYGJS0UkgVPKdrxP6qpjEiFe4hxu+y6AYSzs2eL2sAlhmrmSG2xLaao/APBLgoHmiqZc+7j6G+tfJgxXOU1D0D9r0kDg==
Received: from MW4PR20MB5398.namprd20.prod.outlook.com (2603:10b6:303:220::11)
 by SN4PR20MB994975.namprd20.prod.outlook.com (2603:10b6:806:503::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Sun, 20 Dec
 2026 10:52:38 +0000
Received: from MW4PR20MB5398.namprd20.prod.outlook.com
 ([fe80::eeb7:e6c4:7436:61ba]) by MW4PR20MB5398.namprd20.prod.outlook.com
 ([fe80::eeb7:e6c4:7436:61ba%6]) with mapi id 15.21.0755.006; Sun, 20 Dec 2026
 10:52:38 +0000
From: =?gb2312?B?wfUg0+3D+g==?= <liuyuming918@outlook.com>
To: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: [REPORT] netfilter: nft_inner: stale per-CPU parse context across
 different flags/hdrsize
Thread-Topic: [REPORT] netfilter: nft_inner: stale per-CPU parse context
 across different flags/hdrsize
Thread-Index: AQHdkHAoP2cPJBfAJEi0nabUuhR1uQ==
Date: Sun, 20 Dec 2026 10:52:38 +0000
Message-ID:
 <MW4PR20MB53982CB2625AFB43919C64589D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR20MB5398:EE_|SN4PR20MB994975:EE_
x-ms-office365-filtering-correlation-id: 06ce49b6-656a-4a7e-dc13-08df5e875cf2
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|5062599005|15080799012|19101099003|12121999013|25010399006|51005399006|31061999003|13031999006|8060799015|19110799012|8062599012|440099028|3412199025|102099032|14041999003|40105399003;
x-microsoft-antispam-message-info:
 =?gb2312?B?R0pQQ3hwT1ltdXlJZVB1L1FRUzdBR1hiL1B2clFOSjZjMzVjeUNCUWFncWlS?=
 =?gb2312?B?SmFwRU40VzNnQkQrbGdrQlp1Z2RPR00yTEc0dWhrY3lFb241NnFuSVBCQktC?=
 =?gb2312?B?Tmk0T3QrYm15L09SU1VTMjY2Ri84OXhKSmR6Q0dVL3FOUnlVWm41T0M0WTg3?=
 =?gb2312?B?SEt1aThrVDBNN3dwRnUvZWE1NnMxai9PUjIzOUROZWJ3cW5GejhCeG5oQzhZ?=
 =?gb2312?B?MW81T3h2dkpuS0JWMjlFS2ZHbmQyV2M4VWRhQkNmdVArcm5Sb0pvUFNIcE9L?=
 =?gb2312?B?b09wdllZbW9xNmgxUXliTCtqSWRBN25YRnYrZlFJMENsT3RTN3VZMkNRWHg1?=
 =?gb2312?B?Ym9CMVc4RnR4Y2pqZ0tPSzR4Z0FmRlkwRThwQ29tck91ZjVzYUtSMTRNK090?=
 =?gb2312?B?Um5CTUZUOVBnVVd0L1hGWjEyandSK2U4VTVXaUg1eUgydWx3Y1AvWjN0UWtW?=
 =?gb2312?B?WDZTNlZzY2NWWnBFWHJsTWt3NmlYU2NxQ2ZESmdXTk1YRitWeW1XNW5LS3l0?=
 =?gb2312?B?TnFmdkZtR24rcjZWNVNLWmFUWlB5aVhLVUQ5b0JQZnpDRmlvSHMvdGRudS9R?=
 =?gb2312?B?QVdib09MT0ZZYmNWWTk0RzFqbnhNTEEzMm9uNlY5TmJzc2JMMDlFR0FZVUx1?=
 =?gb2312?B?RDBLUUxDTWpLNjdsRDVubXNQQWZZdXdQa25WTWMvamtNQ2hmSmpjQnIvb2kv?=
 =?gb2312?B?SDBDVW5CR3MyRjBZeWI2dndQRlAzZ015SEt1M1kvOWpoQUxJNm1idlU0NmNm?=
 =?gb2312?B?aW5TZjJKMHVwTElEZWswVXFOV0JHSlIxRTN5TnNROFZrNXd3V1JySXBEOFRz?=
 =?gb2312?B?MmdtZ0RSakZPVUdKZitZemhZYVVCSHZydThwVXRDUWxQbEM0V1VIQWU0R0VS?=
 =?gb2312?B?bU01TXg0TnBzQ1FaN2dkUzFTSXUreU14eHdHS0FuakRVZ2xleEJqQVFWYk52?=
 =?gb2312?B?Z1BXTlJhektzakhNVzJqelJnQ1hEd0J3OTIxZC8yK056d21OSVhvSnlzOUk5?=
 =?gb2312?B?bmhscEp4bXRST1dBZ3pqcXQzZVE4RE84T29STmpUamhuS2lIQlhNYTIwQ3Fy?=
 =?gb2312?B?QkhNYS9DQVBnUndGK2pmRmR1Sy9OK29IRTVMRmxNbjM4MjhYWHhhTTVqSjE3?=
 =?gb2312?B?L3pFT0dhVUdvL1JzRW5hYlBDeXQ1R2NxNUYvVnd0K0J2MkJSQU5LRndWQUlN?=
 =?gb2312?B?WXNFbGhObVRRWVVmS1pHdkppS2h2L0xGQ3Y4aSt4eU1Xck1qOFV1NitsNzhF?=
 =?gb2312?B?K3p3endyYURxRTRUcEZuckZZMHlXWDQ3U251b1BablZ3eGhVb0RsUGJ5MXNF?=
 =?gb2312?B?TDJObFdndTdqTStnRUcyelRNeHJvU1c2YjRicmlFQlJjZ042dSsyays2NUNB?=
 =?gb2312?B?UW01WFhsdlNocVpvK1lkNjlQdnJ5Z3NneGlQSkNkR0ZWbkJWNWRkUndXZmJx?=
 =?gb2312?B?eDNhdzhoejF2SDIvYm55Wm81ZEtrSWRSV0lmSUh5TFNyTHA5b2Y0a1l5OXVM?=
 =?gb2312?Q?HtuesM=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?SkYzU1lRQmUySVU4cEN5ODZQTDNHRjJiQ28vNG9jamVMdnBQejg3ejdLN252?=
 =?gb2312?B?amtWSjZ1bVBwbmI1VGs1MFlxSk9TODNFcDZvVUhzQk42Y1FhY3NiNHBpdTE2?=
 =?gb2312?B?eWRWY3puV3hHdE8vTmtwMXlWTDcvV1BzL2VpQ093aWhnbTVmZ3QxaGovMmxv?=
 =?gb2312?B?M0t1M20yU3FNTzlQMTRKNGh0UHZacnA4UUhxejFJb3NpYUtMQk55Yy84OU1L?=
 =?gb2312?B?TkVWTmxNUGlzV1c0MnM3R29BRWRUaEFhT3NON3IxYlIxWklGbFZTTEpXM00v?=
 =?gb2312?B?TEJTSkFNWURKU2RZbWl6MlRCV0FOamczdnN0MXVSVXFxVThJMTBvR2xlY2JK?=
 =?gb2312?B?SHFmRkRyU3YrR1ZSalg2NHN5cy9tSllNdjY1eHJkeERqMXZOVGd4SjVLUkh6?=
 =?gb2312?B?OTRlMG1DVzhsNlZ0SzdmUHJJcGRHczY5ZmFlK0poNEtXMTBMSzdzYzhCY2xZ?=
 =?gb2312?B?dFpIaW1KRWRESHY0d1ZTK2pJdjZkWW9wQjltc3RPTGpDa1Y2RTJnbEpEN01X?=
 =?gb2312?B?UUJyeHJIQ05xNGRaNlV0eVdkTHR6QjZVN2Z0QTNjOEhzV0MwVERLWldaZk9m?=
 =?gb2312?B?OCtmYkRod0VYaGt0OGhwLzRVMnRkRURaZTQzTFRXdDhVRE8vYzMwVndCdUMy?=
 =?gb2312?B?SHowMk5pS2FPREl2YmFzYzR1R21raDFXbHhCajRlWkI2UWFOUEVZRGtKMTVo?=
 =?gb2312?B?eTJoWkxWbkJnUWJ3M2NWbjBBckcvWWlSbmNucVRhNktOaEdxZTNZdFVKNDUw?=
 =?gb2312?B?cWs5VC9hTTl4NUtzNW9oRTlrOXgxM3R5SHRtSUxrbW11ZVZadTlaTCtaNEth?=
 =?gb2312?B?MnhTN1B5N0JVd0pFS1I1cjY0blV4eWZTajhXak1KYWZxcVlpUmlxQ2pwVmxo?=
 =?gb2312?B?cXF0RE8yZ0l5djZGeW9uM1NXYW80SHE5RjMxbnJBYnRvcDNFUkFGMktWd3p1?=
 =?gb2312?B?SWMwTlowQlBvNjJFekhvWE5aVXNxbGN6dmxzZjl3aWFiYkJLU0NkV1hPSzVG?=
 =?gb2312?B?WXJZWU4yWjFKSkZvV2ZZdkMrWTZaZHloU3JkRiszUGQ5WlNsT1gwZXpySTNK?=
 =?gb2312?B?NDFBNXhNbVcyTDNWRStIUVA4Z0tZSXgvenAySkhZWHFiemRUMWJ6LyswN2F5?=
 =?gb2312?B?Nm5YV011dXZDRUJLVGI3K01NajZtVUhFR2xZRDZzN3U2ZG5HV1pua09nZUMv?=
 =?gb2312?B?RyswRS9ydXNta3FCeDJWUmFqNDRDbTJCWFRXaTNZM2x6UWk2SW43Vm0rQWEx?=
 =?gb2312?B?azg2LzRGUDVyWjUvaTZyZlJsLyt2ZTVwNU14VGhRUS81N3pYNk5YbEk0TnZa?=
 =?gb2312?B?M2trd3ZXbXIwM3Z3MWdsLzhQYXFXSWZIVjEyUlZBSEI3OGo4YitOTTBQTFp0?=
 =?gb2312?B?UkMrSkM4UXUzbVVoQWFBU1BLcyttMjY2bUxLRmxCbXhHUUN2dUZuclhmZy9J?=
 =?gb2312?B?Wk9GbGxpUEFXZUpnN2VNQWMzbGhCLzNSK2Zmb3l2WTBVYUlNL1RrQXJMMjNk?=
 =?gb2312?B?WXczcTFPWWJYNjlHNy84MVYzYU0wL1FXb0IxUFpCL0NsWktnNkJGR0ZadkNL?=
 =?gb2312?B?UWx5NFh5c3lWY3k4aGVFZTltMXp3aFhmUUJPeklRam5yK2lhWDMvdHBFeGNT?=
 =?gb2312?B?ekJ2OVh3N2hFaXM3UjhDeHgwTlpYVHVGLytMVjRidVVFeXFUQjJBa3JtVm1S?=
 =?gb2312?B?emVDVGN0eWJYVjBNdUFMNTI2djE2TUh1dE5za2w5N0diRXdGY3hQRWFNV0hZ?=
 =?gb2312?B?SFF6K0llVDNGK1FjYkxta1FIM1VMUTJsempHSFV2TGFWVzhid1ZaQ21ONEIz?=
 =?gb2312?B?eVFQanQxaHRISC9UTlVFQ1JaWWF2cTlMeUdCd1JkRm9ScE5XRGEvNDZQNmZk?=
 =?gb2312?B?SlJwRmlkdE9hOVVwSUZLQ0Y0dGtsQXNRbGV1RWxtaXg0Ym55MEJianU1T252?=
 =?gb2312?B?cDZlbm5TVTBrK1VtNDdmNGNuTEYvQmdOV29NWmhpaWwxN2xobVdqTkZDeitM?=
 =?gb2312?B?eThnZnhxU2x3PT0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 06ce49b6-656a-4a7e-dc13-08df5e875cf2
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 10:52:38.2463
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR20MB994975

SGVsbG8gbmV0ZmlsdGVyIG1haW50YWluZXJzLAoKSSBmb3VuZCBhbmQgZHluYW1pY2FsbHkgcmVw
cm9kdWNlZCBhIHBhY2tldC1jbGFzc2lmaWNhdGlvbiBsb2dpYyBidWcgaW4gbmZ0X2lubmVyIChM
aW51eCA3LjMuOSkuIEkgaGF2ZSBzZW50IGEgQ1ZFIHJlcXVlc3Qgd2l0aCB0aGUgZnVsbCByZXBy
b2R1Y2VyIGFuZCBsb2dzIHRvIGN2ZUBrZXJuZWwub3JnOyBhIGNvbmNpc2UgcmVwb3J0IGlzIGJl
bG93IGZvciB1cHN0cmVhbSByZXZpZXcuCgpSb290IGNhdXNlCm5mdF9pbm5lciBjYWNoZXMgcGFy
c2VkIGlubmVyIG9mZnNldHMgcGVyIENQVSBhbmQgcmV1c2VzIHRoZSBjYWNoZWQgY29udGV4dCB3
aGVuIHRoZSBza2IgY29va2llIG1hdGNoZXMgYW5kIHByaXYtPnR5cGUgZXF1YWxzIHR1bl9jdHgt
PnR5cGUgKG5mdF9pbm5lcl9wYXJzZV9uZWVkZWQoKSwgbmZ0X2lubmVyLmM6Mjc0LTI4NykuIFRo
ZSBjYWNoZWQgcGFyc2UgcmVzdWx0IGFsc28gZGVwZW5kcyBvbiBwcml2LT5mbGFncyBhbmQgcHJp
di0+aGRyc2l6ZSwgd2hpY2ggYXJlIG5vdCBjb21wYXJlZC4gbmZ0X2lubmVyX3BhcnNlX3R1bmhk
cigpIGFkZHMgcHJpdi0+aGRyc2l6ZSBhbmQgbmZ0X2lubmVyX3BhcnNlKCkgdXNlcyBwcml2LT5m
bGFncyB0byBjaG9vc2UgTDIvTDMvdHJhbnNwb3J0IHBhcnNpbmcuIEEgc2Vjb25kIGlubmVyIGV4
cHJlc3Npb24gd2l0aCB0aGUgc2FtZSB0dW5uZWwgdHlwZSBidXQgYSBkaWZmZXJlbnQgdmFsaWQg
Y29uZmlndXJhdGlvbiB0aGVyZWZvcmUgY29uc3VtZXMgb2Zmc2V0cyBjb21wdXRlZCBmb3IgdGhl
IGZpcnN0IGV4cHJlc3Npb24uCgpEeW5hbWljIGV2aWRlbmNlIG9uIDcuMy45ICMxIChLQVNBTi9L
Q09WLCB4ODYtNjQgUUVNVS9LVk0pCkkgaW5zdGFsbGVkIGdlbnVpbmUgTkZUQV9JTk5FUl9FWFBS
IGV4cHJlc3Npb25zIHRocm91Z2ggTkVUTElOS19ORVRGSUxURVIgdXNpbmcgbGlibmZ0bmwuIE9u
ZSAxMjgtYnl0ZSBJUHY0K1VEUCBwYWNrZXQgdG8gbG9vcGJhY2s6NDc4OSBjb250YWluZWQgYW4g
OC1ieXRlIFZYTEFOLXNoYXBlZCBwcmVmaXgsIFg9MTEgMjIgMzMgNDQgYXQgd2lyZSBvZmZzZXQg
MzYsIGlubmVyIElQdjQgc2FkZHI9MTAuMC4wLjEgYXQgd2lyZSBvZmZzZXQgNjIsIGFuZCBZPWRl
IGFkIGJlIGVmIGF0IHdpcmUgb2Zmc2V0IDcwLgoKRXhwcmVzc2lvbiBjb25maWd1cmF0aW9uczoK
LSBBOiB0eXBlIFZYTEFOLCBoZHJzaXplIDgsIGZsYWdzIEhEUlNJWkV8TEwgKDB4Myk7IG5lc3Rl
ZCBwYXlsb2FkIHJlYWRzIG5ldHdvcmsrMTIgKDEwLjAuMC4xKS4gU3VjY2Vzc2Z1bCBBIHBhcnNl
cyBpbm5lciBFdGhlcm5ldCBhbmQgSVB2NCBhbmQgc2V0cyBpbm5lcl90aG9mZj03MC4KLSBCOiB0
eXBlIFZYTEFOLCBoZHJzaXplIDgsIGZsYWdzIEhEUlNJWkV8VEggKDB4OSk7IG5lc3RlZCBwYXls
b2FkIHJlYWRzIHRyYW5zcG9ydCswLiBGcmVzaCBwYXJzaW5nIGdpdmVzIGlubmVyX3Rob2ZmPTI4
Kzg9MzYsIHdoZXJlIFggaXMgc3RvcmVkLgoKT2JzZXJ2ZWQgbmZ0IGNvdW50ZXIgYWZ0ZXIgc2Vu
ZGluZyBvbmUgcGFja2V0LCBzdGFydGluZyBmcm9tIGEgZmx1c2hlZCBydWxlc2V0IGVhY2ggdGlt
ZToKLSBBLW9ubHk6IDEgcGFja2V0IC8gMTI4IGJ5dGVzIChtYXRjaGVzKS4KLSBCLW9ubHk6IDEg
cGFja2V0IC8gMTI4IGJ5dGVzIChmcmVzaCBCIHBhcnNlIHJlYWRzIFggYXQgd2lyZTM2IGFuZCBt
YXRjaGVzKS4KLSBBIGZvbGxvd2VkIGJ5IHNhbWUtY29uZmlnIGV4cHJlc3Npb24gKHNhbWUgZmxh
Z3MvaGRyc2l6ZSkgcmVhZGluZyBZIGF0IHdpcmU3MDogMSBwYWNrZXQgLyAxMjggYnl0ZXMgKHBv
c2l0aXZlIGNvbnRyb2wpLgotIEEgZm9sbG93ZWQgYnkgQjogMCBwYWNrZXRzIC8gMCBieXRlcy4g
QiByZXVzZXMgQSdzIGlubmVyX3Rob2ZmPTcwLCByZWFkcyBZIGluc3RlYWQgb2YgWCwgYW5kIGl0
cyBjbXAgYnJlYWtzIHRoZSBydWxlLgpBL0IvQUIgcmVwcm9kdWNlZCBpbiB0d28gaW5kZXBlbmRl
bnQgcnVuczsgdGhlIHNhbWUtY29uZmlnIHBvc2l0aXZlIGNvbnRyb2wgbWF0Y2hlZCBpbmRlcGVu
ZGVudGx5LgoKSW1wYWN0CkluY29ycmVjdCBmaWx0ZXJpbmcvY2xhc3NpZmljYXRpb24gc2VtYW50
aWNzOiBhIGNvbmp1bmN0aW9uIHdoZXJlIGVhY2ggaW5uZXIgY29uZGl0aW9uIGlzIHRydWUgaW4g
aXNvbGF0aW9uIGZhaWxzIHdoZW4gZXZhbHVhdGVkIGFmdGVyIGFuIGVhcmxpZXIgc2FtZS10eXBl
IGV4cHJlc3Npb24gd2l0aCBkaWZmZXJlbnQgcGFyc2VyIHNldHRpbmdzLiBEZXBlbmRpbmcgb24g
cG9saWN5IHRoaXMgY2FuIGNvbnRyaWJ1dGUgdG8gaW50ZW5kZWQgZHJvcC9hbGxvdyBydWxlcyBt
aXNjbGFzc2lmeWluZyB0cmFmZmljLiBUaGUgZmluYWwgcmVhZCBzdGlsbCBnb2VzIHRocm91Z2gg
c2tiX2NvcHlfYml0cygpLCBzbyBJIGFtIG5vdCBjbGFpbWluZyBPT0IsIFVBRiBvciBtZW1vcnkg
Y29ycnVwdGlvbiwgYW5kIG5vIHByaXZpbGVnZSBlc2NhbGF0aW9uIGlzIGRlbW9uc3RyYXRlZC4g
SW5zdGFsbGluZyB0aGUgdGVzdGVkIHJhdyBuZXRsaW5rIHJ1bGUgcmVxdWlyZXMgQ0FQX05FVF9B
RE1JTjsgb3JkaW5hcnkgaGlnaC1sZXZlbCBuZnQgc3ludGF4IHRlbmRzIHRvIGdlbmVyYXRlIGlk
ZW50aWNhbCBkZWZhdWx0IGZsYWdzL2hkcnNpemUgZm9yIHRoZSBzYW1lIHR5cGUsIHdoaWxlIHRo
ZSBrZXJuZWwgYWNjZXB0cyB0aGUgZGlmZmVyaW5nIGNvbmZpZ3VyYXRpb25zIHVzZWQgYWJvdmUu
CgpSZXByb2R1Y2VyIGF2YWlsYWJpbGl0eQpUaGUgY29tcGxldGUgYXJjaGl2ZSAobmZ0X2lubmVy
X2NhY2hlX3BvYy5jIHVzaW5nIGxpYm5mdG5sLCBuZnRfaW5uZXJfc2VuZGVyLmMsIGJhc2UgcnVs
ZSwgcmF3IGxvZ3MgYW5kIGhhc2hlcykgd2FzIHNlbnQgd2l0aCB0aGUgQ1ZFIHJlcXVlc3QgdG8g
Y3ZlQGtlcm5lbC5vcmcuIFRoZSBlc3NlbnRpYWwgcmVwcm9kdWN0aW9uIGlzOiBpbnN0YWxsIEEt
b25seS9CLW9ubHkvQUIgcnVsZXMgc2VwYXJhdGVseSB3aXRoIG5mdCBmbHVzaCBydWxlc2V0IGJl
dHdlZW4gY2FzZXMsIHNlbmQgdGhlIGNyYWZ0ZWQgcGFja2V0LCBhbmQgcmVhZCBuZnQgLWEgbGlz
dCBjaGFpbiBpcCBwb2NfaW5uZXIgb3V0LiBPYnNlcnZlZCBjb3VudGVycyBhcmUgMS8xLzAgcmVz
cGVjdGl2ZWx5LgoKQSBwb3NzaWJsZSBmaXggZGlyZWN0aW9uIGlzIHRvIHJldGFpbiBhbmQgY29t
cGFyZSB0aGUgcGFyc2UtYWZmZWN0aW5nIGNvbmZpZ3VyYXRpb24gaW4gdGhlIHBlci1DUFUgY29u
dGV4dCAob3IgZm9yY2UgcmVwYXJzaW5nIHdoZW4gaXQgZGlmZmVycyk7IHR1bl9jdHguZmxhZ3Mg
Y3VycmVudGx5IHJlY29yZHMgcGFyc2VkIHJlc3VsdCBmbGFncywgbm90IHRoZSBvcmlnaW5hbCBw
cml2LT5mbGFncywgc28gdGhhdCBkaXN0aW5jdGlvbiBuZWVkcyBjYXJlLgoKUHVibGljLXJlcG9y
dCBjaGVjayBhcyBvZiAyMDI2LTEyLTIwIGZvdW5kIG5vIG1hdGNoaW5nIHVwc3RyZWFtIHJlcG9y
dCBvciBmaXguIFJlbGF0ZWQgb2xkZXIgaXNzdWVzIENWRS0yMDI2LTQ2MjQ0IGFuZCBDVkUtMjAy
Ni02NDE1MCBhcmUgZGlzdGluY3QgYW5kIGZpeGVkIGluIDcuMy45LgoKRGlzY292ZXJ5IG5vdGU6
IGFuIExMTS1hc3Npc3RlZCBzb3VyY2UgcmV2aWV3IHN1Z2dlc3RlZCB0aGUgaW5jb21wbGV0ZSBj
YWNoZSBrZXk7IEkgdHJlYXRlZCBpdCBhcyBhbiB1bnRydXN0ZWQgaHlwb3RoZXNpcyBhbmQgY29u
ZmlybWVkIGl0IGluZGVwZW5kZW50bHkgd2l0aCBzb3VyY2UgYW5hbHlzaXMsIHJhdy1uZXRsaW5r
IHBvc2l0aXZlIGNvbnRyb2xzIGFuZCBkeW5hbWljIHRlc3RpbmcuCgpSZWdhcmRzLApMaXUgWXVt
aW5nCmxpdXl1bWluZzkxOEBvdXRsb29rLmNvbQ==
