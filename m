Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=195.54.108.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383716;
	b=aQ3sdUzNA7UYdYp7Hb1ofUZ0IYgACxft03PFpu08/0h/iHfN2eGG2bVtjlzUfEOmnTPZ
	 FK9Y6uathPS0Z27O2C4UDzaBOaRrnbePdqmNKPMQJZAEef5ecC8gbl3m1RDX3Fyq9UzMG
	 CdECMt9y6qc7mYfiFRpRopUPFybKWgj5pAweE2uOsnsk4sF6VsduaKLzkufwnBZZ/+WvQ
	 JiAJWge8e9QXxIy0pIINMAF+zNFoDhhceIOVHXZT0PWunnRXYk0ZbMllPkL67EajdGTEl
	 xrt0CRXf1zUSgA2NWkr6AfR7zwdxr3S24RhINQtUbKLLeIE/w7vO1Y7uwzAWpOT2sbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383716;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-PHdr:IronPort-Data:IronPort-HdrOrdr:
	 X-Talos-CUID:X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:
	 X-URL-LookUp-ScanningError:X-IronPort-AV:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=BMiejB7HXQSQBZx0RvJockqXzo7+7EYcaoQvLfZiTp4=;
	b=xKhH2wQD3pHl3Leju6LUtVfdjQwYcuQ3EaxdMGlHx0fvMRGEq2Q72UDQI9ER8zr2WmDC
	 KE/7hLOK2N8lJDMBqt86qi7vfU7bysili5emypZFdJNt+JmGe7HcGzFprzhKUtJrteGfP
	 2FKpXfF71Y31CLm1TP0SwJ+hFbLtiA9CmGjfLa1xeiYfzor2yX2jMmZvFDEUvZgmLRxUa
	 P6VmVJ15BqYdRUAyGuyH8vj3g+fNFjiCLlF4yDKp1t5YzBFzS7Xu42Mzf/YEUn1K9DEQ6
	 6yvWOXFsPNhgvMCUs/a583+KxBvJqolREAUbysa/534N2EC/hO68KJ4T7oC3VkarpBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=telenor.se;
	spf=pass smtp.mailfrom=telenor.se;
	dkim=pass header.d=telenor.se header.i=@telenor.se header.a=rsa-sha256 header.s=TSEselector1 header.b="VF3/esOv";
	dkim=pass header.d=telenorgroup.onmicrosoft.com header.i=@telenorgroup.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-telenorgroup-onmicrosoft-com header.b=SSr+OkZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=195.54.108.94
Received: from tsemx.telenor.se (tsemx.telenor.se [195.54.108.94])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE03606A69E
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 11:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE03606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=telenor.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=telenor.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=telenor.se header.i=@telenor.se header.a=rsa-sha256 header.s=TSEselector1 header.b=VF3/esOv;
	dkim=pass (2048-bit key, unprotected) header.d=telenorgroup.onmicrosoft.com header.i=@telenorgroup.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-telenorgroup-onmicrosoft-com header.b=SSr+OkZM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=telenor.se; i=@telenor.se; q=dns/txt; s=TSEselector1;
  t=1796383714; x=1827919714;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=BMiejB7HXQSQBZx0RvJockqXzo7+7EYcaoQvLfZiTp4=;
  b=VF3/esOvbw3h9cFvHtiM6DXFohxpKALDbjHqYtVPX+qmlTHw/Safie1+
   7FNS9WpDwC86AauAWWwM9aEgVRbjSwDvJiXLgsJdOE1cYfYVS2cwNMqrH
   4EuxzfyfyYxZiSZQ1u18NLGbh850V/1w5otiLRJkA7EfGEDMgWVA/4SGn
   PynrVMWgPKnEnIM1rmveDrWYCm51RhCTN3tRSxnvzTcjpZl3loivCR3Wm
   jye1+IHzDu0Txi9w/XaN1RhYgs1ZwASrPtPyGpH19Pb3SHzimS7FoIcZ9
   9u/Wdqk6VCgs+lG28efAnUyfWklk7fbf4auLWB3yVfmfWs5qtq3OjnNx3
   w==;
