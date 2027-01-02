Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909061;
	b=rxkpqgMzuvUJ17FR4yIWCar60TC3WQS0Mzr+TGrSkPnrPJc/VW86gNm4Qu76ACZUweoP
	 G/KL+G6WnS3hPElzqbh8tCrMtc59CnRN0kng1/HpYEtvwM/v/suNWeeyEBjvhPlsfxOXv
	 BG9TElsKYr6F4bdf0moUQ4C2MVqPtR14sGt7q2Ub4i1Mg4K2/HXbH7IUAfdDE1gOtoIcE
	 vs1zC82NBeEgTeKXWBAlt2e91+C5SkcWRHYsunI4WpQpOJXIo4bm+KkroSyuHh/iNEual
	 DH40WbzrS9PCOAIGn+CEdoy5bsfsEOUbKz37wGlgUX7DC1MxsYe3rQCVvTaV48ovZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qn/nrouKnt0gBNbSZYyqlkXRPQvxg+9mzafu1ATXkzY=;
	b=EOfxs11DNgIY8LdKDp4ixZx5ULSNzffG6XmM0A3e24S0/2+zcFpCWO+SbDjy8nQIwOYA
	 8kL/2Wy0avwb5FkAGKHGc3AmhxavEeVAzP0Z7wPMlGHsXzU2507HYw+W8Nd7wtpGSAsNV
	 clqHANzJKt/bcTs1tMTDdA0mY+nQa6lePAt69V3VBniYSb9+Ixu8HHAagi3Cky6GJAwfc
	 wd3ZKvXHNKj+Qyk3lGuPDzWJjCQXJV6UDxBV2HhHgUZrxm+bI6BidEjfLXy0URPbbkLmi
	 TTkzkJmX0cMptKTiX6SosQdnSCkDoiTHTf5eg0cV9Qg53G1DF8ab4gbhR21kDX0tLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLg+d63D;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39189606A685
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 16:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39189606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLg+d63D
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so20799895e9.0
        for <netfilter-devel@vger.kernel.org>; Sat, 02 Jan 2027 08:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798909059; x=1799513859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qn/nrouKnt0gBNbSZYyqlkXRPQvxg+9mzafu1ATXkzY=;
        b=QLg+d63DRGykbn807IHIOZD3iZvLVDVdciw4hbfo9Rtd+zyIjknw/9GxTSyKXl5gSe
         7zpAg/95CeyBYadTCge3aSf8+iwR6hm0PPOBoqYHZZjynuJPBqrBzJ21feX6MYO60BfW
         iXGFUoa1OCbGzYVQmyTUX+A9Mm23cweozohxsS8L8SHVAYNFfjt150UdmlqFTPDLhU9c
         0rgs1w/+oyI7mSg7/SMqi+kda3tbp85iur9kIsgR4ZdLUqgPLdxYpiCM74aY6cxhYp8v
         uj3mIN26GfCzihTDIkaMgS+bblp6D9eJeOzRBErkovyPto9n4i8o0aPVNz6fJfEgMOcg
         hrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798909059; x=1799513859;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qn/nrouKnt0gBNbSZYyqlkXRPQvxg+9mzafu1ATXkzY=;
        b=GjoKEVBONLMH2O1DY3HX3DTnqypC7RAYzebCjUvpwyzHOsE4DbSm9YkmHv9qw/MEQy
         kY97r+VkuSiwGwfU5nYm/7mwbi5MlMHy9VRQ4LsD0giNA8jo8V7LxV5uV0A196lNHuLZ
         O7mhZ3f4nmtESOkjolA9Re3+rOHiMYbMdbq5652imL0MxZyaHGiJKTFRKKRMBJGYIlJZ
         yGSWv67X+1wKa6LZDxevctVQrA+uZNjR+uqmOFhLejCPxvGXYMG0iTdtL7O7izyQ+RyP
         cUUgNJCuVKQVNGotCA+QwzEzUUjAM5tNt0EcS1+3pyLjV02n6odZc3yrAh1cKR1UyDoz
         GcnA==
