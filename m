Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692550;
	b=enPJDmcoriT24jL03OX7Z/ZxooRWWkaKMelol2IL5RFk6l+aE0jbbzNi0K5UoBcb8Dcm
	 9OZV57HRm/iVsFFR3mq7XDjWnzwgMxbfHQipvcFmFEArsYoTIG//GhgqO9pcv5XsF2vv7
	 mj7h1d/OR0uNbAaSSFofRlLgZWL/MY+eOcZ+7uqJgGKdITO2bfnmMMIo5xwLWS5wP3LDs
	 uJDUGaU2kcZ/wEb2GdJZ6l920DwjwRMhiGn73/PgXEa2Y+W4K98vZjQ2YunztGouB5vX+
	 di+2yVYxRAeaKGq+BA+0OdfNzBRBQg91cpZpFtXFvjUa748xGmSvSM46qR93z48ZxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692550;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=JA5191OqD8G3LZZJZlCExMFnRlX0HC6mAel8hf1xJTk=;
	b=LKAO8FeDSrEIeLowpYqsUlgKSJqX+IcQUiI0R/uA1yNASvd/mOYYoQtiH4MuU1amnYxq
	 6mphYeLFv3Qke5n+BgeevFgfYLLm4sLf5d3ScNAZWiomYfqEq4bgiZFbKjnRCSqmv14uD
	 jdOX2blPLQSHlYA/D0a5RpLEysUIZ2BdYibVTovLgc4C2Gl3VsiHS9muSMv4soNufwzms
	 cs3J3ZdhEvPnEVL2eIC6DfEwIu4m1AoU0kX2IfhURGVu4JnqkmLRPccpfy1fUCaWcFQ6V
	 RzVh7ZFL0s7TA66bjOpoo9aG07JcRqjqJtd6ag7JzWDS5jfsdgg8ynt/VYdNn+EgbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="EIT5yh/2";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC9B606A31D;
	Tue,  8 Dec 2026 01:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=EIT5yh/2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796692547;
	bh=JA5191OqD8G3LZZJZlCExMFnRlX0HC6mAel8hf1xJTk=;
	h=From:To:Cc:Subject:Date:From;
	b=EIT5yh/2xZyf6aJW+XKfGCc8yaMK3d3js6b+JXi7Iw5G2peHyDhm2AaaJLBU2N9vM
	 wIChxbxRxpeaUfPCy2y++fULmHMFYXFi8t7FyYLkh2NuTQBfom5K7BPv+RMe6+P83s
	 O5OpZFXjWN1yCi3AY/u5HTEFf15R1ozfJWOESB9t6zodhz86P4duREu6+iH3AVe6tq
	 aEU2+1YoI8eg6EdxnhUUmjthYCuh7sr9sq2ybNvwIn5fsRRbC4erLEetDzpF126pNo
	 l7uWABcdlYJjuQEYEFdkczVK4CjLQZnm3nfKimiFegTgAMLTpJzZSf8HHDash38wpR
	 tKotodTvS7dWA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 72C6660188;
	Tue,  8 Dec 2026 02:15:46 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 0/5] Netfilter updates for net-next
Date: Tue,  8 Dec 2026 02:15:35 +0100
Message-ID: <20261208011540.2179355-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

The following batch contains Netfilter updates for net-next:

This series migrates the ipset hash types to the rhashtable, including a
new rhashtable helper function to flush and destroy the hashtable.

This is a rework that aims at fixing the existing resize races in the
ipset hash type, which have triggered a myriad of LLM patches addressing
the symptoms but not the core issue.

This large so we prefer net-next for this rework.

Series from Florian Westphal, plus one patch for rhashtable to add a
flush and destroy helper function by Herbert Xu; including assistance
by Jozsef Kadlecsik.

Please, pull these changes from:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git nf-next-26-12-08

Thanks.

----------------------------------------------------------------

The following changes since commit d61ae230f2f0abf745283676f206950e8e545bf8:

  netdevsim: fix the inverted queue count check in flow control (2026-12-07 15:18:02 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf-next.git nf-next-26-12-08

for you to fetch changes up to b199db0c11f1bb8d7a2a077fb0633301abcc6f13:

  netfilter: ipset: re-add forceadd support (2026-12-08 01:38:27 +0100)

----------------------------------------------------------------
netfilter pull request 26-12-08

----------------------------------------------------------------
Florian Westphal (4):
      netfilter: ipset: add rhashtable boilerplate stubs
      netfilter: ipset: replace internal hash table with rhashtable
      netfilter: ipset: re-add IP_SET_HASH_WITH_MULTI support
      netfilter: ipset: re-add forceadd support

Herbert Xu (1):
      rhashtable: Add rhashtable_flush_and_free helper

 include/linux/rhashtable.h                   |   40 +-
 lib/rhashtable.c                             |  186 ++-
 net/netfilter/ipset/ip_set_hash_gen.h        | 2210 +++++++++++++++-----------
 net/netfilter/ipset/ip_set_hash_ip.c         |    6 +-
 net/netfilter/ipset/ip_set_hash_ipmac.c      |    6 +-
 net/netfilter/ipset/ip_set_hash_ipmark.c     |    6 +-
 net/netfilter/ipset/ip_set_hash_ipport.c     |    6 +-
 net/netfilter/ipset/ip_set_hash_ipportip.c   |    6 +-
 net/netfilter/ipset/ip_set_hash_ipportnet.c  |    6 +-
 net/netfilter/ipset/ip_set_hash_mac.c        |    3 +-
 net/netfilter/ipset/ip_set_hash_net.c        |    6 +-
 net/netfilter/ipset/ip_set_hash_netiface.c   |   73 +-
 net/netfilter/ipset/ip_set_hash_netnet.c     |    6 +-
 net/netfilter/ipset/ip_set_hash_netport.c    |    6 +-
 net/netfilter/ipset/ip_set_hash_netportnet.c |    6 +-
 15 files changed, 1502 insertions(+), 1070 deletions(-)