X-CSE-ConnectionGUID: xWc5B0IRQh6jiHyix7m9eQ==
X-CSE-MsgGUID: sTD6RBkKT2ecs6SgRXhe1w==
X-IPAS-Result: =?us-ascii?q?A2EmAADfohJr/woAPgpaHAEBAQEBAQcBARIBAQQEAQFJg?=
 =?us-ascii?q?TMHAQELAYJAQgFIgWyIKYRMiVkDi2aQb4FVgSQDVw8BAQEBAQEBAQEIAT0UB?=
 =?us-ascii?q?AEBBIUBAo4mJzQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQEFAQEBAQEBBgQBA?=
 =?us-ascii?q?gKBHYYJDAY0DY5kLIEKAQEBAQIBQAEBNwEECwIBCA0EBAEBAS4gER0IAgQBD?=
 =?us-ascii?q?QUIgnuCJAQSAxAnFLhVeIE0GmeCDAEBBgQEgQHaLQ0LglIDBgkBC4E4AYFpg?=
 =?us-ascii?q?hWBQ4MAHwEBg2tUgSRUhEOBAQGBTYFXgTuBLz6CH0IEGIFGAoQUgjCCJoEMj?=
 =?us-ascii?q?mUBAYFIiVVSF2F4LAFVExcLBwWBJUMDKi8tI0sFLR2BIzsXER5YGwYFEiAqQ?=
 =?us-ascii?q?ENbgRKBA1uBKyZdAQIfJR8tFYF2AoJRgSNdAgFGQQ4HRVMJJT4FEkckIggSC?=
 =?us-ascii?q?QETGiwKgRo1PAkmPxUMWwwLGgUaRwgCCwIMcigREBMdHCQvBRcmPBsHgQwnH?=
 =?us-ascii?q?RsXDgIoBhUhC4ELGgUHNBshMT03FRkDBIE1lHWDTIENUIEyHaUWoQxxBwOEI?=
 =?us-ascii?q?4wljz+GMheEBI0UhjwtA5JvmQgjjWiEC5FgARiFDwIEAgQFAhEIgWiCFoQnU?=
 =?us-ascii?q?xmMdoE7DBaDYIUTyBd6AjsCBwIHDgMLk2oBAQ?=
IronPort-PHdr: A9a23:lse3WRZAKiM10ww+uOXAHOb/LTA0hN3EVzX9orIim/RLc6+5+I/lM
 lCZ7vJoxAaaFYnY6vcRje3QvuigXGEb+p+OvTgEd4AETB4Kj8ga3mlCSM6IAEH2NrjmOio9G
 skRWFps5XruN09TFY73bEHTpXvn6zkUF13/OAN5K/6zFJTVipGr2uS//ZrJJR5F11KA
IronPort-Data: A9a23:0i398a6WQFwbnM+xTl4njQxRtEXGchMFZxGqfqrLsTDasY5as4F+v
 mEaDT+HPPqPZjP3fIt1bYq1oR5XsZSHztdrHFBkqChhEysa+MHILOrCIxarNUt+DOWaER09v
 5tCAjXjBJttEiKD/EfF3pzJ9yQUOXSgH+KkYAL8EnkvA1IiEGF+2UoLd9cR2uZAmcK+Dx6Gp
 eT8qsjePE7N8zNvOwr40YrawP9UlKq04mJwUmAWP6gR4gaEzyVNVfrzGInoR5fGatgMdgKFb
 7ubpF2J1jux1wsgDNqjjoH6fiUiKpbOPRKDg2ZhQKOrhB5PvEQais7X49JHMS+7Ix3Q9zxA4
 I0lWa6YEG/FDYWV8AgpaCS0JgklVUFwFB0rFlDk2SCb5xWun3IBWJyCBmluVWET0r4f7W2ja
 ZX0gd3CB/yOr7ve/V61dgVjrtQcJ5TBZKIlg3E+zzD5HPc2HpWSTpyfsLe03B9o7ixPNcrlS
 ucpNWI0KgjbbltLPVweDPrSns/x3j+hKXsA7gvNzUY0yzG7IAhZyr/tMcaTddGHWcVc20yRo
 kra8mD0BBYAcseSodaA2iPw2rWexHKTtIQ6D4GUqMRAg36vnGEYE0MtWmGLofTglRvrMz5YA
 wlOksY0loAq9E2vZt/iW1uzqxaspBkcWsZfGeQ+wA6Iw6vQpQ2eAwAsSDNdZt0iqMIsADAny
 FKNt83mCCYps7CPT3+ZsLCOoluP1TM9dDdEO3VCFU1cu7EPvb0Os/4Gdf47eIbdszE/MWiYL
 +yixMTmu4gusA==
