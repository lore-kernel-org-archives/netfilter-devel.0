Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515225;
	b=POCyjY0OS4OO/krTGtj2JXwjV2GK4JKsLm3hVny9VEKNt3bX6agH9Q733Xmr3NTuLgqB
	 hRZ/A/yE0uPYgtYasf2dafCrGiYFRPJ7lpn9Wd/q92RcfgUC1O6GSRboG+gjRDp9xsF5j
	 AFgrr9k5s3U+lts6qKG7+TVADN0XcypMQVlmOgJVbt+fXpquC7e/Ne4zuFos1DS36zdRa
	 XKOnueS1mSCOE0OugDszCr6lSAbq4hAiW/x7GUI3avRMqux6sVwVb1vM0/+MpZnwR+0BO
	 zwwTwxg7UKw1+ebOfLhki9W2Os6m6Xe3Y+feJvIBSi7Jlt3rzumi9IHVdgEbOdxg47w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DGZgsOaO4uZrANqEFKro95Q0oxWFwbGQI3CtK54yUl8=;
	b=W1ZTm01UG7CK3ZOxa3LwbSnTTsvvtUNCEKJBBGrmMm7B5t2B5Tg8m6JZHcc/pcXKiYyN
	 oMpX8tg1twjbmXeP4RPUra6JgOxgTX1D/PxI1PhdkRM4KEpmpdwqJlv0gYGH/fpCbX2dl
	 AE5Dg+VQaFxKB7/+mrKljdbgXVE0Waw5USjb3zw5e2XknjVz/g2FBBnKp2vA3j+VVGbwg
	 bO+LeQylbFj0thR4nJxa8l6JvWYm1Lri8FDNp0Z5NQp6O0D3OefnpRdO1xWHYTtpYKKK9
	 QsIoPeoGWOUaNgq8/TV7nP6nPC5P4ossixVV8748bcTFHIXnJvKcPA3mBdD7bqV2oQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThuFWMDp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE72B606A329
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 13:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE72B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThuFWMDp
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso567408c88.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 05:47:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515224; cv=none;
        d=google.com; s=arc-20260327;
        b=eo2lICnZcj5TbHm7DhRgZvqxdlf8MyC37+XoZZc3FiTCmeaZS4vDr1Ip4vj5ujplLb
         lYj7HBMZ7bbfsesbb0IZ3QC2e2QkOVF2mEp/WIL6xh/VfRTj8UKmX4HoHEhB0e5KPCF/
         H750LUs0oSiEwv+vVNZ4qOuzvuu0A2WxNADvQ0rngpbUk4VYQYvnXCyXF6Fr98+4IN/7
         mg4Q/YGOJlH+J2xjt9dCCy8nNUw8OYOJocguHCq5x4gBy8VszGYfevhtqYrTEfJAGBAc
         hIaTi+BTJ2m9ghB4ifN4NoJASkigIUAOWWzp7LT1Fno/2sAG52+JyvGcpvJdf+APvERT
         wIgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGZgsOaO4uZrANqEFKro95Q0oxWFwbGQI3CtK54yUl8=;
        fh=oszM+eTJbYkkLPzddB7o2ZVpv9s2rlPrk63GgBXbb5w=;
        b=cXnSZRgGyvNdvUSz8ER0xEWJEUp6iCrdwYznsL90Ogq+6nix7CVhxHSgTIJQLfEba+
         c/eOyNnZ8S3coYFwAjO89Zoqc2s6gqsxJB8zhkINW0ZvgBXUCJKlTLRvZuMOv2OBKyc2
         01S2BVW/8CC3SsGmYShptGHEq9492H5W6j1Y67pKzorXoPQ7GmfSex+S+AdmMdeaWCKM
         8Ge0ty41wn3uuNryw0P5FO8OIDc0GHO8a3AUQUylWTtbxDc55qGWsdmQ0KoQha1s4bSO
         MWbHnlnHGl0LQzqMy+z5m5rqgpjCAljD+9PPjmdR3R3gVXvD30U25TYNrluA1N6m8lbC
         RFwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515224; x=1798120024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGZgsOaO4uZrANqEFKro95Q0oxWFwbGQI3CtK54yUl8=;
        b=ThuFWMDp46hlLrDXii+xgvI4uIQ5dXMewt0skkuIDw7o73v++UY78LVBlYty/VVXrj
         HK6lQD1sBLFAhemgsvLgqdaGo5rhvRkbSoIKCYqlB3yvaFE3NSgr/lKhDE1hbzTd+MWP
         SEcNxxgeDWp4/KJHap6A0mqGzvA2rJ3y+yq+h0QFKMWXb9yF8SO5o8hA3pflNE50sak3
         HK7ARpNwO7dpBiwDK6bQj6x7m0YRq1IA1s14ZP/17UGDPKa8Uu1iWjHw6ZutMEPptxK2
         Lm80jg3ruESfj1h5bl35DloQh/HuX05F47XzPFKAZ8SNobfb8rs9O5DEB2zBqMmaUe0W
         i2nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515224; x=1798120024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGZgsOaO4uZrANqEFKro95Q0oxWFwbGQI3CtK54yUl8=;
        b=hs5nbIe2a61fVnQzIO0DEaRNMd3ZLiJxk7bFFhhCELsnkpEhuygIGomim0vtjaKROX
         2BB8V4eyNl7w4SFdymn9YmsuuiHBgpEUDpMxrxZcGnvXt++VWxofJlXUioR6XA7ZPwOs
         EiyzaAI3zbzQ6mIKOJ0LZFRms+Q1aBC3+k/CzTTt46y/hABGclsogIcxtY6dqE0fuheN
         DGBz45PPBcsVjD0ivApyl8AKFK+x4IhkNKJXo1bH8l1YU76uOQpt+Ccl4SqsgliaIOSP
         xSJ6WJ9e7CcM2I290X/ui5qwvOcEJVsQn4whY4wi911YeWROaTC1gDtTzGnGtDWzL6ii
         TDzw==
