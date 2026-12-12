Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036455;
	b=KVFgv40JJQcJq14PdYOs4xvILd7iB2pdbbnHAfr+MlUuyvX9xumAgSqwhgTSqO3psFk3
	 n2f1vNIcBLfHcNs9ZCmzbd5ZagLqGDSPV1JFpFgrnsSZZqPzsHb8fYMhvrDErnLS8RSFc
	 /XeLWBwO6IXbUbavjtQS5pwtUontxX6wWiOgQqAEy6WPTWcP/hITEVFdMvBol524lW2gJ
	 dU8ME/XhlZwQLJpmWYdjgS/rGJ5ffIF3HmLFRihDupxjE+14nS1byPwS/bea4F6qsOuX2
	 THr9iMlEqPKfU1POSSE3ViyjSYVs9sAmuO8qEtKFaSUQJ4lAKK9prkJUMJz1BeCJjUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
	b=Z8ck4uGpPbCWFPAlIBb/SVrUn72cKV2r6syANIZPWyVecCAtkMqdHLfOOcRtJKAI8Rju
	 qgu7B6abXCcFqC74E1viY5wABnrCjFqUs1tl0E0g+Xb0x9bo81HLdc5bLEs8JSf5YwC7D
	 x/16JG1DkEEp4W7VaxBfxi7hcf5cV/k/BZ1TUmXeBA34kSpUh9iEO8s/F9j4Hui/RY1Lw
	 YUlBkuh6T2MgrJHq4laZ5Y2aqi/dTmMs4U+UFsQLUSO6kJyifq+nC0tdJ5t5Llah4krv3
	 fCndPjjSYu+UJdykxeTuMTiMMzPVzz0Qzv+kYnFU8UhFNOoUWDGhBHk2mJuHJJb7WyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EF3j2z+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC254606A31D
	for <netfilter-devel@vger.kernel.org>; Sat, 12 Dec 2026 00:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC254606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EF3j2z+r
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-847ac7ccd85so892149a34.3
        for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:47:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797036454; cv=none;
        d=google.com; s=arc-20260327;
        b=jaTHJrqvN3t7Ax7OA2PEfxtk0gaumchTQxQ0+VFXWCo3TbK7Lu7zGmwpWzH2UsPLYM
         /mrsOL8x3k99hPVtrBcznMCv7pIOZ8QvlSoEAYfvItV9aXHSA2uSvQygje6AHJTBoDib
         2kIsIRR3Mi1XdbU1e8WEWGZPof3nycqhgV8Q0XRG/mPwrfcSOft3+hRpVIpYe/EVzm/Q
         FQMgyluCCN30ojF2DDvKStG3aJI+PhtTaUm25ZQm+0gyxba/F6DJoNQEPKaXeIQfH5sG
         8BgU2eXPuaRXX3p9lPodFpCBRp+Q2ff9RP5XY5hDEi/LigtoNK2+zcPP666P1pHA0rln
         w7QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
        fh=SLZVItRtRYM2O+5UlGYCptAOJdkt7AQvTJNMxWpavIU=;
        b=IJZ6SIEl5DwLzzx3kt0naDfyJqTCAX3oR/P9AW3p78ujGm/T3XZKT9/pHfX5gz1r48
         sqr2fIpFY3vEFg3WmzcnLoIACyr37KM8CT4v967smicMyErzamI/qW/DpwPIGcQ0/Skc
         83yPr904vksIh2NTTSAKy7MwHVCdcPqAOjGhRIaoJNW+hm5FuGVclKK7+ttc2saPrGCG
         CMRD0I/vcys1uEKS3NV3L2ncSsk8LRrmphbvbax0hdcdfR45Ri0hKHcsSB/brboHQbgo
         zOeFHeQbT/vj9zA8YYsRxeXS2Mv+VfRp84WDovl79x9L6XJmaM59BPYuGxCVi5+fuQ1c
         JRpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797036454; x=1797641254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
        b=EF3j2z+rKaVewsfTdKgJV9eK+uQ73N/KdYtJbzzGQ9d6n8aU/SpmyQ9zsSybh7FSbE
         Ca3atkCJ3SgwD2xbckqlMC4D3/KsK3HurEHnOhBHFf7wSIzH2U7mpSj4ePetl59TJ8Wa
         mhwqvcNFosPYcNRjSun/QhxUaaHR+r6PkW16vJPRN3hVDzH5beTy0nisZqxCrsPntuBS
         Udf5uPcehXwNczM/TwLZsmYGkLhtkBZErvVzdjgYtvXHpsRr7baDSrcQFDSX9ZdqXpL5
         K6Ltx6lXCukhWIJSo6guo9L/BhWsD1J/WWVII3DC6EwYoVuBEOncuLmP1/j7Wsr2l3p5
         M30A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036454; x=1797641254;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
        b=f1aLe8aCrC2by5mEj6Fdr89VSxuSQN3ev2KxuZjbA5+LkT1dIELyNeX0zqMX882M39
         FKKta6WA+LBvROIlW0TnxUaYfHGGAPrFNgHtiWXRr6ntmmozNdmhdCR5lvSnNP5KeAQH
         ey0UGZnwKIJhmpQYziC/moqVBavqnHIVBklhrUrELdAwrVrbIpJN74+yYxEp2s4B9yDw
         DJYfnNSwpbfaY1W9et6KJXlkPSX5U/tOGi7rKYx8swBL6j31k7L8v1ygO1mqExFGQLdc
         jGuNmvpZcPHcgVmHI8GoO5i9eClWYL/ZpD1zEXlrK9EDw1wKHskXAbbCYNkTvXmtNIhd
         OvJQ==
