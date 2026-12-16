Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421726;
	b=JRBzLtBS+Md1LpDYC58fUSo2xSs3fF3zSGfwhDtKWc8i6h+DAPo3QqxHHap2xpwDGzVZ
	 Hv6oPnGEYaAub2VeTGeXsdgQVDQp5fow4PqmwuRFqMgAoeLyiDL7ox8mPQ8su6PDei3gP
	 UE/JSDRxy+RneKR2EqnetX0QidWhWwCdrGfLv7gy/vnjTyxLDJzGbaZ/C2UTZZTzCydMp
	 e5O3l6yXYLsQuTOoQ9qKMMdjU8DRfGZMz3RFS4s8ZgV0pXmqHzXeUk06ap9QSicYNz3V+
	 EUx3TKDZLoro6pzQsl/Yu9I5T0SIKffXlvJxBQhyn+ZMUe+DeK7IQ83M0Cql7uu7rrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421726;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=hah8oT1LiEpe91cxM+k1aM3FygF8MXdghJ8aN26ZWts=;
	b=bRrk309lMlMVR0GnCVEcBChwg1g3fQGrxhVDtQOJ9IcWmJ08kaTZcOte6HfSSK7a5LFt
	 RpUbiPcYbjN1rwhckFPDXwTRNaQJoIksiFJ/WKBV5h4jToiZbd0xj0kp46ZC3tRCCf4Xy
	 UvzQCNf7WjYTnMqQSvv+iqB1yMi9KSk+Qj18gDfKf2+pIhYFc7dKmodwI3PCvP5NxFXD6
	 kd+id4rBigzfRVvMWm6yMjhpr+gWy0XleObp7+NsG4pQs0NrNmmQfA9XJqWmPKgQPAohg
	 1RxUmJvsA0anZ/sRVBCLcsax1Msadc4lbwibiOG0PdjcTMtWV4HJsCdw81McKh/2qeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="afqIc/Zt";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F038F606A31D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F038F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=afqIc/Zt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421717;
	bh=hah8oT1LiEpe91cxM+k1aM3FygF8MXdghJ8aN26ZWts=;
	h=From:To:Subject:Date:From;
	b=afqIc/ZtjsRN408U9zGuXSeCiXQHBnVPZXV5DvMPFNGMcryvNBhkZlDeD/eIfRs54
	 iP0rvKzMFLmZGkScJ433s6H6sKdyhgO2RHjjqSyeyK78g1QpCji8ER/TqG3lwcKKHw
	 C2AwzQKbyRX3QKZchHREA6yK6eKq99fZBTLMyBEeRV1KN5TvxbzPS3KikqISmP6zME
	 E4CgESOseA72NreYxMN4l7nux5mOhGgMF9WcI909ka8mrR+0CEj7siFECepNLCqvGC
	 uD2+ob4sH67uyjx9dXNd0il9M3IfItyQUW7EPqyUNquLR7+3+tHNBeJCjVIJ5Ij9yn
	 1XI1Uf6UB/KkQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 770B960074
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:37 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 0/2] Netfilter fixes for net
Date: Wed, 16 Dec 2026 12:48:24 +0100
Message-ID: <20261216114830.3256632-1-pablo@netfilter.org>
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

The following patchset contains Netfilter fixes for net:

1) Reassemble fragments only when the fragment header precedes the
   legacy AH header. This is similar to commit 568af6de058c (netfilter:
   nf_tables: set pktinfo->thoff at AH header if found") which also
   stops at the AH header to handle it as a transport header.
   Patch from Ryosuke Iwahashi.

2) Retire Simon Horman as an IPVS maintainer. Julian Anastasov is
   planning to set up ipvs trees so more regular pull requests can be
   delivered.

Please, pull these changes from:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf.git nf-26-12-16

Thanks.

----------------------------------------------------------------

The following changes since commit eb71efcafb3c9422025a4c79fcb55afabd859e15:

  net/mlx5e: Hold netdev instance lock for XDP features on profile change (2026-12-15 10:03:23 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf.git nf-26-12-16

for you to fetch changes up to a5d57f75d08c0e98b212077f4bfae40f70fd240e:

  MAINTAINERS: Retire as IPVS maintainer (2026-12-16 01:22:29 +0100)

----------------------------------------------------------------
netfilter pull request 26-12-16

----------------------------------------------------------------
Ryosuke Iwahashi (1):
      netfilter: ipv6: stop the conntrack fragment search at AH

Simon Horman (1):
      MAINTAINERS: Retire as IPVS maintainer

 .mailmap                                |  1 +
 MAINTAINERS                             |  3 ---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 15 +++++----------
 3 files changed, 6 insertions(+), 13 deletions(-)
