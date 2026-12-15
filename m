Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339074;
	b=T396wENN6Hj8Bu8CGFbdF7KlMtk9Sofbbp6L0Ttu7qcjkZLXMv0KMdF4SpSJiWVYSDlt
	 Il44l9BM3m/rzuLARuvc8fdSxWQwiK4gHPRK9oTXVj1sCs+PIQ38lNPu5aBwtTiPjEOOe
	 Brzij/7z4wW3LoQeqqe7QXFDJH5PGP0cMzZgc8yXgc2+m5wlloNLh3m3gN6E1AqBR1tAG
	 iRHzMtdXFjk6nqdb9Oo3RfcxfiBV/Pn0a6y/JZI1Esu+gO581KsLJpdtiiEnftXQWqc7x
	 89S6nOAA6/O9cZthRuRHq+eAa2hK4HLR7jeQu+EcFS136E2aLrXHEMhrheMrrode83Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iKAMcxxlP5Sn39GH4oybCfxZcR3gI8hxah6qznIDnQA=;
	b=o3fEs8hX94KoxIdy9/9FRJ2xc47omsnXJEFEQftTI46qfASe7PGlpHFJTVupcRYaQKaY
	 SNxzBVx04ckVpVpqw7g8l1+5JKVeEWQWyeDDGwxryXjbk6xgFhF7e+c1FyvMNfcLQUiEW
	 8NosOP6QkwhJIzpZYa03SBPcdnANI9V5Om3sCdnUrFd5HUUDWu5eubF8t3o56nxyGlb01
	 xtnCOWE6q3YrHAy5eKh2PQn0d5zpr2q2SORk78n0eSd9cwOaECprFv53OzTrM/H1JskOE
	 EovOUTGqrxwsxfWNWZG/oeJH+I6R6eSTSLKu/25w3HQQX8w0T2zUYopGmjxJJQ7C5Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUdGqKTu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFE1606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 12:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUdGqKTu
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so700279c88.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 04:51:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797339073; cv=none;
        d=google.com; s=arc-20260327;
        b=riaWd54fFN+HGtFswl0cBCt4IK3fajEYOhPSgpAPIu3JzGHLc78lGp2bvIzGY4XgFE
         R+TGhO/mZmyCAJRiYXZc9VgII/I45B+gaq0cqRIHvw29kXoubwxglR1zuqHFq21BD5Gi
         QoSmRPnjV6jv61y7PrtEu0q4lEtX/pErw6LnBURfGIb0MK6n54jzmrvPAc2ue0eImwbX
         Bcqy7jG3xexDD6owk7FzibcD1AG5ULNZij0AWWLOQ2eu13B4WJyotAT7GjHnlyUNDdHT
         vEjlALnujYnFN95psamNb9x5kT4vy6CaSovcXSZy6jvcCjlaBh+CY1jXizuf12J1oWK/
         iocw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iKAMcxxlP5Sn39GH4oybCfxZcR3gI8hxah6qznIDnQA=;
        fh=u/Uwz0IBsWd5F8R8Avv7h6h5SiHkkp1I/IBoljkSMf4=;
        b=nO0AbUjcPW9oTWnWXCQ5Occa2mha07Zr3sxzgF63ZnYj1ntjnkvskrqpgo+LJp4Oqe
         ijVW9LB8X9VJgT8iQGgW4ZIgOywCARTM3miL6OD4Y+uflaTki/eDqoX8TJkYFpVrCz9c
         5TGyb0HWyk232u72/SFn0+pkPzvt6ZqOyKlPLZz8/1CoqntUwhocrO6F1IyZscEu35h6
         0KfoCGZiGSYuKtvftZ7TXF/YjTeedjVJq2GdPCZs1qvPOeI9Q0Q0R8BkVScls9SyQxd1
         fvJcFgXLf7JXspIoT6O2ZsvQO/W4ifdrMZiGOLX25bGeyu112fVvtyBvQuPNGH0Dj5B4
         Q92A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339073; x=1797943873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iKAMcxxlP5Sn39GH4oybCfxZcR3gI8hxah6qznIDnQA=;
        b=SUdGqKTuzSqvirbBUQkq0HwPdA0an43KaI06XOfnFBZAF9pWcUFUtWgyvWII9YVjcO
         412mO4aKfS+Gr70OWskxpRNGmLH6eviUv3crZBUQdFSYRPPPIc8xq4XIMWgqIs34UvFn
         Ig/5hRMR6vksWUZATKOFcVlBGW5p0il5J5c07VAQ3OrCG05CfiXzpts1+ZAhNjFZdOna
         AWghl70x1nIgeolTbS1orjlaBeoa+Y5nqmtGOlBKYKM5or0lgVNJOLW9LRl794SBgfF6
         XVpU0pvQz7DxH78W7LxOU0Au2z1Bq3Zcr5Tiwi+YH3b8mTY+f6ntTrn3E9uUZUqNMMhg
         g6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339073; x=1797943873;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKAMcxxlP5Sn39GH4oybCfxZcR3gI8hxah6qznIDnQA=;
        b=ndBZ19TdcESAAmP+kmn8RJmV7G25aFTxqYEO0114uLayeSbZp5FXgaRetAzVNlMeMZ
         WggWXaeHb9ARCnJpNu+7Me9YiJ6J0hCUVtz486bFcsH4monWnyp96r2zkwBXL2kVOu8N
         4YfiKaV+W97LwCzEF3ns1ySAn9gXeTOgZfcP/diH4SDoG52GYzpQAzmR04/lHNO+ye81
         l0kkTbsH1Rcm5mv0/3MiDBWVcyoe3hMlDL8TrCetGY2FGqgbgYCNKCbRlqT+OlE/gsl5
         0wbrZIy5uohAEXMN+TwME4Z9WzLFe+xAnKB7oWaqHNM8gTHBOoDNP4llh5JweJAPaBu5
         qHzg==
