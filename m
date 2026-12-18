Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568303;
	b=VT+T+SMzh21Pz2YlSkJjRAUSv/FPQ7txmagT2LUpv9P73YC1/YE2vPTSszGRNsnvCnRV
	 Ik3mn+CWPGBjY2Zg+pQdzNrqoExjwbs+70jZWRJlgqW2KsVhsM+0nEIn8AgkIauZeimwz
	 RY7SRDjUboPSTwznucJNnhC3y3ijMVOKbt7ngcjtgp0PKO/x/fPz1rZu6ygbLlIebx9bC
	 2ERg3X3fk2Xn+Pkz6skvtjdkgtaKBnxC09dqu7c4j6+t2wOywqS/WwY2Ylt4I1q0guIGM
	 ATywX/EzPWNQiDjXJxc7h1Ysi8PUNMCK203jcZ5AYg/PEJ4rOiC1hN9kvMRE8bjYizA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FyaLNusjAoeQ5Ox4Eo7T5JjmvYOxiBPsTxYCg0Vdx7c=;
	b=r32n3toZmb2tPje8RILmnO5lMk4B4jLM+Z74uCK+P0H1vCmxrbBgWRnxlTTwAH0OVbRY
	 gEYIR7Y1DL5qK1tRu2+NsqOM3ZIGOsSdHOpUpJg40RzZK+h2s6gLWnkWXoCuYsFzS+V9t
	 oeOQdP7SOZ9HCbGQpHj4EFZos205RY3hWY8mKS0BJFttIKimeNLjUwU0Ve0dCLpIfUcfk
	 QMyHuKCMIAlvi3SQgM8URPNaz5J4NXEn/vVNymZ5chfy37tIFLhXTv+r+H1338WOv4Xfz
	 uwlN8YjRPcW0KpUbiBm5cq1yFTBl3n1Et0IoOyk/Lnln18sKV1rxuQFR945S4nUTWpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRZMEBa7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5F7606A31D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRZMEBa7
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so1910465c88.0
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 20:31:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568302; cv=none;
        d=google.com; s=arc-20260327;
        b=sk2lMc10otNDTYEqcWHGIT11YGqY+o9u4DC42LLbNjtOwjpHj8lE+/PqTdm5Idz4wO
         U3J7pW2V6Qf61S6e273zowdKJvueEFiPnSQ0TWR5d1GB7oZfx/3TJj19eTzaQnOvgMoE
         mE08RRLZ2j56m68WoWPHft7kD6qpaNoZ/pvI6uq2s+KWdk+GRMkTH+EC5y82LfB1bUJb
         dRes9lLCadGv4PZf9nX7q90W72wUIVxzFEQscxEFawbfQoOBj+pPJrUtva5E0DEq5kir
         /lhtFFgHdrQL80z0smj+j2XLWEdfQZqGb5MW31B6nedDEixc+1vHTyGpVBc/LcIBRoLt
         FS2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FyaLNusjAoeQ5Ox4Eo7T5JjmvYOxiBPsTxYCg0Vdx7c=;
        fh=iAtWmRhCS+8FQvpQAzb7d2vCXPnHDlDCUXUGGA1Iszg=;
        b=R9XFA8S1kAJK60+uc/tGay6u/axiI/n3g++aNqHxhpx7dzyGJOZRXKARihfowWyh4+
         gtq5TQkdBD+DAbGp+zCu2VAllPojmR0XhAoqRoQNqE880jT5WOjZgPvtD6hle0l2dTaY
         TlHsXKN2E8X21HGAPC+g9KXF2NNCMdcxfskhIhrzZgLqnFNr0LsFzsTbAM8bzfVyuf59
         JosuacNUub72ASovrs5QeTVfLrgYbp1rP7TQiPNt0EWpDI6vBgigYeKBSYEUco3UyIcq
         rIR2yywuggmzSX7qcHPhoN9NXnqb6ZyZ65XI0ChtIH+bhiUIdVU7wTVmc4s+PRXBXrLZ
         wfLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568302; x=1798173102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FyaLNusjAoeQ5Ox4Eo7T5JjmvYOxiBPsTxYCg0Vdx7c=;
        b=ZRZMEBa7DVaHrUCizrfVHc/LhTudCbV5qu9+EogXmK1n0HyjdtSYDxXOrppQt98mLX
         cxr0ZM1vjGxn2WdzjBsXG6hqErFi3k/8Dx02EIZPXPXrszlRs1G9eCGygKq71etcsTKs
         fhutR7CKGRQGIeXNEUqlNzY/WV+99A5YZ49jnD55MiTjyMlvldxFdCf0uYhYd1sUBkim
         yIeh6TlFCBaS/P5KQGnMO3tNbvCvinJIuDV7pb9zTFOmPh+Wa1dwL8dL7ZWnmtwcnBtJ
         XvIuC9IijBmrgsZSehCFWtP1rfQcu8kjfNl8rppB8mi4zAe8ayPQd4BG3dUDOOKkIacs
         bGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568302; x=1798173102;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FyaLNusjAoeQ5Ox4Eo7T5JjmvYOxiBPsTxYCg0Vdx7c=;
        b=eTELjWJY/oLc8IZ81xlp9KmC39sOWW58IE0lAw/X2rjuSysW+9wNjtzZbDLBSup08x
         j6I/arIw5Qq51K18A1bR8ccBRTevS6RCqNu+D7XfJG2L2ktwrW8RmGugpzo4A3Myordl
         xqXlbDWp7JKlhMvZ2pLWfhJOgyJis3/Intk2yix8EZRx4t7OCUtQIoPiLMSX7VUI2wfE
         h192V9NUSohuPUFlf2DImc7zkZMOXxsHjYDNVTY2j2bg3AVc8F5s4drVN5Fa3fpkpSSX
         B0LBsPoaSaf8KAF0j9LoGBn3Ulcn0ITjh+Duwjx7pdz6kuyQo9W1Re4U82RSkO3n2c/V
         DVNQ==
