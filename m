Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649334;
	b=xBNMtdqOxQirw9SaChJTVsUd9TdVTPxBSGnmC6IvdNnmfgGGcN2Nt9CPwSmWuFhr4wHC
	 I7qDy+GM/petAD0GKeOs09H8KGfqXooYvaeUsGh9d22jYNa3E/bZA7Ls6ianKgCQHBuAy
	 w+QzkXHzQxnbNoxfrCBdMV6ZUlZhe4Eks6mJhTg8tnF+Up+EsZ1rBdaBpQns/9RY6AKtD
	 353uYTTN0pMAV0kBX3IjGmC49DWiUXPmfXsv384W+Ix9V3lj/3tIcnYocG3M+FBTX6Alj
	 ZSwGgWAg3zZEOEyfabiniFRsimpsgOyuhdLTBq7s/n62yTbS7X6WDvlxvqj35fLTjnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uwGovxnvnSl5o0aqU6ymLPP0AIQoKqm8+3wQObNyYjo=;
	b=x5YSdkiRJSaLfl4wrm+/AoC3hAtip033F6Zooa+dFAezqV73QDBzM0InnfgWs1oT8vIy
	 5bUOTC9dGKl3eLQu9OA2PrucY8PSQUkR0DwWc8HUWyVigxbCJwS2TL/zH5tZQi5SXSGA5
	 sPRPszuf74VQfFW5WEa1XoWRPxtAeJNqnt9YpzBGyO6trt2K4QpTye3agyONQToR5xr9F
	 DLAMyJ+R9L9OMEO6R0W9gtmbai7wmiwxqqQtWniVrA2hhhn3ic6Hqg/jrkYqoQk8gqSX6
	 JHtaU9nVcSWKEUo9ruy5jEIbOYMYTM2sdfbfiaLSMiVfRp9yXVjzr1z3q735/AijXwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0FQ56G9;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654B4606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0FQ56G9
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso8274229a12.3
        for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 08:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649333; x=1799254133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwGovxnvnSl5o0aqU6ymLPP0AIQoKqm8+3wQObNyYjo=;
        b=K0FQ56G9WVMA/U69+vTj8PFhcRSPwiyOe4MeTNxfxGblxX1gl6H2/mZOWYpXK0HdVA
         PRudcDTQtvvg/ZYr6zdgqqu2BQcZvN15bHxKfIHfmAIEwXK8tdmz64cTLyam999mr5zk
         IPLT56xT8UYAJYdF5+lm8YtKltcnXI362mVeswAAGd1bMnjbmlIsG1wKLc2Dhovs3fm2
         JFfaWkXDCGhXCQPjLrEr9lX+Q3X7PYQQOFo/uYFpHDSYf1CHiS57whOys6ZUQrfE4hbY
         aEk26JRxUUsQQgYrnoCB3PkZyLHscRNLbtj524MmU0Wrc75qGXHVqcvgcllUQlcQePqA
         yrRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649333; x=1799254133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwGovxnvnSl5o0aqU6ymLPP0AIQoKqm8+3wQObNyYjo=;
        b=mzddeITkx/xDgxJCIFB1h+ix+UrcEto/TG5xY70oQGZJdeNEWHjX0xFbvLr4NfeWkz
         +wfkdfTAKfz2WJXNSd7u98MIBBBw1CkcZXJMK/Ux3wS3ITw3ZXOVcVmaeNpcIPrkY/n6
         OZQGxtGPQqjkPMRpAlasoRZKBCdSp5NvkAKMGk1zbm6EwUJdtQkl2/USpcfE5cPCdA3O
         u0nuE0gMDJt/By+uMQ8tobfZ41Tu1WLtwuCBWQeJf5sI5bINsObGdvK79zPU0bvjf5aJ
         4ta4wiSOtYJuXMPLSbm0sBWcdNykk8mHRW0fS5+ZuFcTiTlZpH1oIk4jixy0GAbOgsao
         F3ig==