X-Gm-Message-State: AB4q+uG5PUKdtH/aJEkdjH1EH+WhA0LRAD/m96XdNeQn5luJK7fjVSuc
	Ps8ijv+aas5hGHC5UVnJLM4gZfcbZuMT6LzGGOjezDys2pgOgKqc8jT6GvK70R6F6NbJgPSf/Y0
	QD81hvOOcxfCGVXGeCdpI+Fw5sWIkEdW/87axy7q2Og==
X-Gm-Gg: AZFdTZfsXxo+ztHi1Sn15uNromTpAVlp2M5ModRtcxHsEqAkFvzFa02bNHHc6qKZcQD
	Au7afoNoqz+hU4Vp6sOdfVm4bYiHRq0eDHjGh146xYn6mJjF6ThkmWeKL3ZfgBvjg1h8xpMbOBP
	Wpr0i/1/xxFjOreWbrSOcLTupdTFM77jjiZDhsaiWG/vh3quB5pNEzHw9j2Nr+YkImOI7/WRvzI
	w5zzOZxullYC+je2C9iKDSGhrBG7EdS8n06ZA/9HVKjJGVULEkODImfLCNeagdQPYg7peunIQeE
	3/lFYw3IAVx1fcSZQo/tlkZoILroGVZspq7eocNy68rkXXFoHBU4IR5pdEXscjrniazh9uBQGnc
	pAY7Ju3oZyVpQKx63ZXv3whDL8SdzUV1j33akQpy8gdAmguAJTEO2TzSS
X-Received: by 2002:a05:701b:450a:20b0:1b5:fdd0:6025 with SMTP id
 a92af1059eb24-1b783bcef8emr1852901c88.8.1797339073222; Tue, 15 Dec 2026
 04:51:13 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215083850.2124079-1-quan.nn24022000@gmail.com> <ayEixfohr8fMmCCc@chamomile>
In-Reply-To: <ayEixfohr8fMmCCc@chamomile>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Tue, 15 Dec 2026 19:50:59 +0700
X-Gm-Features: Aa3M54p14FfVh1_ZuiwOCwRpJglh9dQ4JyB9jXS8HlNA4eYor50RmJaybKGvP5g
Message-ID: <CAPdv2cuCRYOqW8F1FwcWAE22bxckC0Wz7geCNyEV5ZyVwPqzeQ@mail.gmail.com>
Subject: Re: [PATCH nf v2] netfilter: nf_nat_sip: try the next port pair on -EALREADY
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc, 
	coreteam@netfilter.org, katrina.xiaorz@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pablo,

This is a bug discovered with the help of llm when I reviewed the kernel
on our CPE device. So it is not only theoretical: I work on CPE firmware
that is affected, and I can reproduce it with real SIP endpoints.

