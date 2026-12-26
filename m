Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798303809;
	b=E6H2ZJonvd4DJidr2LUZQ1703DL02tZmjMz8rGCXTgLUWlmf4S06qH10cQFOkycXH0at
	 isrFoP711ZwU2KV8u3Zf0j1r9mVZ7ljIY9CDXpn/fVb5s647hyedjdmPfbJQayhp9R9Da
	 pNyqc5B9da2mUyLFI+QPCeWpSECVln3GhtIEGpdMm8BhycI9QxNSvYcio86l/lzWiG09o
	 Oi76ccZVQ/AmKT5OwoFSQtfkdPkXiYouRXL/R2DujldILVmpAfiL/mJRDbMPYQAJxWpSX
	 cA6kRNpz3Acv3dZEujKYpp9QJqajLkEMpGTTFVn00BGXH9GWqDBj0H0+vOmPGHOoLOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303809;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4MwbQPMWKBoMN4vUHT4rC66hdigekZROk+vYW6hOnkI=;
	b=5ghoYavw8T62SzmGgQ0LoyY+V0eiQ1ve79HDKvVX1f3rUWGqLqyjHn9C2EizosrAaOxB
	 wsO9VEnq+LemMmLeLg+LX6YeEBLctAHxsmZrNfp1q8AX2QUuD4xY/H6iXXsBbz56NRY4w
	 +3Z6arV18XNL7mOVzieS5ckwIroINK6To613/dSk65kUT6j/1zc1kChpWCVfJhC6FDPpL
	 fv2y1jaXNJ1IWuCGVO0ZKp1p2+t8lDEioWlpb6b1idDqb0XhtM+/7AHpfCsVLoFhaCfSv
	 7FH6ECML9Jx78I6lqiVsC4mPwql83np5sj32zzDQnMvmaFWjJgJNQ2kULG5FV0eAT6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dzFDMpsr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.30
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011030.outbound.protection.outlook.com [52.103.43.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C204A606A31A;
	Sat, 26 Dec 2026 16:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C204A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dzFDMpsr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t3NMaXWY9xuH1Y9W+AKjbjc6mJFKTuw8igU9MpdFt073OhK3jn0B84xYQoMqigzo8xk/yha5fdpnepunwatroKlwUULZzki/B7hjbZ+B1epgJwhw6yZrk1UphpzrSPauHbzy1jxJpY6NXLX2f5Nl1FZqea+NY1vPLCr99TlzU5e9t/tqAishEeB5Pcbx2FKRJ3H20AcnapF0Cg//CMF8vjyF53BbC+oO+TGjM7kjzdqkHak6jmJR2RBU19UEiICvdetsmPqn6Hjd6o6H9ESHKeFlGFEscZzGknqrJf/rZ15uhyhm8FbExiq4Z2KhxrOVUELJalAkPkAY8y7SFOjhHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4MwbQPMWKBoMN4vUHT4rC66hdigekZROk+vYW6hOnkI=;
 b=kSRUcx2pi/21sBTMdPq4Je7VIJbGZkbnW75/vdX9iGFIbgNUuEBvGpxXg/mnhKMvIAnEu4lnJcmaZDNGjWD6tlbXqNo3ePF0+9PVGXx4gEXVR7Ya8qB4WFQHvTVSVXWUCoLLmLhCIwwNBo08eT5dVmeV4VQ69U6nyQqVLIGRI68TMOkaMHlXVflQzQqKbnkkJqDHv8QngARH9eRjoIxIXRW6P2aLv8xtzSq6pdxp51fre6V9K+SAogxHJWzC6XxIdpjVFX9H9T1BmaLz5dsL+UvrkhRGgxoZfdrOSQHHxdekjBtTx45d9G7MY03ky8AL3jYNjOX9Ox+1+9GzF27zow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4MwbQPMWKBoMN4vUHT4rC66hdigekZROk+vYW6hOnkI=;
 b=dzFDMpsrfjfgD/jX8JgBuXzy4Ul3Oiz+mKN1bGObVlL2YFryClYG/a1BrS2esNbBE4n+vMSVJlwHDrZg3H/KqQIDeHqjpi2q3B+78k8Ny5GVurJGBS3SdkrTvDgZTDYqk6Ju+5dF4WSYuL+4BLxTpYTWKA9r3+UI4kNRQ23pm++ArNefRbyQnvf4Ca4z1r20JJBg06I1HxhD8hlZzvtZHnU5hReH3BPEm46BW19ToiQ7r4R5kPfHeFJTBSVqPMkwQfj8rRNng5o0zWb3GlIfQCR+Rwtv4YrRKVKIKBPIfnCH8IYdvizVe6zEYJWvak3a61Eg8ZrnBDcjUUHllqBIYw==
Received: from TYTPR01MB11000.jpnprd01.prod.outlook.com (2603:1096:400:39c::9)
 by OS3PR01MB6806.jpnprd01.prod.outlook.com (2603:1096:604:115::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 16:50:01 +0000
Received: from TYTPR01MB11000.jpnprd01.prod.outlook.com
 ([fe80::fe39:4f49:5d91:808a]) by TYTPR01MB11000.jpnprd01.prod.outlook.com
 ([fe80::fe39:4f49:5d91:808a%6]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 16:50:01 +0000
Message-ID:
 <TYTPR01MB110001AC298F26BC119CBA274CA24A@TYTPR01MB11000.jpnprd01.prod.outlook.com>
Date: Sun, 27 Dec 2026 00:49:53 +0800
User-Agent: =?UTF-8?B?TW96aWxsYSBUaHVuZGVyYmlyZCDmtYvor5XniYg=?=
From: Xavier HSINYUAN <XavierHsinyuan@outlook.com>
Subject: Re: [RFC net-next v3 08/15] net: ipxlat: add IPv4/IPv6 header and
 transport translation
To: Ralf Lici <ralf@mandelbit.com>, netdev@vger.kernel.org,
 netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, coreteam@netfilter.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?=
 <toke@kernel.org>, Beniamino Galvani <bgalvani@redhat.com>,
 =?UTF-8?Q?Daniel_Gr=C3=B6ber?= <dxld@darkboxed.org>,
 Antonio Quartulli <antonio@mandelbit.com>, =?UTF-8?Q?David_H=C3=A4rdeman?=
 <david@hardeman.nu>, Alberto Leiva Popper <ydahhrk@gmail.com>,
 =?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>,
 ipv6@lists.monostack.org
References: <cover.1796635693.git.ralf@mandelbit.com>
 <646773470bc0fd32535e2f19df038daf8abb0d16.1796635693.git.ralf@mandelbit.com>
In-Reply-To: <646773470bc0fd32535e2f19df038daf8abb0d16.1796635693.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SL2P216CA0112.KORP216.PROD.OUTLOOK.COM (2603:1096:101::9)
 To TYTPR01MB11000.jpnprd01.prod.outlook.com (2603:1096:400:39c::9)
X-Microsoft-Original-Message-ID:
 <dcd953a9-0980-49b1-a2a2-9ca4f227dddc@outlook.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYTPR01MB11000:EE_|OS3PR01MB6806:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c39c045-dd99-4e1c-7646-08df63704838
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|25031999004|5072599009|6090799003|261223233016899003|41001999006|51005399006|24021099003|19110799012|25010399006|8060799015|4140399003|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NTd1TEpjeFRQZ2NpdFFmN0xnNUtXam5rcmpWOGpnVC90M2c0NGcva20yaEww?=
 =?utf-8?B?UU9CZXhXWTIrRXZNMERtS0lsdER4T25WT1FBTXBIR0xhZHMwVGFXNTR0QW9N?=
 =?utf-8?B?c2cwOWd5NEpLMTZ3ZjVWTDNNbDZ6eGF6Q2dubThGeVRCTjk0bnFpSjFwZGlM?=
 =?utf-8?B?TFhrMnhURGtrSDZ5R2RiN0pvVmw3OUFDYzZaRHNKcEZiTkU1TlVOTVdaazNq?=
 =?utf-8?B?ZkdpOEM3b1BXbkRoRm9ITEV4Q3JmQ1VQbXVONURvL05uNkFvV0c2bXBnVXFt?=
 =?utf-8?B?aFZqRTQ3MTkzM2ZESjdhdUxVNUdzQkVRNm55Y0hJbUttM2lKekIzVm53aTFr?=
 =?utf-8?B?eWhZMUhVSzZleVIyaTNGbEFkdmdQVmJFZHU0eUFGU3BiOVRLQUFRQWhZLzNm?=
 =?utf-8?B?ejhHUFREY25HMmNpaUpZMWNudy9MQUxia0E2WlNxaWNwY0FKWnJEU3dVUGU1?=
 =?utf-8?B?elpySWJsYnRMNWV4SlFibS9odm1nR3pRbWJWZCtvMG5CZng3RXRFU2hrNTN6?=
 =?utf-8?B?UGZqcnU4SnMyZ2lDZTh4RTlZWTdEOXowUnI2dWZxRXI4dDVQc1Z6eU5ZOU0r?=
 =?utf-8?B?TXkrS1ZwbG1GaVN5dUZKVE80YnBaUldIVlo5Zi9RdkZXR0dEQ0xrblJEbUdm?=
 =?utf-8?B?KzZZMlpPcVVqR1dzWVBnWEJyaEEzbWZWd0o5Si9pcXpaeFlySnM2L2ViV0Jy?=
 =?utf-8?B?a2liN2JIN2ljQzFUdFgyY1BYVG45S0tYdjFWQlRxaW9FbVBuMXFucDRnaita?=
 =?utf-8?B?cW9vUm1saUNWZE4vdU1nNUxxbHc4TTB3S1ZZOVEra0N0NFRpMWthRTVDQmJF?=
 =?utf-8?B?c0VUUzNhWkx6enVIVitBVXB0TEJWeExtUVBtQWFqUlp2ZFNGYStNbmdidDI4?=
 =?utf-8?B?MnB6bmNnbTB2SnUxcFJLWjZabmJ0RDJRY0czVGlMb1BlNUR6ZWNQM2xvMllo?=
 =?utf-8?B?andQRFAvNTVZTnNuYllPRUZvMTJ0ZTNibjQvbm1SMUIxbXdCcWxjWEptWUhL?=
 =?utf-8?B?YzFhZVdWakpJTkRtOEh1cjFYeXk3Q1VlVmpySW1JSEdaVWxxaDJGbkplQ0Qz?=
 =?utf-8?B?bG51T3hBZDJoQVZDK3c2OExhT0tiWG4vSUVqZk0wTUlZVUNMMHlDYjd4MDRx?=
 =?utf-8?B?V01hVWZnc2RVTnI5c0FjWTAxSGtUVlFQc2RGM0pXRlNiaENqVkxEWFoyckw2?=
 =?utf-8?B?Snc1clZIazhxc2JCYnpSdjVsSkc1MGcvNkhDVmEzNmpwUUpvdDNTalNqNkk0?=
 =?utf-8?B?QlA3NjFHaUZLekk1MndhS2JwV1dXTkp2OGdQdmo2Uk9FVHBXemlrbVR6RTUy?=
 =?utf-8?B?MWlubkZhTjgzcFZLZEpPcDZaMk1heFF4cHlERzQ0Qms2TTRKOCtxdStIbCsr?=
 =?utf-8?Q?yR4rnrPmyhCfSwtiO9Y0OOh83nOlP2A0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NkVyZXdjVTdIZlRia1VybFkyVWdQVjIxRDJaZ2UzRC9kS01FL3lGdkpBdjdN?=
 =?utf-8?B?SVFZREhyckdHSEwzSmQ1b0haZTJCMXlFZWYzanRSTnNJR0ttMTRwaDNUWDJw?=
 =?utf-8?B?YVQ0b3Bta1Y1YS9mMVNHN2c1VkFCQS9ZZUx1THg5QXRZcDJUa3ZzUng3cWli?=
 =?utf-8?B?cVZ5YnZaenQ4S0JVMStudTVILzZrQ0x2cjI2aWR6d0RKcVBhekNmUFhNSmZn?=
 =?utf-8?B?MWZNSlVZM1k2MHNYSzRiMVZBZFpCalpnTkhqTXh6MGVGS0k1aDdoL0JUQUVG?=
 =?utf-8?B?Z1dkV1g3ZTV5UGVyc1ZiMnZ1QnZ0VlhPTGptM0F5Qk5yUWV5Mi9QSE9BY1p1?=
 =?utf-8?B?MVZpMWJhVzBDR21jSUxOd3d1RnhJWGl6NmRsRFZyeDlzRVJzN3llanZ1dVV2?=
 =?utf-8?B?VHAyaHI1MUFlamhPTFhTcG5qZndkaCs0bDdMbkx1Z1JrNXFlM0tWT2YzS2Za?=
 =?utf-8?B?MzhvakEvdGZhSktwUXBzTGN5UVBKbllEZGw4TzhFeFpzZUJsODdjSDNIdnZa?=
 =?utf-8?B?QjdmWWNWWVRicHdPTzFHTFc1RmN6bUo1U0k2K1c2bndjTjhPaXlBclpkV3V4?=
 =?utf-8?B?ME1QVEZvWG9PN2tmZkJiMERqZkFLRHdicHNLdVM0MVhwVUtKa2xQVmttMEZR?=
 =?utf-8?B?cVhhYnp5TzlUUGtSczZ0eEkxak9GNE14cXZRczliQUZyTGMwbHhVeFZBOFJv?=
 =?utf-8?B?SzkwcjhiUStJUmEzTVcybCtoUTVFQkxyRk5lVFhoQmc4eU13MWpXcTg3b2kr?=
 =?utf-8?B?ZTZwM3RZTFhpNGJZVVluY3BNbnIzL1ZYOTJZVHZ1NXJyQndaMXYyMUpoQVRu?=
 =?utf-8?B?SWE2QkJXSmdhWmdVQnRyR3dYUC81NXlIQjBFZkpWZ2FiVHJVVXlFZ1RpZllQ?=
 =?utf-8?B?VzJobi9PWFpiUEtRZWRvWW5lL28yQ0VVdldMR2dpNTF6Syt6eVJ6RDJvVG5R?=
 =?utf-8?B?cEFPdTZHbUU5R0g0dy9Gb1VWcURiUjVhOE80R01qRjI4L0pJRXJJM3NIRFhB?=
 =?utf-8?B?M00rV0xyWk90QW5iQXd1dmRuTTByd2dkMjRscUV1QklTSkJvQllmOXpvMnVo?=
 =?utf-8?B?Z0pqWUVTb1p3QXF3L2dqaVg2MXVzQjc0VFZFbHpvUHdIQjUxUVRRZFFKRnJN?=
 =?utf-8?B?dHp6cGE1dy9JcC85emQ0eGhMZGFlYWxEVjB2WWtoTTdnOXpUSGk0RG1nYVBE?=
 =?utf-8?B?d2tOaE1lWXhQUFFhTXlXRlV3Z2JRc0VIZ0tjR1I2dmt0L2UzYzI0RmxvbVYw?=
 =?utf-8?B?T0pmWnpmUjBvM1gzdHNXK3NyRjRDT2IvNWJ4UisrQUJSaVk0SXA5Wk1vQmMr?=
 =?utf-8?B?cnYvMTVHMmdhdHIzRHJoaVk4TlU3Q24weE9zdDIwUDlxMlNPVkF6WFVjWFdm?=
 =?utf-8?B?dEJRbU9mZGxpTUF2cTFmc05qNUJvSUZVeFIxSUhrUDBIOGp4bjNHUGdMeEdP?=
 =?utf-8?B?aWJqSmlCU1AzZTBPdHBUazZjQ3lBbTVhK21qR1JQcCtiZDJzcjd6SW1aQjc4?=
 =?utf-8?B?Umgvc09MbUIrUlphaGhOTHBqb0lJQzhJWktxS295YldhQjdYN01ER01xenU1?=
 =?utf-8?B?cC81bzlFY1NpdFdWWlhLTXFKUHg4K05QaURCYXk1Y29uVEJCSklkbU1vZGlr?=
 =?utf-8?B?ZTlrbU43MjVRRUxJei95VEZ1R0ZvNTRDSC9FdENXNU51K096VmNsZ2gwVGhB?=
 =?utf-8?B?UFhOdDJkeWZSUk5QRW1xQWlSNjI4cVN5eUxUL2REWXVrKzNOSFZHV3ExRkNQ?=
 =?utf-8?B?MWc3V2NBMm9sVCt0TUhDdUgzU1lvL3R2TXNoVEVTeFdOY2pYQnA5NExjTjRj?=
 =?utf-8?B?cUkrMHpXbHpPaEZqcmFIby80RWp2M3I1Vnk0NVRnNExIV0NmZStUWlZIazBV?=
 =?utf-8?B?UzVhRmlXSzlIWjV1eWc0SUtQbHBEQmVhRzcyeGVyaEh3MjVJaXREVUFFK2hn?=
 =?utf-8?B?Qkd4TG5DQnlybENFWGNJbURSZG11bUpqTkxTbExmMUgzTSt1bmdwck1NdzdN?=
 =?utf-8?B?TW5YaTBIbW5RPT0=?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c39c045-dd99-4e1c-7646-08df63704838
X-MS-Exchange-CrossTenant-AuthSource: TYTPR01MB11000.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 16:50:01.1783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB6806

Hi Ralf,

Thanks for this series! I noticed a few issues, hoping these comments
don't put a damper on your holiday. :)

>+int ipxlat_46_translate(struct sk_buff *skb, struct ipxlat_pktinfo *pi)
>+{
>+	unsigned int l3_payload_len, min_l4_len, old_l3_len, new_l3_len;
>+	const struct iphdr outer4 = *ip_hdr(skb);
>+	bool has_frag, first_frag;
>+	u8 l4_proto4, l4_proto6;
>+	struct frag_hdr *fh6;
>+	struct ipv6hdr *iph6;
>+	int l3_delta, err;
>+
>+	/* snapshot the original IPv4 header fields before skb layout changes */
>+	l4_proto4 = pi->l4_proto;
>+	l4_proto6 = ipxlat_46_map_proto_to_nexthdr(l4_proto4);
>+	has_frag = ip_is_fragment(&outer4);
>+	first_frag = ipxlat_is_first_frag4(&outer4);
>+
>+	old_l3_len = pi->l3_hdr_len;
>+	new_l3_len = sizeof(struct ipv6hdr) +
>+		     (has_frag ? sizeof(struct frag_hdr) : 0);
>+	l3_delta = (int)new_l3_len - (int)old_l3_len;
>+
>+	/* reserve headroom and make the transport header writable */
>+	if (unlikely(skb_cow_head(skb, max_t(int, 0, l3_delta))))
>+		return -ENOMEM;
>+	if (first_frag) {
>+		min_l4_len = ipxlat_l4_min_len(l4_proto4);
>+		if (unlikely(skb_ensure_writable(skb, pi->l4_off + min_l4_len)))
>+			return -ENOMEM;
>+	}
>+
>+	/* replace outer L3 area: drop IPv4 hdr, reserve IPv6(+Frag) hdr */
>+	ipxlat_replace_l3(skb, old_l3_len, new_l3_len, new_l3_len);
>+	skb->protocol = htons(ETH_P_IPV6);

ipxlat_replace_l3() moves skb->data back, and then writing the IPv6
header will overwrite the old L2 header and possibly part of the XDP
metadata before it. However, skb->mac_header and skb_shinfo(skb)->meta_len
are left unchanged.

This could surprise callers that still rely on that stuff after
translation. For example, in IPv6 PRE_ROUTING, nft_payload_eval() uses
skb->mac_header for NFT_PAYLOAD_LL_HEADER, so an `ether saddr` expression
would read bytes from the IPv6 header instead of the original source
macaddr.

Since ipxlat seems to focus on the network and transport layers rather
than the L2 (and XDP), could we unset the skb's L2 and XDP metadata here?
This would help expose callers that still depend on the original L2
headers or metadata, without requiring the translation engine to preserve
or update all this stuff during translation. Would this be a reasonable
approach?

[...]

>+int ipxlat_64_translate(struct net *net, struct sk_buff *skb,
>+			struct ipxlat_pktinfo *pi)
>+{
>+	unsigned int min_l4_len, old_l3_len, new_l3_len, tot_len4;
>+	const struct ipv6hdr outer6 = *ipv6_hdr(skb);
>+	struct frag_hdr *frag6 = NULL;
>+	struct frag_hdr frag_copy;
>+	u8 l4_proto4, l4_proto6;
>+	struct iphdr *iph4;
>+	int l3_delta, err;
>+	__be16 frag_off;
>+	bool first_frag;
>+
>+	/* snapshot original outer IPv6 fields before L3 rewrite */
>+	l4_proto6 = pi->l4_proto;
>+	l4_proto4 = ipxlat_64_map_nexthdr_to_proto(l4_proto6);
>+	if (unlikely(pi->fragh_off)) {
>+		frag_copy = *(struct frag_hdr *)(skb->data + pi->fragh_off);
>+		frag6 = &frag_copy;
>+	}
>+	first_frag = ipxlat_is_first_frag6(frag6);
>+
>+	old_l3_len = pi->l3_hdr_len;
>+	new_l3_len = sizeof(struct iphdr);
>+	l3_delta = (int)new_l3_len - (int)old_l3_len;
>+
>+	/* reserve headroom and make the transport header writable */
>+	if (unlikely(skb_cow_head(skb, max_t(int, 0, l3_delta))))
>+		return -ENOMEM;
>+	if (first_frag) {
>+		min_l4_len = ipxlat_l4_min_len(l4_proto4);
>+		if (unlikely(skb_ensure_writable(skb, pi->l4_off + min_l4_len)))
>+			return -ENOMEM;
>+	}
>+
>+	/* replace outer IPv6 header with IPv4 in-place */
>+	ipxlat_replace_l3(skb, old_l3_len, new_l3_len, new_l3_len);
>+	skb->protocol = htons(ETH_P_IP);

For 6->4, a large IPv6 exthdr chain after defragmentation can grow
headroom enough to overflow the skb->{network,transport}_header
in ipxlat_replace_l3().

How about also checking whether the new skb header offsets would be
truncated and rejecting the translation if so? That would catch this
before the skb is reinjected into the IPv4 stack.

Separately, for ethernet packets, h_proto is still 0x86dd after 6->4
translation, so issues mentioned for ipxlat_46_translate() should still
apply here too.

>+	/* parsed offsets include the old L3 length, which the delta replaces */
>+	ipxlat_pktinfo_rebase_offsets(pi, l3_delta);
>+	DEBUG_NET_WARN_ON_ONCE(!ipxlat_pktinfo_offsets_valid(pi));
>+
>+	pi->l3_hdr_len = sizeof(struct iphdr);
>+	pi->fragh_off = 0;
>+	pi->l4_proto = l4_proto4;
>+
>+	/* build outer IPv4 base hdr from translated IPv6 fields */
>+	iph4 = ip_hdr(skb);
>+	frag_off = ipxlat_64_build_frag_off(skb, pi, frag6);
>+	tot_len4 = skb->len - skb_network_offset(skb);
>+	ipxlat_64_build_l3_hdr(net, iph4, &outer6, tot_len4, frag_off,
>+			       l4_proto4, pi->saddr4, pi->daddr4,
>+			       outer6.hop_limit, frag6,
>+			       max_t(u16, 1, skb_shinfo(skb)->gso_segs));

For skbs with SKB_GSO_DODGY set, skb_shinfo(skb)->gso_segs can still be
zero here (for example, on skbs received from virtio-net). In that case,
only a single IPv4 ID is reserved when DF is unset, even though TCP or
UDP-L4 GSO needs one IPv4 ID per segment. As a result, different packets
may end up with the same IPv4 ID, which may confuse the receiver's
reassembler if they get fragmented after translation.

How about computing the segment count before reserving the IDs for
SKB_GSO_DODGY & ~SKB_GSO_UDP? Legacy UFO still needs only one IPv4 ID
since all its fragments belong to the same UDP datagram.

Best regards,
Xavier
