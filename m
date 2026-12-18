Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633071;
	b=vefaKzxsrvwBxu4ARsOsFvvHhMCrc2CIkTWtcMorX1ZF8ZyNQzIV0S+On7JRGpg4jqIs
	 6O+2Dkv2WMIZwRAaV6HDxvobDBs5zWwK3ORBKGE1r2d8UOhZ3mlRPCnDaDW5xDHXSeHr/
	 AkWOO6KiFHVcobJSWIt3etvCP2II27LGg32hnt/MXstySiEYP+azEJZrF9uHO7uNcwMFC
	 IYswh0YSGooqt7DkShBHUan1jPLn0X7TeRlcJWUGzXQGSdk9ZIFKwbxOaD2XEQxtliVDv
	 ibWiPKqWZj4NEX4SEClLKoQXsaqmGuB7U30R4pvcrMf4E9aPh1nN2+ze78w2WleE7kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+sF7rj5/vpzQLdXPBDMtH9fWqQOCr/o7ZePeUSJFhIg=;
	b=GU25AZfV2ael9St4Ga63S3OLhwdsYOnUENky02HeoTr9wxtaq2STinI3sIvT3cCPl7qI
	 ZIlQDwpgo1dHyuQdDC9iqAFxbDH6RRZpGUApSqtxLUIqm7Y2jQwTh+yp3NPYU2at+NdoF
	 cc28Bp6v6fHWO9GkKucUtilfE1azDVtK5AF8PVM5oq4h3xWHn8HOif4x8oidQ0SLKDpOB
	 KNMuaR9ZB0YD4EncYzRo3n+x3J4BzvWzQnDGpVK30LQs19a3I4eaH4KB/VGJnmsPXNAbK
	 lAupN8Pj2QDOADiOpuvymLvluraGgGdq4GlRpGxmSRIVv37xYwXj1+DP166b5k61fpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDDDjBN1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05397606A33F
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 22:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05397606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDDDjBN1
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2848073a12.2
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633069; cv=none;
        d=google.com; s=arc-20260327;
        b=EcU8tjF4AWZBTKfyOBiYx1VG5yCz3946G+ARPaZyovoTWIaGYUne3SISzwwb7XWG/r
         JKrPStR9b7yPK/bFhyAxTxIOX61JBKxBMsVQq9ABDpMzg+DLG+IzvPXLRCv3wcKq4Qha
         zdr1ONEdHkXRGTTY3wah01/RDAq4CLR8bjlVNJTL40bezZfTUVeTyL5pgmfXPo0ZJb6l
         /RTMMM2gXBzQ5qzn0D8eTxYA6biUVPJotiZ7Aq4J2L1Lp6WhWkH5xeVj+Qe7Lv7d7MMz
         16VAY6fVf4Dz0S5dB8heKt28+WSuBCCFL9R0ooA2UPDYdp6dtNlATCyzHDZeVjvQQNQC
         Lnhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+sF7rj5/vpzQLdXPBDMtH9fWqQOCr/o7ZePeUSJFhIg=;
        fh=+HzWGnEoqM8Lk0qZkQlFqkSgTE9xHzCFIv61+dNR5jM=;
        b=DtgwmKo7DDkzFN0qq/U/3jLVGnVeSpXVMUjfpoYfIy679HUjqY3yWctlt9vwN73SXP
         sFBtOYTxBxnRWfBZ0hqsWYKlpkr/gRxYUd6no3ascG4vp8daYFVRedrguzGIvXXlELAF
         fUXgS9kc4aH+CfoHKPMloBEc8+1KobrrkQzxTWX5S1sNCfo8cZ0bsgVePfkyGpqe+enf
         4MCo6UKyNHGHYNWW7E4pSd+TuqJMWtCutozsH5F7Q62e80mbxM68dd8jZcJ6G1V7wBXO
         JwPdDBGu5Dzk0wcc0thIw0NlESQUc7zbFaAA30fXLLhdTbKTdwIo7j3i4QTFJ6IK7mmX
         7KkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633069; x=1798237869; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sF7rj5/vpzQLdXPBDMtH9fWqQOCr/o7ZePeUSJFhIg=;
        b=HDDDjBN1MyYufprOlWcrJDHJapTfJpUw7cIoEwWVRz7g1NQX7pLozh/vrFlF3GpjAf
         NN6IzVjdOB/jh1tIhnEh8uybhCF4zGHOoembz2xozo03gRmVoF01DD7aP5RAjpEUCeI4
         /TAlN8To9Clw3yzgcvGU5agEEloI8XEkhBnLypZjBgeR6TVv04W02I2cmmo7hpokRMsa
         oxA/LLqelM5PKs0lhnGeIntBZaO2BU2GNqsKsgWRV30OyYCszT8NbAQO8a5ItFg9kklj
         pcaIQgHzskV5+2g/uSv7G6NZl5a9i1k9HJTwush4Dy1yEirR0WJd5N0yy2tH0BAkL4vu
         WRMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633069; x=1798237869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+sF7rj5/vpzQLdXPBDMtH9fWqQOCr/o7ZePeUSJFhIg=;
        b=KbytpvDyincYermjWEk/PoMofCzLfYT+SMbfTC2o1TdTGiaJee1Dmbi76Ur9qAnIad
         7gdEOyjl4UPROy5taoZEfzdcwGICF3ry8lI9QxGucMsnXnE5hrj/M3TtAqB/5zbvBHcc
         +lR+261J7rwjFl0x5k2ZZtxnWnPxu0HlZr/tT3EaQWklNX9AY55tRE+e2sGwRV8HiwiY
         cXGlFE4vFDNyzm8H8vUMe0v1xR+teU/7NBn/qBbE6SYL2UcZ24ZHlmg8ZUfwu0Sk8aAk
         oEmNNPc4xarYX4XAkQJCVuaqBAhYTjIb6f2molk6E7WlfUxg3+XqDKgsegXOQ27MWKyu
         mL0w==
