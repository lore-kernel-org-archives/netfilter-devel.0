Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798882563;
	b=m23bDMZRy/F3TfWbZbQ8std52BhmFJHneaPH5uqy3jXx0dbaJeG4xpwE4XVqfZB6HtUc
	 4NY+FqOiJenENcpy+is+cKaHeUXhxE9xXli6+ToVI6wcfxUnrsjYgRX561GgL8bR5lFIm
	 77uX1Q8+ZeedmcvDb+eV9x8eNvEW9nOPZ/SkvNOiMEjwHnzAmp3bs7V7oAv1tsDRSYIcW
	 9QwNqpBGP/YgHR/54u9cSr+/Gr8FoiukJ4cCfEW6xlwGrm9asRg1nOeJb2HO9gt8T3CqD
	 sMkOwfMLT2O4DGIUALKCs/ZyuMyyMpCe8joG2en/Y/rp5Pu3OBBJGDeV/YduE9RShmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882563;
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
	bh=C79bP/eKbOmwVKJXAzV4AaAW12XWRAx5nULneIRkhxk=;
	b=HRa4LRN2WvpuFF65SCVMNc2W/wCXZzHIt+haC8A+OcvRsbxc7EOntfxueakgNV+jrugi
	 h2pXTYCQWHNlo55q/I621qsXAuFClBWwwmf4MbZ77u+77imd697MN4Fa/8tLASpzjqxPw
	 PcubnihjMeDdd1CH+KUWfulZ9dRwUoC+22ajvsP6PHCvUckYku1WqBFmDxPY0le31vR1Z
	 PWs0hf8mAXd/50rkMw0wuwmQ9HaGO/M12H86vaqlpNwkGsjhfq8r1v+LQLU4MlNZHOCJu
	 2FLqBP2puS0YeUmIP8NMb8c5TsYvI/rMFGyK3/AAvGBNW33vBulCktloub4FdmMSr3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=p5cpZz0z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.43
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012043.outbound.protection.outlook.com [52.103.32.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79812606A692;
	Sat,  2 Jan 2027 09:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79812606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=p5cpZz0z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iwtI4on6GmbPekImUm85LlWIIPMYBXP3LlxfqxYzwo/E43xtH0NUGx1bRtqzeN/BkMmxbxBDEciMhsjSPMFaZlklA1TF0q7xGSolMD+PIXXONsZBn4HJr75EHFgNch2FibRMB1VDDyMghL9xkfKQmyUnoZ87xFFzFDM/AsAgh6rRxW191Ij0vNWGmiwBe2FAdVu6ygMR45FPMITJtkfya/LA/wjR5C/ZyyFGtKX9nH6YD436nYcZHi0H43gnBB2XWgtr5cLy9vfQg6ZRs7R3t3CZ1zWUSh++YwQHUuB5oDjpM/9iFpg6PA8ur4SfbAVs+ytyHYcIJC5eA/qNeRpDLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C79bP/eKbOmwVKJXAzV4AaAW12XWRAx5nULneIRkhxk=;
 b=YAD1t0IgUcd3DzIedh91LgY7i1EYyp8EkcVVTSPZNZYZnkAXALLDNBaFpcXJQjNdOmuX1Zaq1z0CwnbjMgsDzyZuRytjH4I0fG6UKD3TfgHxMCs+FkKI+eJS+UpEQ+gM5vRMufSrOZFt+wUdd9ybbevKEoFLCeF7CnN2/T+i7WnPZCIh4X4wbjvOR61zVyBQNtnEioZypygpyQT7ghBR3Ewl3/vRyIU37FyO+W33bXy/sKXaYwlIqLJ7xBexnustRwzGu7fpNx9hv039fL9yilxYbZfC1RGNaVMnKscASmulDFUvexVcUQAMlvl7MAY0gYvtI1MFupADJ3wXKKT7Og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C79bP/eKbOmwVKJXAzV4AaAW12XWRAx5nULneIRkhxk=;
 b=p5cpZz0zd0udHSNk2avPNTQXnAIKp+dyVnujLJ0MF7BpxN60EaWNNlRdHSLVwZJ6GCDUxfW1qkwzsTiASLpxhqqdMKdnNecvdVDfhNnHXhcnXpKvyoBXibvl/kExNkfwamSFdtDCIZMm6sU/YOq8rHAkrvr1nt9IzZWECQ5tpUWYe0rIber0qBoDO4RGeDUvN4ByIIgAARh40hjEOlhDnXDi80Vuop69TYyBWcGdVVlsFtMqk0u+lqyGy+uoonqnhXiCiUNP7wbmt7nbVWa09rRD7p4WH63g3i7wR4ICpwvtKZ615LcgXNQyKZUQwicgdhL0/kThOerKmiyJZJi3SA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DB8P194MB0533.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 09:35:59 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 09:35:59 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: zhuorao yang <alex000young@gmail.com>, Willem de Bruijn
	<willemb@google.com>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron
	<echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>, Henry Martin
	<bsdhenrymartin@gmail.com>, "dsahern@kernel.org" <dsahern@kernel.org>,
	"idosch@nvidia.com" <idosch@nvidia.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"dev@openvswitch.org" <dev@openvswitch.org>
Subject: Re: [PATCH net v3] net: ipv4: reject invalid fragment ranges
Thread-Topic: [PATCH net v3] net: ipv4: reject invalid fragment ranges
Thread-Index: AQHdmpysSsZndUsNgUyafRyusQ/wuw==
Date: Sat, 2 Jan 2027 09:35:59 +0000
Message-ID:
 <DU4P194MB29713C33A65622607927803EA72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
In-Reply-To: <0f3c6a488ce748599cf2724ac1d3d3e7@kernelpatch.local>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DB8P194MB0533:EE_
x-ms-publictraffictype: Email
client-request-id: 2e409343-2a71-4f6c-bbeb-279e8c3da692
request-id: 233417c8-6a11-41d8-6192-08df68b3cf2b
x-ms-office365-filtering-correlation-id: 233417c8-6a11-41d8-6192-08df68b3cf2b
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|12121999013|261223233016899003|31061999003|8062599012|38102599003|8060799015|55001999006|24021099003|19110799012|24121999003|37011999003|15080799012|41001999006|51005399006|4140399003|25031999004|25010399006|440099028|3412199025|4302099013|10035399007|102099032|1602099012|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?bitWMldSb3BhWnRkWkZmTWRwek9EK3lZcWU0T3VERjlWdC8zczI5YTNTSzFt?=
 =?utf-8?B?WC9BZXF4Z3FKOFo3d2RnNE1wRXB5L2pCek1VUjh1cTVEMlF4bmJWZ2J3Qnl0?=
 =?utf-8?B?Tk44VFNjTlJScFI0b0piRjBIS09hbTVnaEV2R2JKbERDU0VZSFZUQzh5bkpN?=
 =?utf-8?B?cVJuUXNqYTNXSEFCWjNIb09NdktrL1B4ZHhVdTBlN0pKRG4wTkVKWkwzZmNO?=
 =?utf-8?B?Wk1BOXRKbk95OGdIMWhEc0xNbXl5bW5mNCtPMHJIcGNyVTRRbHJPNkdYcUZX?=
 =?utf-8?B?ZDY3ZEJMV0hIOXdscFRDQ1RGb1ZBaGRGS0RSWEczYkxiWTROdFYzZEtpVTlJ?=
 =?utf-8?B?NjBLQ0UyRnRxUG5ZZ1JjUHd0YXlFUnhsbHFaQ2ZTakswWEtOcUJYRmRTNHVn?=
 =?utf-8?B?akNnMExoTkdnL2hRR3ZrekZlcC9oQ3N3YVdwY2NDUmdoWCs1WWcrQ3V5R1Nz?=
 =?utf-8?B?WDYrcFYxL2s2ZkY1dWNsTFF1ellhWnlIUHd2dTRjWkJFdzJSZVNTeTJYV3U0?=
 =?utf-8?B?OXFRR3BEMlRjVTZxaEQrMGtSdmNPWGhyTlFSWXU0WW5UNXA4cmdlTUFEU1Fs?=
 =?utf-8?B?T0srVXFtbzcwWVhCbWRmQXlaRFJsMGUzTHVWcWkyTXdlVXhkN0g5Wk14Smw5?=
 =?utf-8?B?VThGc3Z0TC9qaGRJRVVqMElOaXRpb0JzU2FMeGVFQXJFbjZrTGJPVDRaWld1?=
 =?utf-8?B?K2FyQVRTQUtKTzh4T3ZjNHVjeVpXY0RYczdEcEtEZUVEbmdONmpVNDBmdUNs?=
 =?utf-8?B?aFBtWm1qaFJPSFJROVJ4amNObGVMT0hyUVBzbUdOTmNGenUzMVYxS0ZrTyt3?=
 =?utf-8?B?d3NhN0N1YmVUTnZjVFcyeUZTN2cwcnprWFBnSm4zY1BlQ2YyWVUrbHp5ZVVV?=
 =?utf-8?B?TVJON01FQjViY242Y1QzSDg5UG5vQk41UmR4WkgrNVAwL1RmUWxmam96NkQ3?=
 =?utf-8?B?ZGZpU0NmR3FZaEFFL0NlRS9nSmtEdzY4RkNJTGNvN3VmYzdYSGR5ZlZ3Y2Nl?=
 =?utf-8?B?QjNiU2dBSkJvbDhBc3VQSytnbHQrV09wNXNmMTc4cytUN2tnTWl5clRFZVhV?=
 =?utf-8?B?U0l6WVRJYWtBLzNRV3h2SkxFdXpmeHFUenkrNm1WUVZTSi9id1VhRWRZbVBm?=
 =?utf-8?B?T1RYVkxwbXoxN1FWbXJmbVFzZnBDTXdjU1JPWVFBeGtCaHhWS3BXWXEyZlZF?=
 =?utf-8?B?RXI0QXVzaEdvZUVQUnhpbXVLZHdXbzhsSDFUcjRZUzNGR0hmYnQ3c3JyRlZ0?=
 =?utf-8?B?eUcxbnRMdlpXMHRrRExNZDJaMmxpNFQxcGc2aGFZL1dsekZqWWMvajdDOEZy?=
 =?utf-8?B?RnVYWjBoUDRVaTF5OHhrRlh2RUFiRFp6eGh3M0xHek9vZkVvbVpGWjNFTmpY?=
 =?utf-8?B?MDJ2VVhuOEVOczF3Z2xkQm5CMUJNQitFV3R2aFVUVWtCK2JMdjJDdnkzdlVW?=
 =?utf-8?B?WGU1U0tNeCsyNDU1MzVtTGFqcysxWWV0ekJkSG53NW1qVkxGenBLNllJSi9n?=
 =?utf-8?B?R3phajMxZlVrMFBtOVRsbElxVTBuTGhQOTRUVExweHRIcEJ1bmV5WDFTT3o4?=
 =?utf-8?B?bTVFdk91Z2RwUWxnaUlyOUdwaVhnSXd4VGVlaFRucm92TVlKNnZ4U0paWG93?=
 =?utf-8?Q?T4JrT3eIX1EPwFM+3HFM7EaS/P28cRghqxrcNyY0hKyU=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z1krUHMxb3pnVDVwR3RYZ2VkaFc4STdZa1BQYlFscDUvczFtTmJSVU9NVnl6?=
 =?utf-8?B?RUNOaDNFcDNkVDRqSkhXSEUzYXVoelo2ZFptNmNGalhIMlZzK0RUVUFBdkNv?=
 =?utf-8?B?T2tNdzRNbHpWekFwYjl5dmJpL1hROWZXMXBUc2RRbDBvUTdsOW85UG5kbWk1?=
 =?utf-8?B?L0JFQjJvUGhZTWdKZHdqbDhTSWhDS29jU1NCU1dkYTkzWGxUZ0pQMGN4VXdO?=
 =?utf-8?B?bFFIWmx3QU5UbEtQTzdFaUZQTjlzTnFJRUNvVTRZWmVDSE1qSjN0ZjYwQzhT?=
 =?utf-8?B?ZjdNV0ErZ20vc20xZngwdjhvU2psaHc0MjUzSVpLdk8wSVFUTnhHNzlOZWNv?=
 =?utf-8?B?MEhZUVA1UkFKSWlXcEN0bEdMMVo1YUVMT0pUeldmdVFWcnRVai94cFBNaCtQ?=
 =?utf-8?B?SjdXanhwMVF3TEllUWlkZDBPVTB1KzB3QlIxTnlpdlRSQndIeXArSjE5UGlD?=
 =?utf-8?B?SFlVM1dDZHB2SXJid0I1R3FDbWgvNjFsOG81SThnNGNEeTFwcGdZa2lQYlg3?=
 =?utf-8?B?UEMyMklxbmh6OGFaOXZlY2k1cWRYTFBCbERUZ2hhWENkWnBhZk9HNnFZYjdo?=
 =?utf-8?B?bTc5RkVnNndZR3cvNEZ2LzNWNGw3MjVCWG4wdHpma0J3aDRYRk9kN2dxN2RE?=
 =?utf-8?B?UXVwRitDWGphL1hxM0V0NklJeHVzV0RsaHl5U0h4c2s1dTdDUmh1TUNoYlFi?=
 =?utf-8?B?dGVRYkJMaXU1NGlSd1VINlNIaWtwbEVwUXg4NkVlaHo5RTdJdmVLMmtTS25L?=
 =?utf-8?B?Z3NaRGVnMHRRWnlMZzIvS1pMNTRVYWFrUjRSYjBRdGZNNDQvOTkrb3dQOFhi?=
 =?utf-8?B?dnZmbzZFYlNEaldQMmdsbVBqdHUyOHppR2k1aFo2L2RVMUdxd0tGT2NoNDZL?=
 =?utf-8?B?eGFaTXgrM09xdzV2Qm5LWXFFRXdWWWZ4M1VoTkdtdnhxVjZuUWdDem5DYWdR?=
 =?utf-8?B?MDF5NWI2aXFoUFBSMERSZ0VHclluQ1ZUb09iU09DeTYwbUpwTUhxTk1XbVEr?=
 =?utf-8?B?RUtYNW9lRTdDT1NpMHg4T0NMZUZHY2tpSVZuWjlXMExMTWFMMVZYNzNpbE5S?=
 =?utf-8?B?Mk5ZeldwMVV0VDlHZXd2cXBoUjF2Zm0yOUdUNzBEMGE5bERCUHVnKzlSOTZi?=
 =?utf-8?B?aStGc1dkZDhsNHRWQU4rQlNaSjVIUGREUWlHUXpmSlZDK3dxT3J0NHM5OGd3?=
 =?utf-8?B?dTdHb0JRUWpDdlB0NysyVVYzZjBSUVUyZmFSVzdmRzhQaTJaenJ5eERIZVdy?=
 =?utf-8?B?WjlEQXZ6Mm1VK2RyaW1VMFNUZU1UcHdmMWN3Z2xUWndkd01zdUtiNXZvTjh2?=
 =?utf-8?B?RWtDUVJkNVBJcUtoN3l2aEU5RHp4VE9zaWJqOEt5VllkOVNITXh1cGpjaURR?=
 =?utf-8?B?Y1BUZnZPVXl3NUpaVGsyZk9SWTFxWjJMcjJNdjBkYlRZSW1IOHY5RjNQUXdH?=
 =?utf-8?B?YTlQQkVua2xwdG5yQStxRnRCUGpmT1BRMkVNY0d2RTF5UjJiMXNZdTM5OUpG?=
 =?utf-8?B?T3EyUEJjMS92N2F0VE5tYWQ0U0dFWmlURmNBaHk4TDc1RkVCZjBabmFGNnp2?=
 =?utf-8?B?QnZZNkFBSUJxcy9UMEJxZDR0WFlWeGZTajVxTzFWSkcxRGFKMEF1WGpwZ0l6?=
 =?utf-8?B?NHZjZnMxcVAyU0RJTys4dG9oelpsbHI0QjNHUWZSM05saXdTby9kM1ppaVVq?=
 =?utf-8?B?QWpLVCtYVEVNRUVUY2I0Y0pLSlRHNzMzUEthWWNUV1FycXROOC9OaTZrUVhR?=
 =?utf-8?B?Ty9DRW5DNUhOK3c4dXp3MmlrNFVxelphMHhtNkxTekw0ampTUmExazRtTUVO?=
 =?utf-8?B?ODJoQ2w0N0NmdHVJQUN4M0dNeC9VakthZDlQYTN4YjJxUzB3TndOUzVvdlR0?=
 =?utf-8?Q?lRu4gR2ql9uPi?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0EFFC764437EEB4BB6D3F7B2C95FBCB2@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 233417c8-6a11-41d8-6192-08df68b3cf2b
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 09:35:59.3052
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P194MB0533

T24gVGh1LCAxMCBEZWMgMjAyNiAwODoyOTowOCArMDAwMCwgemh1b3JhbyB5YW5nIHdyb3RlOg0K
PiBIb3dldmVyLCBwc2tiX3RyaW1fcmNzdW0oKSBkb2VzIG5vdCBmYWlsIHdoZW4gYW4gc2tiIGhv
bGRzIGxlc3MgZGF0YQ0KPiB0aGFuIHRoZSBjbGFpbWVkIGZyYWdtZW50IHJhbmdlLCBzbyBhIHNo
b3J0IHNrYiBjYW4gc3RpbGwgYmUgcXVldWVkDQo+IHdoaWxlIGl0cyBtZXRhZGF0YSBkZXNjcmli
ZXMgYnl0ZXMgdGhhdCBhcmUgbm90IHByZXNlbnQuDQoNClRoaXMgY2FuIGFsc28gYmUgcmVhY2hl
ZCB0aHJvdWdoIE9wZW4gdlN3aXRjaCwgc28gYSBWTSBjYW4gY3Jhc2ggaXRzDQpob3N0LiBJIGhh
dmUgYWRkZWQgdGhlIG5ldGZpbHRlciBhbmQgT3BlbiB2U3dpdGNoIG1haW50YWluZXJzIHRvIENj
Lg0KDQpvdnNfY3RfZXhlY3V0ZSgpIHRyaW1zIHRoZSBwYWNrZXQgd2l0aCBuZl9jdF9za2JfbmV0
d29ya190cmltKCksIGJ1dA0Kbm90aGluZyB0aGVyZSByZWZ1c2VzIGEgcGFja2V0IHRoYXQgaXMg
c2hvcnRlciB0aGFuIGl0cyBwYXlsb2FkX2xlbi4NCmlwNl9yY3ZfY29yZSgpIGRvZXMgcmVmdXNl
IG9uZSwgc28gbm9ybWFsIElQdjYgcmVjZWl2ZSBpcyBub3QgYWZmZWN0ZWQuDQoNCkkgdGVzdGVk
IHRoaXMgaW4gUUVNVS4gVGhlIGtlcm5lbCB1bmRlciB0ZXN0IHdhcyB0aGUgaG9zdCwgcnVubmlu
ZyBPcGVuDQp2U3dpdGNoIHdpdGggYSBjdCgpIHJ1bGUgZm9yIElQdjYsIGFuZCB0aGUgZnJhZ21l
bnRzIHdlcmUgd3JpdHRlbiB0byBhDQpUQVAgcG9ydCwgd2hpY2ggaXMgd2hlcmUgdGhlIHBhY2tl
dHMgb2YgYSBWTSBlbnRlci4gVGhleSBhcmUgdGhlIHNob3J0DQpmcmFnbWVudHMgZnJvbSB0aGUg
Ym90J3MgcmV2aWV3IG9mIHYxLg0KDQpNYWlubGluZSA0MjgyY2E4OTMxYmIgd2l0aCBLQVNBTiwg
dGhyZWUgZnJhZ21lbnRzIGZvciBlYWNoIGRhdGFncmFtOg0KDQogICAgICAgICAgICAgICAgICAg
ICAgICAgIG91dC1vZi1ib3VuZHMgd3JpdGVzICAgIHBpbmcgLTYgLXMgMzAwMA0KICBtYWlubGlu
ZSAgICAgICAgICAgICAgICAzIG9mIDMgZGF0YWdyYW1zICAgICAgICB3b3Jrcw0KICBtYWlubGlu
ZSArIHRoaXMgdjMgICAgICAwIG9mIDMgICAgICAgICAgICAgICAgICB3b3Jrcw0KICBtYWlubGlu
ZSArIFsxXSAgICAgICAgICAwIG9mIDMgICAgICAgICAgICAgICAgICBubyByZXBseQ0KDQpTdG9j
ayBVYnVudHUgNy4wLjAtNTYsIDMwMDAgb3IgOTAwMCBkYXRhZ3JhbXMgZm9yIGVhY2ggcnVuOg0K
DQogIHNob3J0IGZyYWdtZW50cyAgICAgICAgIGhvc3QgY3Jhc2hlZCBpbiA1IG9mIDggcnVucw0K
ICBjb21wbGV0ZSBmcmFnbWVudHMgICAgICAwIG9mIDQgcnVucw0KDQpGb3VyIG9mIHRoZSBjcmFz
aGVzIHdlcmUgYW4gb29wcyB3aGVuIHRoZSBUQVAgZGV2aWNlIHdhcyBjbG9zZWQuIE9uZSB3YXMN
CiJLZXJuZWwgcGFuaWMgLSBub3Qgc3luY2luZzogRmF0YWwgZXhjZXB0aW9uIGluIGludGVycnVw
dCIsIGZyb20NCm92c19leGVjdXRlX2FjdGlvbnMoKS4gVGhlIGJhZCBhZGRyZXNzIHdhcyAweDNi
MDAwMDAwMDAwMDAwIGVhY2ggdGltZSwNCmFuZCAweDNiIGlzIHRoZSBieXRlIHRoYXQgbmZfY3Rf
ZnJhZzZfcmVhc20oKSB3cml0ZXMuDQoNCkkgZGlkIG5vdCBydW4gYSBjb21wbGV0ZSBWTSBvciBh
biBPVk4gb3IgT3BlblN0YWNrIHNldHVwLiBGcm9tIHJlYWRpbmcNCnRoZSBjb2RlLCBhY3RfY3Qg
aGFzIHRoZSBzYW1lIHByb2JsZW0sIGFuZCBzbyBkbyB0aGUgc3RhYmxlIHRyZWVzIGZyb20NCjUu
MTAgdG8gNy4zLg0KDQpbMV0gaXMgYW4gZWFybGllciBwYXRjaCBmb3IgdGhlIHNhbWUgYnVnLCBm
cm9tIEhlbnJ5IE1hcnRpbi4gSXQgYWxzbw0KY2hhbmdlcyBpcDZfZnJhZ19xdWV1ZSgpLCB3aGVy
ZSBza2ItPmRhdGEgaXMgYWxyZWFkeSBwYXN0IHRoZSBJUHY2DQpoZWFkZXIuIFRoZSBuZXcgbGVu
Z3RoIGNoZWNrIGlzIHRoZXJlZm9yZSBhbHdheXMgdHJ1ZSB0aGVyZSwgYW5kIGV2ZXJ5DQpmcmFn
bWVudCBpcyBkcm9wcGVkLiBUaGUga2VybmVsIHRlc3Qgcm9ib3QgcmVwb3J0ZWQgdGhhdCBmYWls
dXJlLiBZb3VyDQpwYXRjaCBkb2VzIG5vdCBoYXZlIHRoaXMgcHJvYmxlbS4NCg0KV2lsbCB5b3Ug
c2VuZCB0aGUgcmViYXNlZCB2NCB0aGF0IFdpbGxlbSBhc2tlZCBmb3I/IFdpdGggIm5ldGZpbHRl
cjoiIGluDQp0aGUgc3ViamVjdCBhbmQgdGhlIG5ldGZpbHRlciBsaXN0IGluIENjIGl0IHNob3Vs
ZCBmaW5kIHRoZSByaWdodCBwZW9wbGUuDQpJIGNhbiB0ZXN0IGl0IGFnYWluLiBJIGNhbiBhbHNv
IHNlbmQgbXkgdGVzdCBwcm9ncmFtIHRvIHRoZSBtYWludGFpbmVycw0Kb2ZmLWxpc3QuDQoNClRo
aXMgbWFpbCB3YXMgd3JpdHRlbiB3aXRoIHRoZSBoZWxwIG9mIGFuIEFJIGFzc2lzdGFudCAoQ2xh
dWRlKSwgd2hpY2gNCmFsc28gd3JvdGUgdGhlIHRlc3QgcHJvZ3JhbSBhbmQgcmFuIHRoZSB0ZXN0
cy4NCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnLzIwMjYxMTI4MTQ0NDM3LjgxOTczMC0x
LWJzZGhlbnJ5bWFydGluQGdtYWlsLmNvbS8NCg0KVGhhbmtzLA0KSmFtZXMNCg==
