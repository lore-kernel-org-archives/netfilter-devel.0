Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515036;
	b=JgVSYQNpIHgNABbpEk08HImJP14WjBlYZiB5ZI6k8zJ8WVEB9zm4RllVAz5dTZTqx/Kl
	 9mP5sVtxgmO7tOv3u3/myZ0dtoDNtYl7amvwks86ypbgMUhnh+luh9xDzI66sHxzhAoZp
	 eLf0m75TW+A3/v5Alh1210Hr1xeUdsb4StLucVkT89Xu2ZojCJdrpJHSWKX7SYQBqhj70
	 /YFp3H3Si3nu0c4xgltQ7eA3mFW/IF2bwzvIyCVR8jqv5Vv+2fRO5Pt3byhvYTDrDKI03
	 0Slh2lD7l6nCU+qt1jLi8HiyNy2Yvyck9ffHwKRTVTGEmTKI1eej/gVcTWjEDbZEcAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SKpZkdlMQFayTHHKjJkxgpR2kThf5jU/90qsORAt25U=;
	b=a1Ss1s0pzDGpeqwVZEozt0kbQXX3K18R4N0psB99PAhI5/nmNLivTkCZB2eh7TMnJ7CM
	 tz//JXnJJ51vIAPWrd1eSehNHQePl55TObA6loBy/FIIv+liv/PqoJKPhMPLusqomZ8RG
	 3sQfuQmi6BwL1nHD4G7AjDJZ1a2XhMQCzC8VdKdDHXl2HDoWsuA0E7JKtqOo5oX0fx22w
	 nq5pHL1aP0HdBakqjlBcYw4rh2BRWM0dFhegI/LvSs5YULOgkMF4z9C/kgMz2x81ynWgz
	 16yTvVzpiBt4oiRBMku7qrfQfPKtcVYSqYfyTVzADoj5QoDmnO1HaAEDMaZ6clg8lmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+jTAPL2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0A6606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 13:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+jTAPL2
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso360856c88.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 05:43:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515035; cv=none;
        d=google.com; s=arc-20260327;
        b=j2h20qpLb6w06xRMFLLRzmRvjIIdCFenUdz37Zs3rxalfsQ+lMVNCo//abvzTUnvMg
         GuAikIx0/FB6+W/JBvNSM7ElU7dp+KLaeSba4RdWMTkyRIIHivL7iT/+S/pdcqHU8wiY
         KQtu67fb1i05VB6VxkTEFE9FqeZBgrZnXyiPkEFHb6b1oKnYZCY4hTqkDsMH8erAlIob
         5yQSzTyUJZO2fJx1ZbhiNuxt2kLtHunzmqxNZMUfb/MG08ny0jj0f1ex8WHknIlp1OpU
         hKpLKMGhLj32pnUc+hcQOLx8JDA2t1n/K6WS5tiUIpk5Q+8PVcJDfRGyiNsOYcFWiwm+
         KHLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SKpZkdlMQFayTHHKjJkxgpR2kThf5jU/90qsORAt25U=;
        fh=oszM+eTJbYkkLPzddB7o2ZVpv9s2rlPrk63GgBXbb5w=;
        b=AN7Qgo6gcJkVrUBQ+379mQExPD6qb/pZP8AFvGMinsUQXrCHwYcrFqdK4pQ8mPyd70
         Vn7Ij/30zu/dbZfvxV4pyLjybGtOOuxplEc4Gan2g2r0kakviUSN8oQFh5jY+j5J4+Rq
         MRR4hNOkwoWoUgY440d2LE6M5GX4vz4Uu1ynOBKQRMzmku0H0vrQXqYLlKa4gGSWLnGj
         8AVi61D35T5B/hQSA9AQwmbLZNzXMFOxXB29Ur9XId54NYGh8tiSKTgzcsy+QPDnBqhJ
         7AUBhhgv9XsLcigXqsvBdJHV4gD6LAAA4Xrt0f7gocXskJHqeYVRdjdGPZ1HODpZhdQI
         AiVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515035; x=1798119835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SKpZkdlMQFayTHHKjJkxgpR2kThf5jU/90qsORAt25U=;
        b=d+jTAPL2ncdeVmhuSitEv6diYDRJsZftmmieXPwIuSl/LVQyWQIcmZRUQPBdGNoxTl
         CSm0frxPS/h/uniipa9Z7yQ0DETiHWfu9JKMulpA9QaED6xIzXEoQbURb8/GDXwRjL/W
         vdQf9CPSTo0fmYrmsJNDrT1f86CBP1miIYEJupeGZBxxJUweBRa9sVzVWnbrUdlBkSPD
         nCkyE7IhCXddY2h81idXI01bHsEe5HGmgW1IyuI/u07kAXyVrp1bHcQhuboMnYRq2IlD
         We8qv2vXiuRe1r+aM+yAbMZH6G18ZM9kWB1ghdhrD6yMERvrBONPl+Wdnfb7VVv/8g+l
         6w7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515035; x=1798119835;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKpZkdlMQFayTHHKjJkxgpR2kThf5jU/90qsORAt25U=;
        b=DozmniACB2x+QVu9KTpGxgynFB/skWc+dZEeVwE3X2xB1sj3oYiBLV4erFsJGF0RAp
         roA0GP9tPo0A1zT531vBlo1V84FAzQpCmdxAlbR9vLh4AUC626/WYiQe63cGSXCmJHdh
         UN6LkhrOq82s1x8yzbFkd75Ac9naxSbBd+P9RaG5+i0UktaQ0wbwZ2bBdrwSeuTz6qjZ
         KFHUZTjARgzrAucmLwj2Rxk47aX3s+fJXMxaPLG3tz+gkbvxDACMFXAZBfc6Icg5bGi0
         lyEr4qZE+R/j5ylLgR/XeKODLL8MdYwsDx53f8M/SiLbIL/62g+RhnCTtRR5Ugu5T3Il
         3dIQ==