X-Forwarded-Encrypted: i=1; AL+hErFs8W7mZ/GgSALwtjZZN21hP152tbZV5gFJcBSEsrWqunbFOzyfS9iFFuLboTV6KsTmqC/nYECezFM9O73ucr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFyFKBw2RJ8EDe5qSsJVcMAwBcEDaMI6KMPqvfXkpjEr8LkQxg
	4/SOp1N/hunHLsrWUJ6xHTruRm0EzM+1/hMNn55KGqfj4SOZTaddCrVd1WT/yD4/BDjYJJl/Bek
	qlWLrgR+Gs0omgf9whgAXCAQb2rVvxnI=
X-Gm-Gg: AZFdTZeQjyqTWyvD90GNToux1sUMiOK3eVQTI6pGgsWGHDpDp6gRxOTOBAEbHjdvqYQ
	z/op8pHfvzHjuFzTEZXDt/Wo9jm7t3VRtHVfP7pc3CIk8MoGmM69ZUTc9hLPMWl1fsjiYcPgcTW
	IGpM5v8i6H3OAgrJVGrdGEw7JTaTb85GY+EtBWtWT7OwsUsVbw3wmcpMrf3Yie+KhjVY8MTEdiI
	p3flgtRBghdOIPeYpWXPfJwm07r+78RmREScevYvVlrHPRG1X5el7Po6ypITzrvsxalwycgCRkJ
	/lZqxAfd+g3c/SZQw0S9EDn5AS9P5XF6Jk2mvG+1zYQX6l4EHSuPLqUkgxAtBpJ3fRQBIcE+q5S
	9Vb6VTlGKkit0EDnCJBjeL1CvuUaF40YijOitF1LrBSrc6IKyEhHqtO3D32FPCdBy09VEdR8v2m
	9OsCAz8QDg7i3j4RGa5AvsTAydAK0HfMkbNNzWVQ==
X-Received: by 2002:a05:701b:4188:10b0:1b6:2e5c:5464 with SMTP id
 a92af1059eb24-1bc083278b4mr3985858c88.18.1797568301825; Thu, 17 Dec 2026
 20:31:41 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215083850.2124079-1-quan.nn24022000@gmail.com>
 <ayEixfohr8fMmCCc@chamomile> <CAPdv2cuCRYOqW8F1FwcWAE22bxckC0Wz7geCNyEV5ZyVwPqzeQ@mail.gmail.com>
 <ayFxhyvixGQGNW2F@strlen.de> <CAPdv2cud=49pqF7pfQUEpWBLVbnh=oTS1iA7n2zcj0qxnjHpMQ@mail.gmail.com>
