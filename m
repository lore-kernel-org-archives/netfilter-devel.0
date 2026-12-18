Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566739;
	b=JsWlwEq5WU50X7xw1/LN8pzjr0w/JuGOEZJhSoYuUeJyujpOvORV5sFtYWQwpIEfP0DC
	 3YA6ZvO19tIVEa7qDoYJ86Pilq28YNXQyGb0HNosue13i5cUcSX6HfpzRV70TdD2wzR7k
	 7Ym+zx+PgXsb7p8KWaPb9GQp/1bli04wz2vuekdFUtHEGx0U5devRr19yTj5D4DQiRNXv
	 1T0dtmie35fKeMMk5KcQ/K7hUzYrrWvsL9yXsQpXnPUU4pbCSLBmM37bApN/l79oQJpA0
	 SPLbndFtuHY1DRxgDCgWwCy71BPP2AVf+EEmfgOS/FcZoScaWRP9mPWut1kykc42cJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zjeforeHPrDdtwIwjTzvCGyr7GvawapoVRm5ea2S0sg=;
	b=Bh0VQjJc7po5nhyKBobUzolpl9RqhnZViEDN+IyBKsIqzILeMZFLH+foFMJ7kiFU98W7
	 HLBVR8mHWPmbSTFbXEj4SOI2BKp3jwNuxX9IiDrogZi0A8yacxQUg2XAlAV5aEhN2Hzho
	 2n3sk6/aYbz30Mp7eBGH7Xj84waAVjH+l3Vy3un8dGlaOgLiRlaZUwfskp8UCzzus/szF
	 0hA4+p7aM7O0GRL1mz6mi6H95+cf10Nri0BIca/cYStAY5pqKzcmZ+t1j2ykrxNdRqQvJ
	 qFIpX/etTU4ChLkZwToO4kAWQ9HtOdjWtWBBFo3d/XSPCUSnBRZfL7kvRPr45MknJ5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exWoOlZ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AE8606A31D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exWoOlZ+
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2075651eec.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 20:05:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566738; cv=none;
        d=google.com; s=arc-20260327;
        b=OtpWxsv8Jx/PgK9PhJjmc1vWvQD9P+rKJ948zX/DL4OzIRwQdGcZio2nBkDDs94Rmg
         2FbmyVU/eUVN6RP8nPiWXJDci84P8e9Qdbp77aqtsWh2KOzv+35zuWt8Z6x4f5GED5P5
         t5nteIz+obXDGKOP4KyJlRkBfGYZ9IaYqn5la8i/fCHmLBY3+K9DpJRF4jK+/Ba8ccQg
         oj6XKlVL1k+OMSCUnw2+QhYqbwx2fpnLZ1T/oCr+sj8rO+SRSeTd680xXzUCFKmiRlz1
         Ln2Xzp57ZlbH/vXfGtCrgE5yNbn9dhcQqhLWqLQOiS0AwIMsJmCAx1uD8uAA2k62RDOA
         WNXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zjeforeHPrDdtwIwjTzvCGyr7GvawapoVRm5ea2S0sg=;
        fh=oszM+eTJbYkkLPzddB7o2ZVpv9s2rlPrk63GgBXbb5w=;
        b=on3GU7t0MiHTdcdvZFlGpnC2HuuvTzz7wJFfkqAgTZ6MT7bQMw37WMEyvomqX8m2u5
         aKTeTnMLF1xLHJJ+Kzz/MA0Zu8o4kklXruWvn6Z4T4KdrOAF3wDjI09ZDQdwnlAecTrw
         XQTZadjG1GsdeG2yofWMhhYcEpfK4rGNucDz+JcT8KvTTS3JFgOMYIg0ts6lMq8BHk3r
         O39BAYrB2XHuCz/7sONP4TN0NE/JqtLe2YZeEXRTsscfyOc4ANpX960pmJbU2W220ZHc
         g5IC0ly1xiFFjiALQ63ZKIXKJADaXv2DzOB0vvacENFItJoQyzt3p139H1Nf56YD18On
         7QaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566738; x=1798171538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjeforeHPrDdtwIwjTzvCGyr7GvawapoVRm5ea2S0sg=;
        b=exWoOlZ+H3r9gHsZ7wCQ8zlkYPeRlqqH1qddASjJ+ZRYFff24pspF06YX89xNzLkoA
         7u1HGqlC6dFREmDK1BXdWo6OiKAbLCYeAjTpZ7lGPeVgGddrz/jsU6JlF2BCgkFIdMrA
         3FrnLt0p1Adqw91RM1StyejfYTOoJL+MMYx3ZtDGQq5dK25mDhMNaFIAa0xAM4dIqsAS
         Wdf1NqkDt6x9OtYPIu0zW5Iq0BsrAjgB14sfX4/3eHVLTAuG+8EtCESghmVOqslTsLHG
         z+SWRXFR8EggvBBburylDOFbknz9UXrjOpfF63WLo5TBTMG2o3x0wFtudn2kZKGidEDc
         WJKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566738; x=1798171538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjeforeHPrDdtwIwjTzvCGyr7GvawapoVRm5ea2S0sg=;
        b=wIGHKpy1TdIFUl1js9aR3pkOBcdJgY9fmqb4aiQlqaUcYkWnEtP8dIwE+A+C9eb9TN
         +sCCm2pJwjdmt+Xe+97EpQx81Su3Jkp9Zb9a6+r1M1wdnseyrDZYjGhBPgmIMFCzG37S
         QgqmaJ5xAHb5oQJRWf82UUvqnhhQep2lbdIY0gDQCXI2eR5QusxbJm14DNqu7L/rxdxH
         Qpz+23FpYQ0ZpI+yaLLuIyVmONG1FhXtJ2YNM25jgXN+m/xkwhQdDnh6dkJLJEJ1ETN+
         jQS0CTG+kOOz7EVLJGwrE6V45ReAOvWc3SfJQpEJVz8jVeezfcXdCDZixiUOKs2nNACc
         ZIEA==
