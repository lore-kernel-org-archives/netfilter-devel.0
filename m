Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797764308;
	b=at1WhxvixaAYmbCQjk6GmZUhIyldVdb0n1JYwf9ejFPqJbmROsLCPqNmFCIHSS7lNFcT
	 ljrWzzktpwYkcpPafVznTccER46t04c77QcChXS6UDRq9Lqe7DHeMebv6qzVmm+EN+Q0h
	 emzAaF/664VYiN6d7QoRrPspSUO2nwvkKDDSF4W4OYUf+lrieA8jMm8kCox56FniT/JK7
	 Hv0AWsb5cy3c/mUUpz3Y1NT1mtYdTpkplftx2Pl2tMeSdDPKeFSE0HuS280d3fxjI7uF2
	 Wcclp1SV6KzStf2+cJzJQh1bMOLLhlrn/qBfbZIwbfXlcWWgM/nafMiDf/B4JA4vWYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764308;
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
	bh=gyIsgHbHAyJljcCI7c3mCN9uij+t322XGXYJ4hxAWOw=;
	b=iXoDowYalbf5tvt/1/tsmE7nYlWbmUrtOqosTgAcr3rvG+JEiK1CJbfFbXBd0BebGfPU
	 ki49xxqrWUbIErHxu2/LaYFlNtoZVXER+mzyYgU9dC0wjImbASpstDHSZlj6LWUJLAReL
	 6xVMH+lMBZNpduCKnYsgzUfgL7jt7fPFIYnJzh6mkJk/ca1U8acC7Ag3JzvAzgdl2TNjf
	 WygePE/etN8sScw2AoYZdi42bnMNe5htBrPZjsFD6U2oNF0JrMVxVXiMUBCPoi0no5qt/
	 554usayF9R/LLO7ZJX+2yu6UMxFpfm/grcYyZ04XdYHl+wyC8soOWblL9rTvTXuaZgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="Et7K/5hK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.10
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011010.outbound.protection.outlook.com [52.103.1.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ED0606A31A
	for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 10:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49ED0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Et7K/5hK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eLBSsDQ1tR4DUM1Z+qS985QmDuI335Vi+I4BG2Tfra2sO72GtiI/IhPjNwGvce0kPtjPNb2CtxKGFTflWAhgQYbu8a4fpFfK6NASnoKLxMIr6YDSQTZzN2Rs8QCMlyAbDYWa9fcUf86YdBGsuLzHjD3e/ZKjT7JyXCh/MtMgkxHE6tTSbxG6dw47beSsUD4Qa97D6C+/UlompxNEc5y05PdOIoC1EXPcAY28LILPFHcqQPfHw4O+h2gY5kmmzT+VRXMMvptwDIN0n80VHnokLV4QltPAqkI2+jM1U/oWMh7p9a/7WCZGFBgbJn/t6IO7hCR+lnQq841hIoHr+5DKjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gyIsgHbHAyJljcCI7c3mCN9uij+t322XGXYJ4hxAWOw=;
 b=Kt+LdehWxwK/5J2Kv4vB0mJEqczpuXBaaJ3cm/DAztE5ayDSoLvVL96E/PUyOtEzw3RMSCYERNx33hz0x2U354c9Cvi5byi+OKFymmqWxbDGIf9Mn/iQQWi91iSy1IwgvV/IWLdLbXILvVPH8wwTwp1SwOtbmUOf2xDvsrufwAcT2PGaILaWizG6odekbue8/fSTB/UnSkpTm5jAWNPn+puSk7xvED5tPSjVHfSTkqY2Z05XHWSACLUJq0yq6LDGBpJVMCQAy72ImJeAJjcB38iCnIcrmYXhwWhKe69II8hucSDsp8dURsUDyszSazin2elcpuZJFRROGkasoQ8g7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gyIsgHbHAyJljcCI7c3mCN9uij+t322XGXYJ4hxAWOw=;
 b=Et7K/5hK3L7AAzL5ZAVrZ4K/SviGBluQFf7VhaqeJjkx70mrAaYa6/QUaVuIgI6OaeDSP1BNBRM89olDi77AUTj0qFN2BPWbHWpGl0mdWTzAWR1urHWtU1V/aDCCchPifV0iegOmFDGVH6Rp9+x9H9SFQT8521hazvrPTx8A0OmVmRlxMzehG4CghPtUya1oKY04RGue7/+5MQriearlSfHZXChAuDS3lXJSn7RXryjt5zM2WggeXzfWtwxOdSrw4OPtXZFQAsmkSCYbmZWDufuiQ9cAxXGQSlPTYNu0/DTGtXM4UVXoVXyLFaILfMb485mncw4m+ZLYl5nrjlR11Q==
Received: from MW4PR20MB5398.namprd20.prod.outlook.com (2603:10b6:303:220::11)
 by SN4PR20MB994975.namprd20.prod.outlook.com (2603:10b6:806:503::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Sun, 20 Dec
 2026 10:58:26 +0000
Received: from MW4PR20MB5398.namprd20.prod.outlook.com
 ([fe80::eeb7:e6c4:7436:61ba]) by MW4PR20MB5398.namprd20.prod.outlook.com
 ([fe80::eeb7:e6c4:7436:61ba%6]) with mapi id 15.21.0755.006; Sun, 20 Dec 2026
 10:58:26 +0000
From: =?gb2312?B?wfUg0+3D+g==?= <liuyuming918@outlook.com>
To: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: [REPORT][UPDATE] nft_inner stale parse context: DROP-rule bypass
 demonstrated
Thread-Topic: [REPORT][UPDATE] nft_inner stale parse context: DROP-rule bypass
 demonstrated
Thread-Index: AQHdkHD6Q5CQiKx2NEOhzxsW+jOjBg==
Date: Sun, 20 Dec 2026 10:58:26 +0000
Message-ID:
 <MW4PR20MB539807932554E6DD17095B569D5A2@MW4PR20MB5398.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR20MB5398:EE_|SN4PR20MB994975:EE_
x-ms-office365-filtering-correlation-id: a4c1a043-a51e-45f8-7b1c-08df5e882c5a
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|21061999006|5062599005|41001999006|15080799012|19101099003|12121999013|25010399006|51005399006|31061999003|13031999006|8060799015|19110799012|8062599012|19061999003|440099028|3412199025|102099032|14041999003|40105399003;
x-microsoft-antispam-message-info:
 =?gb2312?B?TUVHNnl2eHBQdjhWN29vQmxzMEZ1RWNsL1F0S2ovc0RHWnZhZ1ZqVnVMaHJr?=
 =?gb2312?B?LzJERUU2N3pYZGFjVFgxc3pNY1ZHUm1rTUpMM08xTUt5aEJTRXRERERqTUhB?=
 =?gb2312?B?ZW9QaUNXWmNGTEpnbDZTejNQdTlpeW9YTERtWU0vRzRqS3dtYVZCL3I3UzF5?=
 =?gb2312?B?RHZNUnJsSVFkRkhET3ZMZmZWUWxKdXpaeURJblEvR0ZFVHliOEVHcE5ZREtC?=
 =?gb2312?B?cVRIbm5sTDVYN3lyVkcrT1FlOStWQlZzNHFMb2I5cEx0YzdvbTdmejg3TFRa?=
 =?gb2312?B?WDNka3oxbmhvN0tQVHU4bFhYaHJXTHNLU0Z6UURINlFHaTR3N0hkYitiR1V2?=
 =?gb2312?B?RTFLWkMycTZmcEVsRkdpSDZBRjltYWVDV1hpa0RGSm5ndG1yWVlEUG4xZE5k?=
 =?gb2312?B?eVp6N2NmaVphS3p4YU5obDhlUTRybGNIcVhRNDRyUGc2NzZySHlxRnRXamNB?=
 =?gb2312?B?N0dtd0E5Mk5EMWZVUWd4M3k3MkMvT0RQTzB1UythRE9CMU8vYTVHL3JDTGlN?=
 =?gb2312?B?WWpSVWFKbEVnTGVobExwRnNJRDBXNHA2b2VnWUR3N0JRTGpZdDVnWUJFWEh5?=
 =?gb2312?B?b2V0NkJab3RuaUMyOWhlaEpPSDdwYVpLenRyZlkwZk9Qd1ozb3ZsVG40eGR3?=
 =?gb2312?B?Vkg5TGpYQWZNa0pST2ZIclFESVpoV3dVQXVqR2R1Z3F6YmtCaFhIbmFCRDJT?=
 =?gb2312?B?WTlLdStWWStSMXNoek5kUXBvU3NEQnVNN0NoWHV6YXdLcnJEYjhzUXBzbFds?=
 =?gb2312?B?a0ZodFlsUnMrSllZTmhCblJHZUNTVzRiVVRvVDY1cmg4VW5GMkgwckRGelp0?=
 =?gb2312?B?KzBwREtGY3RnVDdiYjBudVY2aE5sWUJyTHBZd3ZIVU90bTJid2FFWHc5dHY2?=
 =?gb2312?B?QXBNeFY1UUNFY29wRDVYWHdvalBWZGhxcFBYTXVWbkZCNm9yaXdsbXNkNTla?=
 =?gb2312?B?L2RBV1h3YUpqTkNBemJwRUMrOENpNlpHZTJMcUNxSGNqQ3pRa0gyRURQNm5a?=
 =?gb2312?B?TkIzNkE3UmNoSlNObmd4TFZyT2Qvdy8xQ0JtRGxBaTdwS29vZk9UQXIwbGpk?=
 =?gb2312?B?MFdQOVNITEppSlBQZCtjUzhDdkJ3UC9kT3d1RFRkZ1FTTXFNY2tXN24rU3p3?=
 =?gb2312?B?VjI2M0dRREpQUHdIaDlnUlNXOHIvYkxxV25odWVFK0RkcHprVll3ajZYckxJ?=
 =?gb2312?B?WG51dVp0SHIvSWVUL0czNmNZUTZFTVpNaHdZZjhYNE1oZVNIamtmRm11SUtB?=
 =?gb2312?B?bTdqOTRXUDh6bjFlRWZXNnpDMkEzUWFIb1NYNTExbnZRYVgwbU8vZ05uczFs?=
 =?gb2312?B?SkxEK0ZEcy8xRldzT1dsY3lydytnd0srU0xrRWszUEx0WnR5RTFRRytWZm54?=
 =?gb2312?B?MW5PUFJYOGh4OWluQTJjNFpsS2lzVnRyWm1mempuaXRISWtlM3RTTzRubXAz?=
 =?gb2312?B?MElTSkRhMVhWcnhvai90Q3p1eWV4L2JYeVN3bE55Q1hNdmVqeUxkUmkxZ3JV?=
 =?gb2312?B?VjZteHF2cmNRZW5BaDQ2QVQ3eXdtWGRMT2RlTkZPYkVFc09MeVQ3dVdZU3lE?=
 =?gb2312?Q?cjoPxPdvCSY4JkwO/aP+rlHUb1T/JlTIZgIQT113BDzpSp?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?YjFnanZtaU53SkJlenZFN0E5N1o2VGhnRFk4TFBhakRjTTdweGZkNVVkem9C?=
 =?gb2312?B?RFlHcENsN1BnNk5GM25QVjFncFFPZ001VE94cEhJM29VYlNYeWFJd2x3Z1NY?=
 =?gb2312?B?SHNVd3ozdUNtczEyOGZRSjBZTnlvS3FuVzluQzduRi9yTGEwbnhwanJGUW1U?=
 =?gb2312?B?dXBkNGV4czd5OHdKblBPeTVTSzNoYS96ejJUWUtHREk2SndVcnU4M3M5MjRx?=
 =?gb2312?B?bTBoWFA3MEdFd3BOY1dQaFdNU3FUd2Z2NHlSaWVHN0daK3NxUkk4Nk5kd3Jo?=
 =?gb2312?B?T0hyVW1JWEpvV25aRytXalhCTGxlVTFvekhIZ2cyVWhFbEVhZkNrK3RCMjFi?=
 =?gb2312?B?REVEWElGaG9QRnArbnBOdUdETTdTaSt2K2FXYzNPYjJLd2p0UWtENTFNUkFY?=
 =?gb2312?B?U1dXbXRxM3p0NDdlNXlkME05NHZHaUg3S25GZ1ZpUGxJS1hSZlhLd0xROHE3?=
 =?gb2312?B?Mkd1WDlXbDd2aDhxeGN3bjNWT3hMQkt5bzFXZS80dFhKVVRQaFdya2dRQnM0?=
 =?gb2312?B?UlFBUyt4MzRoQm5SWmJ1ZG04Vm1WaG9mQmtFUXg2TjgxUkYyZ09pN3d0V0pY?=
 =?gb2312?B?cTFtcHE1NStvemFGdTRlRjd4TG1tb3dPUXJTSm1OOHBEa0ZMdDhPTzFaQnQw?=
 =?gb2312?B?aGJWaXVEbkpPM1V3SFU3RkJVbU1sdHY3dVVPcWdEWjN5VVBYcERzcDM2ejg1?=
 =?gb2312?B?M3ViVnpnR2paZnJmNVd5cUFCak1SRk0rd1dXWGRPV0cyMW9XYytPZlp5Qkxj?=
 =?gb2312?B?bStKL1JHTlYxVTRDWCtpSUo0eHY2bTQ2V2lZd0FoN2JhejRCSnJRYnNHZkI2?=
 =?gb2312?B?S0lLZTJ0Ym9PVU16Zi9WWUx2NnlPZWc5a25XNW9vRjJ0Y3ZuU1dtYW4yeDlp?=
 =?gb2312?B?UE1jejJwZWJSbzlmbnV0QnpJakN3UUlRNTFyNEV2bXdZMVVwT1FQaDA1SmQ1?=
 =?gb2312?B?bzFCckNRWWgvanVRQkY3bnlTU2F0KzhqWkxOaHd6QloySkUyaWl5cjBoc3Nq?=
 =?gb2312?B?S09jSEptOXY5VjRjZzZUTVcvYlVmTUdkVTRUMElhWlZNZGhzZTRGQ2I5TmNM?=
 =?gb2312?B?RlpBaVZSNXF5RWdXb2VJWWozNnlRWFU2Y1hRL2RjUzREaUp2SmZRZWFzdDhu?=
 =?gb2312?B?dzcrQVBVcm5vQTFXaTNhWlA4azdsVlYyUjhFNUZUR1VreEQ3SEN1Wk9nUVd2?=
 =?gb2312?B?WXRkV0M5d3lZWURuZy9MZW5rNHEvRldqTSswalo2TXl1UFVzZ0tqR1plNEtG?=
 =?gb2312?B?bFl6TWxWK1l6M1FYUFRQYjhhanZyaVdtaFZFeGFaYTNUMXhyUWxNL1NkTHFw?=
 =?gb2312?B?OU9iWHVCQ3VTN3lpR1NYdjBPb2o1d3c3V0FTRjlOR1FYbFJGWURDOGlVZ3h0?=
 =?gb2312?B?dCtCUUpXUzl3MFpCT0wxcWNoelVKWVFyU0FtV3pPcUpNWUtFY2dHMGFXWk9P?=
 =?gb2312?B?WldwNGVNKzVQNVNqZGJJYWR3anRMYWtaYWpLYWR5M3E0RlRacThFTUxrWFRs?=
 =?gb2312?B?TTRtU09oY0tQaHJVL01UYWt5T0wyQkwzbG1uMXJtNTBhZnlwcUhMRTlieDlo?=
 =?gb2312?B?R1ltalh6bncrcVFGMnFUTm1rbmRXTm0yRlZRdFBYaURrWTJxN08ybHZGZ1VU?=
 =?gb2312?B?MkMyZFozYUs2NUlzandPM3Jhck1jYWpmRkVkK29oSENYSURhOXV1cnlmczJP?=
 =?gb2312?B?bFhkL3dhR0ZaVVhLbGNKZUVYUTZGSC9Ba2taOUFYa3hjcytzVUdKbVRieE5i?=
 =?gb2312?B?SUdnYlJCRHRmWHZUTVFiTW5mTDZOSDBZb2psNDNxZy9UNks4ekJJbVQ2ZU9F?=
 =?gb2312?B?YXVIVlNqaEcrTUNQR2I2SjdGYlhkTnVjLzRVVDEzSXBlN3Vha1gxNUtHOTg4?=
 =?gb2312?B?MDNmeURxNHVuNEduOVU2dWpsNVVmRmxkdWJHYUI0dWJBWTBwU3dPYjQ2eUhr?=
 =?gb2312?B?MmlHQ1JqYzhnYnJsYjZxc2ZiRzRTamwxcktSZ2UrT011R2lVbnRWRnNXbzd0?=
 =?gb2312?B?SEUvdlJPczJ3PT0=?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a4c1a043-a51e-45f8-7b1c-08df5e882c5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 10:58:26.2395
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR20MB994975

SGVsbG8gbmV0ZmlsdGVyIG1haW50YWluZXJzLAoKRm9sbG93LXVwIHRvIG15IGVhcmxpZXIgcmVw
b3J0IHRvZGF5LCAiW1JFUE9SVF0gbmV0ZmlsdGVyOiBuZnRfaW5uZXI6IHN0YWxlIHBlci1DUFUg
cGFyc2UgY29udGV4dCBhY3Jvc3MgZGlmZmVyZW50IGZsYWdzL2hkcnNpemUiLiBJIGV4dGVuZGVk
IHRoZSBkeW5hbWljIFBvQyB0byB1c2UgYSByZWFsIGRyb3AgdmVyZGljdC4gVGhlIHN0YWxlIGNh
Y2hlIGNhbiBieXBhc3MgYW4gaW50ZW5kZWQgbmZ0YWJsZXMgRFJPUCBydWxlLCBub3QgbWVyZWx5
IHByb2R1Y2UgYSBjb3VudGVyIG1pc21hdGNoLgoKU2FtZSAxMjgtYnl0ZSBJUHY0L1VEUCBwYWNr
ZXQgYXMgYmVmb3JlOyBYPTExMjIzMzQ0IGF0IHdpcmUzNiwgWT1kZWFkYmVlZiBhdCB3aXJlNzAs
IGlubmVyIElQdjQgc2FkZHIgYXQgd2lyZTYyPTBhMDAwMDAxLiBSdWxlcyB3ZXJlIGFjY2VwdGVk
IHZpYSByYXcgTkZUQV9JTk5FUl9FWFBSIGF0dHJpYnV0ZXMgYW5kIGVuZGVkIHdpdGggY291bnRl
ciBkcm9wOgoKMS4gQUJEUk9QOiBBKHR5cGUgVlhMQU4sIGhkcnNpemU4LCBmbGFncyBIRFJTSVpF
fExMPTB4MywgcmVhZHMgbmV0d29yaysxMj09MTAuMC4wLjEpIGZvbGxvd2VkIGJ5IEIoc2FtZSB0
eXBlL2hkcnNpemUsIGZsYWdzIEhEUlNJWkV8VEg9MHg5LCByZWFkcyB0cmFuc3BvcnQrMD09MTEy
MjMzNDQpLCB0aGVuIGRyb3AuCiAgIC0gQS1vbmx5IGFuZCBCLW9ubHkgZWFjaCBtYXRjaCB0aGlz
IHBhY2tldCB3aGVuIGV2YWx1YXRlZCBmcmVzaGx5LgogICAtIFdpdGggQSBiZWZvcmUgQiwgQiBy
ZXVzZXMgQSdzIGlubmVyX3Rob2ZmPTcwIGFuZCByZWFkcyBZIGluc3RlYWQgb2YgWCwgc28gQidz
IGNtcCBicmVha3MgdGhlIHJ1bGUuCiAgIC0gT2JzZXJ2ZWQ6IHJ1bGUgY291bnRlciAwIHBhY2tl
dHMvMCBieXRlcywgc2VuZHRvIGRpZCBub3QgcmV0dXJuIEVQRVJNLCBVRFAgcmVjZWl2ZXIgb24g
bG9vcGJhY2s6NDc4OSBwcmludGVkIFJFQ0VJVkVEPTEwMCB3aXJlX2xlbj0xMjguIFRoZSBwYWNr
ZXQgc2hvdWxkIGhhdmUgYmVlbiBkcm9wcGVkIGJ1dCByZWFjaGVkIHVzZXIgc3BhY2UuCgoyLiBB
U0RST1AgcG9zaXRpdmUgY29udHJvbDogQSBmb2xsb3dlZCBieSBhIHNlY29uZCBleHByZXNzaW9u
IHdpdGggdGhlIHNhbWUgZmxhZ3MweDMvaGRyc2l6ZTggcmVhZGluZyBZIGF0IG9mZnNldDcwLCB0
aGVuIGRyb3AuCiAgIC0gT2JzZXJ2ZWQ6IGNvdW50ZXIgMSBwYWNrZXQvMTI4IGJ5dGVzLCBzZW5k
dG8gcmV0dXJuZWQgT3BlcmF0aW9uIG5vdCBwZXJtaXR0ZWQsIHJlY2VpdmVyIHByaW50ZWQgUkVD
RUlWRUQ9MC4gVGhpcyBjb25maXJtcyB0aGUgZHJvcCB2ZXJkaWN0IGFuZCByZWNlaXZlciBwYXRo
IHdvcmsgd2hlbiB0aGUgcGFyc2UgY29uZmlndXJhdGlvbnMgYWdyZWUuCgpUaHVzIGFuIGFkbWlu
aXN0cmF0b3IncyBtdWx0aS1jb25kaXRpb24gaW5uZXIgRFJPUCBydWxlIGNhbiBmYWlsIHRvIG1h
dGNoIGFuZCBhbGxvdyBhIGNyYWZ0ZWQgcGFja2V0IHRocm91Z2ggd2hlbiBhIHByaW9yIHNhbWUt
dHlwZSBpbm5lciBleHByZXNzaW9uIHVzZXMgZGlmZmVyZW50IGZsYWdzL2hkcnNpemUuIFRoZSBj
YWNoZSBrZXkgb21pc3Npb24gaXMgdGhlIHNhbWUgb25lIGRlc2NyaWJlZCBpbiBteSBmaXJzdCBt
ZXNzYWdlLiBQcmVyZXF1aXNpdGVzIHJlbWFpbiBDQVBfTkVUX0FETUlOL3JhdyBuZXRsaW5rIHRv
IGluc3RhbGwgdGhvc2UgZGlmZmVyaW5nIGlubmVyIGNvbmZpZ3VyYXRpb25zLCBhbmQgdGhlIGZp
bmFsIHBheWxvYWQgcmVhZCBpcyBzdGlsbCBib3VuZGVkIGJ5IHNrYl9jb3B5X2JpdHM7IHRoaXMg
aXMgYSBmaWx0ZXJpbmctbG9naWMgYnlwYXNzLCBub3QgYSBtZW1vcnktY29ycnVwdGlvbiBjbGFp
bS4KClRoZSBmdWxsIHVwZGF0ZWQgYXJjaGl2ZSAoc291cmNlIGZvciBBQkRST1AvQVNEUk9QLCBV
RFAgcmVjZWl2ZXIsIGxvZ3MsIEVuZ2xpc2ggcmVwb3J0LCBTSEEyNTZTVU1TKSBoYXMgYmVlbiBz
ZW50IGFzIG5mdC1pbm5lci1zdGFsZS1jb250ZXh0LXN1Ym1pc3Npb24tdjIuemlwIHRvIGN2ZUBr
ZXJuZWwub3JnIHdpdGggdGhlIHN1cHBsZW1lbnRhcnkgQ1ZFIHJlcXVlc3QuIEkgY2FuIHNlbmQg
dGhlIHNvdXJjZSBhdHRhY2htZW50cyB0byB0aGUgbGlzdCBhcyB3ZWxsIGlmIHByZWZlcnJlZC4K
ClJlZ2FyZHMsCkxpdSBZdW1pbmcKbGl1eXVtaW5nOTE4QG91dGxvb2suY29t
