Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323873;
	b=oXUaYnnTsyZINirGqp+6TSjOmqfIq4Qb+CL+k6T9m7/LquIyOGYkq2rvptdDjNRPXPAT
	 5nYLj6LYMvcvOrq5bIayRTN74Pw+TgBawnGw/NrXNvjANxuKt/uuUl9HS5uC932hvPnAV
	 tbpClJMQp1DkHy7pHFfLvNDYB3smnLwEZYoBxDcc5aKpzF6yhdk8Cce2xZwY0UqpjoDJd
	 P/g6erXPNei5XtQvPg0wnrBlkp9rN1HxeXtZ+edlYd9oFt9GUX4f9CR7svnubdEI0MYkG
	 QZMFH6qk68oh2EHIisQscIsyxB+aCg9D2smLLmsDCBHfVS0+Oxr/9C7kwLFayvQ+VuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Win7rGk2XFnd1xTkhQuIFxklvAYE7x/5HT2GvnkQbno=;
	b=MBbSTNYu/lABofy0kVeve1oYRJQ6IBMlt/abOP1nFKcUrCvZKNeAOnu8cWfte7uD2wA/
	 i7z/L9aa1Zukaj0WFqyc/KJxxxUGcOmb61IIoASecvoWNTMxW38gTUlLs+g1iCF8FHbIu
	 fiSvpX5Eyp+QN4R0+VxwDCQ8/gh7DAUIANbh50qxAMhzrugci0e7Ef//1iA0u/iXbxly+
	 oZ3d/29K+Rq1tb/p8VhcpERMFv3XRc98E5GgS/2RsIlA2K0vhWlGbuEZrjPzlkZbVaMbz
	 0wRLwSGO09v+7Si36RQW29CfKdL9lDdb3/QRDtcIx1pRib824PFZfq8yjWRsQPMUjmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTW+bu0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C102606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 08:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C102606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTW+bu0v
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so684355c88.0
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 00:37:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797323873; cv=none;
        d=google.com; s=arc-20260327;
        b=BZ4iTD2d55lMR3+SoVaQavPjF9Ioi4Gjx3v0h2Lh+36RPrZ3aawe7/KRPaIAhCEcb4
         V87m55InrrSOKige6fFBaeuip4e0ayjNBSorOPBrQgrAO48UXzb6SpjVwkEFCT4VPquT
         wyHfA745Hhc72S5cDBRNmau5glX8TYyu52xF0jRTN5Mwhe9CRlxqhQ6G4krHxNGrt5pR
         XFG2ylL2ows3vAjwycdlbEhV61/J208UNjDkM+3C49d8E9OdSdCdgZluU2Pq1nN9+/qw
         UIg1/u9cEzoPeJHAz1mvNMe7SQ4DuYV4rWwNB8720IdvToq5Z+G9PF4Jo430+4Kpyqvt
         UDoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Win7rGk2XFnd1xTkhQuIFxklvAYE7x/5HT2GvnkQbno=;
        fh=tNQ2D7MkK9Ts7tntJKHu2KZoMirz5JPwKnUWBvgPWsM=;
        b=MuO9/hFwHg1qgPbkOGmOwiFH3tImgxF4pq0qD8zeZGBYoDyJQr9vsj7h8y4i0F7tre
         7J5SF8Xzq3WnLlvZTiHnv0AJ2la7xZL/JmTktYu389SQme6vm5+RaA4f3+4uPtMnCutb
         9tM0/pYfSaQ8hxnOP0cbvv/XefxQ4Lq1Nvjd9FAaoZVgUowg+O9v4Daw5bkwsZ3ItJcj
         xOEWBSD7+adSD6YwSIHWYjEXGbkPVP1Eey5MqgGF55zXgwopmeMsjL9mErzE8CtIZjUf
         r8gRhtbjwI96sFlhLBQkjRa/khtdflWUVnS6PZhv7sMMlsWJ4dVRmukWdoFbynCFG1WS
         2eNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323873; x=1797928673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Win7rGk2XFnd1xTkhQuIFxklvAYE7x/5HT2GvnkQbno=;
        b=MTW+bu0vz308yzJZcVj50x2CJD1JgirStoJ6mFTiTHW1VC6oYVILK+Tg3yjmFdeJmt
         CKrhtO7nZ4u0w8n2SoqDVG1nSGGOF5Nglo9II2aI+NjB3Avla7bFE+UjofoDnERnmI6N
         qISu1wdsRrSO8s3AOxL4PTxKoHIsbzUM75fq3gYXDw/ViEGF6I1iPbgaKV3FOPyZI+Cm
         FxWAfGOfcwnbZc/MbGRxY0IP42dK/563FOHVJlV0kjPTXvfW9FX1PNk4QtHu4J4OcnJr
         wSmEBc9gs6xWIRMU5h2ml31rnfBW/oTA5bFq0TyHg95J26Q9ViOG/L0SFa/+fPfVDYde
         jjBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323873; x=1797928673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Win7rGk2XFnd1xTkhQuIFxklvAYE7x/5HT2GvnkQbno=;
        b=1RDoMv09uu+64eAnprTsu6Ulni3Oh+j1rIbol5p8Uc7NsN//oh3roo8CnWdet7CjEa
         c49kWVUTcNr2fNacVlkNInamW6H8fEWoSWPzzxKXZwp1DU+gu8vtmnJMtKUw4SKW/peX
         V3+MykJLNbjbZws3U7qcwpOlJDbhJ+PQ0eWe0Bw/wm8729PFnKpyA9IfleETMT7NO1pc
         Q8L8H9XAf/uRo4UfxaWFAoi98XSdUDn9Pd4CLH+uPnDCKqgvzSROhbB5HFOI4+8EDaws
         n5DOF//12OD3YNkdCroG3LoFId9f/nqpojhX7RU9E6V1g5kB6/8Qn+d72Vd5vI6GItAc
         NzPA==
