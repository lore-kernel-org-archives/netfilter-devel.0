Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515166;
	b=QHmcx3MzgEC9LK9qTzBNDmcffnQ4lstuAUGqB2bnB1G2dOeo0AQ1akmfS0rqsXpUKg7s
	 jDIS6UoaB3K7Bni3X1qkrk2xVcSvbERqKv9BOT18smj9ixfYSWpz46GbsNGxAg0yFjiot
	 y20R1Npg/tyv34B4O8VK49hZZ0nsqyZnb3FZcR+znPpSxdGDJDK3Y3cJjsCSMaf8dZnPU
	 KvVZ23AR2ia/MtUSQFJROTJiUpchLnyMn9tOCTCx8Q8/H1MbJM0y3XKsvSi++t9czBqdM
	 1YhhE7Ke/msLpmw9wVgmxVXx33MuR46QMixS3vJCmUl1fZvUas0vNRVeauxfR1CrLCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cwOHfR1sSYyF87sbewsW8Vznr+LtazhRKtscy8At7d0=;
	b=DJDzUroEOf257gWsKnNrYABlbec++5JLMEiE/L1MKgv55WYgvOwmi9JbpO9mbcPGyL+B
	 +xNUurb37gESw8FLVWSIPx5q6WP/nNBD7AvCNp4RNsmnhebBNDs6myla5LklKaKFM1rUW
	 JaUtgudCnNfGcBImZcmeHqPvHr6D4rc3SrJazzjA6qgAw1VVnjkPDdhty4GQ7uQ5V0TiE
	 EfdHvNy+sbYjwuhSs3Slf1VtmcCTNJ8405zNmq0KTReR+Avcq+oahZ0usGf5DxPuSqeOG
	 OxW6eM3Pi37FoT5MlHY1IwTvKkMq7IYCef8M3ioIPUQeHccsuCdvfBY3ZySBFStnQJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsgU+56o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320A3606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsgU+56o
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so779177c88.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 05:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515165; cv=none;
        d=google.com; s=arc-20260327;
        b=Dv+E2aBWXA3U8JZ0mZT9B+IfPr3aiaXprB07T41IziUNOF7BJNuCflsrhdzzw10lTm
         yB1oTDIP0mm0GLr/BltmT0JKCkF8c+fqlnF5+hUTHj+xq9yTlVPiOxyYgVThvyIhe2vZ
         hvxCeaFmbeUtpcWf7o9uLgxb6wgCTihOnG/twdmgklBRvclrZ9CFhouSMfG7+/bGO3GL
         NQM+XSHiRvw4SwBlAAbd/BfJ2HtiSKxb6tr3Ve0FaKn6TfFQzGqk65+mVnVP6D7sxfFu
         ZY/6WlQ/PL6FAP+2f1udqBa0aZlu5EKl1FUWb94dwtllY3H8wN2NbwpSJE5pWpCSNBD/
         s3GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cwOHfR1sSYyF87sbewsW8Vznr+LtazhRKtscy8At7d0=;
        fh=oszM+eTJbYkkLPzddB7o2ZVpv9s2rlPrk63GgBXbb5w=;
        b=GKwhkRLxAIdHto1wOacXcikmVaw5iIQq2YRqmMY/axPstNtaFUy6wVShUn2WrkQyCC
         LNRyOhyYEbYXoEEUUOt+9uezfnXMOlbPO9Hjf7krn/KZdbOpHo+igJn92MAcX7uHF+ch
         N0kMa+DwBl5VZx31QnPemM9allQSEaVR+j1U+nNL4y3oM6fhwOtVQk6gwdbQELd7Byfy
         zrZISQ4xGVVWsOGDr4Z6BJhiMopHRqlHiATEbEHJrPitNACNIZarXps5OME6RjvJL3Dt
         r3pSVscuYLAvBDmXXFRgt1RQb+we76cCp0DKwuGJju8jxmz8AobPUUteGaC6WCHGDJwG
         T7pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515165; x=1798119965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwOHfR1sSYyF87sbewsW8Vznr+LtazhRKtscy8At7d0=;
        b=zsgU+56o6nvW0nTX03sTMWmhuHX73TYTxpJrtfNKik/7aNlutmMCK3BNe5c+q6ZWyL
         GcFXyVx1kwQ2wn+UURud7f/rNBtA5gXfbMStY7rRxeuSTQMGULA5RNhy5vDr7Bs801g5
         c5OX60ElrWbLpHHU5bF6AsSo+adpz0vphNpgASQdvrSJ5hu/cFcIBzOGUAJO5Sq5LGC9
         jkbbpVpA1TRshe/XBESNO2TKnuJTWRNbTBnIH67Jna3R9xIbDXKIFgcR6wBt2R+N+k9c
         muKzPfU0UtbO7/06idGnVqq0rFo0FRPuiAiW5uNjb9uhyWeF3Vbs3H9/aUbv/oOeBM66
         De0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515165; x=1798119965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwOHfR1sSYyF87sbewsW8Vznr+LtazhRKtscy8At7d0=;
        b=IIu691bjVZ/yr+K0gCs0AFxnppZ5+iYO8Ppsd/uf7E/7/zXM0x6N8r6/sJjg9bvMTl
         fq6UndvaigaLtDCWc4DDM641TiO8LxETQ06er8UhE43rOG3pMre4P/tMdXoBPBQxh4Bc
         Dz8v7AlndJY6GjeNF0eNvzG9jGHf/zmgjeWtMcWpG5NJIy01yzFBcfAbpa5Y68/EHVjp
         k1Vf06SoBtDyyoJNV431RVMz9p6txW19B9gu+TTQK+lz7h3vsL9aU6atQ2RxFexQtkl2
         Be6xMnwpEoV5iHKQk7luFMB22MvmIL5ItMbHoclj9Fo3HMW2SVaNeFTkPbsgI21GcBzx
         A5vA==
