Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689445;
	b=qS4uA2rB5Ho7pHwNf941WSlItq1vK4yv2CGSzwBmUn6ahOeLUxUg5nWj4LH3MGAQHrOD
	 iitFunzKIIQdXp/z1U3eEsenFlZDS3tbBvF52Cm6xASHgUt8M07COJo01iFAIMeNSsxWS
	 1zk1o1wS3P3jwDSEBAruqNOYw1ElOS1yrEmR1UWpwXPGDaVin6wsJ5/NM6iWf4XQmhFep
	 zgBNq9AQWEEZ5Ii53bVED9yYL0siqNb+O62csdhQTPs537XLnbKcOk6w7J4/fyqFK4vjs
	 RzsQ0nnIv5qf5emW5cP/kDHtQp6yyypiiA6TmTJvoacj9RC1KqoHSCdwj/zYr0ePNjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689445;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=AG8oZHVvuu6Xb0K48XELfwXvZLvIE8/3OVoS/eYdBj4=;
	b=ukExDTeowW9gtqGBoX2dLoxuTVJnR8e2PHhCMyK2pNI8ahZmebfJO6BmxPcBtbrZ4HsJ
	 xxohEoX+o7R9RklGwYyPb3Lj5864/0Lg22ydJmrUCBHN7B2C+3xkqcix5WPTFsTwVAIWQ
	 DI4cRIEXUnEKRN5Vfc4DDWwkFGMNFHlyz6tG3BDJLKtoUVF38/G7b2ZtY+PUzKfNFwhh3
	 FZgqGJTl0Adus/hRb/+r31Dx4GKKabFD0FqoEFHG6XiW9mWV+ayKMm7uTnOHuDdrrND1N
	 YUnSS6LKA9dD6cbg2HEBd90VAuup4S2dta6qfWLygVL1kC7TQTYgTQi0zn8RanAj3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=OclKDzHZ;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3EEB5606A32D;
	Tue,  8 Dec 2026 00:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=OclKDzHZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796689442;
	bh=AG8oZHVvuu6Xb0K48XELfwXvZLvIE8/3OVoS/eYdBj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OclKDzHZOeitGFpk2xKrhbRY7pOIIYomw3hqARP4Bc9iJaDerwi5W0TpkBNBquKNo
	 8xYfftZzJcxEtt83tcpZneM00Ev3eN6r+LFARuqxrrfHV8UcYrP8wBw0+Z2F/GHI6p
	 +K17yINOR9b1UpJh/EFCDmhvbUKWcN77buDfV/hTsHU19Yja2jcsK7EvL91cstcYBs
	 uGx2FIKQzggvs47YEt+N0o3kOyb51B6McCraoFwvrHSH26ae8okxjKcLwPo6pxXTp0
	 o7ryfweVHbmz7QhJbAFQEPv79arKWucJmQCIquNPIT8OFe5+GoAG76fQ6fAaFuWz2Y
	 k7hYP06Zvuo1g==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id DB77D60074;
	Tue,  8 Dec 2026 01:24:01 +0100 (CET)
Date: Tue, 8 Dec 2026 01:23:59 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: John <shffr@protonmail.com>
Cc: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	"coreteam@netfilter.org" <coreteam@netfilter.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [REGRESSION] netfilter: flowtable: XMIT_NEIGH flows sent to
 00:00:00:00:00:00 once the next hop's neighbour entry is gone
Message-ID: <axdOH_SjgPcmz-Ts@chamomile>
References: <MAEpYNlWKRd7lM0j62YlEZ97Ux1h5AyjSuFRm4Lxk2Q6haeDGTKqX8lpDRZ8slvBu6qA7Bbt18zpr9fyF_jArrEemTgRqzqluxmsGH7UcFk=@protonmail.com>
 <avSIBUcLH4kZyISX@chamomile>
 <avTngTkNKE5ApQW8@chamomile>
 <LCJrB-Fde--T9NiYx2QfFb-X-9W-vsYYmtmrHwIKuKgM8enKRWF2DYypz2_zJKSKQBMUdb9sS6xMEfPihv1YO2FLjX1OUN-Td3Hq1eAdLgw=@protonmail.com>
 <av-RdjXsq4IXsnMg@chamomile>
 <mnTRsDnjFGwkaEs2TyBhSVGORGNjDv2jpYzwr8fY9E3xMMohO6nE5PDALNhJYrjPVDAfxziY2rjCLBNeJ5zs7vRg-6LyTC56Ypk4TKStDKg=@protonmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <mnTRsDnjFGwkaEs2TyBhSVGORGNjDv2jpYzwr8fY9E3xMMohO6nE5PDALNhJYrjPVDAfxziY2rjCLBNeJ5zs7vRg-6LyTC56Ypk4TKStDKg=@protonmail.com>

Hi,

Series addressing this issue:

https://lore.kernel.org/netfilter-devel/20261208000308.2146430-1-pablo@netfilter.org/T/

I will target nf-next, this is large for nf.git at this stage.

Tested with your reproducer.

On Fri, Nov 20, 2026 at 12:30:34PM +0000, John wrote:
> Thanks for the series. I tested v4 on 7.4-rc3 with the same two
> tests as in my earlier mail, IPv4 and IPv6, and no packets were
> lost. In the GC test the entries went from STALE through PROBE
> back to REACHABLE for the whole run and were never deleted.
> 
> v4 adds a new problem for flows that leave the router through a
> tunnel device, which plain rc3 handles correctly. I put a GRE or
> WireGuard tunnel between the router and the server, with the
> tunnel device and the client's veth in the flowtable, and sent
> one UDP datagram per second for 60 s. On plain rc3 the flow is
> offloaded once and stays offloaded. With v4 the flowtable GC
> tears it down within 0.2 s of every offload and the next packet
> offloads it again, 53 to 55 times in 60 s. Each datagram from the
> server arrived after a teardown, so 59 of the 60 took the classic
> path, against 5 on plain rc3. Nothing was lost, so the cost is
> the classic path and the churn.
> 
> As far as I can tell nf_flow_dst_check_gc() returns false for the
> direction out through the tunnel, because the neighbour on that
> device fails the addr_len != ETH_ALEN check (GRE has 4, WireGuard
> 0). nft_dev_fill_forward_path() already treats such devices as
> non-Ethernet and offloads them with a zero h_dest, so perhaps the
> GC check should skip them the same way.
> 
> A 6.18.y backport probably also needs 871df5007eda, since 6.18.y
> still offloads a flow when the next hop is unresolved.
> 
> John
> 
> 
> -------- Original Message --------
> On Friday, 11/20/26 at 01:17 Pablo Neira Ayuso <pablo@netfilter.org> wrote:
> On Thu, Nov 12, 2026 at 09:08:27AM +0000, John wrote:
> > Hi Pablo, Thorsten,
> >
> > Thorsten: I first saw this on 6.18.60 and have reproduced it on
> > 6.18.62 and v7.4-rc2. 6.18.63 has the same nf_flow_table_ip.c.
> > b5964aac51e0 came into 6.18.y with 6.18.45, the release named in
> > the thread you linked.
> >
> > Pablo: on 7.4-rc2 your patch stops the black hole, but as you
> > noticed, one packet is still lost each time the next hop's entry
> > goes away, which with neighbour GC happens about every 75 s on a
> > long-lived flow. 6.18.44, before b5964aac51e0, lost nothing in
> > the same tests. On 6.18.y the patch only works together with
> > 871df5007eda.
> 
> For the record, I posted these series to address this issue:
> 
> https://lore.kernel.org/netfilter-devel/20261119090736.3342541-1-pablo@netfilter.org/T/
> 