X-Forwarded-Encrypted: i=1; AL+hErH3J6Aq1+ehSTXshT3RUn9iC4w2XNOw5YlxWcrXRScbYvYBM43pj7+48oCFEBymIavCyCjM5M5Q/wX59eoO7xg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DjH8+9FfKjZnt/5o3nWZTT06DDjk580LWJscvrS287c+5t2Q+
	s9sp6Cpe0C/NvkG3MA8NPWxGKagfSNTqvg2tEmtvfD5eqRTVOkPjv4YF/svoBoFClUWqTmbGPez
	LuQ0LKp1lLTmZ83VKGlq2npxZ0red99c13hl1VWta9Hs=
X-Gm-Gg: AZFdTZdtzs3aKnQgPXw/q1YFtzG5jILRvMIxVF7uSx8Xd3ARfsM2c1Sq+JzqY4uPyQZ
	UnYT3h5ZlMe5z5i1Ajf3jSbLa3O4BOGtvi4P8+lokyedG1GwmsdxN6ecW3e2K9L2SJSPBs1vuCs
	vANSftuhl0t2QeNfs8lW2SFA7nIrAfFWafye2ww89KprwbVUEwPHieyAmfMk0Gk2XXEsGdLFQU9
	wzEN6bycAJaJjDK8h1iEIIwYmVPpE6+6Oo9u5sIsYl9GohCb5/uUm+vrWsYThiJzP8zLzxVFko4
	bR98Xkb5E6lQVDbGCgrgRFHSiWAh14JgufCIkxymTJPsEhy8syVruQtOnN92nMQmeJ1aCFMqbfK
	qwY1aqojpLB8hYXBzmtpze963devRMzUkVTdYOezr46BiEbA5YjVpzdv+YKHqVAAxORJAdLd4LA
	RRQFWkQjMIp7BHxXpyNqnkAuA2WtpLNqdDA5zaCHNsHGZj4nFxnn6p+S4z6Xj3bqQnN50Js+2qV
	g3DqUJg6yqj
X-Received: by 2002:a05:6808:c16c:b0:572:75e6:1cf3 with SMTP id
 5614622812f47-57fc6123d0cmr5219920b6e.35.1797036453898; Fri, 11 Dec 2026
 16:47:33 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:47:33 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:46:57 -0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 16:46:54 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <axtNxp6WIfuV-BAi@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile> <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile> <axdAAx_O3td6Syw6@chamomile> <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
 <axiXHpAK8oAX9PTA@chamomile> <axiZTO_TLTLVof_x@chamomile> <CAN2NGG4zJG7t6VCUZM1UTYP_PFgbGQHoSOxrW8uJ-hoddRQERA@mail.gmail.com>
 <axtNxp6WIfuV-BAi@chamomile>
Date: Fri, 11 Dec 2026 16:47:33 -0800
X-Gm-Features: Aa3M54pgCbs1Gkff83NCK_UFz7PcWUJUhVk2Vejb78TmETkmRX2du9jyrV9Esu8
Message-ID: <CAN2NGG7ptVsTFq=CntwfOfYuYsf6FB=rO57UkbFcyWydWrSo5A@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com, yuichi@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

> If you allow me make a suggestion, I'd follow a similar approach as in
> act_pedit to make ematch matching on layer 4 more robust:

That makes sense. Addressing layer 4 offset handling in ematch itself,
following act_pedit's approach, seems much cleaner, and I agree it
should be treated as a separate issue rather than adding a workaround
in nf_conntrack_reasm.

> I would really prefer stop mingling with the transport_header from the
> conntrack IPv6 defrag infra. I think nf_conntrack_reasm should really
> do the minimal adjustment/update on the transport_header after the
> fragment header is removed, as Dec 7 v2 does.

I agree with keeping the nf_conntrack_reasm change minimal and only
adjusting transport_header when it is already set and points into the
moved area.

I also saw that commit e048a66805d89abb1694a6cdb3353a0ec2322792 has
already landed in torvalds/linux master. Thanks for finalizing the fix,
getting it merged, and for the credit.

Thanks,
Ryosuke