In-Reply-To: <CAPdv2cud=49pqF7pfQUEpWBLVbnh=oTS1iA7n2zcj0qxnjHpMQ@mail.gmail.com>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Fri, 18 Dec 2026 11:31:29 +0700
X-Gm-Features: Aa3M54puSjOr4JpbbGz-Dt6D1El4-gu26r8pnUAv24wfa8SYYGmi8qdwUNtDBOs
Message-ID: <CAPdv2cttTwfZPqa8KDvg6B_T8UnOFV2v5UcT34xptA9zZTJDow@mail.gmail.com>
Subject: Re: [PATCH nf v2] netfilter: nf_nat_sip: try the next port pair on -EALREADY
To: Florian Westphal <fw@strlen.de>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, netfilter-devel@vger.kernel.org, phil@nwl.cc, 
	coreteam@netfilter.org, katrina.xiaorz@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

An addition to the test information of v3: I have now tested it on a CPE
(arm64). The firmware enables the SIP helper with "-j CT --helper sip"
and masquerades the LAN.

Network namespaces on the device act as two phones (10.88.1.10 and
10.88.1.11) and a server on the WAN side, so the packets go through the
helper and NAT of the device. A test program sends the INVITEs and UDP
media packets, these are not real phones.

Two phones, both with m=3Daudio 4000:

              INVITE of phone B    SDP seen by     media from the server
                                                   the server
(server sends first)
  unpatched   dropped               -                         -
  patched       forwarded            m=3Daudio 4002    4000 -> phone A
                                                   4002 -> phone B

Without the change, the kernel logs:

  nf_ct_sip: dropping packet: all ports in use for SDP media

With the change, the replies of both phones reach the server from port
4000 and 4002.

One INVITE with m=3Daudio 4000 and m=3Dimage 4000:

  unpatched   dropped, same log message
  patched     forwarded, both ports stay 4000, media reaches the phone

After the test, the original module was loaded again and the first case
failed again in the same way.

The limit of 128 attempts, IPv6 and SIP over TCP were not tested on the
device.

Thanks,
Quan

On Wed, Dec 16, 2026 at 10:40=E2=80=AFAM Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=C3=
=A2n
<quan.nn24022000@gmail.com> wrote:
>
> Hi Florian,
>
> Thanks for the review. I sent a v3, the changelog now has the test
> information and says that an LLM was used.
>
> About the review comments:
>
> - Attempts: the search is now limited to 128 pairs, like
>   nf_nat_exp_find_port().
>
> - Two media types on one port, and the port of the server: both comments
>   are right, I could reproduce them. v2 announced a wrong port and media
>   was lost in one case. v3 only tries the next port if the existing
>   expectation forwards to another endpoint. If it is the same endpoint,
>   the port is kept and the expectation is shared, as without NAT.
>
> - NF_CT_EXP_F_SKIP_MASTER: I kept it, v3 needs it to tell an identical
>   expectation from a clash.
>
> Thanks,
> Nguyen Nhat Quan
>
> On Tue, Dec 15, 2026 at 11:57=E2=80=AFPM Florian Westphal <fw@strlen.de> =
wrote:
> >
> > Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=C3=A2n <quan.nn24022000@gmail.com> wrote=
:
> > > Patched, the INVITE of phone B leaves the router with m=3Daudio 4002 =
and
> > > both calls have RTP in both directions without loss.
> > >
> > > I can send a v3 with this information in the changelog if you want.
> >
> > Yes, please include this information, we are flooded with AI generated
> > patches and its often impossible to tell which ones are hallucinations
> > and which ones fix real, observed problems.
> >
> > v3 needed, see:
> >
> > https://sashiko.dev/#/patchset/20261215083850.2124079-1-quan.nn24022000=
%40gmail.com
> >
> > Can retrying on -EALREADY turn colliding SIP packets into an unbounded
> > softirq loop over nf_conntrack_expect_lock?
> >
> > (there are more AI comments in the link)
> >
> > Thanks!
