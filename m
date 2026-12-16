Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421730;
	b=JESsBXYdUxAmB7kamXn2ljuv47DXqIRVdkbaFLthFgCZC/tnrLTmFxkz31WpZrq28tju
	 0ZIVXz5tznnNkEIYLkiJ8x7xbsphbVtOKKMpZEcxSGyZJFbmQmZREGY65PPntOejhY6CT
	 93uTUo/J4yBZtobbO/oBqeXVYoZX3hecK4ZEcXQSex+dzerCR8I+TppFLaRZtZ0PnwCbl
	 qXJUPCeoGCyDsj1eaOL9rU6oZUrSk1ij9+WvQ/Pt170Y7VyTJb5R+pZwiz8C5Gu2Qphs3
	 yTVE7fJfixH8E1MGvOwivFx/u9UP3eLjBoFiMmh1d+xKtydgy1YU/q67Qbn7ssYTHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421730;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=2x9c19FWGZFqm+yALQetsE92Iy3UCmYtHD4HELcCFJw=;
	b=jnlW2vw+IlCbipPEB6W5h7iceqAIs5P4xxCC/sa90mdzb4qGXNy9ixlvqKYXC+KTlvd4
	 5yL9m9vJJqg4a1gec3bT9IlkMMMcMWguWhvNwHNv99AmI7evUwnTUNzVgVWlywooIo3AD
	 nK+lDPKKGzFyqTLtRkd4pZ8lsRmYZMxbbHzRPOtYIorfi9u0luHrTI2nyIeuRVHojyfBP
	 xEG5Bhpru2MfokZ01UP8ZYifMdjs3Hz74gIujNcCig+coDA+jS1rPAKTToTyTNbyiPXHy
	 MxAs2i1aOm3FM1Ct94/QGImpnlbx7U9GrIfWNmM1zEnBt9R9IROiE9rMDTZKAxIbniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=CTwi0fP3;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E028D606A324
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E028D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=CTwi0fP3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421723;
	bh=2x9c19FWGZFqm+yALQetsE92Iy3UCmYtHD4HELcCFJw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=CTwi0fP3FqOq2JdVFIhGMi2HVx39xdTrEgLk2BOIBpyndcIln8NsgS753Dc1jsB7F
	 i/smLpSfSwNsPSP97iWw8nN8scZEKKViXNVchBtPGkTe6nlEAd4eheHUWnzik1vUJj
	 gywZuWv0lsTv0FS936lxcZlFBFl/j8FBc8aD6r+F1dOKSkmiTlL3KvxBAcKCxndeG6
	 SjpYbAtsHzuh8wTKLf7vtNvCG3bijj542E/i5tt8PKNYJSU2c5nB+WnY56RfoO8A3i
	 rZ8Ii98S6oJPPAHHVbOAhelcPYzuiOKp8rX6WpUk8j6Jl6TnuJJGaAtFE5CwgLjsGd
	 0eN7L19ZKG8Ew==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id E9A106005E
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:42 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 2/2] MAINTAINERS: Retire as IPVS maintainer
Date: Wed, 16 Dec 2026 12:48:27 +0100
Message-ID: <20261216114830.3256632-4-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216114830.3256632-1-pablo@netfilter.org>
References: <20261216114830.3256632-1-pablo@netfilter.org>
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

From: Simon Horman <horms@kernel.org>

In practice it has been some time since I've been actively working on IPVS.
And likewise, IPVS is maintained in nf/nf-next rather than ipvs/ipvs-next
for some time now. So this is somewhat overdue.

- Remove myself as IPVS maintainer
- Romeve ipvs and ipvs-net tree

As verge.net.au has, unfortunately, expired with little prospect of
recovery, also:

- Add mailmap entry for horms@verge.net.au

Signed-off-by: Simon Horman <horms@kernel.org>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 .mailmap    | 1 +
 MAINTAINERS | 3 ---
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd..aaeed11e57e9 100644
--- a/.mailmap
+++ b/.mailmap
@@ -910,6 +910,7 @@ Simona Vetter <simona.vetter@ffwll.ch> <daniel.vetter@ffwll.ch>
 Simona Vetter <simona.vetter@ffwll.ch> <daniel.vetter@intel.com>
 Simona Vetter <simona.vetter@ffwll.ch> <daniel@ffwll.ch>
 Simona Vetter <simona.vetter@ffwll.ch> <daniel@biene.ffwll.ch>
+Simon Horman <horms@kernel.org> <horms@verge.net.au>
 Simon Horman <horms@kernel.org> <simon.horman@corigine.com>
 Simon Horman <horms@kernel.org> <simon.horman@netronome.com>
 Simon Kelley <simon@thekelleys.org.uk>
diff --git a/MAINTAINERS b/MAINTAINERS
index e5b343638106..02f21eedaf3f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14104,13 +14104,10 @@ W:	http://www.adaptec.com/
 F:	drivers/scsi/ips*
 
 IPVS
-M:	Simon Horman <horms@verge.net.au>
 M:	Julian Anastasov <ja@ssi.bg>
 L:	netdev@vger.kernel.org
 L:	lvs-devel@vger.kernel.org
 S:	Maintained
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/horms/ipvs-next.git
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/horms/ipvs.git
 F:	Documentation/networking/ipvs-sysctl.rst
 F:	include/net/ip_vs.h
 F:	include/uapi/linux/ip_vs.h
-- 
2.47.3

