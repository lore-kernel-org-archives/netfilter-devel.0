Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798123637;
	b=FUlyxdPYWcLx5i6sczxCYXXS0oE77Dqy3gCrgv6ltPSU6IbkyCSuoINaV/Z2/20YGg5w
	 8L7VciSu86SqC0TBlRs/G/w+DUcZmVW9qejdB84k3flI+eYw2L9Nsa5wJm/t0bAY1wGTa
	 s9y2DorlpeyRZ96FA8Xs6kDEQXdWw6dJfdERGrgg4YAQco4Hom89amjmuPGnSrR1gC+B3
	 ujacdsOv0gsqijHVRafdL/bRsZ75kLyXZXYgXx7S+tWXTczAZRXoAQA9zoGKo3xPvfaln
	 ve4aT+OIdW4ELUT/o3RTT5L7u6tlYMI9MkqAgBEe7zV7DFow5E2aou4nD6YHTsFRUcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123637;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kyy0n1cv9yAKS9PBmGxvqvM0IOBgs6/sGjb9QuP9tgM=;
	b=ASidhzXjZrC5nEHX+vniKbcprY6nHxMGDv7YlaBIObTFGwjbhzhZ0XoTOIJ6WfN1ytik
	 qS557+y5kLelMImobNwpB2DRqmLyg4N+8qfsMfH/p1UXtf6MLBrD9T27gyZr3KfDaMojl
	 TJxsS4MJ3DUJm5O+4OhR9HH5JHAurZUQ7nvITyf5L1UKg8JDowcGdxOICGMOIut/Sc2At
	 GH9RsXAmJSKtQGMiEX/eAbZPmUDvpuEvVu56uCRji3U9SuruNwkQPGJLyVZmqxptHmlHi
	 DvpnjtvuHngtM7FkU/V4LPktyMzkiWv0PePKQQxfh/FIHax4OpF3QidZeKa6oXVBAwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="nPETi/N7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.28
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010028.outbound.protection.outlook.com [52.101.56.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FABC606A31A;
	Thu, 24 Dec 2026 14:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FABC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nPETi/N7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wd4jX5coNTbiiVvunj3b9m6JyHnk4sC0vsAxpInmKJRywO5n3FnvVAr+0mfjL7lAndJAcCfETGMtT75b1AiqXVc+rqzlTeJHtLA8UT1sQEYoowy44+URKnLVTSmnRjBuV91C7hxfFhwPbKJcRVsRP7IHW9JcoITQMVh/4OI93QRI+Al2MPgnYueG2666OTo2EMAha986+tUngZxT2cV8abl2HTONBy3O84A2851Hi9bt9kypfqD6BgW7nYLpeJ9iouNMzTdUE8CzMKlw5CPFlu6zJ30ULrSpucs8I6WqCy2tiqXkk0dUvMxso8bopOGX7ukCqpsMRweVhTTn4QPIyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kyy0n1cv9yAKS9PBmGxvqvM0IOBgs6/sGjb9QuP9tgM=;
 b=rJ1MFHdC3wdZnZi+x0CHdTXPBbP3Mth5lODMfR/3ttZ72wrJaY3E3b3zE57n5QsVuDjl7c7X8e4Rqv9mt7q6DTaDnvZHVxOhppmRdK8u+nRJ7oQjlU1HkWA6LQvBxnNg6RT/04s951v99U7j/vD2eSUnRW9hR0Ad7cozIiAQeEMzuBdyrTXshM7Ljzkud8zY4STGqrXQXfBA0M4ssq2k6iXuA/FQcehp8hzG4wztfAS0IE3Fn9gU12ruoIcZso6PRIpesoWgjtUQc7v6aux6cqo0S1xCk+iqMNZhFjh35eDgzJLjLxt+E+IXHszPYvARHaG7htprxNrWkgD7KrShxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kyy0n1cv9yAKS9PBmGxvqvM0IOBgs6/sGjb9QuP9tgM=;
 b=nPETi/N7/dofoP+2Jr1qUfWAJd2RVJ/WDCMRPJIj5kMgsD4WTBmGhKADcvVbT5mb7isvcQ6mUFiNxd/8l0AK2WyXr2BCth1dnKfY5Q+gTOgV1zdOR66H0kGESRPjQkR2eS3H9QqxCbBLXEhh8+3BsfqYggLM1sZcs+Im1dymWdcFuiBKAZCEThpowoOBKvcF/MOzmca9MgBYdSFtSYPaUxL/b01VMwooU06HL6owdyDIf2yr/cDUKZMJYp3xLiZwI4H+jvzS/ATjlZ1+oQYiYbaB2oHB+U2Wl70r6XyzOCMtdmU9tKQOjWVyDP2Jwz6YcXWeACZ/l3y1PvN516tGtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DSVPR12MB449095.namprd12.prod.outlook.com (2603:10b6:8:4fe::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 14:47:12 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 14:47:12 +0000
Date: Thu, 24 Dec 2026 16:47:03 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Karol =?utf-8?Q?=C5=81acina?= <karol@lacina.io>
Cc: netfilter-devel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	netdev@vger.kernel.org, bridge@lists.linux.dev,
	coreteam@netfilter.org
Subject: Re: [PATCH net] net: bridge: Run prerouting Netfilter hook on
 link-local frames
Message-ID: <20261224144703.GA2579119@shredder>
References: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d19f5b56-6545-4b7f-a74c-01493598287c@lacina.io>
X-ClientProxiedBy: TL2P290CA0020.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::9)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DSVPR12MB449095:EE_
X-MS-Office365-Filtering-Correlation-Id: ba611f43-45e3-41bd-f891-08df61cccb52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|376014|7416014|366016|1800799024|56012099006|11063799006|3023799007|22082099003|18002099003|261026140227099003|261022075727099003|261026121527099003|261009223027099003|261022105027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	XpsFzCgr29QtRw+9Vo5IvM6Uv0HTyjr6S4DMcB2+WkJJK89I5zvQFc+18PGZt0/o+VytXkur111+WayJEHj+RDurGWozVob3WpS77KbaMC+nVx+0BJvJhtletAti5sJP0sYhUicbQn1JipmERSTLv5U5BEEVOh3cOepdehAvzwKQD3xo6s8++frrPI93MgkLp5RewBE8UWUHK00oacZVtHIbggwy/KnxMecZ/pqyElparHgDsqz1v/7mN91rwNh3PIxL+cQAcZWTrIKtW7ds7u1PFXU+gwdOdBoGX54IIouwl/Vu4TWYxmRPQYv/bKh8pipOBNyTbtQlu4u/MHkwmeZ0i6FFOPQy5ZKy7wjbV+8PEE+5ayAE7hdNrvtKEbhoTrcCWf6E+AX+vfUvcSyMiUYOIjozN0OYqdfYmrUB4Hy7rIoDqCchMRjnIhkndcvZ1OF/UnVH5iqMHv6iGif5ISGY7rFucBdtdZB9cFA/J/eB+Sfsg8S83mTGqIUHv7/+WPzW+MugSi3Fjj8lWq12Oa1D5ZYWjVHpNiHMoEYlGRTbfyuUv2vxDjkIuJUGjnnazu0t5rtwr652Ilssn/gy3wLx7zu20s/2S37kUMdzxzrjtSmyYhIF/PPaVaWbuuradXAjZvjxIeLWruQeMS9YIYGMqmiu2KGBhNjiQp0n5qA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(376014)(7416014)(366016)(1800799024)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261026121527099003)(261009223027099003)(261022105027099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zk1NcUw0M2k3d3JqZ0Z5R3JIY2dqWHFXYmdNNDZEVEFnYVBSQmx5Mk5JaXg5?=
 =?utf-8?B?VS9QRmhSUjJHenppbTltbGV3M0NURFFxWFV0TlpSRUVFMkJ0UHdWdGwzTHpl?=
 =?utf-8?B?ZUdaTWNhUW5BUTY4bmFLTW8xdmF3L0FZOURuZ0VvNWh0YktWMGl2L1d2TWps?=
 =?utf-8?B?TEhRVElFNnFSS3FsK3dJY2xWQzV0MjlWM0ZRUW5MSUdQRHJkVjJySUw0d2RT?=
 =?utf-8?B?dW8zRy9yYlNuTitFdXFhSllwMWRrY3BnYWdZcW5IUWJ1OW9LQVhWbGJWME0y?=
 =?utf-8?B?WWUyeGdjSG93RFJVT3BieWJRZmc2NUNaWUhKM1FtTS9UbThwOHFCSlRvUCtQ?=
 =?utf-8?B?SExxT3U0SDkrY1BOdnEzT2NVSkhTR2haeGc4alE5VVVUTWFrcHp1dGlhd3dH?=
 =?utf-8?B?UGVHVmNGbFRhM0hGQlFHOVBoS1U0ejliVjBGQ2tnMTZNWkE3ODhwSjZKckJh?=
 =?utf-8?B?WHNrMnZiUzIxRHVXc0dJeS9RNkUyUk9JcWxCRWdoUXFVYzB3YTU0OXU3S2lY?=
 =?utf-8?B?dTQzVFpEY2ErSGFsVE92TGIxSThheXA1bjZZd1E0UDBLNEorU1pCMFIzRjRy?=
 =?utf-8?B?NWRiZTFES25ya1lYeEtlb1JJZ0U0aEFjMXJLR05MemlTTFNoSTAvbFV3R2hV?=
 =?utf-8?B?UjZzRDF0SDY5TkY3QURyMkM4ZERRS01sUmJpMHNmUFQwQTQ1RWQrdTl6U21y?=
 =?utf-8?B?a0o4VG1DNGRBaXo0d2Q4L0tWaDJ5K0hySWc0UVUxMzhLNStnMGVhZEtNTWY0?=
 =?utf-8?B?bWg5R0o1WWxwazlvVktMdS9yZStWYUFERnEzOUdFVG5DMmJuUU02ZVF2V0xh?=
 =?utf-8?B?bUlGL3liamlGYnRYd1FaSVh3WUJjT1pWcmhiUzZGRzB6SEJSRTY3ZW5VNlo1?=
 =?utf-8?B?ZEpQUnVVUjdrL0ZXMW5lRng2TEIwbnQrV3F4TloyWGVCVlJqSkE1UmRjdTNP?=
 =?utf-8?B?amtHL3FFU20xcTNmeVJZdTlkY0Z1aCtpcDZHM3IwTHdabnhERm96SkU3M1hB?=
 =?utf-8?B?aEpDMUZnL3gyLzQ1Rk1iRmVOdjg5Z3BHOVhxd3I0MU1KZng5SDVadnhBeU15?=
 =?utf-8?B?NEJ1dWNMSzVmS2tZWEJwTHY0ZXd0b0IyTEV3a0NFeTBHcVdTQVNHcG51OVEy?=
 =?utf-8?B?RTZIZTYvSUVaQWJaT21md3JkUUhaa1VPZ3NlQ0JvQ244d2NyZVNRZ0lWV0tB?=
 =?utf-8?B?U1lqQ1ZISmhac1VRc1BYZVdqVFVyeGRBeDFnNVNUSGV4cTlodnBZc0tKWlE0?=
 =?utf-8?B?SnFCcDN5ckF0NHZQWXJ0ME12aXZ4Y2Q5eDhSRXdUeGx2SWxIcDFYTk9ubHAv?=
 =?utf-8?B?US90eHYxR09NZTd5S3ZaMkZNeDRhUlFjYXB0UkZVV3NmM3BacEZ1Vi9YSU1R?=
 =?utf-8?B?dDRVWkpPejcvMytuVlpsekdsKzExREVRMWI5QnFHaDZQQWtzcVM2Skp5c0JK?=
 =?utf-8?B?RVZHeDIyanhlNXcyK2NZV3RvdnVLSkdvYk94TGdzV1lRQkRxcmZGV0UycWQ5?=
 =?utf-8?B?MWNMVFNQZnVCVTZRWWhLeFdWcEpyN0R5bnlMZ09mV0djSzUrdEtLYVprSkdT?=
 =?utf-8?B?K0Jhanp5ZmJPS3hpd1VRMTJpZEJjMG9WWkZvTVdIVytNM0x3WFkvTHQ4SGRs?=
 =?utf-8?B?K0FCeDRWb1p0eXdjdng0SDkwVWJmOU05dkFiZkt4TEVPNHNIRlRDZm00OTk0?=
 =?utf-8?B?NU5zMmJEaXB5N3U0Tkx4bUttVTEzR3hrcTJIcjBrOTNsWUplWFRWV3VUQjNu?=
 =?utf-8?B?dEowY2tISm0yaWV4K0srV20xbkRha3VoeUZzMGF0bUNoTVp0YkhKNGRqR2Fx?=
 =?utf-8?B?OFpCRHhDSzlFNVNGbzZEMWs5T0V4UzNtUVhLU29zNkoxM3J4S1JOUlRNV0hZ?=
 =?utf-8?B?R1pydGgyWWRtQVR4V2p1ZXhFZUg2V3JKSURxd04yWkdiOUtnSVJJeVVTZ3VI?=
 =?utf-8?B?K0lFalMwZkozRjhaYnR4M3Z3dzdsODhvTUZ6TGhWL0JsNzNHOGllaGsvemF3?=
 =?utf-8?B?Vk02VU1BMmhFQnJIbml0b1dMLy80ZTBaN0xncHM1akRpSG4rZG5kZ3I5MFpk?=
 =?utf-8?B?MFU1aXFKckhoQk5WRFl4eG5KcDEza3lsR24zNi8ydGhsZWJQMlEzOGRJK2VQ?=
 =?utf-8?B?eGNkV1NpYzZ2eEZLSkFPWFNTYStyeUtHRlRSLzZYYTFlazAwSVpGREdMZi9U?=
 =?utf-8?B?eWFDZVZNdG9NejAyUlloQ1lCUmd6YVMwSXRtWksydzVrVlUyMEpKMnF5a2V2?=
 =?utf-8?B?WlFtQzNZdURkV1dRdVYvY05KTXdibWhmN21zN0RPUExFTzI5MVhTRjRUMjdm?=
 =?utf-8?B?RXRMdjRHUEdVbDVJekxxOVRscUhHaml1N21jYkNGVmFpcDRkaXhoUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba611f43-45e3-41bd-f891-08df61cccb52
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 14:47:12.3618
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yGDXHA3TkKmBv7WKumAYvYgbKLv/QoTqwnyL0f2zRJpvyteyweklUQwcTDUW/mWrUYpUI5f6PDlhJmjc0Ol92A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB449095

On Thu, Dec 24, 2026 at 02:42:29PM +0100, Karol Łacina wrote:
> Before this patch, arbitrary frames arriving through bridge ports with
> a link-local destination address would only be processed by the input hook.
> That contradicts the user documentation for nftables, which unconditionally
> says that the prerouting hook is called before any routing decision is
> made.
> 
> This patch fixes the above issue by consistently running both prerouting
> and input hooks on all non-forwarded link-local frames.
> 
> Running the prerouting hook on link-local frames does introduce a bit of
> complexity though, because when br_netfilter is enabled, the frame may be
> stolen by br_nf_pre_routing, which will later pass it down to
> br_handle_frame_finish instead of br_handle_async_local_finish. But that
> only happens when the frame is an IPv4 or IPv6 packet, and the link-local
> addresses are reserved and should carry only special link-layer protocols,
> not IP. We could accept such weird packets but bypassing user-defined
> firewall rules is worse for security than unconditional dropping.
> 
> Signed-off-by: Karol Łacina <karol@lacina.io>

The patch should target net-next given that this isn't a regression fix.
net-next is currently closed, so please repost once it reopens:

https://netdev.bots.linux.dev/net-next.html

Please also read:

https://docs.kernel.org/next/process/maintainer-netdev.html

I will post the regression fix we talked about in a few days.

pw-bot: defer
