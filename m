Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798494881;
	b=O7q/zRsh1GC6HgYk2PDLgONTANXJKovkGVDnb5MtKd/0ZknVZHENWMT95yvpDctbBmmG
	 cOn4hpVYvbBNQuwjxStw8Jjb738gccyYXCwO67fsWPHW98IvmtH3WR87iDymZ9392qiGy
	 kWRdj64HDMfGiwL1uNgZ2XZ4zQ0LTPY71xQrwd2U9seJIu4rYoHQKNfL80w5YP+WFcR4u
	 7pIdfeNLC94Z9dKtnDZsFXnkilFLNJ1OqqzVE3nndkfiBTLSvvjoPKl4bx9sLb7/vUMkq
	 Ks4QcINgTjeZd438zq9iiCtJGGHBbFq17L9g71kGDyn4d+LmDUQwb/GgWLeJwLern5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494881;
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
	bh=a3Nk3udyYAbAjwE3QslckprUGUzkvvPOlwwHJYw7PhU=;
	b=32Z9v44TQDjT8zkyFTneIWe80V5LWpoQu8lT8oi454IevDeFKw/7AhTf14Io7h080vcU
	 RiJZBpn5eQkNsJbYMVTWM7+tFpYAoUTVsYovSNaxOg4bCpSSweIRuTfZhSxmGBOLuNDuP
	 sFCDy8hy0yhM5hHkfQUrQ+fcjf936z000qE7c3nQNglxuMq/Ik9IIWHRLXquKYkR4aoi+
	 jAcOhObtdqwJGNyE6fNR+CtZrUp7tOtxCrt4zIrLZl7M/IRIHsg+h9FtpZf6hU1mvHTaf
	 KyCaTUfgKBEZ09uxaXINSWAEkp6oQc6v8ANPwoNyP+KW1OCLG6vbUjsF+HAlJDEcvew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b="cT4e/89d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.105
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022105.outbound.protection.outlook.com [52.101.43.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48115606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 21:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48115606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=cT4e/89d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jVOQC3Ebg8hZqKthCAYQiOqw+0ARlPWUeEjnYxbD0aNAqdqjobge32oqMAZCcUsloOYlDEB/+HlQLBwdk+6pWA5ncnCqDiOhb/0p6mwtkMpIMwxmaGWrhNHLtwWDNLVMbb3ZopUzELbcbXkTBcDkXoIG65wYKb76A0+Cykgjt8PuL26DIG92gVBrxK/toEImWvfbEUu/AeZ6NYFYeqlLpiRPP5bo9FEc3o9T3U0O4/E74POW0PqS8F1s9bTMPVkzH0A9CICF0oHVyMWaImGLRD1Wt5gVczx33JB52YACIcHTQmzW5ZQN7mC7Pb9c5AyJTIJA8VRXTcjdHeS/0+R6xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a3Nk3udyYAbAjwE3QslckprUGUzkvvPOlwwHJYw7PhU=;
 b=ZTIVvdVbrFHCxgPBCwNvrXAQiWZPr2d//myREXzL5E9UXPvEKJawLPNtjQfwdX9mgV9N3fWVlNrr2v0Dgz3K3kuENfKZ7NIKoBLIEy6/2wor4kVCbf3jTudCHUZ1ME8vTkzKI3enpPCyYZfFW5LaPlsQ9jqhiViiHdKkJEQ6/C7SQUVuz4Jml3g6kDEnSp39ugI137bOuREX7FBWV/vM9PUvf62hLxoIet4VaxcVATT7uuSCIse43qyYLaUKmRyV2SlQHr++vhwzmYW1Fs4yXsYfMu08N4+N/SuhfdL+pZD0rUR8Z/gldOJVOpAhj8erBumOPK1aRMN5cSNcYLB+3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a3Nk3udyYAbAjwE3QslckprUGUzkvvPOlwwHJYw7PhU=;
 b=cT4e/89dUdfEuhSnrx5BbvP+mhJyj5JVMPbmAJg0o8zM8WAB7yRANdG40fM3ViIt9zIhE3YyzlyQZ+Kf9vsggImcdKk9/2C/EVel5MOuPvyVbCiIJeXFpW8p7pAx+q35hdb1cCcOS6TwlhPEceUQHKr4luXQU0Zqb3mIWWWb73OMKiEkQlQ8SXBEKNFqK/mPChsyL9grk7FBcuzmetzHDWAanw0jV3K08qnMeSjrH8HpEfAQy2bHK7oaImvKiXkrz++eCKVEZS1JVmO2j86NblIyfTPuFr8yXUAdvkV+m/pwpRpQO1vbEx+Zg/xR5Hrr5llZyuPu9oknF2yYQ/eODQ==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by DS3PR12MB964154.namprd12.prod.outlook.com (2603:10b6:8:438::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 21:54:38 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 21:54:37 +0000
From: John Morkel <john@morkel.me>
To: Manuel Garcia <1904cruz@gmail.com>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PATCH nf,v2] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Topic: [PATCH nf,v2] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Index: AQHdle/nHRe3Hn+Kwk6vq+/AeJcvobdyEHuAgABR8gCAAJ2+gA==
Date: Mon, 28 Dec 2026 21:54:37 +0000
Message-ID: <20261228215435.31767-1-john@morkel.me>
References: <20261224170845.440649-1-pablo@netfilter.org>
 <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com>
 <20261227104839.90717-1-1904cruz@gmail.com>
 <20261228073644.19624-1-john@morkel.me>
 <20261228123005.9087-1-1904cruz@gmail.com>
In-Reply-To: <20261228123005.9087-1-1904cruz@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|DS3PR12MB964154:EE_
x-ms-office365-filtering-correlation-id: 31289efd-8227-4a47-ce1f-08df652d2afe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|39510400006|34096008|1800799024|23010399003|366016|376014|586017|261223233116899003|18002099003|22082099003|38070700021|261102123227099003|10067099003|7055299009|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 ifNp/CWB62MSf+rCuJvr7IhktAcOwqRmbZ6X7TrJA4DTN0h2pY72C4O9muiqdk9LVK3MQaTDXY0d068z8kRFbp2r1nrnsy+LNp1lfk3QmrCT817d8EBaoIx38my+fqUWPQDCnqYud+JG6SYBHB+s3e1bNz70Rg4nPM7SMqfqWQbQ54oTGbvqEulKhA495KmIZYId3hno4WUTPyfQSfF+TPyTWv43znQGSAzJ0WxQguj+e+EBUC6OhJWhaWO/MrFWlE38DOR7ydFDH4/gstfZp94nxs4WMNhzUlHKYNMz73IVqTIQajyBn8ZqAcp4pRB4E8P14hw7AwAlk1LoP1n4JaIyeA3ycteLDNwn/h1i8PR12tHFDBhYWYNca7Ai7DuNu4iqTz22LmGRN3+mSo2OrIKdvAozY+k05Cqi9Z9PNZVvaMxcUjc9JAulo3cBF/N7xFrnas0DjSFcpmANLK2R6bmYhKHIelNOErT8QZA65KfgL8KKZZBuWdbzmbYUhFmsMdT/50gcT9PGErK3BRX1F/iKDk1/bIZAQc4lG6e2/t1oJkr9rNz7cvQOwYGI/KualGQdFTlKhc/h35Z3R8UAXLRGCuqzZ7XeuP9CObm3EMA4xZjJBLfKQkkXML09dYigvij31d9bxi1IhybDD8vuavWs/6zdxNqde9V3mtqlHTjvhYH5j8EyZy5A+b/cQL8RiOZ89Pyi/g9xkVOAZkzTMA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(39510400006)(34096008)(1800799024)(23010399003)(366016)(376014)(586017)(261223233116899003)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(7055299009)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RElJWC8wUTBwRHlkSEJ5NjFaQ1JhOHRQcERFcTRFY1B4N0NZbUV1dEkxTFZV?=
 =?utf-8?B?MHVQbDFOZmVqZGYzbDRXWEt2T0RVVDFtcndFNCtWRVYrUWFOQUlQeXBxYmZn?=
 =?utf-8?B?MnZuRzA0U0pXcmxxdFZMWFVBbEV3dXpHSDZPV3duVWxsNWl2a3dVTEEwMldt?=
 =?utf-8?B?K25mU3QzQ2pzVEYyZW9MRG1peXpwb1pFR3JwT3hrbjdxcCthZEdMSUNzRC9h?=
 =?utf-8?B?emhlSytkWTFyclJFQklvY3JFQmtyQmkvNCtnUk1RS2t6cDB4WjlvSFVWbVJj?=
 =?utf-8?B?dFVhbjBLWmZYUm8vdFdsSVZrQVJxZHdCS1JrNExvYmtZWjdxOEdHWkJwdE9w?=
 =?utf-8?B?azhWaHUwelkwNWJpNVFqcnVQRmdEY28ycXdxN0w1WEwwWWRFMzZ2ak1nclJi?=
 =?utf-8?B?ckVaMUFibm9GZWxySytRbDNqbFJYeGRHSW5XSWk0YTB5QnJrZ0FjUmJtSml1?=
 =?utf-8?B?T2VrbDFMMzMzYVFPN2V3NjV5TVJYTVVXQkxtSnNUMi9JcktiU3hOZUZQZGdt?=
 =?utf-8?B?Z2pISTJLSGJIY0RiZThFU0RiZ2ExOHJudXNBem1neXo1ZStRK2VHdHAwOFB2?=
 =?utf-8?B?YlpTUWNBcnVUT1ZTcWpoUGhodXRvNEhRc0JyR1FvdlMxVm9JaW85Q3R1aUtt?=
 =?utf-8?B?dEVsUnZqWWt6TGt3RDZjOFJMRXZpOUNuNjRFTTUxUkpReW1IRmJyZkZoaTBp?=
 =?utf-8?B?ek1kaVp0NVdsQnhnQzNrckR5TmxXb2VXQTRZUTdGV2M1aWtpeHk2VHNlLzZJ?=
 =?utf-8?B?NUo5SEo5a3BUMFRTNVkzWkdHaGZJaHNJb2thMVR4bENIUDlKUnNSdkE3T0pH?=
 =?utf-8?B?Yy9JVGNPV3VncXVZV2tXSFdLbXgwcUl5YnVOeVZ5SVB0YWpGY1VoNktrNVlM?=
 =?utf-8?B?Y1ljVlcrRGxIKys5THJjUE82eWExRzlMNkRWd0FHMDBIdXFwZFpIdTBYRWtE?=
 =?utf-8?B?dGdLSFBEeGI3N3FqdFVpYjJ5TXFYS05yRFJBSzY0YTR4d296ZE9Gb0VUUER3?=
 =?utf-8?B?dDJvWHlDM1g4ZFBKTTFMbXRucHd4TEFPeGdHL1JLaEh4OVQ4SGNEVlJuZml5?=
 =?utf-8?B?RzgzWE5ocUp6SmVZNTlqaVdsOGJNQkY2QmlkclBMbFF2Vkd0YTEwckZraWpX?=
 =?utf-8?B?VzhYdXB4NlhLYkhOYnZpbWo5R0N6UDlydUdFeEc1R1M2MWtFcUYwWGk5Y0Zh?=
 =?utf-8?B?Wk80QkVnRHYrTmExbmZ2NDR0bFFLRDEyZkZtM3VXaFJRUUdXMFN6bjdxV0R2?=
 =?utf-8?B?anJxTys5ckpHVXhUc0ZsaFVqTHllck9zejE4eWRHMFNJaitKSDltYWt4blFy?=
 =?utf-8?B?QkI2NVA2ekZnMzBvU2F4ZHJBdmpFSzd1R1hEZHVmWkZaejQ5OGtwT0V1YXU2?=
 =?utf-8?B?NzVEc3Z0SFlVTHd0U2o4OW5SOEJGY2gySEt5TDFwd3l1SUxZSjlOelUyZ3o0?=
 =?utf-8?B?a3kxVWN5c0xVejAwQnpwRGFrTm9ic09JSzllbTJuQTJUV0NXQk1LdUZiMDBZ?=
 =?utf-8?B?Y2F5aVZ2RHU2TUlZL0Rpa3Y1ZUhOSFlMci83aE1iY0ZFVnRyQlFoMnZxZ3Jz?=
 =?utf-8?B?dDBoazhwWnFaOE9YZk9rZkdIYWQ3UThQdHp3QjRQakozRjRaUW85QzF2VFhY?=
 =?utf-8?B?cVpkd2tGMVhLRWl2NlVOcWpmK3FqQldDcGVEVmtjQUFRQks1Z3c4K3pyNE5a?=
 =?utf-8?B?Ymp6ZzlGL3NiSXpJUWx6bzkrMjB2K3I3R3VwclB2bXRwWG1jWDl2M2xuUDRX?=
 =?utf-8?B?L2ZMUjFVNkJzSjRINklmVjZFa1ovNnUyVEhUZVJEcmxpakpsQXUzZG1OZDk3?=
 =?utf-8?B?S0hlVmVScCs5WVZPTGlrdGdLVlFzdXpCS0tiTjVlQzJ4SDduNUN1cXhoRER3?=
 =?utf-8?B?eWxDRzVUS2FoMlFZQ3JWbWdPVTBCRXVDVklWRlRkcXE1Mzg2Mm1pR0RsMXhj?=
 =?utf-8?B?Z3BmTE9wMFZrY25Qc1BPeFBVVGNBYm91Zk4zVU43M1hEMkZDUytISWRIVE9y?=
 =?utf-8?B?K2x3d3YvSE5JYVBOc05QemxLUnk4UkxpbFJUSWtMV2pZTHJ5K3BMYWkzZkhU?=
 =?utf-8?B?clhQYktQekVvUmpFTnFxTXNQYXFMZ09vTncxL0dSUEsxWnptRyszR3puM3Ra?=
 =?utf-8?B?cXVMQU9mV3JUVG1YV2VtUkhTT3ZNVjlONUVOZGlQTGQ0d1duZGRNc0k2TC9P?=
 =?utf-8?B?N1VwL3g5RHdYMjROVW12UWI4blV3UGtGL1hmSG5hYlMrZU43SWk2dkFMd2VX?=
 =?utf-8?B?ZkgvZFJ0NlpJZjVCUEF3VDArNHVuNGJkVHVac2dwaW8vK3FKdmRNZG5TZ1RH?=
 =?utf-8?Q?3cXebajJojvBw9FvOc?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 31289efd-8227-4a47-ce1f-08df652d2afe
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:54:37.8068
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j/ZEm3ntT8LMkZnM1b5CFKs6LhL7yNjp4vZ9wm34vM9CB/po28I0aLaTd8ATbvXd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB964154

SGkgTWFudQoKPiBSZXN1bHRzIGZyb20gYWlyb2hhX2V0aCBpbiBRRU1VLCBhbmQgbGF0ZXIgZnJv
bSB0aGUgQU43NTgxLCB3b3VsZCBiZSB2ZXJ5Cj4gd2VsY29tZSwgYWJvdmUgYWxsIGZvciAicmVt
b3ZlIGV0aDEsIGtlZXAgdGhlIHRhYmxlIi4KCk9uIHRvcCBvZiB2MiwgYm90aCBwYXRjaGVzIHRv
Z2V0aGVyIGZpeCBldmVyeSBjYXNlIEkgY291bGQgcmVwcm9kdWNlIG9uCmFpcm9oYV9ldGggaW4g
UUVNVSBbMV0uIEFzIGluIG15IGxhc3QgbWFpbCwgSSByYW4gZWlnaHQgVURQIGZsb3dzIGJldHdl
ZW4KdHdvIFZMQU5zIG9uIGV0aDEsIHdpdGggZXRoMyBpZGxlIGFuZCBhYm91dCAxMiBtcyBhZGRl
ZCBwZXIKRkxPV19DTFNfREVTVFJPWS4gSSBsZWZ0IGRldiA9PSBOVUxMIG91dC4KClJ1bnMgd2l0
aCBQUEUgZW50cmllcyBsZWZ0IHVuZGVyIGxvYWQ6CgogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHYyICAgICAgdjIgKyBib3RoCiAgZGVsZXRlIHRhYmxlLCBldGgxIHVuYm91
bmQgZmlyc3QgICA4IG9mIDggICAgMCBvZiA4CiAgcmVtb3ZlIGV0aDEsIGtlZXAgdGhlIHRhYmxl
ICAgICAgICA4IG9mIDggICAgMCBvZiA4CgpJIGFsc28gcmFuIGVhY2ggdGVzdCBvbmNlIHdpdGgg
MS8yIGFsb25lLiBCb3RoIHN0aWxsIGxlZnQgYWxsIDE2CmVudHJpZXMsIHNvIHRoZXNlIGNhc2Vz
IG5lZWQgMi8yLgoKV2l0aCBib3RoIHBhdGNoZXMgdGhlIGZsb3dzIHN0YXllZCBpbiBzb2Z0d2Fy
ZSB1bnRpbCBJIGFkZGVkIGV0aDEKYmFjayB0byB0aGUgZmxvd3RhYmxlLiBUaGVuIHRoZXkgYWxs
IGJvdW5kIGFnYWluLgoKSSBoYXZlIHRvIGNvcnJlY3Qgb25lIHRoaW5nIGZyb20gbXkgbGFzdCBt
YWlsLiBJIHNhaWQgdGhhdCB2MiBsZWZ0IG5vCmVudHJpZXMgd2l0aG91dCB0aGUgYWRkZWQgZGVs
YXksIGJ1dCBJJ2Qgb25seSBydW4gZWFjaCB0ZXN0IG9uY2UuCkkgcmVwZWF0ZWQgZWFjaCB0ZXN0
IDE5IHRpbWVzIHdpdGhvdXQgdGhlIGRlbGF5LiBXaXRoIHYyIEkgZm91bmQgUFBFCmVudHJpZXMg
c3RpbGwgYm91bmQgYWZ0ZXIgYSBidXJzdCBvZiB0cmFmZmljIG9uY2UgaW4gZWFjaCB0ZXN0LgpX
aXRoIGJvdGggcGF0Y2hlcyBJIHNhdyBub25lLgoKPiBXaXRoIDEvMiB0aGUgZmx1c2ggY2FuIG5v
IGxvbmdlciBydW4gYmV0d2VlbiB0aGUgYWRkcyBhbmQgc2V0X2JpdCgpLCBhbmQKPiBub25lIGtl
cHQgaXQgaW4gMjAgcnVucy4gSSBkaWQgbm90IHJlcGVhdCB0aGUgcGFydCB3aGVyZSB5b3UgcmVz
dW1lZAo+IHRyYWZmaWMuCgpJIGRlbGV0ZWQgdGhlIHRhYmxlIHdoaWxlIGZvdXIgZmxvd3MgYmV0
d2VlbiBldGgxIGFuZCBldGgzIHdlcmUgYmVpbmcKYWRkZWQsIHdpdGggYSA1MDAgbXMgc2xlZXAg
aW4gZWFjaCBGTE9XX0NMU19SRVBMQUNFIGNhbGxiYWNrLiBXaXRoIHYyCmFsbCBmb3VyIGNvbm50
cmFjayBlbnRyaWVzIHNob3dlZCBbSFdfT0ZGTE9BRF0gYWZ0ZXIgZGVsZXRpb24gYW5kIHRoZQpy
ZXBseSBkaXJlY3Rpb25zIGJvdW5kIHdoZW4gSSByZXN1bWVkIHRyYWZmaWMuIFdpdGggYm90aCBw
YXRjaGVzCm5laXRoZXIgaGFwcGVuZWQgaW4gZWlnaHQgcnVucy4KCkxvY2tkZXAgd2FzIGVuYWJs
ZWQuIEl0IG9ubHkgcHJpbnRlZCB0aGUgInN1c3BpY2lvdXMgUkNVIHVzYWdlIiB3YXJuaW5ncwpm
cm9tIGFpcm9oYV9wcGUuYyB0aGF0IHYyIGFsb25lIGdpdmVzIGFzIHdlbGwuCgpJIGFsc28gdGVz
dGVkIHRocmVlIGZsb3dzIHdpdGggYSBzdHViIGRyaXZlciB0aGF0IGtlZXBzIGl0cyBydWxlcyBw
ZXIKZGV2aWNlLiBUaGUgdW51c2VkIHRoaXJkIGRldmljZSBzdGlsbCBoZWxkIHNpeCBydWxlcyBh
dCB1bmJpbmQgd2l0aApib3RoIHBhdGNoZXMsIGp1c3QgYXMgd2l0aCB2MiBhbG9uZS4KClBhYmxv
IGhhcyBzaW5jZSBwb3N0ZWQgdjMgWzJdLiBCb3RoIHBhdGNoZXMgc3RpbGwgYXBwbHksIGJ1dCAx
LzIKd29uJ3QgYnVpbGQgYmVjYXVzZSBfX25mX2Zsb3dfb2ZmbG9hZF90dXBsZSgpIGlzIGdvbmUu
IFRoZSB3b3JrZXIKbm93IGhvbGRzIGZsb3dfYmxvY2tfbG9jayBmb3IgdGhlIHdob2xlIGFkZCwg
c28gSSB0aGluayBvbmx5IHRoZQpORl9GTE9XX0hXX0RFQUQgY2hlY2sgaXMgbmVlZGVkIGZyb20g
MS8yLgoKSSByYW4gYm90aCB0ZXN0cyBpbiB0aGUgdGFibGUgYWJvdmUgb25jZSBlYWNoIHdpdGgg
dGhhdCBjaGVjaywgMi8yCmFkYXB0ZWQgdG8gdjMgYW5kIHRoZSBmaXhlcyBpbiBteSByZXBseSB0
byBQYWJsbyBbM10uIE5laXRoZXIgbGVmdAphbnkgZW50cmllcy4KCkkgc3VnZ2VzdGVkIHRoZSBj
aGVjayB0aGVyZSBhbmQgcG9pbnRlZCB0byBib3RoIG9mIHlvdXIgcGF0Y2hlcy4KSSdtIG5ldyBo
ZXJlLCBzbyBJJ2xsIGxlYXZlIGl0IHRvIHlvdSBhbmQgUGFibG8gaG93IHRoZXkgc2hvdWxkIGdv
IGluLgoKSSBzdGlsbCBwbGFuIHRvIHRlc3Qgb24gdGhlIEFONzU4MSBuZXh0IHdlZWssIHdpdGgg
d2hhdGV2ZXIgaXMgY3VycmVudCBieQp0aGVuLgoKSm9obgoKWzFdIGh0dHBzOi8vZ2l0aHViLmNv
bS9tbW1vcmtzL3FlbXUtYWlyb2hhLWVuNzU4MQpbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
bmV0ZmlsdGVyLWRldmVsLzIwMjYxMjI4MTYxMzM3LjgxODc2NC0xLXBhYmxvQG5ldGZpbHRlci5v
cmcvClszXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9uZXRmaWx0ZXItZGV2ZWwvMjAyNjEyMjgy
MTM0MTUuMTA0MDgtMS1qb2huQG1vcmtlbC5tZS8K
