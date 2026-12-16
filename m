Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388417;
	b=DqUx0DAw3E+GIvcC2O9Ca87tdMzn7jrzLIwYHf51BkGAm2lyDwWRuKiv1ou/gnh4Xvsr
	 VBCUeACdNingk39KrUmiAou6rHEX3V4kSp8tp6DbPk4JPQTr9c1Y/UOeQqYGjz2iV2gkV
	 WcNnynb3KVCAMxKau6FxckFjWt8IS/roRSxBjQYfYJSMBbMv/p+2951mtZsGxd0lyVLsb
	 RfjQmab64jwtDSvYhyHjQYq3wFtuowKtPYm4liNtp2os2YtlFIKsjCueH/cmv62/lL8ok
	 D16XE6fFEnTRDG4Z2LpFjihxkXCzddufd35zX1fMjiT3le7UmXVaXtjFPdYt1Vgqneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qAGewCcNVpax+eUt+Akyt47w0Wz3qPJrDSjoa6di3fk=;
	b=eT8D1TVJvYpoAt9Iy0zcmws+m3iNBIsH3WMapHM4ytvxd5ONS+suC4uQFtglUA7xMzul
	 p6n6Us6DwO7YvR/wbPYSkhYB4MWFPl6EHTiNA7r7nRhJUa1C7zYGMgdgjN1s/4wnpmHK+
	 bbbNgC4lN8H69nnXAvRK7OgSYdMx18cB/Hq8gR06rUsNZ6Ra+bssIfoAegf7ZAzEMpP9u
	 K19c2FFTmGJHeHrLjnzkSA87tUuXtLCar48tlXAj6nDQrFZq9F3FmsJcpBcWe6IxZvT/o
	 oGx3p7L8bGB/PIy4et2Ux50nk0pUAGH2jjzwtj9vLGYMdXX7kByy4pjotiwgHnoWJlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1uBLYDJ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A6B606A681
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A6B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1uBLYDJ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566eb60272so90152066b.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388409; x=1797993209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qAGewCcNVpax+eUt+Akyt47w0Wz3qPJrDSjoa6di3fk=;
        b=T1uBLYDJm3yM78m0BzcYS+B6bZfJ6+9gePa7acYKsnUFw+swlsgGj2aFQE0tyFKxHU
         4+QL97xapvlkQzkPtwxXysB3ygMCiXikn2DlxJtB982FmBTWJG8QYEZ7SbDvyjigjLSM
         Lk3FiNWdbQTZjPV88CedLo8uvS3LdSJ4MkWnCyhc7WTver0IXwbToP/xbGUge8H4rkFG
         QyUpd65ypLwXMbFLfDgXVd2Wh6zFgw2tZOGhs/Z9QGuM0YEwymHAWMaeVXfTWzVLqOsw
         ebuAb3qThnApuHAzoC3n5V8uNEtR4lLYnYWcvzdgdUqcZrft5MPYNRnI2D7rBHbO/lg1
         vlZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388409; x=1797993209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAGewCcNVpax+eUt+Akyt47w0Wz3qPJrDSjoa6di3fk=;
        b=s3b/jetRw+7ODzN4TzHHj5+V/6E1DKGv2gu0isI0FvpEf1Zt/ipvz+nx4EtmL3YYsl
         dohmuEd2WT/PIkIVu7N52/9ZloxYMpdW/MbLC4arUHJ0caTHczQs82/46oJFmLmXt0sO
         l4gHh8ceNKdslERMtbyShEoUJc4Pcv40yHQL4FVDl/77adseZRamJg3ZW4IhLX1vjXly
         8Wso0wRT7AsY1Db7H1jvXailggdLU+LBv/s+rBOnPwCyheh/qN4Pk16PW/nMPnJ/bE0l
         ERsztEBmFnLcmdI8G07hVM/c89vh4WKJvltMcXj2BkciYXRsJ0FmzwpWuvHja5jIbhQa
         Y7xw==
X-Gm-Message-State: AB4q+uEvxSNfAJNsa9fYRV7sL84OSGHMI0CtglUo23LZqSTpklfx5kqq
	tinL4fWkfZjuSdgLf95KsKGUY+5At6PWtbsxwa+sLyBWcmJOG1bb29ft/Yvtpn5weeY=
