Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015409;
	b=Tlc0xsFscRdadAZArmodg4WpjSFmUS6wioJ2SfplR04s45CGESiiyrTkJG+eUAZxJ+1N
	 42/vfLc43KZSFjMINjarXrHP5X0hR1iBUsgf0O1wdMdvTxWNPv/OtrxQJ6Xp0cB1581Zh
	 CUxupATDrXG0ngEXim+Fy8juqCXoYJnWryy16ZWjXcIu81RQe7ICTfsKI4Aw5Mz5/3NQy
	 PynqXJqHcunWAYxP5MPeShBoSFLP6IptoEkZ6fHNwolqWkMKa/zDL8SgH+4qnb5pE15Tg
	 2P5t09V+DTKRqjFQKTeSjaxFiIWmsn62ceeCVYURPIOOkENOZatFUl6Wfuv/taQC5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S5OVzA00kmaK/3MIHmPNtOLTKqFw2WqLl483D6Oa40I=;
	b=SUX7c/fxw1fwusaP4PcwyHiqbsxjIkN898baJJm1hOxPpfI2Obo4Ds0I2pbLPtZrs9sR
	 mEkJ36g3jV8aSHk7u81XtDAjrRVMeeW8vyKyowPx+Eewo2Xv8V3eCs7o5rWkfFaaisF+j
	 BQNzIW0qy60O/6I4wu5sG7KA4OPkUYdXyKkVCFgdbDEmWwFVBnlbdMkNsEDVbYVqXgucv
	 X8MLYlX2vauHXy7Uuz60g5U7pERgjOrVbaDbBX0nZBBGJZcCkCGM7GkhFB52IaUFfJCo8
	 d0L99sVbrt4+0zy4ACJlKlMmKDfYXG2tmsoaCLsWMhJJQf0ETtm5Ou+Lw0hKoFz1xCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb0HiCZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF28E606A680;
	Fri, 11 Dec 2026 18:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb0HiCZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B4D1F01572;
	Fri, 11 Dec 2026 18:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015409;
	bh=S5OVzA00kmaK/3MIHmPNtOLTKqFw2WqLl483D6Oa40I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bb0HiCZVqTyWfGyTfrFRjuv+fL0RtkIb/rfJYDhIbL+zs5YsCzIPQXq2nv0jFsUiy
	 DVx0CzIRLq+2gCsBg5dassSJIgzCudeywYnCgDJdkm4fZyNlC+AXRkdN9N8DzYM0IZ
	 pKcmfVE7gWbYSC5zu+yBiLN1U42SfZzN+6VHEvXcSi2HgxiDwY9+C1UJmi/4/vt6UK
	 fiSMWZnq5plHdX8n3huTk+eClcjjVRE6nynj0lr2xB0J3UwWRwI0Wg4h5SFAczdzVR
	 i9yv+/tare7kv5infwXrYZogG7clOS7FrFS68CSoS7hyMI8XEKUgJXCcj50Wvt4+Nk
	 gDOhW5Nhwaw5Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alice Mikityanska <alice@isovalent.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Roopa Prabhu <roopa@nvidia.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Jozsef Kadlecsik <kadlec@netfilter.org>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y 0/5] Five networking security fixes for 6.12.y
Date: Fri, 11 Dec 2026 13:56:21 -0500
Message-ID: <2026-12-11-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-net-612-v1-0-e8e468317c58@certik.com>
References: <20261211-net-612-v1-0-e8e468317c58@certik.com>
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

> Five fixes that 6.18.y already has, all clean cherry-picks.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