X-Gm-Message-State: AB4q+uF4P3HBpb3DdhGTxJrWM0G9IKE2nLOTXBU6j3fjFgROArz6HxET
	dQDfsDG2lPdCvnEDSx73vjaIYw9iAAM3KEMgmh7R2IHkZcIociyVK+ZQZGZWv9ph8krbyYdr86h
	4WnEJ2jNC4A9wreoX2WYJyQBFOIEkPjEVElGC
X-Gm-Gg: AZFdTZcYpKMnbab13CecqsKDwhqjzhy309eoFFPhS9EdPSdsPtfVoABtXU/xFqdTfiC
	IJx+HtV16uNjlvZXQzcMrOI8NeYIPKAOh5Nt4F3Ez6gUbqlSMX8LV8SlvYOaK8Set7cVpsaa9nU
	CVRq0GJxUSu0T42Kpw+jpfH4yxYdfTJgZNOOmxosUM3kfZSEXo9kpzGjonz2wXI07d7Xcw60P1e
	HcL6N/3CTzaVhprreCtehTfvLqmDpE645l13Q6d3Z0+zTXkNzdrHftibiOWO/fsLszK2cCiTlGr
	6GeuHzdlxdKjGnmZbTIHf4KpwoQn3x8xshxX8c9ug5hK+z4lN+N466HoFGnRz+HtzHG2BhRnag3
	7l++e/WBazlIKtOEUcYPqQgGSlI6TqO1fDFneeoUmYodnFCLbmAvTSGOOaHd+XMs5M+ZESfd8At
	fmMNIvHRYJz3M3kdSBO6sfhEXs5hnRZEAqo8/RPys=
X-Received: by 2002:a05:701b:4660:10b0:1b7:7fa4:6976 with SMTP id
 a92af1059eb24-1bbffe31bbdmr1739204c88.0.1797515223874; Thu, 17 Dec 2026
 05:47:03 -0800 (PST)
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
 <CAPdv2csPeCVc7VbDtqOMBkg2xKj31C1s=sYWObO5HYL4D0rJ1w@mail.gmail.com>
In-Reply-To: <CAPdv2csPeCVc7VbDtqOMBkg2xKj31C1s=sYWObO5HYL4D0rJ1w@mail.gmail.com>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Thu, 17 Dec 2026 20:46:50 +0700
X-Gm-Features: Aa3M54pdoIJmNDZu7esze27idKmrCvMGtPT1Ve1bHluO4LDqN0NqkmJGQWkjSmM
Message-ID: <CAPdv2cvQ6U2KZDj=dJ01Qur3ErVaZ=8jNRh8s3GTQ68Vh+oBrA@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations
 for both directions
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc, 
	coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:45=E2=80=AFPM Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=C3=
