Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567692;
	b=0brSq3hxHNFJehQxPX4CdPQ9S88+rbL6z3nUt9WcD4NYsjRN+BFAHrXp/eaBQPlR/6n/
	 Sl3C13YaPhlcFO2MwOsduhDM7tG9/AMHuoVdtBX+PE98Ezj4UW5xU86nLS+l/iyRo6NYS
	 i+ywW1z2lTwLuglyvm/XUOLBWvCN1d54iBuGlF0IGQR2GUDD5D/2cHJk7vStfScvk8eVj
	 WZO8ftSxUg43XIhzQIKyYHyzEkIVDHH36cuJtiOAAC4QikmoY9K9CNyjr4WcxRDG1moUI
	 d2jpD83QWFDGNTicNcwqZyqvSRCEuPHO2B67H+0UHgvmxdb/fgSgoFi7UFcbSRqqBJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567692;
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
	bh=NB/adBQmC2X8CauFTFRlsNPbh0AZFcxldAqw8m9O2xE=;
	b=sIm4Dbzi4WGNSCHk+J72JtyFp3q3fwTZSb1UAx2+NB4iBfHFeCcSh29WO8ViyZmDVlBe
	 9adCLP1xhmnUErBmF+zpQiygGQEbbnrqN3nGngrDUw0pzks1oqCp5TyFEQOLM4koHgJwu
	 RHgJkJIcYM9vCeN4IbiKaHYbXEAhP/1+XxkmPYjjQKCV2wMmABj+O9jHFjkBawwLZpXz6
	 h6IUO7aICI2bSug0imm8VeuWDv9HfWguMCsuFcmAcvgCNvu9BcfK4gpXin1wQXS+ShIGU
	 4krIEs3HKNoFsgklSlnzES5Va/GU/T62B6JNBhSkkK5QwnGzrRnnL/2bi4OsLeyxOnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Jqop9rbl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.24
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013024.outbound.protection.outlook.com [40.93.196.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043B3606A31F;
	Sun,  6 Dec 2026 14:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Jqop9rbl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dwpHPpR7dLi6cG6GSu2HLQaSQJReh0k5qOGpTCFgrxvpBUINb9rAdb5KvOAiAkMiGGoUGuawwncqqlfgcwAoAiX/7Aa4zmeBO6WKCIB3s9XoSCNOHBGAauIdIlVGXfHZ/BaEP4F8XehaxGvGrSpXJMBL2/HtnTPJ/2HngHONObDNXMBk/ihDaJG8jZurHXjic1kfD+Rnd3Xap3gTwQB8wImEJvDzMJQ/2BCodmIplLAxlCKaCvEKS/uGpp5B34dMuUjqT2x2jsuZvDbkW3fAPYmuFvGmACRi17sjDngWxaq19Hk0YuT62K2cqE+7yf93B0yB8iPoFAP0k5aeVrHY8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NB/adBQmC2X8CauFTFRlsNPbh0AZFcxldAqw8m9O2xE=;
 b=vqqKIKe5Q13xjv7Xff1mO3orKCvNzC4r8gbrhnCJqVop0pcAE7rbXM8gH/VwyVfiKin6SgGig/D+DttrE996yE/aYxyDgH4Own6ACL2Tz3da3zDYq3i7Zb0Hb+w1BBEDVudqOEX+T0Vf3wJ/FVVKFztxG/AF4kCMLkH2obLa4cPBFriicaiWlyAvJQ6IsadZAf4m6mBBPnVCcR1a+tKYlEoLOQgTcgEyWkdbJK8fkiFyOI6hlyGJBI2Fa5IKN9rmbbCbhYeB1lP4DQ0NVM7PyVdowk3BHq3FpvMSpMtCBDYvIbN18N7IVG2xNvdUBaFVwmYYjjQDxBwTBOyznXVMIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NB/adBQmC2X8CauFTFRlsNPbh0AZFcxldAqw8m9O2xE=;
 b=Jqop9rblb3KOvThuDTfzox+U/M+kRW9T1/h4epul7Cw+C062TyV2rcQW01rMe8jJOI9UxS+5jPzGcmuGxBBlWGVsGLsJVMEfQPlqTsAfmhWtcN3Su0iJYpuFFEbhoRWcLEnscv/hL6PSsUxuyxshFWrFvdmy+ALdBzpQzb0BOZT8cDmsyFb99rJpOLwDoyuQHJH4E6o1xHd4WZaifIB60j+NnAVuBfd3Qdh0Qr7f6Q9O2izvgJhSh6hhd4IzDN/zhAHhDJk4RSXd30lKuVFF1p8mB4wz7ArLD4d4VgvXKT8NtKMRXPwHJGpC7OpICF/MVcPScJua+tuXhs0O1BGLVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB445413.namprd12.prod.outlook.com (2603:10b6:8:3de::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 14:34:48 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 14:34:48 +0000
Date: Sun, 6 Dec 2026 16:34:39 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: leonard@lausen.nl, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, shuah@kernel.org,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] ipv6: Use the FIB prefix length when
 suppressing cached routes
Message-ID: <20261206143439.GA123532@shredder>
References: <20261202173023.17220-2-leonard@lausen.nl>
 <179631924394.3146.336826619374005468@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179631924394.3146.336826619374005468@kernel.org>
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB445413:EE_
X-MS-Office365-Filtering-Correlation-Id: 41883505-e19b-406a-1f4a-08df53a6142e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|5023799004|11063799006|4143699003|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lypFCOwYpwbRXNulZdCIGHtVTx1rgtFrt9rfcfMDNzFO+0tWiHY3O8LbBwMS7P7UHA8bXpwHnzoT9IIgybgJWEReZtXVqiXUP6Zusfbq62Sm5JS6O4xzFPKsXxLF5e9IRLaQSM7zsArz4NfKm3Gi+OFZ71wvRBfOJ/xJRHLcfHeo7PCZpRw1FlwE7lc6fuluECPakzlq4kmxBNap9NzJHz8/SDhUEd0lU1LpLy9cjakcdfUeqzaggUO3lH1M9qVb4HK7DiNWUl0p1SZvUJIm76jzQqkfky36txIlYrRcMpbsU1tX3DMwSmJEMKQTElPwWuIhiSfbWGWKKL6XclAqkZRILcCYeSvNrE1H031JfzRuIPaiajGrSvnedqZPE79l4qwuvm8n2mkOdU2GC/MjqSatd1T0m3KKIvSb+Ex0LHV1Aut8MqF+bEhj4xUOwKb0FBcr2LibV89TIBDovQPbRGIR8bDi/LjZqy1T/ZfOuqYhk9vt4vwwYqDNiSfjG5/wsrLVO5lWIvxTWZzTmJ4aC5/6qVhQVro959WnGeTikmK21DTmF+//GKsu1+TKFHJFKWtGZEk8L3/SB2brz5zahzbT1lCnht8whwikMSlCXLDAlegrlxBy32IEAwfURGgEFrJSBP8jsBQFa3+CikdFW2Vk4qQkLVnqbUuX9vyqnWg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UtlEdJHgcjR5ryQrm5AGBO5dEo9jxDaSU2xymVRKB0xMlex8HiPucOOk1Us6?=
 =?us-ascii?Q?/vo/ihVC5zeKX7XqxYwT/dXHvJr7L02NOzLdPF55I9OeL/JqMJ/sgO9ycCht?=
 =?us-ascii?Q?PsQEBLN8tlSmyewPPXokd9zSy5IOalsolk8D2nKboqhI2+SJ8BYw8wNfmKvN?=
 =?us-ascii?Q?a3kpAezcuXwmPWrX/GnsnchUhepyGc3jAPfd9G76Vf88xiyYzxWpmgiZhGu7?=
 =?us-ascii?Q?C9KWJVDk6Gez2ddy9BpqCcUFP/lVSvPKP8eUAt2hNeDWWhrF/F3lHMME1IWz?=
 =?us-ascii?Q?0UtfQx6OkF3t2/GY916ELMufon7rMk8t0ItHf3tw7/dyPkhxi094Xn7h9C8c?=
 =?us-ascii?Q?/yn4GnOXTSjxVxR1FLg2KpPiFmK7adqitYedtnY4fr0nADRo2DmQ6BLsPQAF?=
 =?us-ascii?Q?o3s4NkkzNMw4YQhVd4RRMueOgqMPNj0vTZJy7VT9A7WhOryGDEtdCSBR3lGP?=
 =?us-ascii?Q?AnzjcQo9fVGrP0YzeYuNfwpDU+uObSkBSp2Rk9QHcXxVwXY9iUl8J3EsGcEL?=
 =?us-ascii?Q?aURfg6y7zXi31jonAtDTY8LF7bq4wTOPtgcaWS+CCrduzcantGiosU44A8aG?=
 =?us-ascii?Q?Jc3y4kb93/YGSZdkJ1hMOCDZP7jxeGIHS/ha8fEQobECichnTkjog3ejsT4f?=
 =?us-ascii?Q?j0FHX8KEW6v4fs4rTWlx+GMJLOItHsse70yF2x6bu/bjWTDxOQHMA3S0W6vI?=
 =?us-ascii?Q?i1kloZ2bauuu6EwYq2YfGMxfWDGKz4RRLMKsuCxBqtVoh0FfskUscbCpmwdp?=
 =?us-ascii?Q?7vIammlfbLS3FQp24XpQyHLCoNoSRLM3Zve7vNa1X85cDZRRjOJzpRfuJ4mV?=
 =?us-ascii?Q?BbmrL4oR0LXVuQpdXxNLzeLy3AZKYb6NE0jdSLJbpdX04PpR2gK7yxDwn8BB?=
 =?us-ascii?Q?jP08IeHv6iIs3TxhIR/0HPhk3Umtmnk5S3bWqAZnG2zWYxsqbj6FZvrQrt5K?=
 =?us-ascii?Q?PqzmuEmWsAn/tVLliu9UEQPOr0hxtjyhy6Z2ZWd/x68NsmJD5omqc4nU/UTC?=
 =?us-ascii?Q?UIRgaNvV5F0eMLndj4mVYTZOJ/sbElZf3MNeBatK4vVBQjzvkYDiv1qXqycI?=
 =?us-ascii?Q?84M5Wds1A4Y1IWIkq8+NOC96PnhXDMjFe/ubxsC9xZhvkA86Q0DtBjM5iss4?=
 =?us-ascii?Q?BZNRAdRdyGYgKM9IYExRKQEJ/gu8jk5En4g6NqzyiBqHpVdFz7SfRQ7ykRST?=
 =?us-ascii?Q?xIZPw7wfgYVFQXPCsaQs7e2GzxfeK+NPnPJW6n6O7FOxjWGVi/zGjibB/KPG?=
 =?us-ascii?Q?JzBZy5v4mV/bE7Od5dS/KN5OPoTDNHxpwg8iOfTmYrL8o1C+SNkCY14qFVBj?=
 =?us-ascii?Q?lgCmkt2jzSjwmHj9pSL6v8d2+tOm+Nc2xsoM5qUCjakfzQLTNwXChHBc2YDw?=
 =?us-ascii?Q?Y4kwTqPpmTnRipl4AkvSp0Bg3qYkmbskKNVOKhs1otABe3xaM47WBBjpGhCE?=
 =?us-ascii?Q?jIwAW1TkteOnJBQXlx/oAgMVuBDEhEyzfxGM5mhUwUkn1L8djZGZRwBSFBhM?=
 =?us-ascii?Q?VdP/D4aQ06p3P/pEzx5by+YyIW9FTfF2ivf+Uxy0c2U2HPGcrBnq5rqCjvaR?=
 =?us-ascii?Q?D2BUBWwN8s3gQARPnrIsIwfhrEsO/wWNQs2fHWrzjTohno4Qj/pC0hcQG4gQ?=
 =?us-ascii?Q?mm0WqDlJ8cVKKbioT27aUI+BrjcvxnvQ1yxVeJNaiEqL9GlQN8SzYDpU4frf?=
 =?us-ascii?Q?9SlgDXovk+sqJ0k0Blxg/oRg7BXfO/Bli9D45m8HFf11FsgD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 41883505-e19b-406a-1f4a-08df53a6142e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 14:34:48.1248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MW41nInOJeKj1vdz56MUu2pwykDf7GekqTXiTG3EZcrmCjDxaZpZn1DVAetQSyoL0643ETQyJ4VNPk8lC1GEhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB445413

On Thu, Dec 03, 2026 at 05:34:03PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Is rt->from always the fib6_info that was matched in the table this rule
> is evaluating?
> 
> When routes use nexthop objects, the exception bucket lives in the
> nexthop's shared fib6_nh. Every fib6_info that references the same nhid
> shares that bucket, across tables. fib6_check_nexthop() says as much:
> 
> net/ipv4/nexthop.c:fib6_check_nexthop() {
> 	/* fib6_src is unique to a fib6_info and limits the ability to cache
> 	 * routes in fib6_nh within a nexthop that is potentially shared
> 	 * across multiple fib entries.
> 	...
> }
> 
> ip6_pol_route()->rt6_find_cached_rt() finds the bucket through res->nh.
> It then matches only on daddr, plus saddr when subtrees are enabled:
> 
> net/ipv6/route.c:rt6_find_cached_rt() {
> 	...
> 	bucket = fib6_nh_get_excptn_bucket(res->nh, NULL);
> 	rt6_ex = __rt6_find_exception_rcu(&bucket, daddr, src_key);
> 	...
> }
> 
> Nothing checks that rt6_ex->rt6i->from == res->f6i. One bucket can hold
> exceptions with different parents, which is why
> fib6_nh_flush_exceptions() filters on ->from:
> 
> net/ipv6/route.c:fib6_nh_flush_exceptions() {
> 	...
> 			if (!from ||
> 			    rcu_access_pointer(rt6_ex->rt6i->from) == from)
> 				rt6_remove_exception(bucket, rt6_ex);
> 	...
> }
> 
> Can the bypass still happen with a setup like this?
> 
>   ip -6 rule add fwmark 1 lookup 200
>   ip -6 rule add lookup main suppress_prefixlength 0
>   ip -6 rule add lookup 100        (VPN table)
> 
>   table 200: 2001:db8::/32 via nhid 1
>   main:      default via nhid 1
> 
> 1. A remote ICMPv6 Packet Too Big arrives for a marked flow to D.
>    __ip6_rt_update_pmtu() sets res.f6i to the /32 route and res.nh to the
>    shared fib6_nh, then calls rt6_insert_exception().
> 
> 2. An unmarked flow to D matches the default route in main.
>    rt6_find_cached_rt() returns the exception from step 1.
> 
> 3. fib6_rule_suppress() computes plen as 32. That is greater than 0, so
>    the route is not suppressed.
> 
> The traffic then leaves via main instead of falling through to table 100.
> 
> The opposite direction looks like a new regression. Suppose the exception
> was created through a default route (from->fib6_dst.plen == 0), and
> another table matches a more specific route on the same nexthop:
> 
> - The old code saw plen 128 and accepted the route.
> - With this patch, plen is 0, so the specific route is suppressed and the
>   lookup falls through to later rules.
> 
> The fib6_table_lookup branch above already uses res->f6i->fib6_dst.plen,
> which is the entry matched in this table. On the rt6_info path, the
> matched res.f6i in ip6_pol_route() is dropped before fib6_rule_suppress()
> runs.
> 
> Could the matched entry be passed through instead? Another option would
> be for rt6_find_cached_rt() to skip exceptions whose ->from does not match
> res->f6i.

Yes, I mentioned it in my reply:

https://lore.kernel.org/all/20261203090236.GA2961542@shredder/

Let's handle this issue after my series is in net-next.

pw-bot: cr

> 
> The selftest added later in the series does not use nexthop objects, so it
> would not catch this case.
