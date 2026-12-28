Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798493668;
	b=khsIoYv7Oy/5FrysupubOA56oe+eNW6B8McyXnq10VXNZ+U7oTbAmNvWqPc6mxNPBKSs
	 iAkBFTmMAOAKR7/hXBHdJId4f0YBmAibGkDsPkzvFFA1MSBt652OrhyZKkmeax7HAk93Z
	 09JWh2IOeqk96du/qshh/tnFF98EcGk52ZcQDG9MtCntu0fZ88RfZQ1oUHckGuNyfz6ep
	 5ImXlhD/o/95VclRhsTaouoWg8tjdaYEqwP2V7fPhulfUNssyWCZpZdKEETsNMzHO1lwW
	 R6tevJuaRA1zdLhXMB3QVZGhnFVYm0acdRMcTfUoP4vsQDMQaQlp7Hl6rBLHLv/DFEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493668;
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
	bh=xQRufhtRytKrwS0EfYXaJclddH1i6uSrMmmUIGHfi7c=;
	b=WfCy/BuD5xeu6/E8OII8qc5NMkk25HGtLaCW1HqXEvEPVNw4zGb5AQQn68j0U6qpMVSM
	 4qFIXygxKebPHgZvXSbkGS02oRWAa3yZZQ9p6s4GOgW3W6N8vupfy1jy48owagSZI06H8
	 SSw+82tzAEIT5QGOUuiD8rDBIjPEIaTfSmYzQAiNGskRQKdM/2xqTd7rT//wgIKCXl7l0
	 oX9FFfT8xFqxg5LvLXNB+rhWjzB3kDtBwAhGCXNK9/ErgIoR5iXkK60+hJbKPU4qXi2cQ
	 zxvBfvcABoBTjQ2aAjWAfBUMlHU65k9DrK6Jf9wR5dwwNZA7O0NbLFGsuvp2Hkbulsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=LN1P7VRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.135
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021135.outbound.protection.outlook.com [40.93.194.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB82606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 21:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=selector1 header.b=LN1P7VRV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bAeuHNK2teFtT1z5KRlejYsbTyuoofM34uwh5vj0U7VYVVGyoTuw4lFFT8CKCuiy1OeUpn/qeGWho4jWoQHS6MYcshlvuOhHVugUTCAD1wTZO4JXiokWejrwg/3iW038ydGXKX3G1OyBvQ1Rw/pVYaBgagtLAePQLpErc62IGa0x39yUxN1iQYEX55Px0zxTnrpxjl30epi9EIt0DB2iSBgtaQYOEyjGrIEuApKIU+LZIPk16LQjFghOFcFSWEGTm4rOEUR4+1waARFWjgC4Rc1jeKg0x90RIZVQCBhJOjZjJsm8K+9bm+noA7cVkSy4KyP6uveDyYH3mYOrAKTf5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xQRufhtRytKrwS0EfYXaJclddH1i6uSrMmmUIGHfi7c=;
 b=BodX+a50r9AJZnzynWkq+pHlKxHQFlWWTGyGF6FKsumY3WPhKKDeEPcCPJFK4E0S+/DrNTvhML3zDSn8hmyH+njNxwC0dct4kki7gEJpgx0ULR64EJ42fAgeeT/v34rgB9N8VDx1tBAGZZrnevbOtaPOu4YM/vJ40BfeLIcHaKfOiMREF8O1WcuFFYof2dq3lYrXIPoRUn/I/M4C6aBAEQtihcqPVUDOUS06hiC5PH5kC6IUc2V5d+lOXIXJ/5jzVjM91d1sxJciRkcsB3/EsaqKUzrUihRwNiHr8rwjP/RVKQGqxzRpgNTPqF1JZYFBFubOqRTdVvKgBFqSnqNYbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=morkel.me; dmarc=pass action=none header.from=morkel.me;
 dkim=pass header.d=morkel.me; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morkel.me;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xQRufhtRytKrwS0EfYXaJclddH1i6uSrMmmUIGHfi7c=;
 b=LN1P7VRViRMi4p2KT6lHmBFHqSKl5m+gC97EE2S48gK9ANcRS/taNIHpo0rSxbr7W3I/PrdNxHIxobZHmekCwDGTQrNJLc8YjT2j5JrUTFK0L544+dZ+BKEO5fbfzzQ3F6dHhf5ueJP6j+krEBcAdccKpWUJgTAvIEaV/+8xXP8QQ7TRvQ/L8dZuOQTdpmJgiBbT0kRe16c/6a0QDICpfv8hvdaTWOTgeKZKPZMI+Yu77VYdCRyOx62m4JsASEJDaUaiB7Tafk4wZCihrjbRfRWSciC1DQZH7qn6HgPEuAgNMge9N2f6OW14gx6nsqR3QoBZKhvdValf+aypKrzE0w==
Received: from DM4PR12MB7696.namprd12.prod.outlook.com (2603:10b6:8:100::10)
 by DS7PR12MB5718.namprd12.prod.outlook.com (2603:10b6:8:71::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 21:34:23 +0000
Received: from DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389]) by DM4PR12MB7696.namprd12.prod.outlook.com
 ([fe80::6e81:43ca:6de8:3389%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 21:34:23 +0000
From: John Morkel <john@morkel.me>
To: Pablo Neira Ayuso <pablo@netfilter.org>
CC: Florian Westphal <fw@strlen.de>, Manuel Garcia <1904cruz@gmail.com>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PATCH nf,v3] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Topic: [PATCH nf,v3] netfilter: flowtable: force a cleanup before
 unbinding flow_block
Thread-Index: AQHdlxM0WP+wr//+Nki66S1taRMewg==
Date: Mon, 28 Dec 2026 21:34:22 +0000
Message-ID: <20261228213415.10408-1-john@morkel.me>
References: <20261228161337.818764-1-pablo@netfilter.org>
In-Reply-To: <20261228161337.818764-1-pablo@netfilter.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=morkel.me;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB7696:EE_|DS7PR12MB5718:EE_
x-ms-office365-filtering-correlation-id: d61c3b9f-0a03-429c-fee1-08df652a56d0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|586017|261223233116899003|376014|366016|34096008|39510400006|23010399003|1800799024|5023799004|56012099006|261009223027099003|6133799003|38070700021|18002099003|22082099003|261022105027099003|261022075727099003|7055299009|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 iOqSsKN4QTBK7bcR7fyOSojQMeQDqUXDnkhXriICqE9B7krebb3cYnqMzMA0UbOycdK4eagcpwHMh+Q/qUsQ9beSQhSorNqDUk45bMFisqO4lL1NWsRbS1UOLx5LQHAQtOTRNOkgdTgGNzUUFxXXHqAKMBB04CRREeBq9g9cY2IhNMF6hSWmb8xHNM7tUIsPrJCRw15cijENgID/TQmmprWPBBOiDpXmNpDczGEIU+6cpsqK79/WFo5ejeYSBg8yLocCSc36cRflXeh5CYPNWvBbmxOG6WwiKKOpUsd7FhG7OjCAG9EICx30d1a08/IM3rILGj4CKE1b60w2qnLNGHvRa9MloRXV7XMe27/NJKvP0BkfYGfW/MM0ZIjZefIuQU8Hxy3c8Rkkmq8nTwDssH++UOX7upHAq5XhrG96jiafAdjHq/KKh7cpTgvKZB8EJNvkmB/p+ktD+iKKj0GRUCixZ/s7f3M8uwTY2/Efh7EpRwooWMBVeg+bwkJKrAhs52c0NTdSKSqBT5rx23l7cpfko5zlt3dZ+zvhvINQeQL1odQtwxETt9eM1H62GVlCUTiuVclOwWh3BU8sWE6QSbia3iH9lqMv7+csP3uk6HNDied8u/6jYbuvblbRO1IFPEfJgmKQvYyFV2QRjwlvE8GuliUin77RGtb+5gScTiOWdHw6zAqBQHfJa8j4Raqus4eidfTjS+xCksJs+5EhBg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB7696.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(586017)(261223233116899003)(376014)(366016)(34096008)(39510400006)(23010399003)(1800799024)(5023799004)(56012099006)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(7055299009)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ODVvUUR3Z1FWcHJBTGczRUJyYWt3NVVzaTluQS9nc29ubmltOUxVejFOdnMz?=
 =?utf-8?B?TU4wTUUxWElVblVkUk5la3luVUxsK1p5cHVLTUtiZXUzQVYySHZTblpLaENQ?=
 =?utf-8?B?ODlqaHJid0pFWklCYlh3RGJIRGFoUjhFMU5TaExjNGdhbzF6SnFHZzM5SUtq?=
 =?utf-8?B?cmJBbXRQZkw5dlBPdFdUZE9lTHorNXVEL0FDL2Q5Z05sbGRDaFFuNS9pMUJK?=
 =?utf-8?B?Y0V6ZTF6alVNMXBnOVVEN2lFUVhGZDZtcWgxbS85Sndrbmh6MURMYUVhOVdX?=
 =?utf-8?B?QjlSWHNtN1NuV0NUdGZKWmZ1Sm1pSjZtcDFZN25pTzlFcXVWbmlOQWhWRHow?=
 =?utf-8?B?aHV1LzdPcUdEVkdYdW1QYXYxSnZQMFpkNVdnSEluZmV1K3dqK2tCWDdBd1Z6?=
 =?utf-8?B?YmxnSUpVOVV3UG44cG5WNFI2dFpRTWlodVhWblhhc1dIRTdtcHZEVDFNdXlN?=
 =?utf-8?B?ZytqZHVpSzNKaUI0R3VkSUdzUUtTZXN5cWduR3ErZCtlVUp5NUlwajdDMDZU?=
 =?utf-8?B?cnMxUHBjQUIzRXNKWC85QVV3L2NJUmVFd0RTN0JQZkFSREJJUWk5bjZQcWNO?=
 =?utf-8?B?MHY5YUxDMGJZV3RqSUNPbmw0M1psUk44eWxvcnJPcllBbGRYcGNvZmZpV3Vu?=
 =?utf-8?B?VkJBTzErbnlWZGJSZURTRFJTSzBUNU1RdnJzdloyaHBsYm55cmU4ZEVPNkMv?=
 =?utf-8?B?ZDF0OHc2MTdlWFNJNjB4NFpIb0MxQzE2Qk4xUCtPMldpazcxbzRXYXFrWnpY?=
 =?utf-8?B?TGtITjdxVHZubGtNZ2kyZS9kZ3FFekxqNDQwWEg5ZTE1akd1TXdYSTAxWVRW?=
 =?utf-8?B?WFJyVW5ZWUc0dlFkMEpOQkd0VEFjSnpGK0ZPNE5HN3U3Z0g2NFVOYWhNTXl1?=
 =?utf-8?B?bnNmMmQ1Sk91WU5BdDF6K3BmR1VJM0hFUkhZajU5bTJJV1JVQ1RKWXBvMzRx?=
 =?utf-8?B?RnF5UURqS0VCQzEySVRoWFRrVitKbjhYTXR4WWR2QW0yYkk1b3FzRFhCTjdV?=
 =?utf-8?B?OUUyL0w3Y0x3aEx1cjBhT2xHa3JXSHZMbVRpMDlxdVM2VVgwT2NqdGU4ZG9G?=
 =?utf-8?B?cFJDeEdXMXpBUEY0MHVWbTI5SjJ0KzJiVnR6RStEZ2R0QkQwZFNxQUR4UGpj?=
 =?utf-8?B?WEVIWTIyK2g4Z2ljZGVGaWFHSndmRi9hS2FRZWpkWlRkeFlxWmhjdzNYUUht?=
 =?utf-8?B?Y1FnWUxVVS9oYUtrSXgwc21udmpOQXJPdWVONGhJZEUzbVBURWRldGRweXBX?=
 =?utf-8?B?STJmSWJhbDJ0RHF1bUl3a3N0bkJsWmg1MkVUK09kWkhIMVNTRnFaT0czOG5K?=
 =?utf-8?B?d0JjSXNQRjY5K2VaeC9hWU0wUmZtdmJ5KzEvSFA2Z0pMamZLd0QzV09oeUdK?=
 =?utf-8?B?OTJ4ZUNtQjVIODNSSDhrZXhwcis4QU9GZ0Rmb2FuWGRqWk0rY09sRSswZzN4?=
 =?utf-8?B?TWlkZ2JyMnhUR05EWWMzeWRjTUdlbE5ZT0d0MEpkYmF1eWFmb29YVVlPcUdR?=
 =?utf-8?B?TUw0VUR0TU9aUGFhbVJLWmlkcGJOeEJucks5SVJLTGhpVGV3ekF1Y3dwQWdy?=
 =?utf-8?B?QkVqbzhBdUQvbTNPSWVjODliSElSOERrNklXMU9QSXVoS21IN3J3eTJUYWlV?=
 =?utf-8?B?c256RUVkZTRUbWdnTFAzaVRNNnFZYXp1OG1FMysrU3ZrczJ3VW0rNlpHRW9l?=
 =?utf-8?B?SEI4QlJwaFNIbWo2aTRMaFJjRUVHQnMxOEhBZ2FJNTdYRVVvT1QyU2JiSlpM?=
 =?utf-8?B?Rzh2blhubXdPTUNwekhNa1RPbGZ2NE9ac2oyT2dGYjVjYit5eXFGWEVEVnlp?=
 =?utf-8?B?bkJOc0dzeXJxS1QvTS95b0ZXVjhNSmhRYUduNWVGRzQxaG1qT0t4eUJYUXBS?=
 =?utf-8?B?bWJ3UEI4K1RhN1R3SlpSUUxNaHZrNERNNFV1bjhPUXZiUDkvUkFNYXdvNUxQ?=
 =?utf-8?B?cGZ3cjlEQkZDc3ZGOWhrSkZIcXQwRjFuSWdpVGNIczBtVE1QMWg1K0hlRmR5?=
 =?utf-8?B?aWU1WWZlNU9zN2NWenZ0UmZiKzkwdjl6L2pKbDhmVjhsV2lNK2ZWTXRPUFJo?=
 =?utf-8?B?S1NBa0JLc2x3NHdRU1Nkanp6dmY4RjNoN0ZQN0FNWVhmN21RUVFIdDcyMFI1?=
 =?utf-8?B?T0NHVTFhdEFnSmc3a2xXTmlxOFZNTXJVVmRrcE1mS3VsMFZvUWg1R2UwTWhE?=
 =?utf-8?B?bEJqaEFjQ2IxNEdiTThmMGRySXcvalZWK1M1R2RrbzNnVFAwVEczWUl6MTha?=
 =?utf-8?B?ODZ3alUyNHNyL3BmSmwyVEp5ZWhlMHpOTndlVm9XYWpTcXp1L3o0dUlNMWNG?=
 =?utf-8?Q?XoNDFPKxNR/ZJYMA/g?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d61c3b9f-0a03-429c-fee1-08df652a56d0
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 21:34:22.9156
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fac9532f-2edd-4334-99ce-3670bc1ffa49
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EgG2H7TqJo7IZRzJTZfxHN/S2WpCMlPM6+8vX/l4HL6cr7oaNNpSPM6EM8PoWcM7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5718

SGkgUGFibG8KCkkgdGVzdGVkIHYzIG9uIG5mIDRmY2UxMGExOGE0NiB3aXRoIGFpcm9oYV9ldGgs
IG9uIGEgUUVNVSBtb2RlbCBvZiB0aGUKQU43NTgxIFsxXS4gV2l0aCAxMDAgaWRsZSBVRFAgZmxv
d3MgYmV0d2VlbiBldGgxIGFuZCBldGgzLCBkZWxldGluZyB0aGUKdGFibGUgbGVmdCAxOTYgb2Yg
MjAwIFBQRSBlbnRyaWVzIGJvdW5kIGluIGFsbCB0aHJlZSBydW5zLiB2MiBsZWZ0IG5vbmUuCgpI
b2xkaW5nIGZsb3dfYmxvY2tfbG9jayBmb3IgdGhlIHdob2xlIGFkZCBkb2VzIGZpeCB0aGUgc3Rh
bGUKSVBTX0hXX09GRkxPQUQgSSBzYXcgd2l0aCB2MiB3aGVuIGFuIGFkZCB3YXMgYWxyZWFkeSBy
dW5uaW5nLgoKPiArCWZvciAoaSA9IDA7IGkgPCBudW1fZmxvd3M7IGkrKykKPiArCQluZl9mbG93
X3RhYmxlX29mZmxvYWRfcHVyZ2UoZmxvd190YWJsZSwgZmxvdyk7CgpUaGlzIG5lZWRzIGZsb3dz
W2ldLCBhbmQgc28gZG9lcyB0aGUgbG9vcCBpbnNpZGUgdGhlIHdhbGsuCgo+ICsJbG9ja2RlcF9h
c3NlcnRfaGVsZCgmZmxvd190YWJsZS0+Zmxvd19ibG9ja19sb2NrKTsKClRoaXMgdHJpZ2dlcnMg
d2hlbiBJIHNldCBldGgxIGRvd24sIGJlY2F1c2UgbmZfZmxvd190YWJsZV9jbGVhbnVwKCkKZG9l
c24ndCB0YWtlIHRoZSBsb2NrLgoKPiAgCQlmbG93X29mZmxvYWRfdGVhcmRvd24oZmxvdyk7Cj4g
Wy4uLl0KPiArCQlpZiAoZGV2ICYmIHR1cGxlaGFzaC0+dHVwbGUuaWlmaWR4ICE9IGRldi0+aWZp
bmRleCkKPiArCQkJY29udGludWU7CgpUaGUgdGVhcmRvd24gY29tZXMgYmVmb3JlIHRoZSBjaGVj
aywgc28gaXQgaGl0cyBldmVyeSBmbG93IGluIHRoZSB0YWJsZS4KU2V0dGluZyBkb3duIGFuIGlu
dGVyZmFjZSB0aGF0IGlzbid0IGluIHRoZSBmbG93dGFibGUgdG9yZSBkb3duIGFsbCAyMDAKZmxv
d3MgaW4gbXkgdGVzdC4KClRoZSBjaGVjayBhbHNvIHNraXBzIGZsb3dzIHRoYXQgdXNlIGRldiBv
bmx5IGZvciByZXBsaWVzLiBBZnRlciAiaXAgbGluawpkZWwiIG9uIHRoYXQgZGV2aWNlLCBhIHN0
dWIgZHJpdmVyIHN0aWxsIGhlbGQgNDAwIG9mIDgwMCBydWxlcyBhdCB1bmJpbmQuCldpdGhvdXQg
dGhlIHBhdGNoIGl0IGhlbGQgbm9uZS4KClRoZSBkaWZmIGJlbG93IGZpeGVzIGFsbCBmb3VyIGlu
IG15IHRlc3RzLiBGZWVsIGZyZWUgdG8gZm9sZCBpdCBpbi4KClR3byBjYXNlcyBhcmUgc3RpbGwg
b3BlbiB3aXRoIGl0OgoKLSBVbmRlciBsb2FkLCBkZWxldGluZyB0aGUgdGFibGUgd2l0aCBldGgx
IHVuYm91bmQgZmlyc3Qgb3IgcmVtb3ZpbmcKICBldGgxIGZyb20gaXQgbGVhdmVzIGVudHJpZXMs
IGFzIE1hbnVlbCBHYXJjaWEgcmVwb3J0ZWQgb24gdjIuIEkgcmFuCiAgZWlnaHQgVURQIGZsb3dz
IGJldHdlZW4gdHdvIFZMQU5zIG9uIGV0aDEsIHdpdGggZXRoMyBpZGxlLiBJIGFkZGVkCiAgYWJv
dXQgMTIgbXMgcGVyIEZMT1dfQ0xTX0RFU1RST1kgdG8gcmVwcm9kdWNlIGJvdGggY2FzZXMgY29u
c2lzdGVudGx5LgogIFdpdGhvdXQgdGhlIGRlbGF5LCB2MiBsZWZ0IGVudHJpZXMgaW4gMSBvZiAx
OSBydW5zIG9mIGVhY2ggY2FzZS4KICBXaGVuIEkgcmVtb3ZlZCBldGgxIGJ1dCBrZXB0IHRoZSB0
YWJsZSwgSSBjb3VudGVkIDIgb2YgMTYgUFBFIGVudHJpZXMKICBhZnRlciBhIGJ1cnN0IG9mIHRy
YWZmaWMgd2l0aCB2MyBhbG9uZSBhbmQgYWxsIDE2IHdpdGggdGhlIGRpZmYuCiAgSSB0aGluayB2
MyBwdXJnZXMgb25seSBvbmUgZmxvdyBhbmQgdGhlIEdDIHJlbW92ZXMgdGhlIHJlc3QsIHdoaWxl
CiAgd2l0aCB0aGUgZGlmZiBhbGwgb2YgdGhlbSBhcmUgcHVyZ2VkIGFuZCBvZmZsb2FkZWQgYWdh
aW4uCiAgTWFudWVsJ3MgMi8yIFsyXSBjaGVja3MgdGhhdCB0aGUgaW5ncmVzcyBkZXZpY2UgZm9y
IGVhY2ggZGlyZWN0aW9uCiAgaXMgc3RpbGwgYm91bmQuCgotIEFuIGFkZCB0aGF0IHdhaXRzIGZv
ciB0aGUgbG9jayBkdXJpbmcgdGhlIGZsdXNoIHN0aWxsIGluc3RhbGxzIGl0cyBydWxlCiAgdGhy
b3VnaCBhbm90aGVyIGJvdW5kIGRldmljZS4gV2l0aCBhIDUwMCBtcyBzbGVlcCBpbiBlYWNoCiAg
RkxPV19DTFNfUkVQTEFDRSBjYWxsYmFjaywgdGhlIHN0dWIgc3RpbGwgaGVsZCAxOCBydWxlcyBm
b3IgbmluZSBzdWNoCiAgZmxvd3MgYXQgdW5iaW5kLiBSZXR1cm5pbmcgZWFybHkgZnJvbSBmbG93
X29mZmxvYWRfd29ya19hZGQoKSBpZgogIE5GX0ZMT1dfSFdfREVBRCBpcyBzZXQgZml4ZXMgdGhh
dC4gTWFudWVsJ3MgMS8yIFszXSBoYXMgdGhpcyBjaGVjawogIGZvciB2Mi4gSSBjYW4gc2VuZCBp
dCBhcyBhIHBhdGNoIG9uIHRvcCBvZiB5b3Vycy4KCldpdGggdGhlIGRpZmYsIHRoYXQgY2hlY2sg
YW5kIDIvMiBhZGFwdGVkIHRvIHYzLCBub3RoaW5nIHdhcyBsZWZ0IGluCmVpdGhlciBjYXNlLgoK
QW4gQUkgY29kaW5nIGFzc2lzdGFudCB3cm90ZSB0aGUgZGlmZiBhbmQgaGVscGVkIHdpdGggcmV2
aWV3LCB0ZXN0aW5nIGFuZApyZXN1bHRzIHdyaXRlLXVwLgoKSm9obgoKWzFdIGh0dHBzOi8vZ2l0
aHViLmNvbS9tbW1vcmtzL3FlbXUtYWlyb2hhLWVuNzU4MQpbMl0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvbmV0ZmlsdGVyLWRldmVsLzIwMjYxMjI4MTIzMDA1LjkwODctMy0xOTA0Y3J1ekBnbWFp
bC5jb20vClszXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9uZXRmaWx0ZXItZGV2ZWwvMjAyNjEy
MjgxMjMwMDUuOTA4Ny0yLTE5MDRjcnV6QGdtYWlsLmNvbS8KCi0tLSBhL25ldC9uZXRmaWx0ZXIv
bmZfZmxvd190YWJsZV9jb3JlLmMKKysrIGIvbmV0L25ldGZpbHRlci9uZl9mbG93X3RhYmxlX2Nv
cmUuYwpAQCAtNzcyLDExICs3NzIsMTMgQEAgdm9pZCBuZl9mbG93X3RhYmxlX2djX2NsZWFudXAo
c3RydWN0IG5mXwogCiAJCWZsb3cgPSBjb250YWluZXJfb2YodHVwbGVoYXNoLCBzdHJ1Y3QgZmxv
d19vZmZsb2FkLCB0dXBsZWhhc2hbMF0pOwogCi0JCWZsb3dfb2ZmbG9hZF90ZWFyZG93bihmbG93
KTsKLQotCQlpZiAoZGV2ICYmIHR1cGxlaGFzaC0+dHVwbGUuaWlmaWR4ICE9IGRldi0+aWZpbmRl
eCkKKwkJaWYgKGRldiAmJgorCQkgICAgZmxvdy0+dHVwbGVoYXNoWzBdLnR1cGxlLmlpZmlkeCAh
PSBkZXYtPmlmaW5kZXggJiYKKwkJICAgIGZsb3ctPnR1cGxlaGFzaFsxXS50dXBsZS5paWZpZHgg
IT0gZGV2LT5pZmluZGV4KQogCQkJY29udGludWU7CiAKKwkJZmxvd19vZmZsb2FkX3RlYXJkb3du
KGZsb3cpOworCiAJCWlmICghdGVzdF9iaXQoTkZfRkxPV19IVywgJmZsb3ctPmZsYWdzKSB8fAog
CQkgICAgdGVzdF9iaXQoTkZfRkxPV19IV19ERUFELCAmZmxvdy0+ZmxhZ3MpKQogCQkJY29udGlu
dWU7CkBAIC03ODQsNyArNzg2LDcgQEAgdm9pZCBuZl9mbG93X3RhYmxlX2djX2NsZWFudXAoc3Ry
dWN0IG5mXwogCQlpZiAobnVtX2Zsb3dzID49IE5GX0ZMT1dfRkxVU0hfQkFUQ0gpIHsKIAkJCXJo
YXNodGFibGVfd2Fsa19zdG9wKCZodGkpOwogCQkJZm9yIChpID0gMDsgaSA8IG51bV9mbG93czsg
aSsrKQotCQkJCW5mX2Zsb3dfdGFibGVfb2ZmbG9hZF9wdXJnZShmbG93X3RhYmxlLCBmbG93KTsK
KwkJCQluZl9mbG93X3RhYmxlX29mZmxvYWRfcHVyZ2UoZmxvd190YWJsZSwgZmxvd3NbaV0pOwog
CiAJCQlyaGFzaHRhYmxlX3dhbGtfc3RhcnQoJmh0aSk7CiAJCQludW1fZmxvd3MgPSAwOwpAQCAt
Nzk1LDcgKzc5Nyw3IEBAIHZvaWQgbmZfZmxvd190YWJsZV9nY19jbGVhbnVwKHN0cnVjdCBuZl8K
IAlyaGFzaHRhYmxlX3dhbGtfZXhpdCgmaHRpKTsKIAogCWZvciAoaSA9IDA7IGkgPCBudW1fZmxv
d3M7IGkrKykKLQkJbmZfZmxvd190YWJsZV9vZmZsb2FkX3B1cmdlKGZsb3dfdGFibGUsIGZsb3cp
OworCQluZl9mbG93X3RhYmxlX29mZmxvYWRfcHVyZ2UoZmxvd190YWJsZSwgZmxvd3NbaV0pOwog
CiAJcXVldWVfZGVsYXllZF93b3JrKHN5c3RlbV9wb3dlcl9lZmZpY2llbnRfd3EsICZmbG93X3Rh
YmxlLT5nY193b3JrLCBIWik7CiB9CkBAIC04MDYsOCArODA4LDEyIEBAIHZvaWQgbmZfZmxvd190
YWJsZV9jbGVhbnVwKHN0cnVjdCBuZXRfZGUKIAogCW11dGV4X2xvY2soJmZsb3d0YWJsZV9sb2Nr
KTsKIAlsaXN0X2Zvcl9lYWNoX2VudHJ5KGZsb3d0YWJsZSwgJmZsb3d0YWJsZXMsIGxpc3QpIHsK
LQkJaWYgKG5ldF9lcShyZWFkX3BuZXQoJmZsb3d0YWJsZS0+bmV0KSwgZGV2X25ldChkZXYpKSkK
LQkJCW5mX2Zsb3dfdGFibGVfZ2NfY2xlYW51cChmbG93dGFibGUsIGRldik7CisJCWlmICghbmV0
X2VxKHJlYWRfcG5ldCgmZmxvd3RhYmxlLT5uZXQpLCBkZXZfbmV0KGRldikpKQorCQkJY29udGlu
dWU7CisKKwkJZG93bl93cml0ZSgmZmxvd3RhYmxlLT5mbG93X2Jsb2NrX2xvY2spOworCQluZl9m
bG93X3RhYmxlX2djX2NsZWFudXAoZmxvd3RhYmxlLCBkZXYpOworCQl1cF93cml0ZSgmZmxvd3Rh
YmxlLT5mbG93X2Jsb2NrX2xvY2spOwogCX0KIAltdXRleF91bmxvY2soJmZsb3d0YWJsZV9sb2Nr
KTsKIH0K
