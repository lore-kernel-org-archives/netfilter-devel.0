Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796087326;
	b=RcLWk+Lq5J4AqezgKOdPp8rbvPRaNa3rmqatOZPJ9Gc5mAXU0jqFdvw4ENS7H7Tqke6B
	 BCH+nuVFn0xAxxsX4YxGFCG16n5DVNdPVuh1p3pL1HxnKlF0gHQ7icoeC6/DYGSASUlpn
	 nM4YWUAhyYlnmHwxq/WMwElb6h0z9KI2gImkTMjmVL29cMj8WfxQe5OuA69BDKDl7yGtf
	 FPY+PKf78O1S12CbCHag1U7xcWkEOII2josK7OluGoCD+TCOKdLH/ALLKz2wF6ePuVd/Q
	 fd6498jvDZGMei6z2x1C4gzAzBVJNGzuFtO+oeU59F3jH+Km+zTudvQtBgE4t8P20bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
	b=Mpm8tgnLTJM/iT+r41MWxxe/6N2g2ikFACAvjOHi34NLpLnjLVTIwcOMpYRpplEmNnQ0
	 befLtmRCsR9hUdBUUiO9rEAL1xoqbe0rD7TKE4/B+Z9XWkUUPVL6XuWJwmY3U8zmRnK8t
	 pqvm6ZzvYLo5thkKeIT3wtabckAgXpTLzfyclxempGUfbab8tBYRNwU2nz/xt88fHYt5/
	 D812LS3pLU47ZDuw0rg49S8YNv2xgASwwq2Boyhu3YTfhBGGd/58Hp50I69yXm3Y9QANR
	 gTiYOPpbN64ke5IgAL9F/smvvkBP5CtLTLG5GRWmoaGo8M5pcOKlEz6kFGsl+Uphe0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SFcEaFwF;
	arc=fail smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A57B606A31A
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 01:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A57B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SFcEaFwF
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5851407b3a.3
        for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 17:08:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796087326; cv=none;
        d=google.com; s=arc-20260327;
        b=mKnzzyrjmevnfdEJ9XWiMvbTXEzGUaTrQ7m51aU24fDJ8c76LIIe2k52I6ai9MmAXW
         41g+2ViFN6aWNQukZ1p4zn0E/0GP5tpM/ZEb1/PC8EPjTsHJfd3AMYnQ/Q2O3/HKNXas
         USK1rUoFhGJ4/e4Qt4iUEXRBUTyXhIp+a7zdBuVjkRhrC0aIf2w9Mf/W0sG9URf0IPBr
         e2bOc2Q7yy097VkAHoi4udaBPhBUy28dCXPxl1JinbnWu4TxrUPDffwnekaeLpXCkGaD
         hT0PCM8sV9Cu6Sh5wUoqaehwcIpAY0TbLjB8hYRx/e1cLxO8RS6v35zF3G56fRCXXwdl
         RPiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        fh=cra4FJitEof/7QwOa7Zydoqigg+mQxU5aMz+5nGP2nQ=;
        b=FphMxtn5+XRy24s6MK3EBrV7Yaw1UrkhQ867cYxRQFojQhFb2mfUyxKauvIlV3P9Pb
         Q1wBxjkRBtWOwG0knoUp4zoRQZUW/1cHQ9LJaLXCrPVB4ccwd+UQ2lMCFLU1m8jJs+Xx
         GcgHG7LC236GrDnZznfOwPpHTUKfLmGNEl8TSUR6PozX3DWdGsYOJDa09DkmWpY5lAOY
         ep+vdMtujOZ1xaZnpTYgH+O5ao6gw5hZeluJQu6vuclYnCRIYAz4+B5wmQ5cxunZq0Vk
         GEBKz5GbZ4BSC0HLJ0JpscA6xDUdvwezpKuu7U8oxLHzkbXqva3lhWSBzsAWZLNOC6Zn
         yeig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796087326; x=1796692126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        b=SFcEaFwFF4qFJNq758SBD6w1J0kAjRKmTCHPvC1SRulqhDdbSteg5stNBUWCkG5Gcc
         JRUosnNTq3Ef4HXL+gULQvlDqsBB/odW49VMiUvLFohs2z+nOEMWGljkrEpXTisDUhts
         6HVR5gwkAXkYMmlki3lwvNdMX5Fa/JHx//0HFKsoNf2ajOMd/YQcakivT6YojCsrKo2z
         KIiLaNFbhDaCbMCLbdpYWwUefcAlci0BIwbdS96FDi+3IxmXLqdjVZwZz67bCSLo51tq
         q5+Ih2+j64fptPInwHxQR6VjA3wxPDUNkjLdrg5vqWUwKo6Jn3M4tfs9dZ/TjIMxSkRn
         awog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796087326; x=1796692126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        b=bcX6V+duMxUoYoc+1ENewdP2Q6GmKl/Nj8ZwUkkS1YQB1axwuGqDQDa9tSYvMM6QWD
         D3yQ0LfKWuAu5PVDhfrr3LS1IytFsh07/piRWSRH8GKAtMomunlUcmkLcxaIqzRdhl7u
         2Hnt2GGb4YXc0PDF94T1mnY3PgxMZ4d8qx7Z3jjINKudcj04yrZOmQoKVkf78adSOVdb
         aARKOMjLXVwbAGByGilo4SIzqHoePgKYQftisyZNsQ5o0lA/DSzQuFHqUrWWgwyPD+V3
         Z/1r6SkwsBeav4aDaV0OtyXpJlszZONmYHdxFlY8zg2OvlUqXX57RixiB+swB9TcohGi
         qouA==