X-Gm-Message-State: AB4q+uHHzrMKoJLhszARQw4iPEygr2ivDEXZh6xySQuPq8rMoPkEb56M
	1RWtwwWqUQGUZ1sq7isilsnzLJF6ahhyH8MqNN0jML5vKU1B4IIdQmUzu9ncffVXOiwy3V7GIbm
	UeDy7sOdNq0YubzBM99pISjPkwJWjbw4=
X-Gm-Gg: AZFdTZcCnpxoHgVNT+WVlyNIEKIm9Ed9Vs4S6/LWgdt2VvmQ4A/ZrEDbYr5O25eHfLa
	QG6x5BLcgtjOBmtMgDl1wMfrR5yZC/VdiVibSsTmI0wduIygUJ3fcVtF1/jv9JQJxX9+kjKk2WU
	2ys/z+FKbnAmW7reX2T9/zxFDQh8F7XkAylV6TonmKyIfzzShsBnb9fWO/Wc0zxp8wEBCIOpk6q
	pwPor0bpAfd31rfwxqYjmGBHc2PNpRcyNtPuRcNt8acNfqwiI1dTg+IBxU/blmHrqUcKEKL/01G
	vgHIih5+tI3tQncqo6uBQUH6IK3bl8YKCT6sA/UtdszFs0uM3ZN409UJ63nTZLrHf4d8HFb22zF
	pLDmzUqlmYbV7WpnwrFf+K0dODjT/KlHNL5fHoAQ37CbfQGBPzami3byx0V4iGzyXVz3857Dgp4
	x0BcmDGhnmRdSxhf3RRSJMVCoufSkL1xW6zwGtCQs=
X-Received: by 2002:a05:701b:54:10b0:1bb:4ee3:95d2 with SMTP id
 a92af1059eb24-1bc0948e6e6mr1850432c88.21.1797515165166; Thu, 17 Dec 2026
 05:46:05 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215063926.845750-1-quan.nn24022000@gmail.com>
 <CAPdv2cvH5KOguFbQkiq_XHwqxW0YpBw8pUup3ShzYAZg3PN9Mg@mail.gmail.com>
 <ayPgXkzPJDktaFyZ@chamomile> <CAPdv2cv1csw5=m6nW_deyNHUktUnP0cedu1nXy10puT8=m-6+w@mail.gmail.com>
In-Reply-To: <CAPdv2cv1csw5=m6nW_deyNHUktUnP0cedu1nXy10puT8=m-6+w@mail.gmail.com>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Thu, 17 Dec 2026 20:45:53 +0700
X-Gm-Features: Aa3M54oAqsoDmn6LH2K2xoevGdMqnR8rFu6GaaF7WguSHPWIi5kdRO_GxusfPos
Message-ID: <CAPdv2csPeCVc7VbDtqOMBkg2xKj31C1s=sYWObO5HYL4D0rJ1w@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations
 for both directions
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc, 
	coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry,
