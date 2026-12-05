Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505824;
	b=Kh6V6kBk0NFFePPQ6lAMhwBXtavsvrP4R3GJag4SEaZpgL96mLhZvIS1id7QzRnkSOYK
	 kJZ6khwCAOHmfjqaEgPCc8ckJ2ze9qKk9pG8oYVuV8EwwTdVxpnCv/3HCqc+0rp17RSy8
	 Hl05/iFtqH7gruLJxeVRjYnrai+LggGZ0uiojTY3x4znmwMvulTj81kBTUT2p0D8E+uzO
	 G8Tlvd+kn2CCgq3IdzfYojHrqB9cPjZzWBJs9IxjfJr6LqfU6yjTSjw/6QfwBjva90YsO
	 rhtrk8JM22KcdJ4yT7fUM8mXrcvhaJpwuR0L/L5k6OMcVgI9rJY5G2auNdk2L4/07Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
	b=bUd9THbPluhZXMQkwHdDLRV2ImrINuB/djqtefWSk/cH+vVggiWMBN4mEaTwANewZqqv
	 ZdwwMS0lN6s+7vhMm/c1utD1HaJFAXVWc8fWpV/sz4cepgoI3PJ+54dEB55AK6WVl20WZ
	 xNL6cncrNLZxkW6hNxQJ6+ZSAzG7MVhi/CO9d/UyXxbPz+n0Im5N6wdEDEvFbX5J+hzZ3
	 zqeUMO7XUkveiUIhGzK7gTC7JbDqw53AmY4xpYUOJGk2hwdqq48B/8rkw2NWZfiAUyhh2
	 qBlK03hI/+1k3q1GveuCbRDyVicomaMa/6D2C2nKxRrK7jaj9Q/YXJv1VzndvSBTpJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pICtYU9P;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B3F606A31F
	for <netfilter-devel@vger.kernel.org>; Sat,  5 Dec 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pICtYU9P
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c554097da5fso75080766b.0
        for <netfilter-devel@vger.kernel.org>; Sat, 05 Dec 2026 13:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505822; x=1797110622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
        b=pICtYU9PCw55Ks2uM/AXKRA1nwnL67jBQaOuj2Fx9UO/vFgBlrkaXOqJ1QDbsymd7D
         Q4ttNsaOxHcOR5E6yYaLjoA43W1FNd0deB73EmgPPcwB4TifJOfiWorK+6R511dV3EzZ
         QrQPnAYmwqYrxmPMXYdiFVZF53ldfW2fra/+vz4HMKhI8CcfoA2uouU04fZFzAJvRO2F
         va270hh8vvHZeHINaIJ2UQeUsm+lBwmrrTgRV5p4nQbYX7/ST4vfyaXUgeOK2YODNLMJ
         gLOdht3M2uSQZr2zXbXsyszBVnbnurSakkgCtFTJoEOJ0rpChADBGJAoFvhJZgHeyFju
         2MWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505822; x=1797110622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+aGH2zFVnKJUTudZjnPyToY+SCkkfmKI2x0HwrmS9/U=;
        b=dr6+VhT9Zk5oCc9nCmNOZ3b/fYQ4eGnLKiUaJJjzEOCgV13T42MNKu+VKjdk+GWlm4
         K6+Vh9eYu72CoYRsCm1Us0ZuwLEJNM5DZF0wrQ3OMMfz5oSJtA1f7jhIoglbZAvpEdOD
         P0QOJ1LymMp9lBa5pJd07O+mbxLDJp3MKAS6/m2Af6GpLVfGOfcfwxG/omKZfmgUyvli
         wOcbAxypZUpwlLHEslLKIdoNvr7RnMDHGHxySrDHW5m81nMvgBY3j3GJmo9pdzCUPC+l
         CRqjrkrEs+uuvW8qHyW3ome469XsQIILu/gUGd35tjznvoNJId6iIhA0aYSRwvnhwAWq
         rj4g==
X-Gm-Message-State: APuU4Z9Rt2OHVR1Kq8Uc0zol6MKNKQosyE5w6zo6XWh3/OgrmkQMMC5f
	sAawG1SWAZosqSeqoUHLoZgQ50tuyUjXIxCOSiUEYgZSHLvOcg0nkyz2te2IF9yoiQDCsnUZiMW
	mHDU1vd69
X-Gm-Gg: AZFdTZcgxer8nFVxQLjPvwec6GKvClMtCPoc2hbJjelyRURHvPTKWxKxGbv9vLEwuiN
	IjFcn5k2xPZJbodJvX1SCVlpoEaLH3xj4GXoqdRh7imKrN6Gh9zeYplCeqPAW9wsbSrnC7J/2lD
	IjQcYssOxeZz2GsIaSGjw8f8thXOhigZ+cG8932bEza+m7KJFG8wv6NS4+lIC9z+YpjCMq+vEUa
	Zk/O3gEAM9CJulgcWsngLRXbA+h7typLFCn2B88WJs2PrBUQyATq37MSprATxJDg7MsQycakLRL
	sV1jRbY3972kdGY0AGjdbrzYBUxfKBCdPO07dDAJTwDizz/cKv/B0ycLwtq0Wj7M4zaHyymtub0
	HqVFJj3BNdhB6yc0crpEfji+F2YQ3bdVFEASnuJD5NL8Fu9PLWOV7WxSse23ywYE/mbr4xm8VDW
	Rzg/uNLAi6cgMm92S1IzrHi2/1+EprGBgz2K2HFHQVAb8kCIFijhIndlaqFS9CDyLU4xUz+FSX6
	4jz+i17rW/TsWy0Y9MqH1naBzFCzMC+fWPGHl00mJoPKd6EiG3bL9uUOgPtMwQM06Jnvo9wY3wy
	bfatOSlbDsFYn0GkbMZ3ze7Xi6eYcPGipW5fq6pARWc3cPmOu1Y76PZP0TYZXPIi1xUny+WTt6V
	4MyefOQuCD+K9KvDm9zmdtd7aWkdNTzbzcDiz01D5J/P2YRiNpzG6IgCNQxDorv/iJVA1eVuaYi
	+ACz9T+KQMlyb0h6mKsl904pGqMv9cAytbHBihk79tHSAN5HBAA+nDm3Ff7KzDmIuHYadW+C6lj
	+7kvnLs1x5JCKSCeuTWWrkgd5mAAz4xFP4/PkJUSbHbRCfNHsUYmlP/L4lwoBvX1wm+3cc/gLeW
	Fz8DHHzKuRwj
X-Received: by 2002:a17:907:60c9:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c5261b3a0c1mr396077366b.3.1796505822423;
        Sat, 05 Dec 2026 13:23:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm286057766b.3.2026.12.05.13.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:23:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	nbd@nbd.name,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	shuah@kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf 0/2] netfilter: flowtable: untagged pvid of a bridge port
Date: Sat,  5 Dec 2026 22:23:40 +0100
Message-ID: <20261205212340.26336-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205211954.22155-1-julius@bairaktaris.de>
References: <20261205211954.22155-1-julius@bairaktaris.de>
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

On Sat, Dec 05, 2026 at 10:19:52PM +0100, Julius Bairaktaris wrote:
> OpenWrt reported it on a realtek switch (Link in 1/2).

Pablo, Florian,

A note on timing: I know nf-roam and nf-ifb are still under review. I
sent this one now because OpenWrt users hit the bug today. On the
reporter's switch the routed throughput rises 1.5 to 3.5 times once the
flowtable matches:

https://github.com/openwrt/openwrt/issues/27001

If you prefer to take one series at a time, I am fine with this one
going first.
