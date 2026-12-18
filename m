Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623801;
	b=3W6qMpc2ONQ0p/0XXUrWJTFIa14W7NlFhKAQuAMU1BQsgnmEMDhd/KdPrcH7vo/Ye871
	 V0zXHRkc++09igulxTlujMqbpYJ54jtf0vdZG+pxlUSPWpDF9k0zZV2jbjQElQYopURPN
	 4bKIXsnh6wLNkKJkjZI6qTki0Gu0FEeFum3yJ4MO6z9POYVYIstgr2I/nd2Y8SibNxJ24
	 b4tDUg2dez2Jj8yg0eUAFJhVypYVAgWIWZze7wee5Tnu3LC12oiKYFGfNs3AFX2ghK3X6
	 dfJ354GZBfnThn36dDQU77q4gFt18VcPld3LjAe/RMxPnGbWjXV5Ooa/AzuFMZ+Jy0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dcs8NRiS9BpWSPqL0Nj+c5N0tlsekklmMOQG/BGOS/M=;
	b=xSvKRkBCaQJOL/Q4DIO3rQ7lso8J7QAEv1FwRn3LoJCbrE2b4K2uQ0c6u1X7li2bB+dA
	 frL4vS6ptNwYKa45oHBPqlGOQO8QySS58edKNG9u+P8uYpNR8vO+iR7eaN0N8rYFCDNVA
	 dNKalbvUBF8Abfuc8QohRF2RiNrnm57kb7mdAVuDtGkFMQC9oagoAfPlFqrejl45aSLHi
	 TVXIlSF6UeEHupIp3ZxXAbEMCfbwZpeSMWcHiPASh6SPEYueuiJ0DQEalIkH4x/hTUj4h
	 aYpxpa/R5iSTauOGY+9bBBYKm8bYI4pmFICyr4/1o6Ms7PLjiKUyDfWO8Y2m9RNg9fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riaqyZRZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA0C606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 19:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riaqyZRZ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so405245266b.0
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623799; cv=none;
        d=google.com; s=arc-20260327;
        b=RB6aLVoCNIe14whGd6ddZUuTg++v6zSGrPLV87GuC/BaUpZ/tBIbCajDaKVRdh63LA
         w53Zi2MglVsEUUbjsqb21LIpQCti87NT1AnvgzD+OmvWfNbsFodAhhji5BNKp+kJcPH2
         vIbJaHczHcWyrOsUc3YzVMZRHSSKBRkRWXdWNMbDA8uQ8BpNRfxBxFgWy//RSzTBYapz
         Pg/EldQMy2T4Ub6jJ3TWi0CDIc4ASRYsyam7XtcngusiXn1YM1WoRiEkes1PQoY/b74o
         syzZb0RPCcWsNZgF/w3iXadq2N5gh+kSPvJVF+X9hWxQTQAUIb8yQwgz+rGVw/c+R3Jy
         hEUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dcs8NRiS9BpWSPqL0Nj+c5N0tlsekklmMOQG/BGOS/M=;
        fh=YWyxWIqKdKtj28h1oBo760bcngfw2aoScuKUD8TpDho=;
        b=DbYv3RP+mivAOVIuKLRpGa+YR08To7IGxNlc0hUmszm2FbSx4WOfGZFDdbDeabDFlw
         7QL+rhfgsG8kWJ5D0RqqTSZh8jRsCYux2uysMzZIJXnQ89gav+O0W1pALJarM5LiYFBD
         tw5XssItVOdmJwYNG89/3i3WxomTjFFrcON5vL3vnFH5bFCJ8NhTD9w/jiPm+i8yWT4d
         pjtbX3HTWEVbGDx+LTRWEszTUYyTWtGcpFM8RPSrfpoyglubpes7p7pkyQjMsamuWKar
         z2y+gIp4jS+SQ+vb+I3duVWB3KjpJ3GzUd86ZKhzojIAnlxFIufvdb74CsJyIUWwEHsI
         WThw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623799; x=1798228599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dcs8NRiS9BpWSPqL0Nj+c5N0tlsekklmMOQG/BGOS/M=;
        b=riaqyZRZB3mGb9RLjkUULTI+7+SXtPm0p2AtCEzrlRrD1XyBb/FdsYPxQtGmCZ9N8S
         koTI2UfjjHDfuYG2BsKrI4g3yTc1TBQ7IQ9FO9JvL6/HmHtU0+h/pXBPhLhEmSjudFx0
         jDSvxmMQ0YeSjXiYniNJ8m8K9SC2GVJM8BfAZfKUmnvIVO1IEh86ok8yKD91fH+RUW6V
         B2Zj5T7TPLm+Maou9Hxb5ZPzkcOGzGJU5W4y0KOX59BXIRIftRDI8fAlBD3azEfw/nXt
         R6lQOfTww58SyFV86+ksRftgeLJkWPThR5nR3dbW3YjQ68GORIJ0dFnSKPvyFZjSBG1W
         oPRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623799; x=1798228599;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcs8NRiS9BpWSPqL0Nj+c5N0tlsekklmMOQG/BGOS/M=;
        b=cqv1TbTflWZt1X/+kabQHR0E8LLbPzrh+jjhAyiOUxjl2kAehob0/qB81XLClhNjwh
         /DCMs1gwjn8mZrYiDoukY08tM4IOp8lKz+IZXWHTRS1d2pbPeyofnJ/ICfkWkEYZ1JCp
         HsQym4M4PIwqKyTa6s/+vJYu9kJ/D54nB88IgfwhD5QWK8fvg+M4HFckF06022HH5Nes
         +L0b18PWawuJDlYw8CVMjXMIvaSLIJwpuIKNgYiwQ3c3Czq6barBqNqS+/89MYNj21in
         MbU7o2cOU7FWw7C4oIRqFR9zCl0JP0/huC3Ix02c7dFrAxhVH6FAMwHlUPtbfyFSKTkL
         YzOg==
