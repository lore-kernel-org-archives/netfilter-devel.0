Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386048;
	b=jf5LwnLzKiVv4TOZXpnhzB4aLXGRQWV6H3XQcXnakZ/OwhIo1MUZLfOHUKJnS95BO9Dj
	 kumKh2BZBEtZjaF6MHMgPYszzz5KMXSi2dAeyBe3L/Y8G2TE3bqI3cHnR3YrIFNTq7yBk
	 GZQEoCNywgXgyr8XBX9nBtk5N7BJRZsz19EFOcnaAOquHEuMqCkFkNRlR/I/udvpjVwTa
	 pfSSlsrKMVZUXnL1c7RKv9rwlSu1ZT5ngnPC9IYqPH5OcZoXHeyM4nomM9VgxJSlhyD8/
	 y+jhVFMSjcOdQh+H3brdb9BlW3xESeu0t84a7NyQ8XRl+p9Wx7g/UEmL0iDGSqzxZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=2x9c19FWGZFqm+yALQetsE92Iy3UCmYtHD4HELcCFJw=;
	b=leOnDp6JyQREwb/ZkklqVIQY2Q5NotIhFisKzo6JVHw3VEWloJjVJh5+G5rcJ7QA+3Tr
	 Zyc8JB1s25sWyhfwvyZ2xc/j0IxO4/DOSEqOLaZk3wTIXvd55A9rKcmoAJZH5QJvsYsjE
	 Rln+W5clabhdCMbg1q+owX3ZUdHAFSCo0KReAOZL7AAhvJ9keFkEC3uoNi4gOxymyfKXo
	 gRY+ZDor0l8znwD3LBfgn+kFfay5n9frXR8dJOBaA+RJpmrUudNWL/U1kkff5xP/uxT4U
	 RklIcaNSKwGbTlBx8/BZflTt2E8meUoyYAEXPmFuHUJPq1jJqDwRVKkLr5ei+auHpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=QbOvo1Sf;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4C4606A326;
	Wed, 16 Dec 2026 01:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4C4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=QbOvo1Sf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797386045;
	bh=2x9c19FWGZFqm+yALQetsE92Iy3UCmYtHD4HELcCFJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QbOvo1SfXN3LX4JcHRTNpG1wrmWCoV0JybFJus+HjGULlVqzp2hmtoTh4KeJ3pXir
	 nWaUI1ouRzjXQVtqgiPvjy07QQE3V6LFfPZjW1F634NKEJg+YM/Lv9RAWLgHZig0D+
	 vDt7bhdxCvJbIOiPglixIf9bbtc7Iyhf0qcnhdSa3qK+hvgxvYD4RxgEy025QNr8HS
	 PXEEwhlujSq5OhYIex1+C1DSl/JiUmGcFp/67qzyh8aroPB0GWLOyGSeWLRsdPivcA
	 r7FLl0P8oJ6HNJiQlRYOR5XfcbWIG1wHyAbYmiclYkiGG/8yNQOpS3OojqcLEDpjTc
	 DnFPVDS+uRusg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 517BE6009C;
	Wed, 16 Dec 2026 02:54:05 +0100 (CET)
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
Subject: [PATCH net 2/2] MAINTAINERS: Retire as IPVS maintainer
Date: Wed, 16 Dec 2026 02:53:55 +0100
Message-ID: <20261216015355.3183366-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216015355.3183366-1-pablo@netfilter.org>
References: <20261216015355.3183366-1-pablo@netfilter.org>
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