X-Forwarded-Encrypted: i=1; AL+hErFZc7uS8MkIwEyNUkRhSdEWM4BvZosHVKDIoJVFZmWPg2TenRv7xp6IJ3Pw7RCwzK7ZKcLkz60bqq2vHGlohTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uErO8hUGXJLnrk88/H0lz503m2YJwWMI0PPKYCSAnVE9xyDnU7H
	3acGW8QCdZo8qRc4v5+cBR7ABG/xqR9g8lsx7jgbIQtNoYDO/XXGSGp5gyqQgbVMf+TCUObsB6f
	yeWYaLiys/5AKde7kWa3f4yZ4OCj+GC0=
X-Gm-Gg: AZFdTZdpOpBRspmFM9RplCZCSOX89hCWTKstRREBvbDTI/3clV9moR3XAzIEV7CfSyB
	x/yF2gh7LomFqlao2844sZx7bYM95sjl3BPqLh70QT+HmgQEbyK+V9GW2flzmad4GAWKJAJXvyb
	EXkCuBbnZBZhMU7nftCFu5l1LP76h1jTHgVr5I9EKXagZWEsLCgfqmZOYpLkvJQKARO/t6UhvJN
	+kXP+ndowYB9N3bnCpJHn9ZrPV9B7inKDQ81/nzoxKNwd/88HqPxeZPcLshPkSgbkvHGeWX3X2M
	vscUUbP7aLOhhHj/R6UL0z4sE+RkleFTGUdvMa1GyL1C+9ko9TnOw/8l9cTvVZFD2vrZ4HsXOjY
	N746j+tsYgVD4Z6a0J33Z+TdtEzM1B6cFVYeHlNcnK9CTvqVVAfR6xRBofg==
X-Received: by 2002:a05:6402:280d:b0:6bc:6c5c:c786 with SMTP id
 4fb4d7f45d1cf-6ccb0330b51mr2177547a12.37.1797633069146; Fri, 18 Dec 2026
 14:31:09 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218194245.2895380-1-matjss3346@gmail.com> <CAHuHQG2BGiKczRBW3axW5+DnY3-icTPNC0fq=Z2b1US1-rES2w@mail.gmail.com>
In-Reply-To: <CAHuHQG2BGiKczRBW3axW5+DnY3-icTPNC0fq=Z2b1US1-rES2w@mail.gmail.com>
From: Mateusz <matjss3346@gmail.com>
Date: Fri, 18 Dec 2026 23:30:57 +0100
X-Gm-Features: Aa3M54ohUrGKknajmWhFpcWLUf08WX5ffKMK-6dj2KYzF2BwHAB0l3QbaZBqZlE
Message-ID: <CAHuHQG35UuEkiBPYJ33rk35LdB3FkvymdE1QA+s96RtPaoxbUw@mail.gmail.com>
Subject: Re: [PATCH nf 0/2] netfilter: flowtable: notice route and policy
 changes with hw offload
To: pablo@netfilter.org, fw@strlen.de
Cc: phil@nwl.cc, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I searched the archive better now. The change in my patch 2 is not new:
Ahmed Zaki pointed it out in July [1]. Sorry that I missed it. If you
take the patch, he should get credit for it.

I also saw Pablo's draft that stops forcing XMIT_DIRECT for hardware
offload [2], and ran my test on nf main with the v15 series and that
draft:

- Upstream on a plain Ethernet port: all flows follow the new route and
  the IPsec policies, with and without the offload flag, also without my
  patch 2.
- Upstream port in a bridge: after an IPv6 route change the flow still
  kept the old path, with and without the flag, in 2 of 2 runs each.
  With my patch 2 added, it switched in 2 of 2 runs.

So with that draft, patch 2 is only needed for flows through a bridge.
For nf and stable it may still be useful as the smaller fix.

[1] https://lore.kernel.org/netfilter-devel/CANczwAFH_GFK+uTTcpOoogQ8LuY6MRRwe0Q76=rP=F-9bY953g@mail.gmail.com/
[2] https://lore.kernel.org/netfilter-devel/ayRKFa0zncpZr51_@chamomile/

Regards,
Mateusz
