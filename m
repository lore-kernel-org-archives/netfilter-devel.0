Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513181;
	b=2kIbS6WKXT8RhcsQgaxsofK/NLGGal90FxQvoQf3QIOx5+0dUhFLPzTsJnK7kCpXf4x/
	 +MXJ2mgrL3yz7PGpikWXTERVc360A2/gXBzAO7v0rybZQ0evWQT23wG4lF/7WnPqCyftq
	 zygYx5wRcKtzNq8gCI7/fPeKEOZPRusAHhoxZauQObkfxscduhCpDs+4XWGq0pOQrInqz
	 YZMoBtgLT2DGdkWr6+feK6fwNdWXYYFKBmv5ZkjXLvMoHzDLMXo2Rc83WXmyiBlnAYpb3
	 vBgG4pZcxwT3abiAV8PwYzzaU65Qk3rdU0VFCFBC16mVV2AH7LXaKeKuZDW5WQhSGMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0sELp0EoJPVkI62lvqOLa2jdsM6/zLwVsej3UoFaC9U=;
	b=38e/ttiFKJjC97pnc+Dv8lomvRhGTna9a/BbKaaTzkgZoDDBVjYMEyO1W48yOhI8RBLg
	 zyUFaF265gX+vU9HwOCMXfqHCy0aw+3KC5u0jpyAkILBrl1afkOSVKuosVqQi5NPmBU8K
	 c98cbGmCCGQrcD0eLXkWet/k0TTZ8xzR3ZnibU8BE564a4QfjuMTBvcLoDpQcrjU5mZOm
	 jGR+YStNyp961S9/7fhAX0Arb5wdJfCLXFuTkYOpItCMad1IgiZO7iysOq+VX4uR5UtR0
	 LnqsTv4G7qmyhnwqoy2hFHtnAp5NPoxmWHdyBa3u/ukKWHuK2T/kJRhfaBE4lMC8tNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZggqZrF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97532606A31D
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 13:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97532606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZggqZrF
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so1790783c88.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 05:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513180; cv=none;
        d=google.com; s=arc-20260327;
        b=S+lmZ83mCyuYqQz2P4o+yudv8x+cWjrkZWk/UZ2rfLPagEDKnogAMQePL50wWXGa53
         JMarswXWZnNlDCCkuq29nWwlarFOaIgHH0bzIuMEHTdLepZQ3wDzA9mYX3ebo8tiu5bO
         n3KgK+Prjkqw483HsbccIpUzuMdWjl/lyYeueb18ua7/1HWJQGkRjkzoYM7AGSejFSAX
         hfXEBWbJT13J3rpMbWft//QcLRihuDBmntXuxuFrq1llB7zEWHC0QDliwoz1UKejVItW
         xC0OTQi5/b4J2Ty2cr0FGQoIHOwGmSTWadHRqY1oHptIo+n1S8KVHaGL7M4V1+K9RAKj
         gskQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0sELp0EoJPVkI62lvqOLa2jdsM6/zLwVsej3UoFaC9U=;
        fh=dzoTSFMG0K6z6LHr1asc4Ymh8Vbr13jguKLeGzKsQuA=;
        b=dLzSkdSHc0TCMCucfsvIoR1y5ljWlGCzxixN43bd6De6siQm2/i6vc6yT1ZnW1fE7U
         4eg5FgzGkd7BCfB3gxwQFyBNsZP/4C3q76xy6MkR0FcRPWsvHmefjzdj273gsMcbP7sd
         mW/0tcBOlYcJGohEaRYihrnod+N52CcQVmC6qWLEQpgZQuMm7jqeTO2tN7gY7Wnw++XI
         alVUf5fM0Q3xAB9LlLRYcXrKdhSV4WyMdlNDgv6Qa0Kz2vseqZDiYHHTeJ75W6gFNoj8
         Iow7YxHukeTxmc9pEo4txoREswWj9qN5wKAQL1XYlCgy1RyTcgAcdjIXXirKqduredZq
         aNAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513180; x=1798117980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0sELp0EoJPVkI62lvqOLa2jdsM6/zLwVsej3UoFaC9U=;
        b=TZggqZrFaPTnZKjBPD13KD+Pi2ke/+vo5YEzmJXKjmFfAL2lI30WO/VSQRjAzmuelA
         RtGZ37TKNqxiq+/Bmul3YRY8F+O8WmMIaGcURiSdrc0A3tJ57st6iPNoHowpPaDFbvsI
         E8hfi+T3kiL17gayfkbSG3Gpxb50b99C+i+VzM9AqAyUzh/lDd/DMg6ZE6faxPP7fu5V
         vBnTHiDlhq4YSVGflAlQUtWiGcpW/P7jhdEXkITTDI15ZfcC+oUgdYKUYQwAyg+vMTTC
         /0kVEyu8b2sqB3DXQBx5J9yM9sUEQ6tgQe/IyX2JxhemyKlTxS3LM891L2yHgthzZt1G
         GrOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513180; x=1798117980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sELp0EoJPVkI62lvqOLa2jdsM6/zLwVsej3UoFaC9U=;
        b=QtSm72RTUHo9uC+BrP5jnKksHjLC6ddu3wQUOlASBssj7tuuF6oLpvxRg8PHWc53zq
         Wct1tKI1+IxQDrGRPghk/t7PtVILKvhO56y7XtstYXiM6gKWIMUz05bxsKTf84BqwtuP
         kl5sA7gGn1uhiLC40WrmjDNu4Eq3Gqzr64BK12GuuuygjzhcysZZa6l1p68ehmCScpkt
         trV04Jkweyxos3PfzY2rgLUSLtO1174Iq727RJ4h7QbR1hYufxZp2vsE/Ro3xuSNBpQB
         h1VRH66g6n39Vke97T416FtWrtDS6cfhQHNAIbZjGC/DAjpnkQ3QDQpXmna7nNeGrt1O
         IGVw==
