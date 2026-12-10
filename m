Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910111;
	b=SebywgdGU9l4O6SQ1sUqwMbeAD+k79ynDv//21EM4sktKUnc+77ako1Rs1r3xgFLylec
	 tKgOHyEWRIE5XazzEoTkHFRT6MnQj0H5fwmol7EaKPDIi7zbORIO+Mlg0KT7zV5z+ind1
	 emts+1k3V0qqj5g0GTUpUxt5yleZBTkAjQWiaokzSTm0SOCWOH8V1b/LvHT9RzC/kz+/0
	 TGZokgnFvR0tG8DhqNkw1mUk0HNdqaFIa+k9QHxDP+q/1G62s37GVZQ/GTHW+1mcDqFUk
	 BFdnK9yr5ee1ffAjvutrzs3jYKiA/gQe3iBj/RjhQ1L6O9TGxAEnclt6skGxflpG9aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910111;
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
	bh=nCwumZhI8AC/aVQXL8Qi82s3KhV9UkmhFZuMiOs1Tk0=;
	b=Ks+3uiMZ37UEbFvlrr4ShBSXuuzRZSbnqqnCU2Rka763SY3qfKng1+m1s4cPmV1nb78n
	 Buh0J5jyGT/wAutcWn+siwCPvGB1e7YNn1e7A5sIDsdn0byLTgOEdd1idI8nlhFDF3Pbx
	 G0Nlk93thOcGAenjxZESzGFC1o7GEhrxt/1JRNFGsulmMrZE+kbpq5eSyaPEGpBkjpDft
	 NmE/okGbwJO2KyZxJurWdT4xliwI20Gamn7CSLoobWmLihKk8lpJKT8+QR4FKduDFRlDE
	 4v+VvXIULdzJPTdZD1IBjXf77Eq5wAlAyRy7v+RrAB3HJr29qJi4VIOJN/IM5jVY6fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pLV5DUJQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0055F606A329;
	Thu, 10 Dec 2026 13:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0055F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pLV5DUJQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gQ2StdA466X4JSGmSxoFNJ/TOoK881UCIH6EVMH/IPZzgo5FpZ15qYIQ6+pLq3IWg42t9/tqnDR9tlnWHPp7ObvCbZ5Het/3P/D2++uXbDeCmjaJo7vr00hZ3ev7Yam9qFla3G9Aeu6FIK6kFgep8aHpieyu+r05S10QXPsd/WmsBeW4m35EK0qpByc15Jgihc+Pu5oJTLQFDLWYJ8yKwseUyDjbqEqd6RWYm4tXTbcVXsgY8m7anSrDGPKUPZE4lVxCp9dPL1Oquig6Cv7RFkrp5F71w7Hn7PYpOY5BgeHVRFLKl9pSCrZ0IWNV7ME1PCoXTOHzT9VqGUmGket+GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nCwumZhI8AC/aVQXL8Qi82s3KhV9UkmhFZuMiOs1Tk0=;
 b=jocDQhPFjsGwv3VX5Q/GA26nnVrmQNE9PxbtZ12z0l97ShEOZJFKefAJmmLGCs0J2dXk8fUk6eynF1QmqRRK1PWIt1fcqpVx6YL7eGcXTY/tOBHPqA1AUjsxjC9Gu/VAV1+e4cAFkaHvvFRRsTjR4ajWJAM99tu/A8wtyICQq8+rtpfDiA/AMntTSArzVw2vQtYOq/8RWqpR5PrISn5EVf5u1S96djN9Df9pL4ufKhriCtswGo2Tg3hRdpV5AomRrvZ8G03/ZmuzM6+74dDzAJUBHCk9Mo+jUsKiBezayHpq6FTiqcasuRdw0IuDyoJXZg38aVoZfwVlllKj+2jURA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nCwumZhI8AC/aVQXL8Qi82s3KhV9UkmhFZuMiOs1Tk0=;
 b=pLV5DUJQcDr0DOSLQfMjHlpY/tlVccl7dKMyO+N/HY698NWe5zQNhbfu7wbHR1Mwi1cvqasnn6Y4nIUlPMpH9tvLf+YOQTBpJkMhacek5SjKPNkf1bpWC2qMMJADcLeaZ6chKUEcYdExuKTUFoKCmpiu90/ZSPpEoI1JXIdcwUyhAIEXbvSQHq/viISaijAUsIrukqPAr77hA/uAKb+MwkMv2V6KCqlgVIAtrqjXXvZerFEGX87Yt8qmLSDC3BSHrCXCLGxflkyzSYbgsbaoHJZFHiNKBVLHgh8KXbBgVAbYUz7aIdVCMtkBb97/Lr1VkLDXZnIvkVo1nivNN6QKkQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB6231.namprd12.prod.outlook.com (2603:10b6:8:a6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 13:41:45 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 13:41:44 +0000
Date: Thu, 10 Dec 2026 15:41:35 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: netdev-bot+sashiko@kernel.org
Cc: mathewkastrama@gmail.com, netdev@vger.kernel.org, dsahern@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, shuah@kernel.org,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org, bpf@vger.kernel.org,
	leonard@lausen.nl
Subject: Re: [PATCH net 1/2] ipv6: Honor throw routes in fib6_lookup()
Message-ID: <20261210134135.GA2171636@shredder>
References: <20261207203438.433842-2-mathewkastrama@gmail.com>
 <179689180888.3148.1913743122624832473@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179689180888.3148.1913743122624832473@kernel.org>
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB6231:EE_
X-MS-Office365-Filtering-Correlation-Id: ec75a94b-1359-40c6-956b-08df56c35470
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	PaHX2fV+Dm4u3qVop0ADoMs9s10uGnWmsFd3UPW6dV+WvjkXDSOHLmGZaG7zM3fyDriNFAcVQv+s+ECzQMKSoJjSUoVoOTyqlqauMwn1dy+j7wdVzlr8TN2JtVmbeGmdxKd63Z2V3nQBmxLKUYE/6eVBbfKPEL6PktLNHkBlt8AC/a1P8KAlnXAr+1lhmMhCB1traTdnbWSbHdV9azz1sBGsZ34I1SUxM1yr/SNsA6vM6BUSd8777fEY/po9xy3A0jsLwBMSOAgkC92eBf4Y6ym/OeEc2X+L58q/mHjlIwVC/u7RG68HEB2RpZiPOTNzz1lrh209VF8hSfwEvIUMTdy6I1CspE4RRe+DbQzbxk7ujWzceWzlHWP+OHpUYXDm5lkRCMOu8zJ7tV3VCziUueKdgzAKSaGP5FER9R3LapSpqPl89EMqXfXrBaDjUH/yI9SjxxB1MNMlVzbCZO2FbKwec0wz5DBXNiCPm0OIr7JpanOykJf0aTGokAIfoKGPfpit0GelgNibwa7svlnLc95h7a65UuyLcICcJC15dzuUSDo7aygs3HxFffOUdT3v3nId5xe6sXk2U/cOZsjMd0h/SclxHoYUyi+ZChTye/PRLrxVz44kk1KdcIJCiCeGZtJyaEJgsXTqwIRxIgDe0vM8zC+QkZ+0Vd8Qjp4uvyc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YqT2oPkMj9174glA9VDOQ2p2j/0A48dvPoWNjIG+gPHchuBqMuiYj27DqFkK?=
 =?us-ascii?Q?Cb5PkEuj24u8DCav7H3iSfyTimZRXh05eIpnNB7IipOZ+cy4wJos8EFz5175?=
 =?us-ascii?Q?XdLkrFDQVYH4F1X+/u+XJypQ/L53GK6GD0jrqUlE/O+qbML+d0me26dqmwGd?=
 =?us-ascii?Q?Agwus0IeI5nXz7dFkpGDZ60cuKHEAPyWfqxCpR31IDecIUeX7tJvbZ+y8XU1?=
 =?us-ascii?Q?O8ln5XLjn9wYhtVjNYeycZpRNcEI51+N40x3YC4YOn9YcxcFzfBiolahc6DO?=
 =?us-ascii?Q?Injc5Q/0CBC6qYPY76oX+gr06/CQsQFeFdFwJe8CFbCERxend44CQtdbbjs7?=
 =?us-ascii?Q?HuS3eB7dsFZsL0Y+lC6FvGu/I6/L2pgN3ICO+r3OOEqjGTPivcL2y8WpE1qi?=
 =?us-ascii?Q?4bkAI4/qwhtaoF9F6nwGq4dqQ007MWuFbEYk8XPEbkdSnvHgKvXRit4z8i76?=
 =?us-ascii?Q?rjihxl/y254F5mpIaPXon0rgD5ToWSww/k3tZAQkxLf3yqFVLEiffvtqt5W7?=
 =?us-ascii?Q?YFv4gR05f10GDTYyc5g/N1coN6oyOGyX/e/ol+juUQ3wY2iy1pIhWmG6Ik27?=
 =?us-ascii?Q?+hOdwIgnQtXBxCrf4CRF9gS1YP/XLsSBIOk8XQe6E8iSPn4L3S4EosTE2PYb?=
 =?us-ascii?Q?2kNr3PDHRqVpCI4s2QbyD4t1IXLHuXo3sTbAiplEDlA6x1zvFC6hN3gl4okP?=
 =?us-ascii?Q?y0+24uIgdw+8dn4PUdI2WuKYo33j8Zm9ct9XqgRfGmB20q6aZG0xxQA8iKVr?=
 =?us-ascii?Q?0hryaNlh0u0W8cved9lKg84nrcAHAdG730f3FR8k7ap0jS+DzydYaI7x6InZ?=
 =?us-ascii?Q?/eh0rAtC+OfDgbAzxyWL7LNs9cYYV2Afr/nx2CnrYswmAcp3QGAvNKZX9xYg?=
 =?us-ascii?Q?+ls+HijlWcT4+4KUjvhbVBSnAiGToniEQoQMgHqiHqP5kHQfqqXGu5MEzlAC?=
 =?us-ascii?Q?Pnv+gK17W64+pTud8Mu4z1zHFhiXl2+ra4UDRNGD7PzEPH59pOQ9qdAT4RNF?=
 =?us-ascii?Q?6i/IZcH8w8t22JZv/DJPdhYmHUs9JY6UwH2Ie1LzdVE2SodGcyO+gKdZsVWT?=
 =?us-ascii?Q?SFZZqCqN8EVduXezeRB3QrqM+W2A27YyQMr90JZJRaxYoB3+XEOzxs5VbVsg?=
 =?us-ascii?Q?Pmus1aIrNfR9H7wVUOAEtN8KlD09nkBKTNQz121pXCX2xxFonClEuj4+IDCB?=
 =?us-ascii?Q?QblyKEsCpzbcdL7FMJz+jprRw0Kfcr1HcuN4lfmBzvVYJgP9DX8sWGsZ0m3F?=
 =?us-ascii?Q?NGDrsBIPGIATGHE7YDgnolS5inXlnwDFZanVyulOqxC3xrijxYa6zstJJTO+?=
 =?us-ascii?Q?tlOZyR8i4Kp1xuF2UJcReAms1MAFahcgbIiYsRcoH8mfwBEYTSJMOB3kb6kC?=
 =?us-ascii?Q?0xW8ZZYR7PVNnzUM8IRA3bTfgReH7bTkDlsek7Zty4ofXsn+TIhFSt55dnJr?=
 =?us-ascii?Q?Pp754LdIZBjy03x+q/byY32dKu9J7TiZfA4woCVCRoDg81N74G68quAmbH1M?=
 =?us-ascii?Q?q6Q0k48kWW/xMQJfZyK7JmuTy5yspyk/IRc0TXvYymVctRFHbtbWpQwPKyPN?=
 =?us-ascii?Q?qggMLJd8XfP7Kg36cZ/w7PiPMYLDuOygf7Vnd34wdEJ/q30Bz6PqRMglLnlD?=
 =?us-ascii?Q?vasv+wXR3Swtytk0IrQgyiKAR2UTajznplOGDR3BS24BXRoVcHODmDUGlqZn?=
 =?us-ascii?Q?VPyBpfkXqjrjjWHJwzhC6/aSwG8rzXwM1+NRf1YpLWpe833g?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec75a94b-1359-40c6-956b-08df56c35470
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 13:41:44.7590
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T0NAIWst8MIk0mp61rRS8Wj5ZWWnVoWluG/jAp+Z1ef1m/MkJzcgqFXq3xUaXs6Q+Un41dgBngUCGVOHYUWGZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6231

On Thu, Dec 10, 2026 at 08:36:48AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Should the commit message also mention ip6_route_check_nh() in
> net/ipv6/route.c? It is a third in-tree caller of fib6_lookup(). It runs
> from ip6_validate_gw() when a route or nexthop with a gateway is added:
> 
> net/ipv6/route.c:ip6_route_check_nh() {
>     ...
> 		err = fib6_lookup(net, cfg->fc_ifindex, &fl6, &res, flags);
> 		if (err || res.fib6_flags & RTF_REJECT ||
> 		    res.nh->fib_nh_gw_family)
> 			err = -EHOSTUNREACH;
>     ...
> }
> 
> Take a gateway covered by a throw route in a table that an earlier custom
> rule consults. Before this patch the lookup got an RTF_REJECT result, so
> the route add failed with -EHOSTUNREACH. With this patch the rule walk
> continues, and the same "ip -6 route add ... via GW" can now succeed.
> 
> That arguably matches ip6_route_output(), but users can see the change in
> the control plane.

Nit pick. Can be mentioned in the commit message.

> Is the Fixes: tag also too narrow? The condition changed in
> fib6_rule_action_alt() comes from 138118ec96cb ("net/ipv6: Add
> fib6_lookup") and effda4dd97e878. So bpf_fib_lookup() and gateway
> validation have behaved this way since those commits. With only
> 1c32b24c234b listed, stable maintainers may not see that older trees are
> affected.

Fixes tag is fine as-is. BPF always used fib6_lookup() so it's not a
regression and nobody complained about the gateway validation since
v5.3. Consistent with commit 94df5595e31b ("ipv6: Honor
suppress_prefixlength in fib6_lookup()") that used the same Fixes tag.

> > diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
> > index 7efb0515b5c8b..8055a95356e2f 100644
> > --- a/net/ipv6/fib6_rules.c
> > +++ b/net/ipv6/fib6_rules.c
> > @@ -191,7 +191,8 @@ static int fib6_rule_action_alt(struct fib_rule *rule, struct flowi *flp,
> >  
> >  	oif = (int *)arg->lookup_data;
> >  	err = fib6_table_lookup(net, table, *oif, flp6, res, flags);
> > -	if (!err && res->f6i != net->ipv6.fib6_null_entry)
> > +	if (!err && res->f6i != net->ipv6.fib6_null_entry &&
> > +	    res->fib6_type != RTN_THROW)
> 
> [Severity: Medium]
> This covers only the custom rules branch of fib6_lookup(), because
> fib6_rule_action_alt() runs only when net->ipv6.fib6_has_custom_rules is
> set. What happens on the default branch?
> 
> net/ipv6/fib6_rules.c:fib6_lookup() {
>     ...
> 	} else {
> 		err = fib6_table_lookup(net, net->ipv6.fib6_local_tbl, oif,
> 					fl6, res, flags);
> 		if (err || res->f6i == net->ipv6.fib6_null_entry)
> 			err = fib6_table_lookup(net, net->ipv6.fib6_main_tbl,
> 						oif, fl6, res, flags);
> 	}
>     ...
> }
> 
> Suppose there is a throw route in the local table, for example "ip -6
> route add throw P table local", and no ip -6 rule changes. Then f6i is
> the throw entry, main is never consulted, and fib6_lookup() returns 0
> with RTF_REJECT and RTN_THROW.
> 
> In the same case, the output path in fib6_rule_lookup() does fall through
> to main:
> 
> 		if (rt != net->ipv6.ip6_null_entry && rt->dst.error != -EAGAIN)
> 			return &rt->dst;
> 
> So "ip -6 route get P" resolves through main. Meanwhile nft_fib6_eval()
> with "fib saddr . iif oif exists" sees RTF_REJECT and drops the packet,
> and bpf_ipv6_fib_lookup() returns BPF_FIB_LKUP_RET_NOT_FWDED.
> 
> Isn't that the same failure the subject line says this patch fixes?
> 
> The two branches now also disagree. When a throw exhausts the rule walk,
> the custom rules path returns -ESRCH, and __nft_fib6_eval_type() maps that
> to RTN_UNREACHABLE. A throw in main on the default branch still reaches
> this code in __nft_fib6_eval_type():
> 
> 	if (res.fib6_flags & RTF_REJECT)
> 		return res.fib6_type;
> 
> and returns RTN_THROW. Before 1c32b24c234b, both cases gave
> RTN_UNREACHABLE.
> 
> Could "fib daddr type" now give different answers for the same
> destination, depending on whether custom rules exist?
> 
> On the default branch, could an RTF_REJECT plus RTN_THROW result also be
> treated as "try the next table", with a null/unreachable result when main
> also throws? That would match fib6_rule_lookup() and IPv4's fib_lookup().

Already mentioned in my reply:

https://lore.kernel.org/netdev/20261209113325.GA1525733@shredder/

> [Severity: Low]
> Should this check also require RTF_REJECT? The output path applies throw
> semantics only when RTF_REJECT is set, in ip6_rt_init_dst():
> 
> 	if (res->fib6_flags & RTF_REJECT) {
> 		ip6_rt_init_dst_reject(rt, res->fib6_type);
> 		return;
> 	}
> 
> The two fields can get out of step through the legacy SIOCADDRT ioctl:
> 
> - rtmsg_to_fib6_config() copies rtmsg_type into fc_type and rtmsg_flags
>   into fc_flags independently.
> - fib6_config_validate() only rejects fc_type > RTN_MAX.
> - ip6_route_info_create() stores rt->fib6_type = cfg->fc_type without
>   forcing RTF_REJECT.
> 
> For a route with fib6_type == RTN_THROW and no RTF_REJECT,
> ip6_route_output() forwards normally. The patched fib6_rule_action_alt()
> treats the same route as a throw and moves to the next rule.
> 
> Would testing (res->fib6_flags & RTF_REJECT) && res->fib6_type ==
> RTN_THROW keep nft fib results in line with the output path?

No need. Netlink always sets RTF_REJECT for RTN_THROW.

> 
> >  		err = fib6_rule_saddr(net, rule, flags, flp6,
> >  				      res->nh->fib_nh_dev);
> >  	else
