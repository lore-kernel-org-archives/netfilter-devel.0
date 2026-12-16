Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386045;
	b=y8Cy2a7mC8uJSM0ly9c2zLXjYIBaqiFUkLPz0CwYqnIsj4YOImbm3Ei0bv4BJd6ayYd9
	 QXHCFSxs/v70sT/bDvTgCbzYrv4M8vqgipSoVlcfP1IaFaity7ej7iwlypqhrqGieIUyG
	 EP1gmZhppM5UWq5SFyRQaUJugPlQnmtvgtx+JFr40IaVHETSZb8ziHjd68s+q7wKOI2S3
	 ZRL5bci8uDK8PSZ/iybq5VjXDLN/3YOIX7hcKF/lJ+22CFat0wasP5nu6BrN3apqA+o7p
	 xij9CEWOvroPWnGU0ztEDxIpFzPnAvmB1wyMKF26qMSX5/nYEgTu9h3H1gWb8t2hnnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386045;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=hah8oT1LiEpe91cxM+k1aM3FygF8MXdghJ8aN26ZWts=;
	b=KLRoshhEgWTfTTv545DqDsUz7r4um4ABj2yl2ARJ05kIY4QzibyylVGeTuMx4PS5VzYS
	 KDBEQHa0/7rxyDTjaZwJQgtJYjEBkITiLUf20kSUAErYzzr6Wx2qTaeawave8zOt3DUNb
	 4Xh5y1eory6tw6P9g86RtDrnfEZBz0Uw4QgGztuYNJM4UOEbIjorTEWMAsCB8oKQImSDE
	 kYF0HNi1M6hH0tFvE8wPX8fGCnaobaj6m3Ty2HO3OCFKJkS8fWGuER5+ZpgULFcCZsUSs
	 027N7Df/EFnof0TMIhAv2QOIBlx/0YOkTdDMu7fosXONgG3UWafshHgOd/lFszrcfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=hIBR0Xzc;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5F8606A326;
	Wed, 16 Dec 2026 01:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5F8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=hIBR0Xzc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797386042;
	bh=hah8oT1LiEpe91cxM+k1aM3FygF8MXdghJ8aN26ZWts=;
	h=From:To:Cc:Subject:Date:From;
	b=hIBR0XzcyNjfhNbzNxl+tOnsGl8oqD93U0Af7mYDBR5Ej97SyAHMbeTBd7QlcLW3J
	 5NI5sQl20Sg4/YjSlnaEzzP3zSGps6Zj4dfm11NyscUJnDNWu1foP8jzlVONijTpq1
	 UrTh4uH4iXC2kFaKPM2m+vegD1xR4KpdZ2dlhH0D10OrtFeFb0uA9+V4U/xAMKaThW
	 rfOwFXvTt+ZXQyDWoP0bNGP6R6McDBoI5pw8Bjdi8UOqesGUVVGNSk3n12EJ8Uwlw7
	 Qdkqn1+kv89fMSFm8Z6HiGcjtuuvGZOvtd5LeLaas5v7udtBPPhbKlDBWoHr0iLa7u
	 b/SwZPgdknxoQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 73A226005D;
	Wed, 16 Dec 2026 02:54:01 +0100 (CET)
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
Subject: [PATCH net 0/2] Netfilter fixes for net
Date: Wed, 16 Dec 2026 02:53:53 +0100
Message-ID: <20261216015355.3183366-1-pablo@netfilter.org>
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