X-Gm-Message-State: AB4q+uGLI1ssNLN+c5tvqLxybG1WjF7SuW4R4BUHfSn7WcEw3Z+fEX3J
	r/huHqWrwjSsqwIeyxiskPaQQTHQzutZBgHHsLmNv8VAoBHwyjVyilLYb3K2iaKO00fBsnZPtJZ
	8OxEIdb+0SspjiJoRpgWw5ToWEVFwM8M=
X-Gm-Gg: AZFdTZfWzeZoUM+IC+HqT3AlQDi//ULhZzLzC8aYBXHViArES/YdgJdzYNvr76bJU8z
	FTbBJSYHY9QVFRi6RDDXalIpONK47qNLrIl+vpZh+m5f/sWDrPRnUTp6trAx8HS4kGw6E06kAyq
	lGnX4YVdfLCRwq1tDpeI/r41GZ89+7VdQ1EeVZiFbtbBUO3Z/jnHJjtPl9vlTGa216VL1x7QOnm
	cJ5TMhA/9mErWmjiILvgbVoeZYyQuCWikIyEZ975/R2sdYM+5fbLCBt5RDXEUoX4bHz1d2RNa3s
	chHYbuIYtbZNzKcL0zju2oFaXarx9A7R/8bAH+WlJV4vMuGKiVVawNCT3dPRAkaSjgvlHW9dkyt
	0BzR8b6VSCrdOcF33DkUEEl8BXxWKGzrH/0G01DithsqCuyKKR65fSGg5owEKZoJRsscJjJnC+H
	CbMCwkkMh32Q3zAP+lxOmRyJl2AGaHqpHBDu5PZLk=
X-Received: by 2002:a05:7022:b185:20b0:1b5:cb9f:c6a3 with SMTP id
 a92af1059eb24-1bc0c4e65c2mr1697721c88.28.1797515035104; Thu, 17 Dec 2026
 05:43:55 -0800 (PST)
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
 <CAPdv2cvH5KOguFbQkiq_XHwqxW0YpBw8pUup3ShzYAZg3PN9Mg@mail.gmail.com> <ayPgXkzPJDktaFyZ@chamomile>