X-Gm-Gg: AZFdTZfk73r3+1+MiEU7ooUs4+Y7ZJSEdatUtjYEXZ8BNCalV3XZ8nOVTKRdkz1XQV1
	nSjNyUKOsaojfjiJgXytxQaWbhQs4/ZAZZrR9EsUI7Kbqv4v3flJZCU/kgiCCUlEnOr0gWoJniw
	a6AHT5fNhqb0sEzIaUSZZpNw8dl9TYa0014jpHZI1wxzx+IaNy/U4lV2i9efDVRSb2xCNPx9dTd
	9p/PzwWnW3HtiwCVxCctZFeDqUr54vEnFt2fCoNd/5AlJ8qRnLXJgKLvlCuVuNH2WoQnxmggt7c
	ojLEIp53Dz5XIEj2u2zXcZARIkOKqpeqjtGlcxJYO6YcrlpNv463sXchBcwpTms9XpugrGm03rM
	RV1NToZgt+ecJ4iznRjcRuwTcjlENwsey/A8kyU2JC2h2jfCQ+j6D3tfg93i/eL+yMQ+Vy2O7yq
	mzg3pgkhVOIBbZXhLGPReZ9CGHlgAOAqZDj9CPBH1QIZg2cRE9BX88HPl+AfBiua++MiOEK3l89
	JKshZjhbzlR9s8Nv446AY7QsFkXMxNf7kzr9LP+usfM6U1X5t91ziWNYwLN43rrRxZjurAdgymt
	yLQ3sYhND0BCnSEpMp0s+jXLCxmc5Mn8EUmyfssHr8hoykShXu0COM35xQyYwvCItfYRVh6tOLj
	zrM76HCruVBxxFxRVlYuIxFxNdLVuYNpR7ph9PIldUIGRu+MFkjmFl4MyWbDp1g==
X-Received: by 2002:a17:907:a089:b0:c55:a0c9:740f with SMTP id a640c23a62f3a-c56751df7e6mr44703666b.40.1797388408790;
        Tue, 15 Dec 2026 18:33:28 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:28 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 0/6] Reduce nftables memory footprint without disabling features
Date: Wed, 16 Dec 2026 05:32:18 +0300
Message-ID: <20261216023224.49556-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This 6-patch series reduces idle and peak RSS/virtual memory usage in
nftables without disabling any features or changing compiler flags.

Benchmarked on OpenWrt 24.10.5 (mipsel_24kc, musl, Xiaomi Router 3G v1)
with identical OpenWrt nftables-json build configuration:

- nft list ruleset peak RSS:            2304 KiB -> 1792-1920 KiB
- nft -j list ruleset peak RSS:         2304 KiB -> 1920-2048 KiB
- nft -c -f (router) peak RSS:          2560 KiB -> 1792-1920 KiB
- nft -c -f (4-table, 400r) peak RSS:   4480 KiB -> 3072 KiB (-1408 KiB)
- nft add+delete table peak RSS:        2304 KiB -> 1664 KiB (-640 KiB)
- nft monitor idle RssAnon / VmData:     620 / 2684 KiB -> 264 / 220 KiB
- nft monitor rules idle RssAnon / VmData: 620 / 2684 KiB -> 164 / 120 KiB
- nft monitor rules idle VmRSS / VmSize: 2392 / 4940 KiB -> 1908 / 2376 KiB

Herman Semenoff (6):
  cache: allocate and grow cache hash tables dynamically
  cache: reuse dynamic struct cache for nft_cache_filter objects
  libnftables: only initialize netlink batch when commands require it
  cmd: allocate netlink error location array lazily and smaller
  mnl: allocate ack/echo receive buffer lazily on demand
  cache: only cache chains and rules for monitor when tracing

 include/cache.h   |  40 +++++++-------
 include/rule.h    |   2 +-
 src/cache.c       | 130 +++++++++++++++++++++++++++++++++++-----------
 src/cmd.c         |   4 +-
 src/libnftables.c |  39 ++++++++++++--
 src/mnl.c         |  13 +++--
 src/rule.c        |   3 --
 7 files changed, 170 insertions(+), 61 deletions(-)

-- 
2.55.0