X-Gm-Message-State: AB4q+uEUKYTsn2nGyYrCahIZ9zarax1oH2Ai5wQ3ecGBmE+YTWZD/R5g
	BA8Eoo2GxgKw1uh72Sc+ZOUHfl6ltxaqjdDIYlXVNdu7WRq2WWBbzTBdyYyc+MebYeC3Qg2pyDG
	dG+SOrAWv1XByV3p+ZDhoWLJE1c9XJAXKrnLPrk0=
X-Gm-Gg: AZFdTZd+SubPlbbO7q8IzUR8BBtCCbQ7qFdWNBt4OkICL/X5hMypYC7Xnp8EpX9ehXX
	Z+MShK56Uk3VU1Hbbfho+JkE2tB09kqKV9e6wIh8Rce/k5g0ftjj6q2XLjRpCgfZVb4/6pNuoIZ
	7Arp4acdKVs2C93wAbnEUi0xJyerDISdTSpdCfW8EyMsP10zV1E1LX5AUMxXWJRAbzugeGBRuM2
	g+OxYAYSlZPDdEe+2mIF0F7hhVGcALuQA1z3ExvwVii9uS/FsPpIsbUN3oJOzDRnyEYLWeHaqSs
	YBjZJejcW/C8s12h8BMuw0L3wvst9HM0P0wZVLMgd5ri2Xl0jEp0aThr6dVHfUzFfDM/iDajr1X
	brGU/sSJFAvjHYRIE0GgzYPLA1MRNsjBP0b1y/bAJQHuWzwp/8DjSd/VqD1Sx/jsOCOhhLSM5/V
	vbNm4bU0ok9F9SFQkVVJwsPMGn8so8YGJn3YvEMw==
X-Received: by 2002:a05:7300:6c20:b0:381:d92e:ecab with SMTP id
 5a478bee46e88-38a72593f64mr5531306eec.11.1797566738194; Thu, 17 Dec 2026
 20:05:38 -0800 (PST)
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
Date: Fri, 18 Dec 2026 11:05:24 +0700
X-Gm-Features: Aa3M54quaRwGs4eX8iiYlcj8c_SeJLT9JlVaLace57B8H-tU6EBJbqLKffc5KVM
Message-ID: <CAPdv2cuJPYQsSPpLZNtbLFXo-E4AZ_oR53cUUEas5S6YoaG9cQ@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations
 for both directions
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, fw@strlen.de, phil@nwl.cc, 
	coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pablo,

I have now tested it on a real CPE (arm64 and the firmware
enables the SIP helper). Network namespaces on the device act as the
phone and the server, so the packets go through the helper and NAT of
the device. The phone offers m=3Dimage 4000, the server answers with
m=3Dimage 6000 and sends the first UDPTL packet:

              expectations after     first UDPTL packet
              the 200 OK             from the server
  unpatched   6000 6001              does not reach the phone
  patched     4000 4001 6000 6001    reaches the phone

For the patched case, the module of the CPE was rebuilt with this
one-line change and loaded in place of the original one. If the phone
sends first, it works with both. nf/main and nf-next on User Mode Linux
give the same results.

I will send a v2 for nf-next with this information in the changelog.

Thanks,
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