In-Reply-To: <ayPgXkzPJDktaFyZ@chamomile>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Thu, 17 Dec 2026 20:43:42 +0700
X-Gm-Features: Aa3M54qFo41PMBTvmJ0Yz3p47-FKQRSyLC-50Q9UzKstJz-YBSfKQKil-Lc-6OE
Message-ID: <CAPdv2cv1csw5=m6nW_deyNHUktUnP0cedu1nXy10puT8=m-6+w@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations
 for both directions
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc, 
	coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pablo,

> Maybe this can qualify as nf-next material.
>
> It is a longstanding issue.

Yes, nf-next is fine for me.

> How did you find it?

I work on VoIP CPE firmware, and some of our models enable the SIP ALG by
default. I found it with the help of an LLM when the error occurred on the =
CPE.

I then reproduced it on User Mode Linux, with nf/main and with the 6.6.47
kernel source of the CPE firmware. The phone is behind a masquerading
router, offers m=3Dimage 4000, and the server sends the first UDPTL packet:

                  Expectations after the 200 OK   First UDPTL packet
from the server
                  ----------------------------------------
-----------------------------------------------
Unpatched   6000, 6001                              Does not reach the phon=
e
Patched       4000, 4001, 6000, 6001          Reaches the phone

The patched kernel was tested with nf/main only. If the phone sends first,
it works with and without the patch.

Thanks,
Quan

On Thu, Dec 17, 2026 at 8:15=E2=80=AFPM Pablo Neira Ayuso <pablo@netfilter.=
org> wrote:
>
> On Thu, Dec 17, 2026 at 08:12:46PM +0700, Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=
=C3=A2n wrote:
> > Hi,
> >
> > Gentle ping on this patch. Is there anything I should change?
>
> Maybe this can qualify as nf-next material.
>
> It is a longstanding issue.
>
> How did you find it?
>
> > Thanks,
> > Quan
> >
> > On Tue, Dec 15, 2026 at 1:39=E2=80=AFPM Alexander Nguyen Nhat Quan
> > <quan.nn24022000@gmail.com> wrote:
> > >
> > > process_sdp() creates an RTP and an RTCP expectation for every media
> > > description it handles, including "m=3Dimage" (T.38). The expectation
> > > policy of the image class only allows IP_CT_DIR_MAX (2) expectations
> > > per master conntrack, which is enough for one side of the session
> > > only.
> > >
> > > When the SDP answer is processed, __nf_ct_expect_check() hits the
> > > limit and evict_oldest_expect() removes the expectations that were
> > > created for the SDP offer, e.g. for a re-INVITE switching an ongoing
> > > call to T.38:
> > >
> > >   re-INVITE  m=3Dimage 4000 -> expect 4000, 4001  (2 of 2)
> > >   200 OK     m=3Dimage 6000 -> expect 6000, evicts 4000
> > >                           -> expect 6001, evicts 4001
> > >
> > > With NAT, the evicted expectations are the ones that translate the
> > > UDPTL stream sent by the answerer to the public address advertised in
> > > the offer back to the offering endpoint. If the answerer starts sendi=
ng
> > > first, its packets no longer reach the endpoint that requested the
> > > switch to T.38.
> > >
> > > Audio and video already allow 2 * IP_CT_DIR_MAX expectations, use the
> > > same limit for image.
> > >
> > > Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX suppo=
rt")
> > > Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
> > > ---
> > >  net/netfilter/nf_conntrack_sip.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conn=
track_sip.c
> > > index b05dc8858d09..c2b344ee6f5a 100644
> > > --- a/net/netfilter/nf_conntrack_sip.c
> > > +++ b/net/netfilter/nf_conntrack_sip.c
> > > @@ -1782,7 +1782,7 @@ static const struct nf_conntrack_expect_policy =
sip_exp_policy[SIP_EXPECT_MAX + 1
> > >         },
> > >         [SIP_EXPECT_IMAGE] =3D {
> > >                 .name           =3D "image",
> > > -               .max_expected   =3D IP_CT_DIR_MAX,
> > > +               .max_expected   =3D 2 * IP_CT_DIR_MAX,
> > >                 .timeout        =3D 3 * 60,
> > >         },
> > >  };
> > > --
> > > 2.25.1
> > >
