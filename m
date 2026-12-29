Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506026;
	b=hP7vk/Vge21NpLtigYfDrcFIUStAs7oz9uKvnIRTXHTsC9G87MSUg//eUWvkTrtPyM01
	 dYci9nn7FaMU7KJu5T2xLf8iZdxS8LD+679NO8lddTDW1a/ROX1Xsa3JeOtDsyl3dFol1
	 +dPGiMTIk1uMa8lOyWi2r4hxqM4gel718hloV0a75zPBVQqu0uVTD7Iqle811OLKMwxHL
	 wPeVcaSb72A0iP7peTHx3VHXarrbI9x+R1ryQnZHqNVhJx53hHRmDFfRmRTSRAoTJwNjY
	 YZNtpjcC+5Odtn6O9Qbm1d55H4yMcQqY8cIskEeLobHtyd15m+qhqIrmC/MyHGuf9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506026;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DdnaBinoHaoV6eAYc3vky9FYXiCyiRF0vOz9x/N/0V0=;
	b=ku5FjPg8CSQH0ouKqIf2Cxm7eTrp21kFTzXXb4KbpTfOPfgmzfEgcQHd+5dDbpS1rxhq
	 NVAz75qBZcJ/VubqRW8Isynzbv12QR8Ml4uep0kDCX76/7B6G8zTQuksvRJWs0IHM1dUV
	 0Vh4keNMrw0qMT1dZYq+pb78iYuiau2AhCxwSiRH212YAiUuvNXyTM7BJxQxSU+AndQKl
	 pyw/N9R/Ix5RZ6OEPaMVJWIta/5t6I4HTq53CpioINlHLsWwzpviWUrrH/POFNxmAOJPU
	 6w7l326+cpbQ9m9vZDD2kI8i/ar/mpyshyiw0WxDfnUHeLI1tXW559P/6QEsQReGDqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=okhsunrog.dev;
	spf=pass smtp.mailfrom=okhsunrog.dev;
	dkim=pass header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=sJyTk0Uv;
	arc=none smtp.remote-ip=51.250.60.160
Received: from forward100d.mail.yandex.net (forward100d.mail.yandex.net [51.250.60.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB56C606A330;
	Tue, 29 Dec 2026 01:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB56C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=sJyTk0Uv
Received: from mail-nwsmtp-smtp-production-main-55 (mail-nwsmtp-smtp-production-main-55.yp-c.yandex.net)
	by forward100d.mail.yandex.net (postfix) with ESMTPS id C0F8AC00F0;
	Tue, 29 Dec 2026 04:00:17 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-55 with ESMTPSA id E0aNXujYjiE0-3SDIj9bW;
	Tue, 29 Dec 2026 04:00:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=okhsunrog.dev;
	s=mail; t=1798506017;
	bh=DdnaBinoHaoV6eAYc3vky9FYXiCyiRF0vOz9x/N/0V0=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=sJyTk0UvYxUR9IKREbLVywIkNtQr7PRQ/C9vNEWUuQRof4nr+hMIHqw0aBsdO9Jbt
	 Bk8PoXWwjRkrLO4OMUVBDV1gPi3NuFcoQDh3xrRVoKik+gPilRF0mY4FvQUaF4ARBB
	 TPxbJsm/CMZXUx9CwKbnZWtjUoX78he6ejXksulk=
Authentication-Results: mail-nwsmtp-smtp-production-main-55; dkim=pass header.i=@okhsunrog.dev
From: Danila Gornushko <me@okhsunrog.dev>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danila Gornushko <me@okhsunrog.dev>
Subject: [PATCH nf 0/2] netfilter: ipv4: preserve the socket UID on reroute
Date: Tue, 29 Dec 2026 04:00:12 +0300
Message-ID: <20261229010014.897129-1-me@okhsunrog.dev>
X-Mailer: git-send-email 2.56.1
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

Hi,

I noticed that an Android app excluded from a VPN could still send
IPv4 packets into the tunnel after an OUTPUT rule changed the packet
mark. Tracing showed that ip_route_me_harder() received a socket with
the app's UID, but the subsequent route lookup used UID 0.

This also reproduces without Android or a VPN. With a separate route
for UID 0, changing the mark alone moves a non-root socket's packets
onto that route even though no routing rule matches the mark.

Patch 1 initializes flowi4_uid with sock_net_uid(net, sk), as IPv6
already does. Patch 2 adds an nftables regression test that also checks
that a root socket still takes the UID 0 route.

I tested x86_64 kernels in QEMU with an Alpine 3.22 initramfs: the
reproducer and selftest fail before patch 1 and pass after it.

I used OpenAI Codex to help trace the failure, develop the reproducer,
fix and selftest, and draft the submission.

Thanks,
Danila

Danila Gornushko (2):
  netfilter: ipv4: preserve socket UID in ip_route_me_harder()
  selftests: netfilter: add IPv4 route UID selftest

 net/ipv4/netfilter.c                          |  1 +
 .../testing/selftests/net/netfilter/Makefile  |  1 +
 .../selftests/net/netfilter/nft_route_uid.sh  | 92 +++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_route_uid.sh

-- 
2.56.1
