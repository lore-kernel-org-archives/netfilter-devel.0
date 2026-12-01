Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117255;
	b=AlPpADvFhT7yNCjPchE9Avw/BO2f0EECBvqvedVPS0LvTHQcv+SUftCbq8F2q1QNJvRi
	 8DpKhSvx5pOsmB/1wcr8PSSNpRPAMNf2Reoire0F8jy9KGfAbTuRdE0hDNmY3zhJoW69+
	 LC0Ax7QPihgv2oiV5s6T6nB4nSwHhMMyzFx7gR0LEHRr0vD/IEoZ7MQyWTJ6rTzuDgTbD
	 vzSiVCFfzq6YP4IlUjNmBKSy31G5ALNXF65soiRIat0xpYUuQ7+qNGo3UKLRjELUHEU+L
	 RJV5Vs99IECRmBdpJcNys2zQn6Ue5A4bkkiYC7TLcTKjPOVMrdoWZ14sNZEOGnK8aag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117255;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
	b=DjDDzA5dPJyp/c7RnM906LRxBAgjLJJyAp49pDSo1mUfaukYLD58P3XrF5y4AOMcQzuo
	 IXrHFHa+JUVHhHK+rNJBjwPAYykUiTpHO8I1qHU6ywIyhXCqZwWmH5UV4zCsTC3QCdNgh
	 JXI3XqWY9KBX0Wc9mShW/Yfehbm6kBGexwzYEc2RjoZx8tBfHgvaTHpZaHlVp+bxAZ5aF
	 UN6l6gZDy9ZGwnMrocIrtMWTqg1Jyb2yEufGoV4Ywxrr0LQAvIYRlJT4NGJYOn56VnBEj
	 7fJie57ADGtc15LpTnVyY2LnOPY2K4b/eozJiwSZdka3mGCMGMi4ge5JhphBr85jHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ehngUeQ4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hfUf+bxD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AEB606A685
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 09:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AEB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ehngUeQ4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hfUf+bxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796117254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
	b=ehngUeQ4gX4HRsd15ATz3ZkBPhvNl+4WAEtKbN8Y+BEX6Cx4zD9rRGeI7gvsjJIV3nzd2g
	lGrUcd+4lSa5i/pMBizn2WJGW9+lvlSxE2np2a+zN2Hruev1TbOiaZcLaoZMvMorKtqwHr
	WhE6XUOqRYUcmkVuRv2xi7KS3nsuAgE=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-232-jFFIelGAOGaXi1AKIvEqeQ-1; Tue, 1 Dec 2026 09:27:31 +0000
X-MC-Unique: jFFIelGAOGaXi1AKIvEqeQ-1
X-Mimecast-MFC-AGG-ID: jFFIelGAOGaXi1AKIvEqeQ_1796117250
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-492b5408dedso2702730f8f.3
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 01:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796117250; x=1796722050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
        b=hfUf+bxDBxf2m+E+hsIiFJfxwv/pW3jsYn7CQkm+nSSRkl/1wTE35Nd99j1kQqsg2t
         GyRh3AbGVJE5Xx/4e1MVa50V3nRX/tYoTd+v9EpZAOiGpod8khfbjpdrneaZuB1xGfBs
         Pf/V08wpwoBNCl7nJ9RUOgXOfUQ1KN5IpSi4t8Yka0DeaeY4x3OD8DCwSWxf0NoeV+cd
         g2JY6Y8cO9ShNgzKomVkU+uVbPsoYVCmoEIcJzsBrWSYa0mgmkvze8Z9UsGJbga9gGIk
         Jw6jU4nakqN9keufcScvcBKlMc6EarEOnC6CAFdRR9fJjaiwxQ453Pn+Oq7isjZWCx3W
         CvLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117250; x=1796722050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ3B5fXVzzmpRUkc2mVPlgvRmxPmdzs8+ws5XKj02Iw=;
        b=zozJzc53/9woHPRWrn7XfmgZtqLKhs0HvX1hiFqfsvvBJliK69ZMnTfU/B5CAVeNG/
         tM0o6VxGzM4DXkqKlP2Mp/0kMQyH6vfQIPuhMVD2D8NT5p2HDuhVxzXYr3Y/0h4os8cW
         BExLvfYdXgiH26sw3k8FL85P/oiPPCapLe305H9P8DqMKAZoWxJG9nOxWtLHc97yeAb3
         79N6fuzaI93ojnU+xerE86UkObMEBoNn8is7IzqGckExHfn2myXjim/4QAvYHW2nkbuY
         QnVzg7e17MByWSQyU6llCdv74OUp64Q9VGaUk46sSu7Z+kxrvuVskWkvdeJPJgadC6ws
         l5lA==
