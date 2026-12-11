Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970924;
	b=36ESqPHShhXDEboiTwHTSLJETcn6y5egU8Jsbfd9O/Vio8jC3+aw2QMuKN+1bCb19xBE
	 ZOFVYbj09vJaZ75v7byjewqlMsxFkTpqJxUU2z8FSNDmbXgO1tM2OU4++bVFIscLx0Kee
	 W7ToJ4Qnw+3hzBW1wnWo68ykur1Pw3bZsl7+GXkVrJ+9p0/e4zRiRKsXQLPxBvYj7yLlI
	 d0CKkQ7ZOGZDpjVT0USdK2FZDco3EW5pj0Gv4471B3+N5o5XzrMFPij7woeQ1esMSQic+
	 QO0mt3io94PnRuUNBP8wc1DiQXMRf7aJI+vZy69C+EtqVI1rFeQGXewrKFu6vZXhhXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970924;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TV8Y01BUF1DtqcO7rL0viHo69NPuTun/VbMe9wEvOvU=;
	b=WZXW1s5YB5KhWi62UnCLZN1iZPUhJPlKC8tvc0r3qi1DZnkavzoHul2O+L7nT0xF4eG1
	 S1BClqnzrrPgseYN/o4m7dm+tcvSLalfndjyaB+cXNUwrf/5cdnYiWWKmhIIV3adjuSc6
	 15QOknxuv5KLEVQ0AUOB6u+BXqEZA3Xrb/nuAZ+5Mvq412xMgP+wavzecpjTtC4p+eDTP
	 88KTu5u4Q2yTCSVvdotNA+BpjUlUGNZFGbgzMtDIFK9NmoDG+97TIsi3os290pv9rC5Tr
	 vgupf4ahdDMweGOmfTiewHZdHY/3mxK1MwOWW9BQxmEphZex9C+YN5hl8xVtQnYC5SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KjoRQLXA;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D94606A325;
	Fri, 11 Dec 2026 06:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D94606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KjoRQLXA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796970921; x=1797230121;
	bh=TV8Y01BUF1DtqcO7rL0viHo69NPuTun/VbMe9wEvOvU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KjoRQLXA2n3zfZtbu8i4Pybygoy+GojuTzbVelykG3ASfkBGiE2MjMvRTUj8O9qpM
	 UWAJOXkT4BWy0tDWYQvVyMwDq97t+7Uxza70Dxz68QNIjRapFj6ya1jcyG1FBGPpBp
	 fVbIXtkrTRwCz9uuYkdDVNIYtUSE/1+CmGFgdkuCdN6VxsdGKscGXhOkiixbK7rK3C
	 aO1iExi+UQaKtZHM/OPSWWJKv3GB9Yg0+XVzjuJXVZR7aE4mYvPq+9nB1o4gRpxi/7
	 N14dWLR0WWFwx+979gdqoCQbssthk41NgG2paMlQllF6rUp+Mtswf7c70Xc3eXXjR4
	 eCnpKtNf/3V3A==
Date: Fri, 11 Dec 2026 06:35:16 +0000
To: Pablo Neira Ayuso <pablo@netfilter.org>
From: John <shffr@protonmail.com>
Cc: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, "coreteam@netfilter.org" <coreteam@netfilter.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [REGRESSION] netfilter: flowtable: XMIT_NEIGH flows sent to 00:00:00:00:00:00 once the next hop's neighbour entry is gone
Message-ID: <d0iOSPpBu-Ja2QVfnjmhJnzNgh5mOMBnv1GERs6LzKSqUadu21F-8uQNY_YEMzmiz6z97CHSGFXI3F6qZt3g1ReV51lDSPveBq-bi_dYoQ8=@protonmail.com>
In-Reply-To: <axdOH_SjgPcmz-Ts@chamomile>
References: <MAEpYNlWKRd7lM0j62YlEZ97Ux1h5AyjSuFRm4Lxk2Q6haeDGTKqX8lpDRZ8slvBu6qA7Bbt18zpr9fyF_jArrEemTgRqzqluxmsGH7UcFk=@protonmail.com> <avSIBUcLH4kZyISX@chamomile> <avTngTkNKE5ApQW8@chamomile> <LCJrB-Fde--T9NiYx2QfFb-X-9W-vsYYmtmrHwIKuKgM8enKRWF2DYypz2_zJKSKQBMUdb9sS6xMEfPihv1YO2FLjX1OUN-Td3Hq1eAdLgw=@protonmail.com> <av-RdjXsq4IXsnMg@chamomile> <mnTRsDnjFGwkaEs2TyBhSVGORGNjDv2jpYzwr8fY9E3xMMohO6nE5PDALNhJYrjPVDAfxziY2rjCLBNeJ5zs7vRg-6LyTC56Ypk4TKStDKg=@protonmail.com> <axdOH_SjgPcmz-Ts@chamomile>
Feedback-ID: 9232920:user:proton
X-Pm-Message-ID: 5c593b5c1779427767b1f4ad0f9ca32fc85a0dea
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
Content-Transfer-Encoding: quoted-printable

Thank you for the amazing work Pablo. And yes that=E2=80=99s quite some fix=
=E2=80=A6 Do I understand correctly that the first fix, which fixes dropped=
 packages, is still targeting 7.4. Whereas the below, which in addition fix=
es the repeated tear-down scenario when tunnels are involved, is more likel=
y to go into 7.5 or 7.6?


-------- Original Message --------
On Tuesday, 12/08/26 at 01:24 Pablo Neira Ayuso <pablo@netfilter.org> wrote=
:
Hi,

Series addressing this issue:

https://lore.kernel.org/netfilter-devel/20261208000308.2146430-1-pablo@netf=
ilter.org/T/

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
> device fails the addr_len !=3D ETH_ALEN check (GRE has 4, WireGuard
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
> On Friday, 11/20/26 at 01:17 Pablo Neira Ayuso <pablo@netfilter.org> wrot=
e:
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
> https://lore.kernel.org/netfilter-devel/20261119090736.3342541-1-pablo@ne=
tfilter.org/T/
>