IronPort-HdrOrdr: A9a23:vKGXsaxnsPRJj6Hx2UMGKrPx9+gkLtp133Aq2lEZdPULSKOlfp
 GV8MjziyWYtN9IYgBcpTiBUJPwJE80hqQFnbX5Wo3SEDUO2VHYYb2KiLGN/9SOIVyGygcw79
 YCT0E6MqyLMbEYt7e03ODbKadZ/DDvysnB7o2+r0uFDzsaEJ2Ihz0JUDpzeXcGIDWucKBJcq
 Z0kfA3wAZIF05nDPiTNz0oTuLDr9rEmNbcZwIaBxko0Q+KjTm5wr/3GRqV034lIn1y6IZn1V
 KAvx3y562lvf3+4hjA11XL55ATtMr9xsBFDMmsjNFQDjn3kA6naKloRrXH5VkO0aGSwWdvtO
 OJjwYrPsx15X+UVmapoSH10w2l/Ccy52TkwVq4h2KmhcDiXjo1B+dImIocWBrE7EgLus16zc
 twriOknqsSKSmFsDX25tDOWR0vvFGzu2AenekaiGEaeZcCaZdKxLZvv399IdMlJmbX+YonGO
 5hAIX3//BNa26XaHjfoy1G3MGsZHIuBR2LK3Jy+PB9kgIm2UyR/XFog/D3rU1wsq7VjKM0vt
 gsB54Y0I2miPVmNZ6VSt1xGvdfQVa9Pi4keFjiX2gPUpt3Zk4l4qSHkInc6IyRCe015Yp3l5
 LbXFxCs2kuP0roFM2VxZVOtgvAWWOnQF3Wu4ljDrVCy8vBrYDQQGS+YUFrl9Hlr+QUA8XdVf
 r2MJVKA+X7JW+rHYpSxQXxV5RbNHFbCaQuy5wGckPLptiOJpzht+TdfvqWLL3xESw8Ume6Bn
 cYRjD8KMhJ80juUH7lhxraXW/rZyXEjNlNObmf+/JWxJkGN4VKvARQgVOl5tuTITkHqaAydF
 sWGsKRrkp6nxjDwY/l1RQdBvMGNDcn3FzJaQI5mTM3
X-Talos-CUID: 9a23:E6sQA2293PvBEIDhz3PNj7xfCv8uL1eF7U3pIxG6CEZ4Sa3KTA6dwfYx
X-Talos-MUID: 9a23:YkHiSwV9eOJU2LHq/CTQqG9YHsRL3/6jA1tTqpo8i8mJbDMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-URL-LookUp-ScanningError: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794870000"; 
   d="scan'208";a="9442919"
Received: from unknown (HELO TSEEX403.tse.local) ([10.62.0.10])
  by smtp-int.tse.local with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:28:25 +0100