X-Forwarded-Encrypted: i=1; AL+hErHEVsqpmtE+q7wX2cqO/BOxlmINZAoCMsk7jIyeleYNnvLs2UF82HekzFee8QB4MtMZJWhQ0nRr7RywUbhTlpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HTmac6PuWiiQcg1ktm77TfaXK6qAKSjZ4PNulV4GQRHzU1o+I
	M8ZnI9OXPl6Nw6RMSJLQx/D6t4PYiF8V5K9+k+cnJsdtMCYA/QmZn6PXD2IApBf7TECDJ4QtCpa
	W1l5gwZS87ysP63XpqxqfWDBUXKA73LLx8BYLrdxy
X-Gm-Gg: AZFdTZfhl9QhVVqobacLVB4IEx3xdPLImpzkGY9T6X/W8rxja2ye/NzUR/SfFVbsn8S
	KUyScbdNP1dnl0NtchBX4CcjmkN1iWU+Wi/dcRTeTX26TcB65hQn1irwOu+i0HYXxJVrp0+M+cw
	1TL1oMywg+tlb65+sVbq6LTcerCvz4xpkaLrerPRWWnnjohFW09BaUlEdj+zUkJUhuxpR0r8NqN
	hD+aS/lOgExLCu2WyoF+1aPiRLKOpyXnYVUWBcSmG3sUBIzKFSt2u72/lM8EnjiwVTXt9xEb0fx
	Wef3PX6b/+tVtBVWIyJmpeci0GeSwAqewM7AaBa0MwC2bqP2Hr3oue+lemJSNW7OjlP50UWbAEt
	8wyifrL/5BXE7Nf3E0wYJpDmRgXXXP0Qa2gZ3ThoMml2RVAJAS15IempFU+vVW98JICDz
X-Received: by 2002:a05:6a20:e347:b0:3e2:2234:62a with SMTP id
 adf61e73a8af0-4014c94eac3mr38882293637.55.1796087325721; Mon, 30 Nov 2026
 17:08:45 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110122939.45373-1-jiangjiehua1@huawei.com>
 <avMXzjF9hIcTVc9c@chamomile> <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
In-Reply-To: <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 20:08:33 -0500
X-Gm-Features: Aa3M54pLV4SVl7btlSzD4znYBbWxSAQwOqWqSQVgKUGb5kV8VpzPpK-sN6utHk0
Message-ID: <CAHC9VhQpcDmim8RhVTFf==4oTsHq0aaxq8F5ug6HgnNjRDAORg@mail.gmail.com>
Subject: Re: [PATCH] audit: fix incomplete NETFILTER_PKT records and return void
To: "jiangjiehua (A)" <jiangjiehua1@huawei.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Paris <eparis@redhat.com>, 
	Ricardo Robaina <rrobaina@redhat.com>, Florian Westphal <fw@strlen.de>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, zhangchangzhong@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 8:35=E2=80=AFAM jiangjiehua (A) <jiangjiehua1@huawe=