X-Forwarded-Encrypted: i=1; AL+hErEqFclxngVydkzzmapGD4eqJNdXLHu7nuKXB5If7q9F2zDQ0rVoZtA5VN05DhVqX/fnqEELOPh2MD6pBOsFweU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEslZ9pFuyqh/6DhY6ic9VGcYHceNiqKOsO2Qs2yL7mGcbwfAKy
	NgZL51flnONTSZTgE/6gqnvmHY9tzuCYzM0zvm9vWB62y0EZw9SiQbEE
X-Gm-Gg: AZFdTZdx1WXSqosWe/9Lq1YntzkGmY8nI7STkIDayN4/YW8u/HgBUkrhXXQ8Z0yDhBO
	dH/pcYF7+VAET08VSwqlf2SLQP/osHgUXosaq8Lr4APTJoRgzfTvDVc2GLCiWqVKQ5Sr7PwYL3+
	jmBe2lNquoHzhxY0kgXxi1uVTLoh7BLfrgClgEOa21cfFC5rZlaR3rybK6kNrUeYDnDOrn0uf5b
	PG3IaRKg7QZKTjDZnYGcEfEsX3dPJ0KNJMTD+O3kdn3nnwtGMDvfYVCK+3geuqZboQ0GGDvn32O
	2xK3yKRDgOfse1bSYlc9EmkzbvaWkDHpp0t6fAP+veolWXc0TG7mmHQK0DoeMExZ5/fzDXt9/Pc
	JseplRYPUf+NUPxucHqYqzyjMnoiygVwxfP5PnanFhannJrvSMyqQO6xaEFoB62HCcKdLnw+s1S
	/+SeUc1e9jW6FQTic4SNtLJdqqqAVpsltTLwfqHTxXlsuLwsHMc7pdr7U12zS3jIzd2HGFfdTW3
	uUgTg5jBDRI9nU30O+rKPIUzhlZwP3+0kxETb8kANg6BoYO1obvV0ID6rxs8cQOuVrYlYj9H1XH
	23Jbv6km7SSxFezbYFSoN+Lg/7wPZbWUfb2aX+miazRjWA==
X-Received: by 2002:a05:6402:4597:b0:6d1:1ad6:3640 with SMTP id 4fb4d7f45d1cf-6d2ff20bcdemr12982634a12.11.1798649332514;
        Wed, 30 Dec 2026 08:48:52 -0800 (PST)
Received: from Csonic ([2a02:8108:8721:1300:46f7:9fff:fe45:1ba1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm9557570a12.29.2026.12.30.08.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:48:51 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: John Morkel <john@morkel.me>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v4] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Wed, 30 Dec 2026 17:48:48 +0100
Message-ID: <20261230164849.118304-1-1904cruz@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230132353.41091-1-john@morkel.me>
References: <20261228230337.983633-1-pablo@netfilter.org> <20261229105811.4420-1-1904cruz@gmail.com> <20261230132353.41091-1-john@morkel.me>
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

Hi John,

thank you for testing this with airoha_eth and with the commands OpenWrt
uses. Most of my tests needed added delays to hit these cases, so it helps
a lot to see them without.

I have now also run it on real hardware, a BPI-R4 Pro (MT7988, mtk_eth_soc)
with a 7.3.10 kernel. 12 UDP flows went from eth1 to a WLAN device, about
24000 packets/s in total. I deleted the table under this load, with these
two devices unbound first. Rounds in which rules were left in the PPE:

  v4                      3 of 25
  v4 + diff               4 of 25
  v4 + diff + 2/2         0 of 25

Only nf_flow_table.ko was changed between the runs. The kernel has other
local patches. One of them pauses the PPE for about 100 us to remove a
rule, which makes the race easier to hit.

> The port may differ from his rebase.

I send my rebase of 2/2 as a reply to this mail, so that we all look at the
same code. It goes on top of v4 and the diff from my last mail.

> After deletion, seven of eight conntrack entries showed [HW_OFFLOAD] in
> all three runs with v4.

I had only looked at this with act_ct. Good to know that it happens with
nf_tables as well.

The tests and this mail were done with an AI assistant (Claude).

Thanks,
Manu
