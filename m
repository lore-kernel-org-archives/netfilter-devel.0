Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592637;
	b=zRTId8XmEBJKWj+z2ebTrZr0nMRzuk6zhK9UpPUe4JVPmVYay9gV3un9q2kwBlHQDsid
	 crOSFdI94eWeB/6xFkMy1jnNmQvLJ6BP0egTM/TOKfeWmjEVImKZOM8V6MLRsA3r5Yo68
	 wy9Qq0vR2o4L311p3Zm1pRfqwfQPBv6het+mKiMAbFMHNNTH1DTX8EHtCfjWbmDbBzD1Z
	 bqg6kzpeusOV5BxeIbKDTNkdhr1YA1JG1fuZLk6spcuNdxRxlWY8AlqEFLnhC3vXPESff
	 2VeWsUX1FpUU30kOELetZ99eAaqzewCUC+G1TlCNIbQjhSuW1Cwdg+RAiwsGEu/crJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592637;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PO8PAAv6jnHlw1UG2PrKzksb97dva4gHMU4HkCct5zY=;
	b=WuZyxxeOnjXnN3iiOQHf8jbyfdhvIjRG9BQb8qiOpAlJ29ePi13Sgw42ulHklLWcM/sz
	 eglJlHlOvnLeLO2MRUkVxOQU3IDYGkqtEFMW2J/F/GIMkyj/KBrVbdbaaZ8yyod0DLRjj
	 B/wPzF1Q7ga7iSCfFQMxM/KjgewRzij+/abe+XdlhD0JQcJ5AHjZhN88HK4/3o8W1Xyaz
	 GJqBgc7EY2sjHeqHa4WIaYwcikyGX3vHJ44t8csHihkKIAwzz2VJfypcPojRfHBi8oB1Q
	 HIB4uV7md1kxGLVuGhnNfbsEqn8Ntb+E8Pk45GT2hoDEVo6vr2sjNY7OVMKZDBK7ysA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=procyde.com;
	spf=pass smtp.mailfrom=procyde.com;
	dkim=pass header.d=turtlesecurity.onmicrosoft.com header.i=@turtlesecurity.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-turtlesecurity-onmicrosoft-com header.b=b4hreMMp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.85
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020085.outbound.protection.outlook.com [52.101.69.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844F9606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=procyde.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=procyde.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=turtlesecurity.onmicrosoft.com header.i=@turtlesecurity.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-turtlesecurity-onmicrosoft-com header.b=b4hreMMp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xRWmmukCobGEkwwyBbi4jM3eDgD43EhWDIF6fz7EScFgt6QXYfA0sB85kl1ul0S6M+dMdUnOavbeFLjz41ZzKnJ859oW+/vIQr7+K6J84ADL8pH66eQ/0lchhaU6McA+eFTVshfjmILy8OfuJ5phktoc3mr1ZZHGaTqSFbFrqEal14ruR0fKtl7HAJLnZjWa+LvtjyI1kHrxwAOqawRSru/8lPXpIOfmncdm28sGGREFjKZvktHT7yxc0lZiLJmo+izef6N1bzq9XvHyJNpRlz8cQ34EAyunqW/nvvdbK9lw163inNVqAOOhBwaq/l7QbKdr+unZHLXBPIBcG6CwqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PO8PAAv6jnHlw1UG2PrKzksb97dva4gHMU4HkCct5zY=;
 b=mPvxywPFY5MFnaV0TgMuqk8qE9Fa89lJ8VDuur3mWNu6saTPww0m8mkcMzFUNJ5DNvlkzQXamUCZrSLW0yj0LeuwcRvV/BONFq+ICQKSwKbOmpuiPuHmR7E3nJZbxSFZ/JKygvDTQ/d3OmZYkMUbm1YwTa0lo2QEiseAKRaqujAs+BsC3gtvHX83wY9cBzHv9i5/NZrD9CyUV96lNiJoGZ6kqWzCsrxoeY1poBZ9X9rfDZDx/nuqXyKp8i2FSgFnrRnKuWWKvrKUziEP49UBBQ/ucKJMljsximMgE7oCovIH0oWir+KLRJY7NaSu6VAm6xU+wJOekFIcWKOVp6EvCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=procyde.com; dmarc=pass action=none header.from=procyde.com;
 dkim=pass header.d=procyde.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=turtlesecurity.onmicrosoft.com; s=selector1-turtlesecurity-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PO8PAAv6jnHlw1UG2PrKzksb97dva4gHMU4HkCct5zY=;
 b=b4hreMMpyZNp4Bca5p78991M1FLt9eUgyxNAvnD7C6XBmzNg7oTIP57qdqQL5ZakHy2KbGa8YfnXGywlgRsZyErVNsd1FPNyfJBwdu0o/FVOXbFw1IreVSwSJlV/JZG7Cqg+vTbG7NT5DPsTGNScDe5PZFKLB5PR+vY9hPmM44c=
Received: from AM0P250MB582542.EURP250.PROD.OUTLOOK.COM (2603:10a6:208:a0::19)
 by VI0P250MB1398.EURP250.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 11:17:09 +0000
Received: from AM0P250MB582542.EURP250.PROD.OUTLOOK.COM
 ([fe80::58f8:6fb7:e938:5b0d]) by AM0P250MB582542.EURP250.PROD.OUTLOOK.COM
 ([fe80::58f8:6fb7:e938:5b0d%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:17:08 +0000
From: Henrik Wittemeier <henrik.wittemeier@procyde.com>
To: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
CC: Pablo Neira Ayuso <pablo@netfilter.org>, Phil Sutter <phil@nwl.cc>
Subject: [PATCH] run: fix uptime() snprintf overrun detected by FORTIFY=3
Thread-Topic: [PATCH] run: fix uptime() snprintf overrun detected by FORTIFY=3
Thread-Index: AQHdjuFS2y7VDOZVekicdpno8GMdWg==
Date: Fri, 18 Dec 2026 11:17:08 +0000
Message-ID: <73D310E5-632C-4AB5-9957-ADAFD46A916A@procyde.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=procyde.com;
x-ms-traffictypediagnostic: AM0P250MB582542:EE_|VI0P250MB1398:EE_
x-ms-publictraffictype: Email
client-request-id: 4dc7db02-4d72-461b-b3d7-783e89b047dd
request-id: f6150dc7-9657-4a4c-35a5-08df5cf874a3
x-ms-office365-filtering-correlation-id: f6150dc7-9657-4a4c-35a5-08df5cf874a3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|6133799003|3023799007|38070700021|18002099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 /+iPLjOxg8ZzdSVOPgHL32Ss7I20GCGKmV35z7i59suY+SFs8+Id8sF9p71kCQlIupCIzYifYzW5E0MAOWYdFQJwRLRxXZEtElPbrxSh8Mtr6D0729oBhKtNR0qsMG3tdtjyIZBg+XJzmLVG0BbPyLBRQoqf2pSc4wy/LvpG1lW/uG95WWgmftLhKnaNheQEhd80HacqVJ0AamiJDYK/iTKt45LfYzP4Z1sxgNUkSkymUgFxs237GN+p1vwxvGAI6dKNNQfP7NdSjdYTxdsJ4EA5iPuEStSYeteL9w8X/HPK4P4kY9Umrubm7TBhqaXs4sNLuyWBOOGkGB5iEwQInHK8GQZwd7PscutmtmDP5eaaGKyHDGEZnV08Mz6MLnJo3klYVJN+I5qBBgOVal8etP+8hcP9uMApza3eIIyv40SLBqre+0V1bhFkInofAFWkqtQTHOsN1ft/t3SceoWMXgx7X6l5S9pp32cIJ6lD2RPL8yY9FqzEuSwaqg1fS05nJBNJq1DNJBrCeIMyj90LEK5o8HoIrFEtWSAchuUxoagbilBQTmU5k1pPrwio6L1v1J99C4I0ZsWutX9Vr5GuhI3bHwyJKXhGd+0VdXksFa+rp6FW0LBZi30cRSyQBX4C0XNWHMsbrFMPkIxCyMmTJJDv6XgxSNKB5a9zc0qrLgSr1bsja8pKB/7snmbFAKJ/yEmsVtOEh6lpbgLMHLkt2d310YUji4RVGy/j0YK/MvE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(6133799003)(3023799007)(38070700021)(18002099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?X2XcWkipCRJX/oKMwVmAU2V5JimkRxX96CwbueK0W8iG3U4n9T8dwHAbPYX4?=
 =?us-ascii?Q?/T9s4yEr4ALVPOQdnrFByTckBelmXUxuhi+SoEK0PkotgytFxqheGnIOTBRa?=
 =?us-ascii?Q?DcrvpghxxJoKT/KUZl9TNwo3dyW+82kytr/YZIKs00Y68DsaOgnPz/T0QcFp?=
 =?us-ascii?Q?bOm4qQ+qiYOwKZXWZvesZoeUFf0d4/Du0gBRshf9VtfYXzIDAzV85/3ERSvs?=
 =?us-ascii?Q?Mnsqesxc0z8x6gDc7rINLRBJsrn6PFUqfegtVzhWoY499AZHn3YkbE2NHVnV?=
 =?us-ascii?Q?GGCZ7rLrQAzIpKa471OqMhzyU145bnatQUhF5zYXyxzO6u0JdTfns49rthSc?=
 =?us-ascii?Q?utIzzyjCphUvRXCflfQ2ewUiET1YxIhiATTfgMLJZjcaVkih5h/bP4hZ2Etq?=
 =?us-ascii?Q?/kEzo3sN5w+F3fW18FSUFknMyLNfW5Nldf3eUYnvxEMA2NAZOlST6WVbpqUd?=
 =?us-ascii?Q?IL5pL6Vhdp/6gR909CRU3mERYafqvui+SjK0Pk3KXn2yR6UDmQHa3g0/GstR?=
 =?us-ascii?Q?UtPx3Z+vLyFgkEuXSJmozTSb7cOcAy026gLmBvuW8a9rnQnNvKFZVI+V/cQx?=
 =?us-ascii?Q?IXMdtjcBjR9wgBkn/nwqBX+KHdbIcrKjHPmBm/ynnTY5/wZIjgHuzRLV/BrX?=
 =?us-ascii?Q?R00rVXMedj5cfG20d+Bay1ZJrLx1OHgUTdSesx0/2QIf5V5RzK5z1SHZsqRU?=
 =?us-ascii?Q?jQrOfQeNSLS1PWr+0t5hP4cPjXCRsGU2Y8C5lO3cf0kcNTyHyLG7cPhbm+Kf?=
 =?us-ascii?Q?K3I2T8uXgInGsAj9wo4Kq3Dqr6Ahvbk36FhMVBsz1DMjhUWDE6nWv3TwnMGj?=
 =?us-ascii?Q?JTQc6D7nekTTVka6D2nobhzJbngVJX1O1mddhwcnRsWBHKuU3LS/cQwuIcl/?=
 =?us-ascii?Q?8yEZn8ZMDEK4TQgUpOFG4DyFX6XwKfYl6VjPemym2bpS4oXSQPd/KNbu3+x0?=
 =?us-ascii?Q?MyNgq26LaQQGzEz3rXje1MfMIyhuvslOG8TK6DJhOPOPRjGbefHB7Xgd5sSp?=
 =?us-ascii?Q?iMMPYeYqYPSOwriTD7nN52YSdaCW7hQLmj8CNwNUTJXNgp/r0JbSUA1HNq+x?=
 =?us-ascii?Q?cyToE64HM74Czig+LRw90Kz4yCx7IRkgNDP12BqIaJ/WoiQ8NOBq26HckP1n?=
 =?us-ascii?Q?z67EwluJ1vOGVn9SdYp9qbfcOpc2LruET0+ds1agbMH7YRd1JgedKKDmBEvk?=
 =?us-ascii?Q?BzVl2+QK40XoGL372y7vFEagFGpXopho7hqZpl52X2ZmzZs0WWvcyzoRDmRb?=
 =?us-ascii?Q?bM2417KMIOJUHoP4IaMoyoZ8hUqcGlbQ0S+jk5dmapRawnqfPfEAMuH1f97f?=
 =?us-ascii?Q?jN+xYts46VmwqvwTXB3LI3Xq+iOKLV9iICmlDgBUgeyOM+JkfYHmZFN7IL0E?=
 =?us-ascii?Q?zA3c91P4mZePlwG1OT5SdTW+Jal7bxiNpu0qb2lDQHsc9Y/pqXUwOPUoQIR5?=
 =?us-ascii?Q?ATLSccrAy4w7ivt7F3UQ6Auls+TvNvdNVE2SScBwCHMjV3s+iAZlzzHNhwN2?=
 =?us-ascii?Q?5IuBaSb0R5swG+75Z8Miw+p8No6gNhuBuBHSfQ5fGkY733my29x5DUHXzrER?=
 =?us-ascii?Q?FuaUtQ0CaNZIhxbyAepVh3mLLxD2TiCwEoKRA6GegS52aVYATExWEqO5fIss?=
 =?us-ascii?Q?lEHsd+FSew4pTmtJxpdQY8Ob8sinO6iemUYuwThG+Gc7SpwOdhmThFJzCvh8?=
 =?us-ascii?Q?OyrY4dY314craa9/KWTlE110HC8jH5ykhOuVWZd9TUljxCwaxnyznOzv/X4z?=
 =?us-ascii?Q?Bf3D3Y4+dSEaFPzUWfKHOls3lQoVAk4=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <81F691E9B995744789D239D0ED0F0852@EURP250.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: procyde.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0P250MB582542.EURP250.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f6150dc7-9657-4a4c-35a5-08df5cf874a3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:17:08.7784
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ae2af843-4deb-44e2-be6a-b2b831f2ef67
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SXfAiSlYU0yG2aIeANsw6OrE+E+j0acpnAORE3j1vlE+97SUPCNZpDPivnTmoLtLhKR6kBcT7hyg6snBGQZv3qsiBFopbvhzrx/UqsrUkmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P250MB1398

uptime() advances the write offset (buf + size) after printing the
"%d day%s " prefix, but the follow-up snprintf() calls keep the
unshrunk bufsiz as their size argument. With _FORTIFY_SOURCE=3D3
(default hardening in nixpkgs and Fedora 38+), gcc emits a dynamic
object size check and glibc's __snprintf_chk aborts via __chk_fail
because maxlen (bufsiz) exceeds the remaining object size
(bufsiz - size). Trigger: any `conntrackd -s runtime` once the
daemon's uptime reaches one day.

With _FORTIFY_SOURCE=3D2 (Debian's dpkg-buildflags default and older
toolchains) the check cannot resolve the variable offset, so the
calls silently succeed with correct truncation - which likely
explains the lack of prior reports. AddressSanitizer (no fortify)
confirms no actual out-of-bounds write occurs in any configuration:
the appended tail is at most ~11 characters into at least ~503 bytes
of space. This is an availability bug: any stats query against a
daemon up >=3D 1 day kills it - including automated monitoring setups,
where it takes down the state-sync daemon of a running HA firewall
(observed in production at uptime 2d17h; stack trace showed
__snprintf_chk -> __chk_fail in dump_stats_runtime).

Shrink bufsiz by the bytes already written (clamped at 0) so the
offset/length pair stays consistent. Behavior for updays =3D=3D 0 is
unchanged.

Reproducer: extract uptime() verbatim from src/run.c, call it with a
daemon_start_time two days in the past and a 512-byte buffer,
compile with -O2 -D_FORTIFY_SOURCE=3D3 -> SIGABRT ("*** buffer overflow
detected ***"); -D_FORTIFY_SOURCE=3D2 -> clean; patched -> clean at all
fortify levels and under AddressSanitizer.

Signed-off-by: Henrik Wittemeier <henrik.wittemeier@procyde.com>
---
src/run.c | 4 ++++
1 file changed, 4 insertions(+)

diff --git a/src/run.c b/src/run.c
index b31fff5..0189270 100644
--- a/src/run.c
+++ b/src/run.c
@@ -127,6 +127,10 @@ static void uptime(char *buf, size_t bufsiz)
	if (updays) {
		size =3D snprintf(buf, bufsiz, "%d day%s ",
				updays, (updays !=3D 1) ? "s" : "");
+		/* keep the offset/length pair consistent: buf + size was
+		 * advanced, so the remaining space is bufsiz - size (not
+		 * bufsiz) -- with FORTIFY, the unshrunk length aborts. */
+		bufsiz =3D size < bufsiz ? bufsiz - size : 0;
	}
	upminutes =3D (int) tmp / 60;
	uphours =3D (upminutes / 60) % 24;
--=20
2.50.1 (Apple Git-155)