=A2n
<quan.nn24022000@gmail.com> wrote:
>
> Sorry,
> I'll send you the photos so you can easily review the results
>
> Best Regard,
> Quan
>
> On Thu, Dec 17, 2026 at 8:43=E2=80=AFPM Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=C3=
=A2n
> <quan.nn24022000@gmail.com> wrote:
> >
> > Hi Pablo,
> >
> > > Maybe this can qualify as nf-next material.
> > >
> > > It is a longstanding issue.
> >
> > Yes, nf-next is fine for me.
> >
> > > How did you find it?
> >
> > I work on VoIP CPE firmware, and some of our models enable the SIP ALG =
by
> > default. I found it with the help of an LLM when the error occurred on =
the CPE.
> >
> > I then reproduced it on User Mode Linux, with nf/main and with the 6.6.=
47
> > kernel source of the CPE firmware. The phone is behind a masquerading
> > router, offers m=3Dimage 4000, and the server sends the first UDPTL pac=
ket:
> >
> >                   Expectations after the 200 OK   First UDPTL packet
> > from the server
> >                   ----------------------------------------
> > -----------------------------------------------
> > Unpatched   6000, 6001                              Does not reach the =
phone
> > Patched       4000, 4001, 6000, 6001          Reaches the phone
> >
> > The patched kernel was tested with nf/main only. If the phone sends fir=
st,
> > it works with and without the patch.
> >
> > Thanks,
> > Quan
> >
> > On Thu, Dec 17, 2026 at 8:15=E2=80=AFPM Pablo Neira Ayuso <pablo@netfil=
ter.org> wrote:
> > >
> > > On Thu, Dec 17, 2026 at 08:12:46PM +0700, Nguy=E1=BB=85n Nh=E1=BA=ADt=
 Qu=C3=A2n wrote:
> > > > Hi,
> > > >
> > > > Gentle ping on this patch. Is there anything I should change?
> > >
> > > Maybe this can qualify as nf-next material.
> > >
> > > It is a longstanding issue.
> > >
> > > How did you find it?
> > >
> > > > Thanks,
> > > > Quan
> > > >
> > > > On Tue, Dec 15, 2026 at 1:39=E2=80=AFPM Alexander Nguyen Nhat Quan
> > > > <quan.nn24022000@gmail.com> wrote:
> > > > >
> > > > > process_sdp() creates an RTP and an RTCP expectation for every me=
dia
> > > > > description it handles, including "m=3Dimage" (T.38). The expecta=
tion
> > > > > policy of the image class only allows IP_CT_DIR_MAX (2) expectati=
ons
> > > > > per master conntrack, which is enough for one side of the session
> > > > > only.
> > > > >
> > > > > When the SDP answer is processed, __nf_ct_expect_check() hits the
> > > > > limit and evict_oldest_expect() removes the expectations that wer=
e
> > > > > created for the SDP offer, e.g. for a re-INVITE switching an ongo=
ing
> > > > > call to T.38:
> > > > >
> > > > >   re-INVITE  m=3Dimage 4000 -> expect 4000, 4001  (2 of 2)
> > > > >   200 OK     m=3Dimage 6000 -> expect 6000, evicts 4000
> > > > >                           -> expect 6001, evicts 4001
> > > > >
> > > > > With NAT, the evicted expectations are the ones that translate th=
e
> > > > > UDPTL stream sent by the answerer to the public address advertise=
d in
> > > > > the offer back to the offering endpoint. If the answerer starts s=
ending
> > > > > first, its packets no longer reach the endpoint that requested th=
e
> > > > > switch to T.38.
> > > > >
> > > > > Audio and video already allow 2 * IP_CT_DIR_MAX expectations, use=
 the
> > > > > same limit for image.
> > > > >
> > > > > Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX s=
upport")
> > > > > Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.=
com>
> > > > > ---
> > > > >  net/netfilter/nf_conntrack_sip.c | 2 +-
> > > > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > > >
> > > > > diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_=
conntrack_sip.c
> > > > > index b05dc8858d09..c2b344ee6f5a 100644
> > > > > --- a/net/netfilter/nf_conntrack_sip.c
> > > > > +++ b/net/netfilter/nf_conntrack_sip.c
> > > > > @@ -1782,7 +1782,7 @@ static const struct nf_conntrack_expect_pol=
icy sip_exp_policy[SIP_EXPECT_MAX + 1
> > > > >         },
> > > > >         [SIP_EXPECT_IMAGE] =3D {
> > > > >                 .name           =3D "image",
> > > > > -               .max_expected   =3D IP_CT_DIR_MAX,
> > > > > +               .max_expected   =3D 2 * IP_CT_DIR_MAX,
> > > > >                 .timeout        =3D 3 * 60,
> > > > >         },
> > > > >  };
> > > > > --
> > > > > 2.25.1
> > > > >