X-Forwarded-Encrypted: i=1; AL+hErHUVESHqBveZvhwrJKSM5C2SgNP2zu3I1CJP6nv5UDnT54iq4WmPyTFWLyUtvSsvbK3N3FfUUvdw6sR7TLXBUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z5BOa/AsOYG88SN1Ckg2uOoiPkqPWILl5iq02w/Cnd1XXfJek
	X83TxQCh2oZBWDN35H1a9cYo4zKZsPI/uuxx2BuWjXbNyWm30Wq/akhATd9qOgMbPnOdMacmWvp
	OjAEm57Hau51AeiywQRYdEBxsgYIMLT54wHAeaLZXrXy6I0Zo9XzRfuIJvFlwe9c7OzRHNQ==
X-Gm-Gg: AZFdTZdvnH5lx2vt9Ph2ahsFmZKNovp90bY7Ftw7IWE4lfpGqkYz7MKVcJogkuFpm5H
	PsW4ORs1M+Aau1ehE97GJLbYnp1glPgw1ATCqu7Mz71vtNs57Nm0+0p69fI2hDaw226ZMivDBXi
	edeYoc8NWCFd13hZsxiWkdinNN2GwajzKWjBJL17DLGbwDAJ5U7Iu4QRnk/3gcEFVE/xp46Jikb
	jQ2lpuRYsv9bt+wsioKzvUG7eQFUQEn/hrBgiM/k/tKABfY606hdYDc9jwrhwGqJ8VvZMbBg+E6
	J6mpAuj6ocZiuRiAID0w8i82CRdfNWLtZHN8x17rwoD16voYG495HotWkNepeueQaneSADdVDRo
	cB9Y8qvDgmT78kh4grx9OPq1BAgoInVXH2nxaG3/8RaN0LTQDUuE6aXXWKaAO2UMqv8LuB4sInm
	DfA5QzTThuo5/aIXvqdf2ZvJvFif3lMD5uURiuIkqzuVE=
X-Received: by 2002:a05:6000:2303:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4c65d10bdf3mr11876042f8f.53.1796117250449;
        Tue, 01 Dec 2026 01:27:30 -0800 (PST)
X-Received: by 2002:a05:6000:2303:b0:4c6:5d10:b9d7 with SMTP id ffacd0b85a97d-4c65d10bdf3mr11876012f8f.53.1796117250028;
        Tue, 01 Dec 2026 01:27:30 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm69104910f8f.1.2026.12.01.01.27.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:27:29 -0800 (PST)
Message-ID: <f62f354b-7b85-40b0-90dc-19154968d77d@redhat.com>
Date: Tue, 1 Dec 2026 10:27:28 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 1/2] netfilter: nf_dup: do not duplicate packets
 from br_netfilter
To: willemb@google.com, Florian Westphal <fw@strlen.de>,
 netdev-bot+sashiko@kernel.org
Cc: theodorlarionov@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, pablo@netfilter.org, phil@nwl.cc,
 netdev@vger.kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org
References: <20261124163358.755345-2-theodorlarionov@gmail.com>
 <179567851468.3135.1445286719198754408@kernel.org>
 <awfkH91UCnwcR2xO@strlen.de> <willemb.2881d880b8add@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <willemb.2881d880b8add@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 03:25, willemb@google.com wrote:
> Florian Westphal wrote:
>> netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org> wrote:
>> > [Severity: Medium]
>> > Does this turn off TEE and nft dup completely for any packet that has
>> > passed through br_netfilter?
>> >
>> > The check runs on the original skb before pskb_copy(). With
>> > bridge-nf-call-iptables or bridge-nf-call-ip6tables enabled, a rule like
>> > this one no longer sends any copy:
>> >
>> >   iptables -t mangle -A PREROUTING -m physdev --physdev-in X \
>> >            -j TEE --gateway G
> 
>> AI is right BUT I think this 'breakage' is good.
>> We should absolutely start to break these use cases, little by little.
> 
> But should we do this in patches with Cc: stable?
> 
>> I intend to remove nfqueue support for br_netfilter, for instance.
>> I hope we can remove the entire br_netfilter module by summer 2027.

I agree WRT the stable concern. Also patch 2/2 looks 'delicate'/potentially
dangerous.
What about targeting 'net-next' (no stable)?

/P