The firmware has a 6.6.47 kernel with the same check in
nf_nat_sdp_media(). On some models the SIP ALG is enabled by default,
which adds this rule for the phones in the LAN:

  iptables -t raw -A PREROUTING -p udp --dport 5060 -j CT --helper sip

I tested the kernel source of that firmware and nf/main (6902a2bb708c),
both on User Mode Linux, not on the device itself. Three Asterisk 21.10.2
instances are used: two phones behind a masquerading router with the rule
above, and the SIP server on the WAN side. Both phones are configured to
use RTP port 4000 to force the clash. Phone A calls first and stays in
the call, then phone B calls:

                          phone A            phone B
  6.6.47, unpatched       call up, RTP ok    INVITE dropped, no call
  6.6.47, patched         call up, RTP ok    call up, RTP ok
  nf/main, unpatched      call up, RTP ok    INVITE dropped, no call
  nf/main, patched        call up, RTP ok    call up, RTP ok

Unpatched, the INVITE of phone B and its retransmissions are seen on the
LAN side of the router but never on the WAN side. nf/main logs:

  helper sip dropping packet: all ports in use for SDP media
  helper sip dropping packet: cannot add expectation for voice

The ports are not all in use, the only expectation on the WAN address at
that point is the one of phone A:

  proto=3D17 src=3D203.0.113.1 dst=3D203.0.113.2 sport=3D0 dport=3D4000 sip=
/audio

Patched, the INVITE of phone B leaves the router with m=3Daudio 4002 and
both calls have RTP in both directions without loss.

I can send a v3 with this information in the changelog if you want.

Thanks,
Nguyen Nhat Quan

On Tue, Dec 15, 2026 at 6:21=E2=80=AFPM Pablo Neira Ayuso <pablo@netfilter.=
org> wrote:
>
> Hi,
>
> This is all theoretical, right?
>
> Are you running a SIP server in production or your LLM is just telling
> you this is wrong?
>
> On Tue, Dec 15, 2026 at 03:38:50PM +0700, Alexander Nguyen Nhat Quan wrot=
e:
> > nf_nat_sdp_media() looks for a free pair of ports for the RTP and RTCP
> > expectations. It moves on to the next pair on -EBUSY and gives up on an=
y
> > other error, in which case the packet is dropped.
> >
> > Since commit 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectatio=
n
> > clash"), __nf_ct_expect_check() returns -EALREADY instead of -EBUSY if =
an
> > identical expectation exists for a different master conntrack. This is
> > what happens if two phones behind the same NAT use the same RTP port an=
d
> > talk to the same server:
> >
> >   phone A  INVITE, m=3Daudio 4000  -> expect 4000/4001, forwarded
> >   phone B  INVITE, m=3Daudio 4000  -> -EALREADY, dropped
> >
> > The second phone cannot make the call, although port 4002 is free.
> >
> > The same happens if a single SDP message uses one port for two media
> > types, e.g. m=3Daudio and m=3Dimage. This case returns -EALREADY since
> > commit 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP
> > expectations"), which only handled it for connections without NAT.
> >
> > The existing expectation belongs to another media stream, so it cannot =
be
> > shared here. Treat -EALREADY like -EBUSY and try the next pair of ports=
.
> >
> > Reproduced with SIP traffic through masquerading on User Mode Linux:
> > without this change the INVITE of the second phone is dropped, with it
> > all phones receive their own RTP and RTCP.
> >
> > Fixes: 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP =
expectations")
> > Fixes: 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation clas=
h")
> > Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
> > ---
> > v2: fix the email address in the Signed-off-by line, no code change
> >
> >  net/netfilter/nf_nat_sip.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
> > index 8c412bcf6cff..b8f51fb4305c 100644
> > --- a/net/netfilter/nf_nat_sip.c
> > +++ b/net/netfilter/nf_nat_sip.c
> > @@ -634,7 +634,7 @@ static unsigned int nf_nat_sdp_media(struct sk_buff=
 *skb, unsigned int protoff,
> >                                               NF_CT_EXP_F_SKIP_MASTER);
> >               if (ret =3D=3D 0)
> >                       break;
> > -             else if (ret =3D=3D -EBUSY)
> > +             else if (ret =3D=3D -EBUSY || ret =3D=3D -EALREADY)
> >                       continue;
> >               else if (ret < 0) {
> >                       port =3D 0;
> >
> > base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> > --
> > 2.25.1
> >