Received: from TSEEX303.tse.local (10.62.0.250) by TSEEX403.tse.local
 (10.62.0.252) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:28:25 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (10.62.0.10) by
 TSEEX303.tse.local (10.62.0.250) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 12:28:24 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w62iIj5bgXA9czdtQNr0+Dh/oc/OJODOegqtN2eYh6diee0Du0vRnqkX6FW/Se6tUop1Vy3CvUTOu7GNPyFfRIP5VVzjN8DDLMaAh3b6H7XRTPpKcUmvdpwJzddiRwe4wdI512Hc69TgWEW4hzJzXkgogZAt1dLpDi3z4T2Nl2Cv9Ez8TIca1NRu7bY3+ovKvVOEISH3O96krGXhMafcHF8rvfiPqOobeKYN68CPhoIY9YPD4H/XERBygC0W2RDtB3YwogTRlNFUzk6/qgAEM866s+D6bkx1zLfSmoICkQuqz2hJfgg/xrodzV6/ZDE71qMJdTPtbfOSq0UU6Ukk8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BMiejB7HXQSQBZx0RvJockqXzo7+7EYcaoQvLfZiTp4=;
 b=kHqKpHnhGfAQnFKfGqCsYbAocbyTKEvTG1Jx8jp0dYmSl8zKDqNfaDWmoxPtxoeiIWgBqIQlPsET6bINJEZvTY6l2gPEwCKCb/I597jOUf/dmjM76h8h7gqp+2kmdxEIMoJoADJNJ9lsg8qdaiwryR4G9222Si5GC6tky7D/TnetxZwag+/endv3hb8XC/WkoSOU48iX95QOCxUSRfeb44lNKpol+r6sW06X7u1xfMk0o2GnIiSbgR4qAcLPQu4TStAgR3tpMRV/MVGqOzFAVioL9how9m9+Z6bJV8HTQ2oD8sn7p305HFNjTkzbUhmw28nEGoAVfl3Qcbmrm+tBQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=telenor.se; dmarc=pass action=none header.from=telenor.se;
 dkim=pass header.d=telenor.se; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=telenorgroup.onmicrosoft.com; s=selector1-telenorgroup-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BMiejB7HXQSQBZx0RvJockqXzo7+7EYcaoQvLfZiTp4=;
 b=SSr+OkZMV7CpYCqDrOG+eVsnPaPPaiM+O9nfQtemEPFNyGLgPRC/YhDJ0rMhvNuRn5JDurlam7a0LEP4trb+06vUsMboOXE8qFpWbsDDLOhs6yitEgJzbeQvpjTgGVQusUiESlXKKgdrK+TNcyrvQTLqxyR3ivnSDRZ9dIRxePm2uNVtmtknlrUxRRere0kI9/zwT00Pmx4CkWUPxiIvfIy7liKVCn2zNDwQjsA5+dXUVznsnyEhZShAqlokIh4uzweNHwrl4/vuCvlm9mN+C/X+bpNrPKdRajW3T0cef89ptTZJEsB9UqqgTXJZ2/LK+a8Ira6f/jeuUBIkFfUngw==
Received: from AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:712::10) by VI0PR10MB9517.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:800:308::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:28:22 +0000
Received: from AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::6f38:c47b:70ef:331c]) by AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::6f38:c47b:70ef:331c%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 11:28:22 +0000
From: "Geetha Bal Rohit (Telenor Sverige AB)" <rohit.geetha-bal@telenor.se>
To: Phil Sutter <phil@nwl.cc>, Rohit Geetha Bal <rohitgbal@gmail.com>
CC: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PATCH] trace: Fix incorrect ICMP code representation
Thread-Topic: [PATCH] trace: Fix incorrect ICMP code representation
Thread-Index: AQHdfRbXv7tqT5G36EudMAA0yMJwubdA1RyAgAv1aaA=
Date: Fri, 4 Dec 2026 11:28:22 +0000
Message-ID: <AMDPR10MB992174199F4356276E01F84062B74A2@AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM>
References: <20261125195405.2279-1-rohit.geetha-bal@telenor.se>
 <awibX916hTQGJi81@orbyte.nwl.cc>