X-Forwarded-Encrypted: i=1; AL+hErEeyLrek2ekzMNEflwQR5Md01Ln0nmh77/7J6Otf9XJQnQ36zdWjK8W6oigMp73WFy78PizUtz35Mde4DQ2qL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHifX7mPaQc7WObf7NH3uyfyoaF2JgU6f9F6UHlMs212FoS1/yW
	iYph12wtqb3NhkTRZz883YyHdH8S57Y1czmFF4WodQj16bOOJnBgE0GS
X-Gm-Gg: AZFdTZdZbyDKiXNoA8ncdSiAFyUx4gNzdSiBNvCa5IfKcbmtEZ4uxgVZ3CUnGYZFv9Y
	1efPUdUTQFuVjYE56pcyOAzC/Qcor/6+A4Zad7MJ6kdgXYCeDoHkw08fgHuVG3ySG0uk7XcrLDo
	mYCaPILLeIxT/jHfRJvtqj27BVLLFqKOXFWpCqhnyk0mIjWt6UY+/pgREWCqrfeU/W+JXbrGYX2
	SKXCLeP42NBkXo7wczqW7Ho/IZy+qGo64IMKXO4gyEKxHl2/HcsUcgxw6TxZZkpasWSpg6QM2QA
	W1DphRMj3pSYbln516Yv9bIdLVwfZb6R+45EvJLW6V8xu7bRypoRTULBpy86gourP06ZIolmuw4
	TiYYruP/3cxbolORY7MNN2eyghtpeomRMQDygZvLy7SHY32owD12aspTd2oZU6pLvP4F4t7CJ9E
	rejf87kgZLjRwb4LUDbSxoOzth+FvNd4pksn04PE+DXp6kSl0qlK8ATHZr+eIQARtxjYsgJCL1n
	kY1vkBA+GNzCNMssy8YxLc0bUVSr6ehmdw9OmTs4Bk3uyfNFYr47nIJFUdysw9hEcax63+MdjU/
	3RBq+v2zsFpJL+odilb+Bp6W/KVrw+hBUH+3bXLuWo7DZBEqmU5Xb1OgnaavRfqln9VhO+akLYO
	2f58L7Sma6LS6IP2a7oiuQqfz/3lX8+xAhiuPbh5Busn6Q6F5EDhUVCHg1OyrNiX4nzpoeNCPj4
	Tar9Tgvccx6/4BXn7cTeIst79aT+OIntMmieb1TfQDmX/2JUKiO+BSUZrtEFzySjoiumuOknjbS
	/He27UejN8=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr259564355e9.3.1798909059379;
        Sat, 02 Jan 2027 08:57:39 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm81670296f8f.42.2027.01.02.08.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:57:38 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>,
	Manuel Garcia <1904cruz@gmail.com>,
	John Morkel <john@morkel.me>,
	netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v4] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Sat,  2 Jan 2027 16:57:38 +0000
Message-ID: <20270102165738.1919679-1-dormancygrace@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228230337.983633-1-pablo@netfilter.org>
References: <20261228230337.983633-1-pablo@netfilter.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi Pablo,

I tested v4 on a Zbtlink Z8102AX (MT7981, mtk_eth_soc) with net
a3aa9c4fb370. v4 and some debug counters in the driver were the only
changes, with no added delays. PROVE_LOCKING was on, which may make the
race easier to hit.

The flowtable had three devices. 12 UDP connections (24 flows, 24000
packets/s in total) ran between two of them. I deleted the flowtable
under this load, with the idle third device unbound last. With new
connections in every round, the driver was left with more entries than
before in at least 10 of 25 rounds. 72 entries remained at the end.

This matches what Manuel and John reported. Lockdep had no complaints
about netfilter or the flow offload code.

I posted a driver fix for the same bug to net before I had seen your
patch [1]. It removes what is left when the block callback is released.
With v4 and that series, and with that series alone, no entries were
left in the same test.

The driver fix does not help when one device is taken out and the
flowtable stays. With v4 and the series, flows that use the removed
device were bound in hardware again in 7 of 12 cases. I have not traced
this, but it looks like the case that Manuel's "offload flows only
between bound devices" is about.

The tests and this mail were done with the help of Claude.

Thanks,
Gleb

[1] https://lore.kernel.org/netdev/20270102-mtk-ppe-flow-fixes-v2-1-f1dba0cd65bf@gmail.com/