X-Gm-Message-State: APuU4Z80cIwQ0Z5wwWVIm8jnmHYiiYxMQpK/1uT4F+/bg5syEnjYFgMI
	V606RvGyL4psWOoWJxmaJ8uRBisnysNOkO3rcYr65pkStUn//Uw4cnLS3BxKFiki+mSpGS4TO/y
	rnqLQZvQH+/3b86qxsx1T/5DcuI1IQpogG6gi+MiAow==
X-Gm-Gg: AZFdTZfIcKHD8DghX9Gq4x/eJvUfcyiJ0hy783YUu91mh2/8MVST1ivAjeT18M3j1zQ
	gY8miTa5v0MvcfbIexbf6N/Pmff7h8H619UI7hw9HxDKM5uCghFdeLbJL8H2V/fNRa959qoPSOM
	bl3n0OzHQ3E6YJm55aRP5niTkCf3I5VhnlFrVkO/VjjEmfZrBO0uXsNWy0D0hMPyK3LTm0pFNW7
	eeP28Un9XalJfUH1YjCYmXLvNtEVU/k21alp58WFHA/kiNxKHyv+WhiheBwJKNBuUKVTKobS8nZ
	MZYEaiKzsKfFsTKA7rFhdHypqeNTbRglGoU6mgiVFmre764LLjkKOmjcCsMg4KckxmBoLOPqQ1R
	qp6OmXomXPWodWUrQSxWS+I2nat3LpH1VyqKpA0Zsey5m7208rdw3Jos9
X-Received: by 2002:a05:701a:cc20:10b0:185:b157:f271 with SMTP id
 a92af1059eb24-1b625341924mr6781551c88.23.1797323872400; Tue, 15 Dec 2026
 00:37:52 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215083521.1831214-1-quan.nn24022000@gmail.com>
In-Reply-To: <20261215083521.1831214-1-quan.nn24022000@gmail.com>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Tue, 15 Dec 2026 15:37:39 +0700
X-Gm-Features: Aa3M54rxC5qiEr66yqPWAVLACVXJ4iu2In_3zL33MyFaUI_IiPK_ztWLutkhz-I
Message-ID: <CAPdv2cujhTjFMVrk4ANb8qLcWpGvVQ1EDQ5CW-Df2qzpobCOFQ@mail.gmail.com>
Subject: Re: [PATCH nf] netfilter: nf_nat_sip: try the next port pair on -EALREADY
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org, 
	katrina.xiaorz@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please do not apply this version. The Signed-off-by line has the wrong
email address. I will send a v2 with the correct one, the code does not
change.

On Tue, Dec 15, 2026 at 3:35=E2=80=AFPM Alexander Nguyen Nhat Quan
<quan.nn24022000@gmail.com> wrote:
>
> nf_nat_sdp_media() looks for a free pair of ports for the RTP and RTCP
> expectations. It moves on to the next pair on -EBUSY and gives up on any
> other error, in which case the packet is dropped.
>
> Since commit 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation
> clash"), __nf_ct_expect_check() returns -EALREADY instead of -EBUSY if an
> identical expectation exists for a different master conntrack. This is
> what happens if two phones behind the same NAT use the same RTP port and
> talk to the same server:
>
>   phone A  INVITE, m=3Daudio 4000  -> expect 4000/4001, forwarded
>   phone B  INVITE, m=3Daudio 4000  -> -EALREADY, dropped
>
> The second phone cannot make the call, although port 4002 is free.
>
> The same happens if a single SDP message uses one port for two media
> types, e.g. m=3Daudio and m=3Dimage. This case returns -EALREADY since
> commit 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP
> expectations"), which only handled it for connections without NAT.
>
> The existing expectation belongs to another media stream, so it cannot be
> shared here. Treat -EALREADY like -EBUSY and try the next pair of ports.
>
> Reproduced with SIP traffic through masquerading on User Mode Linux:
> without this change the INVITE of the second phone is dropped, with it
> all phones receive their own RTP and RTCP.
>
> Fixes: 876c27314ce5 ("netfilter: nf_conntrack_sip: allow duplicate SDP ex=
pectations")
> Fixes: 3c00fb0bf0e0 ("netfilter: nf_conntrack_sip: fix expectation clash"=
)
> Signed-off-by: Alexander Nguyen Nhat Quan <nguyenquan@kaonbroadband.com>
> ---
>  net/netfilter/nf_nat_sip.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/netfilter/nf_nat_sip.c b/net/netfilter/nf_nat_sip.c
> index 8c412bcf6cff..b8f51fb4305c 100644
> --- a/net/netfilter/nf_nat_sip.c
> +++ b/net/netfilter/nf_nat_sip.c
> @@ -634,7 +634,7 @@ static unsigned int nf_nat_sdp_media(struct sk_buff *=
skb, unsigned int protoff,
>                                                 NF_CT_EXP_F_SKIP_MASTER);
>                 if (ret =3D=3D 0)
>                         break;
> -               else if (ret =3D=3D -EBUSY)
> +               else if (ret =3D=3D -EBUSY || ret =3D=3D -EALREADY)
>                         continue;
>                 else if (ret < 0) {
>                         port =3D 0;
>
> base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
> --
> 2.25.1
>