i.com> wrote:
>
> Thanks for the review.
>
> On 11/10/2026 9:10 PM, Pablo Neira Ayuso wrote:
> > Hi,
> >
> > On Tue, Nov 10, 2026 at 08:29:39PM +0800, JiangJieHua wrote:
> >> Commit f19590b07cb6 ("audit: add audit_log_nf_skb helper function") an=
d
> >> commit 15b0c43aa621 ("audit: include source and destination ports to
> >> NETFILTER_PKT") introduced audit_log_nf_skb() and its transport header
> >> parsing.
> >
> > I guess conntrack is not enough in your scenario. How does your
> > ruleset look like?
> >
>
> The main scenario is conntrack not being enabled. The ruleset is:
>
>      Bridge table: nat
>      Bridge chain: PREROUTING, entries: 1, policy: ACCEPT
>      -j AUDIT
>
>      table inet filter {
>              chain output {
>                   type filter hook output priority filter; policy accept;
>                   log level audit
>              }
>      }
>
> Even with conntrack enabled, two cases are still affected:
> - The bridge nat PREROUTING hook runs at priority -300, before conntrack
>     at -200.AUDIT sees the packet before conntrack has validated,
> trimmed, or defragged it.
> - Normal IPv6 packets with extension headers. ip6_rcv_core() sets
> transport_header to the first extension header, and conntrack does not
> update it. This makes skb_transport_offset() incorrect, so we read ports
> from the wrong location.
>
> > More comments below.
> >
> >> The helper returned early with -ENOMEM when skb_header_pointer() faile=
d for
> >> the network header, and the later port parsing did the same for the
> >> transport header.  Such an early return skips the remaining fields, so=
 the
> >> NETFILTER_PKT record is emitted with only "mark=3D" and without the ad=
dress
> >> and protocol fields.
> >>
> >> Log the address and protocol once the network header is available, and
> >> route the error paths through placeholder logging: a missing network h=
eader
> >> logs "saddr=3D? daddr=3D? proto=3D-1", as the pre-refactoring callers =
did, and a
> >> transport header that cannot be read where one is expected logs
> >> "sport=3D? dport=3D?".  The same "proto=3D-1" placeholder is used for =
an
> >> unknown bridge ethertype and an unknown nfproto, which previously prin=
ted
> >> "proto=3D?".
> >>
> >> Validate the IP version and the IPv4 header length, since bridge packe=
ts
> >> can reach the audit hook without the receive path validating them.  Lo=
cate
> >> the transport header from the network header instead of relying on
> >> skb_transport_offset(), which is not guaranteed to point at the transp=
ort
> >> header.  For IPv4, a non-first fragment or an unreadable transport hea=
der
> >> logs unknown ports; protocols without ports are unaffected.  For IPv6,=
 a
> >> non-first fragment leaves proto at IPPROTO_FRAGMENT (44) and a negativ=
e
> >> offset from ipv6_skip_exthdr() means the extension header chain cannot=
 be
> >> parsed; in both cases the transport header is not available, so keep t=
he
> >> addresses and protocol and do not log ports.
> >>
> >> Both callers ignore the return value (net/netfilter/nft_log.c and
> >> net/netfilter/xt_AUDIT.c), so make the helper return void instead of
> >> inventing error codes for a value nobody consumes.
> >>
> >> A packet whose network header cannot be read now logs:
> >>
> >>   before: mark=3D0x0
> >>   after:  mark=3D0x0 saddr=3D? daddr=3D? proto=3D-1
> > [...]
> >> diff --git a/kernel/audit.c b/kernel/audit.c
> >> index 631d6d4a23cf..c5997077a46b 100644
> >> --- a/kernel/audit.c
> >> +++ b/kernel/audit.c
> >> @@ -2511,8 +2511,8 @@ void audit_log_path_denied(int type, const char =
*operation)
> >>      audit_log_end(ab);
> >>  }
> >>
> >> -int audit_log_nf_skb(struct audit_buffer *ab,
> >> -                 const struct sk_buff *skb, u8 nfproto)
> >> +void audit_log_nf_skb(struct audit_buffer *ab,
> >> +                  const struct sk_buff *skb, u8 nfproto)
> >>  {
> >>      /* find the IP protocol in the case of NFPROTO_BRIDGE */
> >>      if (nfproto =3D=3D NFPROTO_BRIDGE) {
> >> @@ -2532,24 +2532,32 @@ int audit_log_nf_skb(struct audit_buffer *ab,
> >>      case NFPROTO_IPV4: {
> >>              struct iphdr iph;
> >>              const struct iphdr *ih;
> >> +            int thoff;
> >> +            bool frag;
> >>
> >>              ih =3D skb_header_pointer(skb, skb_network_offset(skb),
> >>                                      sizeof(iph), &iph);
> >>              if (!ih)
> >> -                    return -ENOMEM;
> >> +                    goto unknown_proto;
> >> +            if (ih->version !=3D 4 || ih->ihl < 5)
> >> +                    goto unknown_proto;
> >> +
> >> +            thoff =3D skb_network_offset(skb) + ih->ihl * 4;
> >> +            frag =3D ntohs(ih->frag_off) & IP_OFFSET;
> >
> > Are we going to add all these validations everywhere in the code?
> >
> > So we will have to validate that the IPv4 header is well-formed over
> > and over again?
>
> The version/ihl checks were added to handle malformed headers seen by
> bridge hooks. Should we drop these checks, or move the validation into a
> common helper as Florian suggested?

From an audit perspective it would be nice if we could simply call a
network helper that would let us know if the packet is properly formed
or garbage.  I would think the netdev folks would prefer that as well,
but one never knows.  You haven't gotten any definitive feedback on
this, so you might consider putting together a small RFC patch with
some suitable helpers and sending it to netdev/netfilter-devel (please
CC me too) to see if there is any interest.

> For normal packets, I think we should keep the fixes for non-first
> fragments and transport offset calculation, since those are unrelated to
> malformed headers.

I imagine that you could make a helper to report if the skb is
fragmented.  It could return a simple boolean flag and I think it
should only be a single line ... ?

--=20
paul-moore.com