In-Reply-To: <awibX916hTQGJi81@orbyte.nwl.cc>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels: MSIP_Label_f604d2c9-1577-460e-b668-57374a0216c3_Enabled=True;MSIP_Label_f604d2c9-1577-460e-b668-57374a0216c3_SiteId=1676489c-5c72-46b7-ba63-9ab90c4aad44;MSIP_Label_f604d2c9-1577-460e-b668-57374a0216c3_SetDate=2026-12-04T11:28:22.652Z;MSIP_Label_f604d2c9-1577-460e-b668-57374a0216c3_Name=Internal;MSIP_Label_f604d2c9-1577-460e-b668-57374a0216c3_ContentBits=1;MSIP_Label_f604d2c9-1577-460e-b668-57374a0216c3_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=telenor.se;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMDPR10MB992174:EE_|VI0PR10MB9517:EE_
x-ms-office365-filtering-correlation-id: e082a4b6-7b92-4711-1750-08df51f9b4a4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261022115727099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261021130227099003|261021123027099003|261021133027099003|261021135927099003|261009223027099003|261102123227099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|261028144727099003|18002099003|22082099003|4143699003|11063799006|4133799003|3023799007;
x-microsoft-antispam-message-info: AwxbSg227M/7AJ/WQpxYWfb9s+QHWAF3f86YfyyjXarzAPv0WjLOSFy15KUH7z0wwXJAe2u3h+xchSYl1nfcYF5G4DxRl5bFKBsnpaGaRIEZHwYy1uXWGMKbzH0WfEIIqbHIvKggOJ6hxzyB7/XhTDLHrwl+46+DptnTTXR4FyLuQt6s68dZ8T+AVsm0tPdkw9kKBs52F8orHRZzNnPQuf+2TEwLk8NyvrVOH4z5OzNYvUGagktk+a8GCs8ozfqZ7P/82+2v3GoKEcrqyBzKneKrc4K2XjZ6gQlZGSEU93EnsqRKEjI4c6KQO8uRaAGonoq6w5xrWwYd27tb/LgwjN4U9RsOXt6QL11SrIWtUVOdrR/h+/u8JQCPFZZTjjh8fIGTIaWNuc7al8P1XRdP8MFxR3aIpZTxflb1+bzJFtKWtje7OFAFNcPyNyRiypLrtqTB9xQh0e2LZkRWMbijOdbCXXw7Bv+MtBlFZ3PA96JF59tAREJIPyQDPCTiSs1WHi8OrcEurpU7HtGPQ3k9m+f1Jnsa7AgtAhw9y3rGaihH5gy81B1xC5Iep9+/I7sMwQRilpK17Rn/1N1nvtzVHljG3ST/rK4l8IDQ7iCJATq/3h84i/ijdJ/EwbcALlCCWD2LNtNyCz0ucTJH0tI5+Tu3Cua5wEmGh02ZtlQGnrU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261022115727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021133027099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006)(4133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?WeT5r9HaUoaKIta6qthyqUAcBwfq5IwxW/kQbwvpsa1ErLrwtLJtfY4h2S?=
 =?iso-8859-1?Q?EAiZfxjjrlCEh19aawJ/AnZOTk7qaga5aCecVGQurEEFicnI55TVwGpwa2?=
 =?iso-8859-1?Q?1aujsPGf9Nd0c4mNlBoojpVv4yBfaFfxSGg+kIb/Ukacggxb/txqpYitgM?=
 =?iso-8859-1?Q?VWZ97rIqoKOZ1tIQNY0VBfAdKcm7J1IzpiPLY/CR6gMFWpfjUVf+cvk7xf?=
 =?iso-8859-1?Q?txbiTucEW5YR9AmUwINFzMfeSnDCrUAKH4dMWrqY9ZgVzWr0ezaVusiGoG?=
 =?iso-8859-1?Q?gdOpqb1jfME4J4NG/Uqxkd7MEuXDl9v6yHSZG62lrFG9vXrXDKh+7R5moq?=
 =?iso-8859-1?Q?9OzqFM7/FjRO0KujqMWqUdBx+fwHgN0hAu1vOZJu9G1kqgaXRjjjBJvD94?=
 =?iso-8859-1?Q?/kYPD6NwGdV3RF0xOUJRGFkDTQ7/8/myq3CDlIq0wUq9U6chwu7Ge8cdCx?=
 =?iso-8859-1?Q?43h+Uk9uiPBLNaTY2jMcdqlKrYqpUnstpXBwaeJxh0GMlYjWygQBAytNjT?=
 =?iso-8859-1?Q?cNbP5NTbq6fBP7yNPba0kPHe595ib87Pt8Nzgw6Mc8diGiKRW8aupxiR9r?=
 =?iso-8859-1?Q?vbDsS+I3pWF342Z/N7SHVJoHtHDAFRE9tgtVMM03JaRRIVvD+BSQqOhTiX?=
 =?iso-8859-1?Q?fN9+khxAvc5KnwkGy27C1NkenOOvfiVAaW+Jd7XrEZZ9iI9aSgAvwOHXAI?=
 =?iso-8859-1?Q?IsI5+lZ79TzjKhyKKVZx+0z2icV/6e19/XLz4vaeZHyQLNABwCgz3fMlKZ?=
 =?iso-8859-1?Q?RU1yGzccDy8/Ppc3Z10okxs1vZRQ8MMibakh+EG0lQOqL29tDTqMY82Q7l?=
 =?iso-8859-1?Q?8ba5ElztsOwbQbUCmxEefTDXaS/O5Af3S5C1pHIOiSIsZpAFwacsDYMqHl?=
 =?iso-8859-1?Q?7i2oRPcl+8L8pwcRnTXqa+YooBYOabD6bTJOOD6EEr/KDymd7rUYAMbciW?=
 =?iso-8859-1?Q?IP4SzPVM1FuDQpLD1kXLLCLzVDZTieOpfkccdnyM+IDyikqk7qd79EoUn1?=
 =?iso-8859-1?Q?suo9N725EhAHXntKIY/KwwRXsRWZkPAnO201PMSUkr2zF2Zgx6/UaD98eO?=
 =?iso-8859-1?Q?K17z8GnSru1T5ejMeEF6XFL2ty9kR5NtKy1TSMKIunjfD4CaKC46plB6K4?=
 =?iso-8859-1?Q?Df4Oyu96YGoFSm4wKJQFi//5rYrBtU6JMaqn2vYBemciPgUcKl2uQS3Gin?=
 =?iso-8859-1?Q?UXItWvTu8cjI2F1d7TTe2zvOmrUqlgFVM07VbR/YGoBJUC6Pm/PowcCVnq?=
 =?iso-8859-1?Q?vGKUGMvhf1zhZRXBuUv5hLcl0yZFKujhQinsaxvH6I2rw4sb3DxXAg4ejn?=
 =?iso-8859-1?Q?ddrwMs2PxZt8eTK7ehrqJGrLMJkP6ftwqCbDPb+kJ8G2lY789DfCCca7h7?=
 =?iso-8859-1?Q?Jt23qcYwJnHSZrSdqGe0UBC4wa+OkFy9P5VOdN9HeKQ3DCCSnhyBTJvyTk?=
 =?iso-8859-1?Q?E87viPr91ypKGct6R1Fu9J4MKC47wliOK6Qw2M5M1e3mTAL+nNb0Ex/4g1?=
 =?iso-8859-1?Q?EIOcfggBdW7Om1Diw5GeSEeAFtInO3it2WniFRX2Lp50UX5wmA/Q91OhbZ?=
 =?iso-8859-1?Q?ctPCwl/T5GFAvtGqcfP9OCd0pvqDtVqMvzjzd+oL3vYSaJGhXDv511u7SE?=
 =?iso-8859-1?Q?ImnGZXPU2nwV+k+6w0YMOpoz907bJoGKJoH602lcrS1S1aXzsnujFUDBj1?=
 =?iso-8859-1?Q?zkdwMUofkrR08MDQvq9wlCAqT5bJr/aZ681Svtf8pPJmJ6EXxEYxOqvRpm?=
 =?iso-8859-1?Q?8Mcqa69XqavR/S9EfJkd6+2lD++hZ9oruvN36GItWxFENBV47nmlr9MCxI?=
 =?iso-8859-1?Q?7xmKpDql7w=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mbhOzrp/ez/KrwN2113q32befjxqFnaw/XSGwh7WhlgOcpXGhJkYqOw4PUytczmWonMWVHERavjAcO/QC2BtmxecA1oleF8dswyn58pqWTREhFvRq4iM1HOPLSUlXQa3SkONNZLVwZqMqEIpXs4CyCTmV6RAm0jdDBj/mNro6s6RglrRMAzMufRso9Ne832FGcqPT5yp24l+TWqIMvtySRxri6NVOYLFd13Hvwe15mfHFThQG+3AbsJDQB4weWVI1NE9jW72NhE42c4+06iAeLN9sLQdLMaPPvekIhfT9cUOEBdw2cpTEORD6IQ3Y9FJup9BV1eAraF31mwE3M6CjA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: QXINXkJB0QaAZgGhTKCdEaahLBPfxejPhMI7pQ1oLwuv8npfIvuk1Pw2WOi25nZ3vw06WO/fI+Oxy0XjaH9eEMla5yjldurjVAiSSuVWUPdV9mzymFTEfKzzJrYEFJK7aqVJpTzZM7e9hfnlEIZDbTiFmBBY7rRN8qSZIS6yUSy+RJcJrNpnQWagIQ4ivGW30YpzJ5reIwHFQTQG6XJ/Cdm9nkynqz1nPSKA2fA/lwaFazYF2VF0liudwhEd/JgJCwRt5d7swoiv9rD9PPLjcD7iKLVvHVMqXKm3dscG7MjOSKCyE9YzT3N0pPcvJ1PsMTiavQFdnP2mImA1aPklbpUFdgZhwiNjw0+c3V/R6i1gK0xBeX/93d4nLjM5iH+3UUPqWw1Z3QU2qZ1mYZJCeW3P19tWDCa26ULvQQu/+EIOGkZtEOQaISQvyr4oWsend3V5683Qj87qCPWhMqt0R/4M8w2rqMcs4xHC2y7Rrw6z6y/Hz8cSR/eqNs3VZmsGcoQHb13i9Ot7lljfbOWAEyekevVpIgcZorXJYEGnthoA8kc87GLSamPfzAubdWHxdtvoQuX3X73BFqJ46EXRQktv7bfvRdMW64IseZty4XDvetsTVqO4xJEm8aOhGolUw9F0dtyj8eI2e9jZSYXCRhj2NwxLi97yChOy9bXejec=
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e082a4b6-7b92-4711-1750-08df51f9b4a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 11:28:22.8979
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1676489c-5c72-46b7-ba63-9ab90c4aad44
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TdqCBYwflUOXMezP4Uq7LIoUKna+ak8K8JAxaD49Wukmrtz0BGpnG9OK7lkF1Qip0nc8oUSEFE7HcCsLjpwUIT09EtpRa88iabBN6f+xc0o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9517
X-OriginatorOrg: telenor.se

Hej Phil,

Sorry for taking you down this rabbit hole! :( Looks like I might have been=
 testing with an older Ubuntu version. I'm running nftables v1.0.9 (Old Doc=
 Yak #3).

Thanks for your patience and for the helpful feedback!

If possible, I'll look a bit more into nft describe icmp code and try to un=
derstand what's happening.

Rohit

________________________________________
From: Phil Sutter <phil@nwl.cc>
Sent: Thursday, November 26, 2026 9:49 PM
To: Rohit Geetha Bal <rohitgbal@gmail.com>
Cc: netfilter-devel@vger.kernel.org <netfilter-devel@vger.kernel.org>; Geet=
ha Bal Rohit (Telenor Sverige AB) <rohit.geetha-bal@telenor.se>
Subject: Re: [PATCH] trace: Fix incorrect ICMP code representation

Hi Rohit,

On Wed, Nov 25, 2026 at 07:54:05PM +0000, Rohit Geetha Bal wrote:
> Fix incorrect ICMP code representation in packet trace output.

The description is a bit meager given the elaborate bug report you're
linking to.

> Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=3D222272

This is the wrong bugzilla. Correct link is:

https://bugzilla.kernel.org/show_bug.cgi?id=3D222272

Please keep in mind that links to external web sites should not replace
commit descriptions since they are prone to go 404 sooner or later.

> Signed-off-by: Rohit Geetha Bal <rohit.geetha-bal@telenor.se>
> Tested-by: Rohit Geetha Bal <rohit.geetha-bal@telenor.se>

A bit redundant, one may expect that an author did test their code. :)

BTW: How did you test it? I'm failing to do so, using a simple rule 'oif
"test0" meta nftrace set 1'. Pinging from both sides gives me:

| # nft monitor trace
| trace id 058e9d40 ip t c packet: oif "test0" ip saddr 10.0.0.1 ip daddr 1=
0.0.0.2 ip dscp cs0 ip ecn not-ect ip ttl 64 ip id 14699 ip length 84 icmp =
type echo-request icmp code 0 icmp id 52743 icmp sequence 1
| trace id 058e9d40 ip t c rule oif "test0" meta nftrace set 1 (verdict con=
tinue)
| trace id 058e9d40 ip t c policy accept
| trace id 81be10a5 ip t c packet: oif "test0" ip saddr 10.0.0.1 ip daddr 1=
0.0.0.2 ip dscp cs0 ip ecn not-ect ip ttl 64 ip id 23411 ip length 84 icmp =
type echo-reply icmp code 0 icmp id 17703 icmp sequence 1
| trace id 81be10a5 ip t c rule oif "test0" meta nftrace set 1 (verdict con=
tinue)
| trace id 81be10a5 ip t c policy accept

Having 'icmp code 0' in there is fine, I guess.

Cheers, Phil