X-Gm-Message-State: AB4q+uEKaSfB81EGS1bpOzhj8ZXDHBpBj8q3NU0V+jcqJE4Q66NRkoOi
	mMjHNDHeebjEpFlq4ZtMrLbV+rb1gFhCWMbflEOTDKGZ+yRtG/jfoOdfYS7YY3Vymi7uLfbOZWk
	8MdvO0WKlQBb5zX4OgPNNIPIaSiS+Z7YiCSII
X-Gm-Gg: AZFdTZdYAtqTPDRkdaPKdmV7ueD6f9l/uRR6/Qd1e+MjX657NoKI2qj0PKYfzTVqXHN
	dy5xggViOTFeLh/1KRyOoW4lj1yKIblz9NHSAcFNOatAHdLjEj9FTfyEE+36EAFwXrSFKiVkiRN
	tzWatuSplb6vnuYhcCwdQnLM+rLZAq31XhRHV5iOn+5D59qV4ThEOY6cp+rgqd9fAJa0Q3mQeOH
	vmyv1OLETdSbRtb8RUDZbFAnTITN/Mu+oFh+bOXPJbudZml/qod31RAGc2cSsbY0N8DFeg85UNJ
	JQfZCHDQDeYpjrdIQj3WyOWDAsUyAY3n2JYYbRuT/GheRFng+3mCBU2sYj9Ax18ear/BwB1bNjl
	Ht85OYgTEMiMxYetUDXk4Fw5PXuxD+fmNzOdclHzp8DWTMzO6U0gN21WfPuFCYzdAH4w2Ff0jyH
	jOPIYNcTS9JVkdaGGPWbBlVcHxoj1DEJoW5ecE9z/WSE933hYZ/0F9vo936b8=
X-Received: by 2002:a05:701b:4503:20b0:1b5:b713:5863 with SMTP id
 a92af1059eb24-1bc0b67380amr1433187c88.20.1797513179529; Thu, 17 Dec 2026
 05:12:59 -0800 (PST)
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
In-Reply-To: <20261215063926.845750-1-quan.nn24022000@gmail.com>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Thu, 17 Dec 2026 20:12:46 +0700
X-Gm-Features: Aa3M54qnk6hI2PpfJAJFBi9Va9KF2Ofa9ckDrMJ-r2rBTqIujtqCppc8U7LM-9s
Message-ID: <CAPdv2cvH5KOguFbQkiq_XHwqxW0YpBw8pUup3ShzYAZg3PN9Mg@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_conntrack_sip: allow T.38 expectations
 for both directions
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Gentle ping on this patch. Is there anything I should change?

Thanks,
Quan

On Tue, Dec 15, 2026 at 1:39=E2=80=AFPM Alexander Nguyen Nhat Quan
<quan.nn24022000@gmail.com> wrote:
>
> process_sdp() creates an RTP and an RTCP expectation for every media
> description it handles, including "m=3Dimage" (T.38). The expectation
> policy of the image class only allows IP_CT_DIR_MAX (2) expectations
> per master conntrack, which is enough for one side of the session
> only.
>
> When the SDP answer is processed, __nf_ct_expect_check() hits the
> limit and evict_oldest_expect() removes the expectations that were
> created for the SDP offer, e.g. for a re-INVITE switching an ongoing
> call to T.38:
>
>   re-INVITE  m=3Dimage 4000 -> expect 4000, 4001  (2 of 2)
>   200 OK     m=3Dimage 6000 -> expect 6000, evicts 4000
>                           -> expect 6001, evicts 4001
>
> With NAT, the evicted expectations are the ones that translate the
> UDPTL stream sent by the answerer to the public address advertised in
> the offer back to the offering endpoint. If the answerer starts sending
> first, its packets no longer reach the endpoint that requested the
> switch to T.38.
>
> Audio and video already allow 2 * IP_CT_DIR_MAX expectations, use the
> same limit for image.
>
> Fixes: 9d288dffe3a2 ("netfilter: nf_conntrack_sip: add T.38 FAX support")
> Signed-off-by: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
> ---
>  net/netfilter/nf_conntrack_sip.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrac=
k_sip.c
> index b05dc8858d09..c2b344ee6f5a 100644
> --- a/net/netfilter/nf_conntrack_sip.c
> +++ b/net/netfilter/nf_conntrack_sip.c
> @@ -1782,7 +1782,7 @@ static const struct nf_conntrack_expect_policy sip_=
exp_policy[SIP_EXPECT_MAX + 1
>         },
>         [SIP_EXPECT_IMAGE] =3D {
>                 .name           =3D "image",
> -               .max_expected   =3D IP_CT_DIR_MAX,
> +               .max_expected   =3D 2 * IP_CT_DIR_MAX,
>                 .timeout        =3D 3 * 60,
>         },
>  };
> --
> 2.25.1
>
