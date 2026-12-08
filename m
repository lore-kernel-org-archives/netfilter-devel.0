Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762887;
	b=hHQIYCTGRSaFZBd2MK4ymxHrgXRZ0yNvEQD1AeSHwgROMVX14RQrUGfOnSh8YHD0Yil0
	 r8awgwHer9zlSh6bjseLPvI9ODixLbiZ+Kwswrdk+YJm4sRHcJFvHEjJd7S7iBhut9Q+S
	 fR/ZfYHwVOm6bo3X/P+uahJGRMRj0e7zfUHlgjye4xtN+Y3I6Hg7s4DwKOHQJOfQY6Ycq
	 rlEWgfUUNy7zUnWZKcleBsKu7jJdGWxPmMV4Xkt/Wir2l7BGKjryV3F2zOsc/pe8q7QdS
	 7VhuW+bBz0aR5Ms0WMQ5DgAZNsS3Q27VQlbsTnFbu4G3ATwkqZ5uvu04GhnunfmarWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762887;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=MBeBVgxCvILtfYNlWJ/Sc6qztPJ2IZL2O98PQohTinI=;
	b=G6p0dUod3z8FT/OS+EcmwGYPKrmJjq5K1Mj2SzDK+u2EavaCrK+ZkA1MUyVfYlQgUs42
	 /CtrArw96wC4Qpo+A+8AWPSVE2v2JRo7OT6/2ScaYOwZCstSG88naWFsW/29RfuLrMeor
	 Lx33mH7Wk2QR0q3KoOph5dndILd6jcHkTDXxIdwmn58mqqYXjcInTNi9WW43NAH0urvcl
	 +gMT8/lpZkbbpeL4a7oWuYwNDyE04Z01DEAN99+gckxzzH6bGW8cfiLD1XKcn9UmORT2f
	 Ga60Z4mM7jo5cumYd3178Mdt/jqqAKb68onAdL4OkGlrdz3K39JSWX3dLR6VaOyaPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HZXZTQY2;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB12B606A31D;
	Tue,  8 Dec 2026 20:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB12B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HZXZTQY2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796762884;
	bh=MBeBVgxCvILtfYNlWJ/Sc6qztPJ2IZL2O98PQohTinI=;
	h=From:To:Cc:Subject:Date:From;
	b=HZXZTQY2k6NhNHJtVwo24D6x2ibEBD4U/VfFAvjTKNAnqWpye55459rBPNaJZZ5qT
	 FPlZ3z1vY2u3qSBkkZoxGhunr5Zo/qzRqVWxmOhnJhaOO5VZv6Q22XUJDdbI3QIobr
	 9xKrFs9BIIGKlVKJG5BWdllIcgV/vQuL5+RWSqUn9voYHkjvGOVMgSErNfE4LWw+uA
	 dGf0+IKCMEyTxA79vJjWRwOUOPDazh/bGSSVB41ogmG76R3Mt19dSZ9ClQn7GrInEX
	 r9C5orndftia21KVcV1nep5W5RGnHol/gCZ62GTLQpqZw6xTRUq7Em2qz21cVP8SlB
	 urWyY7h4pH1Sg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id A692E6005A;
	Tue,  8 Dec 2026 21:48:03 +0100 (CET)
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
Subject: [PATCH net 0/3] Netfilter fixes for net
Date: Tue,  8 Dec 2026 21:47:56 +0100
Message-ID: <20261208204759.2493808-1-pablo@netfilter.org>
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

The following patchset contains Netfilter fixes for net, one patch for
nfnetlink_queue and two patches for IPv6 defrag for conntrack:

1) Drain nfnetlink_queue cleanup work on netns exit otherwise UaF is
   possible. From Junyoung Jang.

2) Implement IPv6 extension header limits, ie. IP6_MAX_EXT_HDRS_CNT,
   in IPv6 conntrack defrag, this prevents packets with long chains
   of IPv6 extensions leading to CPU exhaustion.

3) Do not set transport header to the fragment header when collecting
   IPv6 fragments from the conntrack defrag infrastructure. Otherwise,
   local stack misidentifies the transport layer when extension headers
   precede it. Skip any transport header update during fragment
   processing and adjust it reassembly.

Please, pull these changes from:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf.git nf-26-12-08

Thanks.

----------------------------------------------------------------

The following changes since commit 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2:

  net/mlx5: Fix RoCE steering use-after-free on eswitch mode change (2026-12-05 23:46:52 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf.git nf-26-12-08

for you to fetch changes up to e048a66805d89abb1694a6cdb3353a0ec2322792:

  netfilter: nf_conntrack_reasm: do not set transport header to fragment header (2026-12-08 21:32:56 +0100)

----------------------------------------------------------------
netfilter pull request 26-12-08

----------------------------------------------------------------
Junyoung Jang (1):
      netfilter: nfnetlink_queue: drain cleanup work on netns exit

Pablo Neira Ayuso (2):
      netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
      netfilter: nf_conntrack_reasm: do not set transport header to fragment header

 net/ipv6/netfilter/nf_conntrack_reasm.c | 28 +++++++++++++++++-----------
 net/netfilter/nfnetlink_queue.c         |  8 ++++++++
 2 files changed, 25 insertions(+), 11 deletions(-)
