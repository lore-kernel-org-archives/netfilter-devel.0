Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849991;
	b=FHOIN24IE2lnAbcNY5Pp4UOxgaiJE7cRMGxxeWP1c54CiC0YUkV7M5GvTbUkNgyrSnOf
	 /zdw3WKpdod6NdQItPGp0/iEz/Xt53Cgyjfo4feqQQecmIutqMdA3lEQBSzyWOwP5rVaq
	 9cegS3RwopBoUZ0dycaBKn8NuLn2Df4Hi6zgYpx0C/BdE3jlzdFm82b7ROkGWfytVbmdE
	 GqT6btVrnHhEyxkA3GAnaGdlQ/yuXVmXnZpxWgF6af74k5DOqboXLk2dz+8wMvdLH1gV4
	 nEgW8qg8jn5sX/omMbEsx67WXF2acJKpcstjX48rSDaS84ykN2HapLpUPtzZg5E8a/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849991;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1gau6ZoXOLNDoNLMFLo8l5rIobyiQU67Bh9zTt3rNyM=;
	b=E5MArXErzWdkVqbnbXWhRIcclOOizQ5tWingkAA7G4JWy4qWOiHRoKChqnNCN1UktJQj
	 12Eu8gNcmpVPmmH9cVT2TsfNAEjGvYkC5MuBBi/Jrw7InEg1E7e2MDIkrjV52DxMNK37r
	 t/hf+peBS7+v3V4EU48XjejMkwN91+nUvX4s+UuBOjnIkZ3z8mgnS+wRiUMGcv/UVISeZ
	 TCtXGA/fAUnUsTso0NnRxe/ZVtUF3ykkAGSZHQtiMW0KmFPQDa1a1aRdFAYyb3K/ikmFp
	 rSUK5EH/1pafnXxWZRmpE41yHk5XaS+KZ325bxqbXvDYdeessjPXzK3jzlU7iw2ZgOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=okhsunrog.dev;
	spf=pass smtp.mailfrom=okhsunrog.dev;
	dkim=pass header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=JYOmb+CQ;
	arc=none smtp.remote-ip=51.250.124.101
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net [51.250.124.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B6C606A31F;
	Sat,  2 Jan 2027 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=JYOmb+CQ
Received: from mail-nwsmtp-smtp-production-main-68 (mail-nwsmtp-smtp-production-main-68.yp-c.yandex.net)
	by forward105a.mail.yandex.net (postfix) with ESMTPS id 7E7FC147E57;
	Sat, 02 Jan 2027 03:33:00 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-68 with ESMTPSA id wWAhU5TR8W20-aEu3mbSB;
	Sat, 02 Jan 2027 03:32:59 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=okhsunrog.dev;
	s=mail; t=1798849979;
	bh=1gau6ZoXOLNDoNLMFLo8l5rIobyiQU67Bh9zTt3rNyM=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=JYOmb+CQoYDVGefCUyKBCeP/tTMhO6VY2A/kjH2w0p17o+PfkC+LdLTggSe24HaRf
	 ptce1FYaa4vEXj4+jCrBbZIbzJNfuGFJW28NZfwCIbdfP5CgUvuKX1B70tIJT8l+Yc
	 6BClX0XVC1yUdJ6RjME3v+a+VtdTJeTzQ9ecdKns=
Authentication-Results: mail-nwsmtp-smtp-production-main-68; dkim=pass header.i=@okhsunrog.dev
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
Subject: [PATCH nf-next v2 0/2] netfilter: ipv4: preserve the socket UID on reroute
Date: Sat,  2 Jan 2027 03:32:55 +0300
Message-ID: <20270102003257.1267715-1-me@okhsunrog.dev>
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

Changes in v2:
- rebase onto nf-next
- selftest: skip when required tools or kernel features are unavailable
- selftest: enable CONFIG_IP_ADVANCED_ROUTER and CONFIG_IP_MULTIPLE_TABLES
  in the selftest config fragment
- selftest: verify setpriv can switch to UID 1000 and pass --no-new-privs
- selftest: drop ping -4 for GNU inetutils compatibility

Thanks,
Danila

Danila Gornushko (2):
  netfilter: ipv4: preserve socket UID in ip_route_me_harder()
  selftests: netfilter: add IPv4 route UID selftest

 net/ipv4/netfilter.c                          |   1 +
 .../testing/selftests/net/netfilter/Makefile  |   1 +
 tools/testing/selftests/net/netfilter/config  |   2 +
 .../selftests/net/netfilter/nft_route_uid.sh  | 126 ++++++++++++++++++
 4 files changed, 130 insertions(+)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_route_uid.sh

-- 
2.56.1