X-Forwarded-Encrypted: i=1; AL+hErEospkD89tg6cNqVS9HOvvGwam8ILGzgI5kn2J3OfQYwv7mDvn/WpJ7rxvxIsLom+WvX9vRlMnxD33XvPefies=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Pvkqx4on4fVhc3SURTciExodIh4DFftpSoNPnFE0dsoWcSu+
	bUzfrqDXYSY3tMb5pbWO60QAK9PA3RPLpnSiMOBpqLsom5Rwoa3pkKM2OIhocIgc3zxzJDwaaIG
	pLg6//tsmlivltwnfl46bLVnAdvQAUs8=
X-Gm-Gg: AZFdTZcDdkKIqsYbDSK3GcyKSLBynCXwFXwWaN11+xhBOZwMshKHPrTcasiETjitSxu
	YqSSuzmGeaj1iB1C4tA/A+JY6g4nkJVhs+zVUtKU0XwwroCdJKOFOZ0mD6RLC+VwcVPMZZvQVff
	mqnuavWLwx/mV4onhw6Q3s4G/sCDZZGGPX36TdrQkAMC/r4ewheGIxJdQZU3dtnQB+OWvEDqL7z
	+qmkrQsL+jQrsrGG9c0alxM5XsI20Rli1rRN1Oz5PuNZuvpvmxwDyHMtw+EIwGYyXThQzT6XQqF
	+yLWqvi3YuDBpdZixyW2SwUsfE/ZyvRWKO1s3ui+KVgec5nviL3RJxWETAN3NfMWbrsD5+wqoRv
	PVfBaLqsLyd8kKspgOPc9RsLJ6KP2epOBRPS57AaJiFNOmgOGquD/yyxPJg==
X-Received: by 2002:a17:907:790b:b0:c59:8939:43d9 with SMTP id
 a640c23a62f3a-c59893944f7mr190192166b.41.1797623799083; Fri, 18 Dec 2026
 11:56:39 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218194245.2895380-1-matjss3346@gmail.com>
In-Reply-To: <20261218194245.2895380-1-matjss3346@gmail.com>
From: Mateusz <matjss3346@gmail.com>
Date: Fri, 18 Dec 2026 20:56:26 +0100
X-Gm-Features: Aa3M54ozbLd2kmyhSSZfMtX4fr7OTc4B35LGMJz3DOag0Q4pWPKn1IMpXqFKINU
Message-ID: <CAHuHQG2BGiKczRBW3axW5+DnY3-icTPNC0fq=Z2b1US1-rES2w@mail.gmail.com>
Subject: Re: [PATCH nf 0/2] netfilter: flowtable: notice route and policy
 changes with hw offload
To: pablo@netfilter.org, fw@strlen.de
Cc: phil@nwl.cc, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I missed Pablo's pending series for nf-next. Its patch 2/4 ("netfilter:
flowtable: GC skips dst check for flows in teardown state", v15) also
fixes what my patch 1 fixes, so please drop patch 1 if that one goes in.

Patch 2 is still needed, and it applies on top of that series. I ran the
same test on nf main with the v15 series: with the offload flag, 8 of 8
runs still kept the old path. With my patch 2 added, 16 of 16 runs, with
and without the flag, switched to the new one.

If you prefer, I can send patch 2 alone, based on nf-next.

Regards,
Mateusz


pt., 18 gru 2026 o 20:43 Mateusz Trzesi=C5=84ski <matjss3346@gmail.com> nap=
isa=C5=82(a):
>
> With the offload flag, existing flows ignore a changed route or a new
> IPsec policy, and packets that should be encrypted leave in plaintext,
> for as long as there is traffic. edd51a233438 ("netfilter: flowtable:
> tear down flow entries with stale dst from GC") was meant to fix this,
> but direct xmit flows have no dst that the gc could check.
>
> Patch 1 fixes a wrong IPS_OFFLOAD bit that shows up once the gc tears
> down more flows. Patch 2 holds the dst.
>
> Tested with IPv4 and IPv6, changing the route or adding IPsec policies
> during a UDP flow:
>
> - nf main (7.4-rc5) in UML, with a veth changed to accept the flow block
>   but not to offload anything. With the offload flag, 8 of 8 runs kept
>   the old path. With the patches 16 of 16 runs, with and without the
>   flag, switched to the new one. No lockdep warnings.
> - A backport to 6.18 on a Banana Pi BPI-RV2 (Siflower SF21H8898), whose
>   out-of-tree driver offloads the flows to hardware. Before, the old path
>   was used for all of the 40 seconds that I watched. Now it takes up to
>   a second, and after a route change the flow is back in hardware.
>
> Mateusz Trzesi=C5=84ski (2):
>   netfilter: flowtable: clear IPS_OFFLOAD only once per flow
>   netfilter: flowtable: hold the dst in all direct xmit flows
>
>  net/netfilter/nf_flow_table_core.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
>
> --
> 2.47.3
>
