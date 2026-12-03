Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288570;
	b=baRTAyelTIanT81kyAw1koOFXL+hrFIATOJcRMHieU5GgeMstZmB1kqvk7u0s/ZOYVR3
	 xs+2ym7GsmYN6FCEB331KCKwtJISySo5rGQkkxdBDlq+vfKg1nNhN1r3yWOQaAOeZhj9D
	 dMDlDPBfEDFy2rmWdEjHni54lwwG0+nXgYk2YfPN/Wc9ODBJVP5hc8PrlMmJ1hcrPNJtU
	 LBVdFMGj4cU/CGBo9WT8frzVNFwVNLO903w1nf7Vud72aSg8+M4rIjzI2qKEytsSagwn+
	 jai5wuOaT2aaNTsOPChb7KOMDQ402X0++6daDM9oZK4Mc9TzcqNAZ1j1uJ+7sqpQf1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288570;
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
	bh=IrQFpEvDx387JWTI9GjRWO7wQkt+xhoeYZfhIFJ52II=;
	b=bQAqI3gO1KEEoiZYLrxbbpGyjxsFUDJUR2jNrnaMME7oG8aT1MmR7OWh8cteiQzEd3Eq
	 HPRJx7DP/axMMVeIafefn6jn7QHO8Q0k3OOWVJ6eQ6np4lws5f78B+ZtRGOVpAp6XyqjK
	 0FG+FVr5ViQaGVV/RF3wuo2+41gQDL3wivnPeElhteOWGYn3/A+J4yGD18eBBO06rgE63
	 pymW534L4AjL/tKkPVuQkhLJimTM+yF9oXacfKT533ihMwzHFALxGkunT9XDC1TLp7PXC
	 s39pBga07ZKPh58IGnBewX+gYi2Pxv/nB1MA1mAREVESUnJlyl9dbu78tT8+l9yJ5rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dt11miUt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010013.outbound.protection.outlook.com [52.101.61.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34862606A332;
	Thu,  3 Dec 2026 09:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34862606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Dt11miUt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N2jHuzkgNqwqKPcJpRmdpuV5Rz1BIuFspnL3FiuLQXnYgzAOq30lCVHWCBeZ4LvDBKik9Jaflb/TqrwhKYz59PrDdpEv21TXuPsbXgXraKEiYPC5EoRJEg0T6P+Cckx9Y/JVRP1BvCakciMctr1C/7VvwtplyJU1fmSMAwt5DIiGgZASTq0u6+/WG9IervD7Nz0XAQsoaIl6zkLHk+6rOBwUFO9yWU1I6y9jFCCmjhFhB7HGEDf+suXh0LoNmGq4MjuNjfVEVEsSZZmhKxc5GGIBmgx5inDZVM71E5o/2p0M61yOli6NYSxCHxJnoD7Xbx+MjAI6ZeN/VeW9Jg69Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IrQFpEvDx387JWTI9GjRWO7wQkt+xhoeYZfhIFJ52II=;
 b=WapmtuLd2uFbfV5lOJzdBhf2JhT5FxdaTe/Q/LQsxrfndF8LGjSDbRp3dlzhB9WEyQpqN5CkUWqacFjzQ4VhVwta5kHoI677P3/ITKB3k+Ra3hW+f+AEKP6DVZPREakntclUioxtOhQ7MRQo+bwfR41MZIG9J8gtc6S8XMfCw3ZAhlAhdjII9bvmcAJVYsFiG3Urv64MvvUuW0WICRtK8ecGijkx9rrQQf2QpbtM6XYQ3I0ctH81XhsQCb0DUZbYO1XNSSPcUS+L5clQSf/cIESVy+f5LOwukRGohMX8DpP44f6eWyNfZsfplG5l8DvnIwwvsPu/58A86SAMIVLBeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IrQFpEvDx387JWTI9GjRWO7wQkt+xhoeYZfhIFJ52II=;
 b=Dt11miUthEql75ll/v8GoI3/r9F242EJYihg1fea1o6kpnOIALlHYa4+ZLzmX1srLn51wlDwZ8HuSWl3niLZrYPvKrpZ+wJQjQSILRclsHdNDpDwTUaP96CH6CMFe+pg2TxUT/k8lrT0Nfu6rdQGCetOslawCxGRTHBhKqcobq/bdnungh8/fXErIVeejg8Bmmf3ihurochw6d1Aw3LzvDWghwNDaivrVnE1gbe3EXC+n+uO3piiZH69cgo9WHGI8cwbIXHrMJ3Eaz0gOV3RS/11OUVvJ5sKczPb4jOLnXZ85z6bpodUjEmhBNoc4lrV6iUAU5Tn9HOgHo9au3xunw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB8528.namprd12.prod.outlook.com (2603:10b6:8:160::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 09:02:45 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:02:45 +0000
Date: Thu, 3 Dec 2026 11:02:36 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Leonard Lausen <leonard@lausen.nl>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] ipv6: Use the FIB prefix length when
 suppressing cached routes
Message-ID: <20261203090236.GA2961542@shredder>
References: <20261202173023.17220-1-leonard@lausen.nl>
 <20261202173023.17220-2-leonard@lausen.nl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202173023.17220-2-leonard@lausen.nl>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB8528:EE_
X-MS-Office365-Filtering-Correlation-Id: c90528f5-ad84-45ed-eb2f-08df511c31ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|20052099010|22082099003|18002099003|3023799007|13003099007|261026140227099003|56012099006|10067099003|261102123227099003|261021123027099003|11063799006|261009223027099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	0QzjxBEcb3zxSWf/BF/1UJngFvlWY8rcfg8bTb+2sc/UOFexR46KxArwjE559IhG2bFsRlPaHoDM62S30TZsVcS60nA6r2hhsz/FIb/LzMY3GveLWANV1qk5ihBbCReeEZQtZ8y+BUgJa4IJsA0VHsdrt+iCbK5h/jZMCwQDo1OqoxlL2GrOfhrSvD9p2+hfttWLvM99qfaRCEQqLMrV6UlT9sJ521mpeiwW/5iLJEmZB+Yr6PNW2Maj9tSkLHn/eCqdheZWNeSqfhfVliaX9oR2tE5va4Ch1wJs//oSjRd5tiNToXJKVI+nExuX69wEFUSzf/RqyEfj+1CTagb4HhEAXNgt2CRpZbRXnYn7qP8Q0x3aIknIjvnWpya5ylcvNkUDBUtlTv9CNBGEbt1IvR2Snsr4Kfz8NPO8nwqo3LZ9omjvSt4oKAaCOfV/UrDS4SYm7otLZ7Pv12wLa7rMeu6lWnveivmFtDtkDZoio/4eV3hcwCxQ8GqGzxjTFEco36Jh2A1mk2X4sS1G42ZA+lvpWmKe7w0yL0w+/Dw+rpItGMFc89SZWKcd9lekvT/5+LKe64CyhyrKlFttS71TyRrvbMjO7kb1hT10Q3n3fwgqY1B16dxOn/I4dwfzsFelYFaioX02BraCMoEVbekxqtvwa882ZQGIF6HVRpgO9oY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(20052099010)(22082099003)(18002099003)(3023799007)(13003099007)(261026140227099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(11063799006)(261009223027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZeZrIketkPK1lsPOdlNwKaNITKndVeLsCuH5WCdUnfr/8wSJsB8RQIv2PUkJ?=
 =?us-ascii?Q?fXKqrjMNaRK16BvtyOOHv+jM1MbuIuYdPKVsd09TTYEmDdtZfgWDGVbsrkfO?=
 =?us-ascii?Q?imjvH/8u2EoLtFrdc28p7/LjsHA8vwiA9dTwlvQp86Yw96A8jG3klYWXC+v1?=
 =?us-ascii?Q?kBCEs304AnayNhU9joIMZowAjZiJarzD+JGWN1Vf+HtABvObJ4CYLHvvqvwc?=
 =?us-ascii?Q?vL+5Pd1tV9L+dJbmzHlioRyQJsxbSvILZyaz+HJk1IdOWecjZnWazPYt8yW+?=
 =?us-ascii?Q?Vqs63Qq2dQxaewP8ANdUBxsxx2DDrGVLxrrNf/s3n0sWa47MBrbANt9c2hbe?=
 =?us-ascii?Q?yrCOCqW8GiJj7QbVv3kBWEhhg0gzhleckcvOfKCIAW0AKBG6yTSZEQcWccD2?=
 =?us-ascii?Q?4iIzKnPyAfdI/i/rqXN5M92gl6hMYKamzFResC/yUSC+43pv7oUI2/d4REz+?=
 =?us-ascii?Q?LUnxfmJ99JpPjghVnEfQKCzB/kRYesXT2qSq9kU3lDbj0bCNZsr2rTfv01Es?=
 =?us-ascii?Q?epwITJbBbhyNNoWj6BwmM+tRvGgKU3NRKslV2YYOUJzHwqnqiHuHD/v0Z+3I?=
 =?us-ascii?Q?RqNPx2qfNWFSfVoaCNMn18TrdsKUCOmJs1PQ9LqgES4nThwTFFqGhvdw2NOs?=
 =?us-ascii?Q?2i3tsUBIlB4QpBo8kweKNUAzNz0CJNAwIOdlTudfESSepgGVX9yixYvpUHA5?=
 =?us-ascii?Q?jj1Bk0zHKIMZsVIygH1gFoVlYEQmSi7ioBbKVBQfWjIejv3QPJcSzXnifsd6?=
 =?us-ascii?Q?z9RMwzl2OYJZPTEhuu5WgCzRs1gcS1OTGBstDjeHnGKxVth0EUrSLKFRvTlR?=
 =?us-ascii?Q?BjtnqKTI1+A6pjdT+hprbmNCdVHUdzLKZNYf3CkJ0N3hz/1+ka5HPxmyn3y0?=
 =?us-ascii?Q?Xfqxhcy0VzJZjaAAPKGPdGa8bjqumIiJbtNnIVK6Lkrv997oNH/0sku7Fw6N?=
 =?us-ascii?Q?NYkYG9iC60+U9Y62T209tyyawxxGiizSiaRs7SZkhELKTrPENhSiEzKRAgNE?=
 =?us-ascii?Q?pEfY6i5QxPifEHpSRm39/p3AKrnrL5Li1cXoH9UQ11S4/NyZJDHlnjseuTnX?=
 =?us-ascii?Q?aV7rqudKxJhoC7yGdH+sU2GsLzQfrZSikuccPHx1dMXKRQwE2gjSEhcFqwoD?=
 =?us-ascii?Q?922Qs+MtR1wRWGbIUPoLA/LYkyqWGsZplqymJ/WOnLUZAtn4OszAu3Yk3ION?=
 =?us-ascii?Q?fynCaonxC8DeDdZ44AWk4p4G0p0Wo8hnjWk38VCBsVhCE9uwbCvNeDwYdwCO?=
 =?us-ascii?Q?84HGocMUYRtcZQ+vMLvqgYoPe7PKSstnixKYkZyE+59GkwLAcRAZ9oPncCOq?=
 =?us-ascii?Q?HLPRqs5TqT5i9J0obWA0nFu0aco3f4Zywe9ceXn6XNEDksjOMQwhifSuw68L?=
 =?us-ascii?Q?h6ITL72vED717m+XqsgdEPKQBfGH2RxkGXhRXizLxiT0ttS9BUwpGc6ymIM7?=
 =?us-ascii?Q?Z26kUKoaAIScLyMoc2WzxI4A06HdpqemFar+8xFhDiKoviFRJzg4rhPgvQoS?=
 =?us-ascii?Q?jx8DxglEikwJtVVNJKOp/tsCTfRCQLRjncCVMvYDp5Ifn5BmM3gq+TFYCnF+?=
 =?us-ascii?Q?Dj3RE77n9KNPDG3ZUKq7tSgZizN2+s5RE/MGkK3dqfh4jCN91YETbzynKAcc?=
 =?us-ascii?Q?DKAwgi+OVXK5Ni40WEIZTSWYgIzmvRwLFkfXB57CFQhuoMVGcixWWDRogplx?=
 =?us-ascii?Q?tfM4D34HQfqYEmoNcXRUvAQAB2+uqV9SR+N4E2fnsDH6oKKN?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c90528f5-ad84-45ed-eb2f-08df511c31ff
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:02:45.0757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NSY77u0XJRLvLj+pSyge9xAJIPXs/GA/WRDnZeWdHCvGUVlhKK4v+rvyM4m05K/2gjmZaG3Vv2S3goXd4SBVJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8528

On Wed, Dec 02, 2026 at 05:30:21PM +0000, Leonard Lausen wrote:
> fib6_rule_suppress() compares suppress_prefixlen with rt6i_dst.plen.
> PMTU and redirect exception routes have a /128 destination prefix even
> when their parent FIB route is a default route. Consequently, a cached
> exception bypasses suppress_prefixlength 0 and stops the rule lookup
> instead of continuing to a later table.
> 
> Use the parent FIB entry's destination prefix length when available.
> The rule lookup already holds the RCU read lock needed to read rt->from.
> Retain the existing prefix check if the destination has lost its parent.
> Interface-group checks and destination reference handling are unchanged.
> 
> Identified during maintainer review and reproduced using an ICMPv6
> Packet Too Big in network namespaces, without kernel instrumentation
> or error injection. The reproducer and nft_fib.sh pass on a rebuilt
> net-next-based kernel.
> 
> Fixes: 7764a45a8f1f ("fib_rules: add .suppress operation")

No need for a Fixes tag. This was always broken.

> Link: https://lore.kernel.org/netdev/20261117091340.GA581197@shredder/
> Signed-off-by: Leonard Lausen <leonard@lausen.nl>
> ---
> Previously included in v3 of the prefix-suppression series, then removed
> at review to be sent separately to net-next after the prerequisite fix.
> The implementation is unchanged; the message records current validation.
> 
> Review:
> https://lore.kernel.org/netdev/20261117091340.GA581197@shredder/
> 
>  net/ipv6/fib6_rules.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
> index 7efb0515b5c8..2f43e4e48e0d 100644
> --- a/net/ipv6/fib6_rules.c
> +++ b/net/ipv6/fib6_rules.c
> @@ -285,6 +285,8 @@ INDIRECT_CALLABLE_SCOPE bool fib6_rule_suppress(struct fib_rule *rule,
>  	struct fib6_result *res = arg->result;
>  	struct rt6_info *rt = res->rt6;
>  	struct net_device *dev = NULL;
> +	struct fib6_info *from;
> +	int plen;
>  
>  	if (arg->lookup_ptr == fib6_table_lookup) {
>  		/* fib6_table_lookup() returns 0 for reject routes. */
> @@ -298,10 +300,13 @@ INDIRECT_CALLABLE_SCOPE bool fib6_rule_suppress(struct fib_rule *rule,
>  	if (rt->rt6i_idev)
>  		dev = rt->rt6i_idev->dev;
>  
> +	from = rcu_dereference(rt->from);
> +	plen = from ? from->fib6_dst.plen : rt->rt6i_dst.plen;

This scheme of deriving the FIB entry from the dst entry doesn't work
correctly with nexthop objects. The dst entry is cached in the nexthop
and it can be shared by multiple FIB entries with nexthop objects.
Therefore, the FIB entry that created a returned cached dst entry (i.e.,
rt->from) is not necessarily the FIB entry that the lookup matched [1].

I have a patchset that fixes the current users of this scheme
(RTM_GETROUTE + source address selection) and I would prefer if your set
came as a follow-up.

My solution is to align the IPv6 route lookup API with IPv4 and add a
result argument that encodes the matched FIB entry. Therefore, there's
no longer a need to derive it from rt->from.

Note that while fib6_rule_suppress() already has the FIB result
available ('res'), it doesn't have the FIB entry filled (i.e., res->f6i
is NULL). My patchset fills it for input and output route lookups, but
ip6_pol_route_lookup() and __ip6_route_redirect() will need to fill it
as well before fib6_rule_suppress() can use res->f6i->fib6_dst.plen.

> +
>  	/* do not accept result if the route does
>  	 * not meet the required prefix length
>  	 */
> -	if (rt->rt6i_dst.plen <= rule->suppress_prefixlen)
> +	if (plen <= rule->suppress_prefixlen)
>  		goto suppress_route;
>  
>  	/* do not accept result if the route uses a device

[1]
# ip link add name dummy1 up type dummy
# ip nexthop add id 1 via fe80::1 dev dummy1
# ip -6 route add 2001:db8:1::/64 nhid 1 metric 100
# ip -6 route add 2001:db8:2::/64 nhid 1 metric 200
# taskset -c 0 ip -6 route get 2001:db8:1::1
2001:db8:1::1 via fe80::1 dev dummy1 src fe80::b8a6:3fff:fea5:f139 metric 100 pref medium
# taskset -c 0 ip -6 route get 2001:db8:2::1
2001:db8:2::1 via fe80::1 dev dummy1 src fe80::b8a6:3fff:fea5:f139 metric 100 pref medium
# taskset -c 0 ip -6 route get fibmatch 2001:db8:2::1
2001:db8:1::/64 nhid 1 via fe80::1 dev dummy1 metric 100 pref medium