I'll send you the photos so you can easily review the results

Best Regard,
Quan

On Thu, Dec 17, 2026 at 8:43=E2=80=AFPM Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=C3=
=A2n
<quan.nn24022000@gmail.com> wrote:
>
> Hi Pablo,
>
> > Maybe this can qualify as nf-next material.
> >
> > It is a longstanding issue.
>
> Yes, nf-next is fine for me.
>
> > How did you find it?
>
> I work on VoIP CPE firmware, and some of our models enable the SIP ALG by
> default. I found it with the help of an LLM when the error occurred on th=
e CPE.
>
> I then reproduced it on User Mode Linux, with nf/main and with the 6.6.47
> kernel source of the CPE firmware. The phone is behind a masquerading
> router, offers m=3Dimage 4000, and the server sends the first UDPTL packe=
t:
>
>                   Expectations after the 200 OK   First UDPTL packet
> from the server
>                   ----------------------------------------
> -----------------------------------------------
> Unpatched   6000, 6001                              Does not reach the ph=
one
> Patched       4000, 4001, 6000, 6001          Reaches the phone
>
> The patched kernel was tested with nf/main only. If the phone sends first=
,
> it works with and without the patch.
>
> Thanks,
> Quan
>
> On Thu, Dec 17, 2026 at 8:15=E2=80=AFPM Pablo Neira Ayuso <pablo@netfilte=
r.org> wrote:
> >
> > On Thu, Dec 17, 2026 at 08:12:46PM +0700, Nguy=E1=BB=85n Nh=E1=BA=ADt Q=
u=C3=A2n wrote:
> > > Hi,
> > >
> > > Gentle ping on this patch. Is there anything I should change?
> >
> > Maybe this can qualify as nf-next material.
> >
> > It is a longstanding issue.
> >
> > How did you find it?
> >
> > > Thanks,
> > > Quan
> > >
> > > On Tue, Dec 15, 2026 at 1:39=E2=80=AFPM Alexander Nguyen Nhat Quan
> > > <quan.nn24022000@gmail.com> wrote:
> > > >
> > > > process_sdp() creates an RTP and an RTCP expectation for every medi=
a
> > > > description it handles, including "m=3Dimage" (T.38). The expectati=
on
> > > > policy of the image class only allows IP_CT_DIR_MAX (2) expectation=
s
> > > > per master conntrack, which is enough for one side of the session
> > > > only.
> > > >
> > > > When the SDP answer is processed, __nf_ct_expect_check() hits the
> > > > limit and evict_oldest_expect() removes the expectations that were
> > > > created for the SDP offer, e.g. for a re-INVITE switching an ongoin=
g
> > > > call to T.38:
> > > >
> > > >   re-INVITE  m=3Dimage 4000 -> expect 4000, 4001  (2 of 2)
> > > >   200 OK     m=3Dimage 6000 -> expect 6000, evicts 4000
> > > >                           -> expect 6001, evicts 4001
> > > >
> > > > With NAT, the evicted expectations are the ones that translate the
> > > > UDPTL stream sent by the answerer to the public address advertised =
in
> > > > the offer back to the offering endpoint. If the answerer starts sen=
ding
> > > > first, its packets no longer reach the endpoint that requested the
> > > > switch to T.38.
> > > >
> > > > Audio and video already allow 2 * IP_CT_DIR_MAX expectations, use t=
he
> > > > same limit for image.
> > > >
> > > > Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX sup=
port")
> > > > Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.co=
m>
> > > > ---
> > > >  net/netfilter/nf_conntrack_sip.c | 2 +-
> > > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > >
> > > > diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_co=
nntrack_sip.c
> > > > index b05dc8858d09..c2b344ee6f5a 100644
> > > > --- a/net/netfilter/nf_conntrack_sip.c
> > > > +++ b/net/netfilter/nf_conntrack_sip.c
> > > > @@ -1782,7 +1782,7 @@ static const struct nf_conntrack_expect_polic=
y sip_exp_policy[SIP_EXPECT_MAX + 1
> > > >         },
> > > >         [SIP_EXPECT_IMAGE] =3D {
> > > >                 .name           =3D "image",
> > > > -               .max_expected   =3D IP_CT_DIR_MAX,
> > > > +               .max_expected   =3D 2 * IP_CT_DIR_MAX,
> > > >                 .timeout        =3D 3 * 60,
> > > >         },
> > > >  };
> > > > --
> > > > 2.25.1
> > > >
