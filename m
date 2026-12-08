Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718646;
	b=TmpceaS3ybewyFwucKiPrXJbi/YzbtAC3VgIxrCgtnzUXpKyy8BpJGzu+aajB5PM/ZIs
	 ajAjCt5CiqzfUePWYxq2HEdkdHwhWaw8ztjRxsqTbjnpJduc4PH3tTiAtO70lZMZSmW+K
	 MpGuP3viOzqeMl9FmbnTKE+BuHDpPhnTkwsK+5Mi4ZTVa+qA3NMXsXuSOPhkDU38cACTe
	 sP7XjqnBZqsiKFxSEyK7DwaE1NYSdXT9s7PPTve1LivvtnDtTRlp7yAK8PCopynsMR8fx
	 0lKqi51kNqpfF9PEMWwoRS1SUa4TXwN5WR3HHucJT/oq3ouezaNXPIuptAog4hdhvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
	b=Djoxd5+m+3JmAh4dljkBZTKyFD6G5NcENPrP4qLJ0znY5/OIZkXPulGvX5K2NAL38pUb
	 XyUjPHaAgU3axNaZYk6QyTp082DWka2mHF2H982BEWFDb5nvbBu4PPllDU+3W8XsASNeK
	 ojHCyf5DngQt08VGkFOcpYqQDeKtn160EgrN66hMZRZpU97iamc0QHnHyO44k2tJobjBZ
	 vdLcXCBetbFn92WonyBbuPMrh4U+BLpZ+lcR8nkbxmUDrbbbHZOKILXA6NsZZufL/Eeg/
	 X3qk7pBMFFYmZUK7WHzoGXGSnjL3OyUjXxUSlCz1w7saQjGKFs5M6SFR3wdpy2e7dkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU5pByvN;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB34D606A333
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 08:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB34D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU5pByvN
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f06ff94acfso28439645ad.0
        for <netfilter-devel@vger.kernel.org>; Tue, 08 Dec 2026 00:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796718645; x=1797323445; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
        b=BU5pByvNIzNjfE+6Dudg2YSaTGeW53zIkZ06q+IbftMdCVgPMlRR0E4QMDSrhw4LvY
         uoDjdTOzExarc7MNWllY2drDFXiDTYPLBHpIdZbGniVhUQQ56499dHoIdtT+R4O6e+7j
         oQKB7RK4MbqlOQ97GWfXw9MjEYL/mPJynhsdqfwgXcpzYWn9I+S/dmqXTTuNNPvxvH9H
         4UfLPNpUTueWNP9BjgbFu8WquxZXOM49Z9BtXXhEWE5wggKJAPylj5qKLWPgC1Gdnhpd
         3/cxk3IRHzpNHw8PxDuO/6dG6TiX7uHyb+CEMtBdktU5bfUc+jrRQIlvBEGKhkGKjwkH
         Ccww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718645; x=1797323445;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
        b=tIrRDehMpZwAXyXyOmu/xmmD2sRDblfk5452l5ABMuC2lqrt2hylALJ3UcaJLm2kwl
         jWamb3qtG1Rr4+B1bQNqU4uclW1FNT4rgK09mYth4SUBmdxZXM05x/DvBECxJBE5g9ca
         q9zyjzBKIkNJHPPOi9XnfN4QbNaSFdotDooUtp3n78J+CMNeVUam4yVISyY/WxqXAlz8
         NOa712Tidm8bkpV3GLzfjTGJXsrOZJjhFsl8+z0CJUosQXTkzzWmn+6vwa0juIv9F6T2
         C9uZMBDDODaCmgTK/Fpfq7kOD8FIFYgtqOOC/hZcwTxEnRYOiepGtq1afJn4F7hoICui
         uoZA==
X-Forwarded-Encrypted: i=1; AL+hErGG+a2Z+IDnIWu91576hwXViR3pk3lx8VvWgSYyGYov5ljbhBZt+Z8sY01ep7O/12TxheKDzNchR2YEpB+ODfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b9BjoHlbaZpX5ldNp9PDTMkQiZU9lYBMfxmOSx05XFJFB5TtZ
	aCKzzhN1IJ9jKNlomXaZfERtky1CxCQ+FNsRfQrVdaOvjHcvnludMXDe
X-Gm-Gg: AZFdTZf0gJgueTvrgxqhV/YNeZlqZeDDbcEfHJIS0dhnUSXLcJjbZSRwuIuze32YZpv
	yMz7DbKZbkq1GXp7CqOw/gL6pBjLJu40JQSvy4ksQVNqrHbM8tpxoCFuBhVV/EpB4oTCds12zvM
	I3qBZpreBXu+9HsQfjvVIgVd6g5mODZeMb4XT1lPNrqMd7tMwFqIs3X16sTM594K2meKN3xMA48
	MNcvldHhuzD7z0zIcCx6/ADvagtNfrM/ecHSXvH60xFY2xbhwfSgQj3YBVt4fCbtcLxeqr+bpPj
	mR20gxHu7vM+DQiqG7ReEBDB7oj3spDV14NjmqSfiMsCtRP/958dvb/xke25ev5wuxSxarowNP7
	NrUPtBKeW2Dm+D7aB6w3y8FfBd114BLaz5BPHzW8DedQeEgmkZ+iTqnQrPXm2Ay6p3Z4OZv2u79
	/T+z3kVJSxmneIk2NcI9AKyoKXIxJBQNMVi/GEdHLgPjYzSgGmSzBA+LW4rTlS0ESu83PLZ1uWc
	DDJezFvbh8w6tehdWXQqpkJrLKQA419YHqlgspVKZBuSPIodMRnIpaJUQ6OBh69dJfVgHmrgRV0
	do4gmGKBKpiUcJKmgz5iBls3T75uhYBIXgg2qdGZ+3t/6QLTcJ2y+Z8=
X-Received: by 2002:a17:903:22ce:b0:2f1:6fcf:fafe with SMTP id d9443c01a7336-2f1ba2588e0mr116151365ad.61.1796718644710;
        Tue, 08 Dec 2026 00:30:44 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e7a0sm63462145ad.6.2026.12.08.00.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:30:44 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject:
 Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination binding
Date: Tue, 08 Dec 2026 08:28:40 +0000
Message-ID: <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
In-Reply-To: <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
 <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello Julian,

> Should we instead change the condition as suggested by Sashiko:
>
> if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED))
>
> because we try to re-bind only on sync message.
> It is even valid to check just for IP_VS_CONN_F_HASHED.

I think the HASHED check should guard only the hash-key update, not the entir=
e SYNC inheritance block.

ip_vs_try_bind_dest() is called from the synchronization path, but it can ope=
rate on an existing locally-created non-SYNC connection. That connection stil=
l needs ip_vs_conn_change_fwd_mask() when the forwarding method changes. If w=
e make the outer condition SYNC|HASHED, the non-SYNC connection would also en=
ter the synchronization-specific inheritance path and clear flags such as IP_=
VS_CONN_F_INACTIVE that are not part of this fix.

Checking HASHED after both existing branches gives the helper the locking req=
uirement it needs without changing how flags are inherited. The patch therefo=
re moves only the hashed-connection update outside the SYNC-only branch.

Thanks,
zhuorao
