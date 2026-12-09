Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816021;
	b=iDpGQ7/DhSGNviYJi8NrmreFZXQ1X+ARAlCdwhF8GVXPe48tKLSnpTi2WawITENJFjnr
	 oYfd5pRN3jixfhuF39bOMzxY2yutP0CghZE7UqVY+npYYEQS2Q1EEG413YxqQhcFNHu7N
	 2cfx8HRKzthgBo5bPmdERsUVuaJDyt0bES4vZMjmwR1jxJOT+QOgHyZLa/RPEVjAkddRJ
	 PxXtM2jRtLWhDLJ0V3furls8xsU5jP58NFjkEJ2HDynRpL+xLB5Coh+EENaHB0Lud9pVO
	 vkZreTRykrPtCGmYXRTjCGIEvnxj6r5U4inxsDhq4mzvy3poBMvkMWgjs1JfxJ8vz4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816021;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Ke+hWO6hj8UPW3SfFRH+2GKCh+cgvBEbRwoWvx1C+mQ=;
	b=WBFVKuu7NZF2H+EuynRZo6Thb+4I+1NwIWk4rd2eHkqjuon4C0Q37IWfS6XbxIim3VP4
	 yYX5OqnPIAY9dc0mOOs9f/lsiHi+QgoXzDw4/70WQTcnlBllMAOfzZDORCsT1PXgGCqgy
	 B+y/PVHnddwpj8UqR0B4jhMZn2w17JsDoLJ83ex/75Jvp8+jUk4rpv4SyinSl9gKWzYpK
	 XNTl0+OITjWcgB9JvpOefTWrkcsZCqMUcAGHN3DgN0euQrPIqA6Fi5HhF79DZ7yLU871O
	 zseLsjsK7ftTRwh6ehEvXByHwAOE57Ri/bml1Re5Wt53WCFtsA9CE+dFh3cxTCYzpfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Bu0opYVp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.34
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011034.outbound.protection.outlook.com [40.107.208.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D351606A684;
	Wed,  9 Dec 2026 11:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D351606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Bu0opYVp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QtmKmwWLIuDUfC1XE0UMkxhAXObOCIyZbia20vjojrZs/GQM8sg7JkhUI9/eYKBDi+DL/aVqhyv5VjopmqXoFdA1TfGEhKK0I9ncEUT8gFaFeA/7x8YA/eElVJiZIQ7xDEybFuPI8koNX/tHUJyk4pWyIA1gVweGxDrllG25nXhoKeSDOCDXl6k6/X3Mj6b3szarG0JZsWTrkbWm8VQNF/PfX74zamxTeYVD/dTIagW4/V0m0Uxcxo26pviRq3v3tppTdN+TqkwFSioiv/CJqqE10t6c1k1Mt9SJAIqzGGgM4bI9eg3dkj9mmHOWM3bqwK/lzDzkpTAfhCvvKNmJSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ke+hWO6hj8UPW3SfFRH+2GKCh+cgvBEbRwoWvx1C+mQ=;
 b=Riwb6Q1EWJX66TlBJRrTVVtfzhK7faaJeT/8YYZ+AFcFr9t6g/9l6sZ/bu9GZUERsw739vLOOxsiLy70GjVK0n42lxH2N3hwBZAFSXAL3n7QLlKKoBEJonSRaefnqTyfQDZQ+8T4PJGHpugot2Edz6V74F2EjBk5DSjKYb8BjgbP1R7U8jqiyuwqg7aqeV2kg7e6/xynrLdCyKgT8fqzwCoM6PbSHQrnu1Jbj8gQ3nmmZRIbapVNXDPm58ZE4OYP0XV6f2IbZJaRQo2aBrzgFpQ7C7++H3kDRlSMLMiIA4vDaafN3JzCwE5VhqQhrkeu9Rkp9nHYPb64uTIEUH/9jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ke+hWO6hj8UPW3SfFRH+2GKCh+cgvBEbRwoWvx1C+mQ=;
 b=Bu0opYVpRYy/b3BvlYVvnFo7lHh6gGAtyh8EhGMS3aAZhHnNiq/9ngbee0auQ2IlUvsme4HajSPUXhIIRIsYWEgZSQgDO6AIxoFXpTjJN66/H6kXRMwdFQ5iDW9u/fj12ifqwmYOCgg2+5uyjN1h+hcrAfxq7nqzzJS5SH8Lkdp5KS/Af7b4n22J9AWOoexbJxlOafRUoOE/qDgD8Y1f/Cv3Y6ovHpxiPKVII6NItOdj4U+IvnzrLidFGlq+rKYYmsAp33tsq44ldkQ760nir87ONf5MxWpiYZ1buEgDJwo85hZtZmvj3bnCsaQCenVosSnuK0dVQvsuTX+1xl3iRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA1PR12MB8287.namprd12.prod.outlook.com (2603:10b6:208:3f5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:33:37 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:33:35 +0000
Date: Wed, 9 Dec 2026 13:33:25 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Mathew Kastrama <mathewkastrama@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org, Leonard Lausen <leonard@lausen.nl>
Subject: Re: [PATCH net 1/2] ipv6: Honor throw routes in fib6_lookup()
Message-ID: <20261209113325.GA1525733@shredder>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
 <20261207203438.433842-2-mathewkastrama@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207203438.433842-2-mathewkastrama@gmail.com>
X-ClientProxiedBy: TL2P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::12) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA1PR12MB8287:EE_
X-MS-Office365-Filtering-Correlation-Id: 408ff7fe-ba9e-4561-566d-08df55e842a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|5023799004|11063799006|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261026140227099003|261026121527099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	zVCY4sNhWUC1ULoYqjwFvaRDN7jrUu9GpYXv5gd95A/E9LdVAiCzK6e6NsZOelcz0zhww65BrjHyfTJu2m9pHO2fRKAzg63SMoj5pugN5cIBdu+Cn6sTFOQvPoNb4qwL37fHjaYDym4uIPb6VLNx1FAYDAZWkrREDz3AUv53HPMPOkj73AWe1EgNlN81QUlnatF9LyaeiIue31LkfnXbIYJC9y+INLBetfvVqf7EpRe7+4nVrBZ1TyN1V2R8KiUFyANW35plLyqBbpEJDYuPypaWSFsFx3LxxrWbbTxtxi99kiFCPMYUluNmPeo4GUIRgLxA4aAfO6C1xkZvqQgzne+Kg7hTq7kexyZ+nXIMuD2lrkfBakH94Jjx2DdpRMp1Vsftmen3hQirZRKlq/tIcA2hjyaDxPCjVTRIMUgraNxmZNDB54pRvseP6VUteROh/1NJ7DbpDP8Ydm/83d/hQn4T2419NFexA3S38VnRu8fbPK0roaDe+jm9yMhF/IV++WohgZT6GAFoQyHiy5O1btyaeTj+xuGZEgvJVh5troYs9t8yeNvCky1aoeEG8DZDWlouTa3oueGFBUn6aUPp+pXnVc+DhiPqnku1Il9mWrqjXNM/Agcsnca8JbmGAYXJ14ietkmEFQ7YE00W+vw6jdYEYBwmg3F5H9Ssy58eMd8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(5023799004)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f9mL/eRS+9XXLx827OAzb8U+34PSObMi0cGrkZDsel3Nn9Fe6PYREgwzTP1H?=
 =?us-ascii?Q?22J2XPZ3fCivigEbM0PTqiZFdzrVgqwwZSYF7GwX6ujaJfTnKtoLu5Gmn5ct?=
 =?us-ascii?Q?iZyHNUqIw+04yiP4u5xCf3TbAzh6eO7lFJQLS7Eg8aPLGmeU9agoXhEGRTR1?=
 =?us-ascii?Q?79RJRyRaLWnf/eGTAIdLN/X4CMTB5hW2np1RIaC+993cJsg6LFMxpVpHaeOZ?=
 =?us-ascii?Q?w/BI5zyzQym/A8PCLmkAzr12RtS6aneRaTig6PzLaMLOqVqLD6p98MvgzW95?=
 =?us-ascii?Q?UFh99xQEm91aF3fj+Nnk+ypQtGg7O9AO+R+s4yjxi9b20+TXJhh8unfNrVBy?=
 =?us-ascii?Q?0Us0k05XCn5mSGxfxnOnWZD00/fVO29Z8eLAo+E22b2l4YVQBxb9Q76PWFdz?=
 =?us-ascii?Q?2LkTLGbLuoWxjWa+WcCJ0AZeIoDvzQSx+rIWRNonOptIbON7ACmYxtx5QHpA?=
 =?us-ascii?Q?NFFNxe+PZFg8f/z1q699IXb+rnuI8Y/LHS2DniIp3g3HbWYUFiAN1kPbD0Mi?=
 =?us-ascii?Q?XRZXy3/Scl3C4eWvPtJ9IaYqu//PUsru6hdEtp+gZDfotsTYsi7UXr1hO7zs?=
 =?us-ascii?Q?AAkVdUEZJUkbzUoBndqJkzcSG2DOjUDbpbob49Pr/2GhK12errZEUENlysth?=
 =?us-ascii?Q?fq5OjR6lAqcRkcvplAuHJimFsAoDRM7KlsInRW2EJX3Q0DNRlU0dEon83tjL?=
 =?us-ascii?Q?uhbK/V3degtzkSLl8Zc7jyl3jzr822P3l1u8K+jVVVve7JhqG79XfCMsJTt4?=
 =?us-ascii?Q?H3vO+qzzIDMoyodac/wdDSExgTd36RIFHOtWNwVXfs3naZzV4xYJmxTbgEjR?=
 =?us-ascii?Q?dk74ndKvidJtP4Gb/wzfhGzI4O3mOEp/gFBEPf/u/QvNjlmxL8kAbZtc7nu3?=
 =?us-ascii?Q?TyvyA4e9+sU1OGhteFYfF/UldfyqREbPfjUPPiotQlQexmrZLs5Eqn+uqLJZ?=
 =?us-ascii?Q?tZ1HqzupVcQ0X7MGMFZcevEk5IMEp7lLtJpBaNaoBJKPgXBoZ6HTCug9qgv3?=
 =?us-ascii?Q?LJVYGkKFeyvvhnmzJB572xCADVrTiRtqHq1XoMQuAuG03G3hZOt1iuUCo6Sb?=
 =?us-ascii?Q?W+FGpDZma+UrPbfEmLcQCmJiUINjewusCDyIKr9JRrZXQZfDzgZILZxNBbwF?=
 =?us-ascii?Q?no6mqC+k180LPVxuOanyiFmG0+snrWjQe4ZqNRTdKMZLJgyjYdRtm6Sjd57N?=
 =?us-ascii?Q?i+c95nLq1aTQZkXYGazjD1p6K9qVbK6jA851R41zFnACCIqAL4CU6VoQvYDU?=
 =?us-ascii?Q?Ky7S093d38ZIfnHuduqVAeo7xNC0ehwbbvLeyMwPnFMspccalz0aVyF9veMT?=
 =?us-ascii?Q?SsUTMNWIauaVBf8zJCO75vfoJwwa7fOkgEFBWeW0SJjAQY5lg0EL7slGxbsC?=
 =?us-ascii?Q?NrR2Txo2cbJpFxLOAWmHG6UoaIXM0JQkm7KY6lRc2gxTfX3CT6BxAOIb0s+s?=
 =?us-ascii?Q?7Tg7L+I2zkZxRuBzV7SYS7TMaLmQDwigoChzqSSBV8opWD0JHK0EPhMSewrf?=
 =?us-ascii?Q?xWIXT6dK+qECSsfiE7Tnl6HmFMyu5M73dfPZEeb4gJPqGaAlWO0+0plx+6Kg?=
 =?us-ascii?Q?Pt8+JdeYPEM3ogEkuehmqlcKa0fMNx8m3ahYug4A5m0pPBbbbx01qLAHpfPS?=
 =?us-ascii?Q?2ofGFWKrt63+d9FFjjesnBdHapg130IXN4fIsHvL2BOqtfu2BLrw4tvOFseW?=
 =?us-ascii?Q?4O0c4qpLMthnSNtlmo3qAgAsM4ORxyJwAJBk1DeznKFQlqSb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 408ff7fe-ba9e-4561-566d-08df55e842a3
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:33:34.9949
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LxPjBeNIVG0f8VKSeCn5yF6MICqzENN/lrtZXD71/aFddtD0/Y+UiD0FxUxL6bQSAg8AcfAi2r9TlxJAKYy/TQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8287

On Mon, Dec 07, 2026 at 10:34:37PM +0200, Mathew Kastrama wrote:
> When custom FIB rules are configured, fib6_lookup() performs the lookup
> via fib6_rule_action_alt(), which takes any result of
> fib6_table_lookup() other than fib6_null_entry as final. A throw route
> is returned like other reject routes, with RTF_REJECT set and fib6_type
> RTN_THROW, so the rule walk stops at the table holding the throw route
> and the caller sees a reject result.
> 
> ip6_route_output() and IPv4 continue with the next rule instead: there
> the throw route yields -EAGAIN (fib6_prop[] and fib_props[] for
> RTN_THROW), which fib_rules_lookup() treats as "try the next rule".
> 
> Since commit 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to
> fib6_lookup") the nftables FIB expression uses fib6_lookup(), so a
> reverse path filter such as
> 
>   fib saddr . mark . iif oif exists accept
> 
> drops IPv6 packets whose source address is covered by a throw route in
> a table consulted by an earlier rule, while "ip -6 route get" and the
> IPv4 equivalent resolve it through the next rule. Tailscale with an
> exit node installs exactly this: a default route via tailscale0 plus
> throw routes for local prefixes in table 52, looked up by rule 5270.
> Replies from a local TUN or container subnet are then dropped by the
> NixOS firewall, which uses the rule above.
> 
> Return -EAGAIN for throw routes, as for fib6_null_entry, so the lookup
> continues with the next rule.
> 
> bpf_fib_lookup() calls fib6_lookup() too and, by code inspection,
> returns BPF_FIB_LKUP_RET_NOT_FWDED for such destinations; this was
> not tested.
> 
> The bug was analysed and the patch drafted with an AI coding assistant
> (Claude, Anthropic); the submitter reviewed it.
> 
> Fixes: 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to fib6_lookup")
> Link: https://github.com/projectcalico/calico/issues/14122
> Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>
> ---
>  net/ipv6/fib6_rules.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
> index 7efb0515b..8055a9535 100644
> --- a/net/ipv6/fib6_rules.c
> +++ b/net/ipv6/fib6_rules.c
> @@ -191,7 +191,8 @@ static int fib6_rule_action_alt(struct fib_rule *rule, struct flowi *flp,
>  
>  	oif = (int *)arg->lookup_data;
>  	err = fib6_table_lookup(net, table, *oif, flp6, res, flags);
> -	if (!err && res->f6i != net->ipv6.fib6_null_entry)
> +	if (!err && res->f6i != net->ipv6.fib6_null_entry &&
> +	    res->fib6_type != RTN_THROW)
>  		err = fib6_rule_saddr(net, rule, flags, flp6,
>  				      res->nh->fib_nh_dev);
>  	else

The ip-route man page says that throw routes can also be used without
FIB rules:

"Without policy routing it is equivalent to the absence of the route in
the routing table"

But fib6_lookup() doesn't work that way without FIB rules. It doesn't
continue to the main table when hitting a throw route in the local
table. It also returns the throw route itself instead of failing the
lookup (-ESRCH, as with FIB rules) when hitting such a route in the main
table.

Please test [1], fold it into v2 and adjust the commit message
accordingly. Please wait for the AI review before sending v2:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203438.433842-1-mathewkastrama%40gmail.com

pw-bot: cr

[1]
diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
--- a/net/ipv6/fib6_rules.c
+++ b/net/ipv6/fib6_rules.c
@@ -85,9 +85,12 @@ int fib6_lookup(struct net *net, int oif, struct flowi6 *fl6,
 	} else {
 		err = fib6_table_lookup(net, net->ipv6.fib6_local_tbl, oif,
 					fl6, res, flags);
-		if (err || res->f6i == net->ipv6.fib6_null_entry)
+		if (err || res->f6i == net->ipv6.fib6_null_entry ||
+		    res->fib6_type == RTN_THROW)
 			err = fib6_table_lookup(net, net->ipv6.fib6_main_tbl,
 						oif, fl6, res, flags);
+		if (!err && res->fib6_type == RTN_THROW)
+			err = -ESRCH;
 	}
 
 	return err;
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -376,6 +376,12 @@ struct dst_entry *fib6_rule_lookup(struct net *net, struct flowi6 *fl6,
 int fib6_lookup(struct net *net, int oif, struct flowi6 *fl6,
 		struct fib6_result *res, int flags)
 {
-	return fib6_table_lookup(net, net->ipv6.fib6_main_tbl, oif, fl6,
-				 res, flags);
+	int err;
+
+	err = fib6_table_lookup(net, net->ipv6.fib6_main_tbl, oif, fl6,
+				res, flags);
+	if (!err && res->fib6_type == RTN_THROW)
+		err = -ESRCH;
+
+	return err;
 }
