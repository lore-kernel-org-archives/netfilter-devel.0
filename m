Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720100;
	b=hIBTLimkcmEqPhWdxcWn1ZNAZCU9xmZFUkzrRmU3eQrWWjPZkNvJOqK/Tzlo6DdUOGUj
	 PUVzD/4deAxjgPetw6Q8nHIBj/xzFS8oBcrTr9maOBu2F0SARaTh/dfjhaZBS0+P4EKoh
	 Fzw9SmnalgELRTgri5G4K4+qEupGVmo23GqFzf0nltAIy9wZ1jvxLRz+e/eHmm1OC1upi
	 mH28wzCveEMvqnVfy/k20/aJ5vWIK50aZ1dpRg8thv5yUGF4QgQtbuThHi53Sb4JRJw/9
	 TfXe68emI5dq7FHGC6c1JWhCQcL5Fx44efoMzpvad+asgMZ7eT876L345D6QPpDFpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720100;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hqzLiXo1tf9UkYFHhAh08X2OoU8rAbnrN/AsVeOUW3I=;
	b=u5+V9a93qJ4VNlM9XcqAsOIZb+2x48fgSFqaXTM9Q6/2uDkVKnyezpZipSXC9yMF85nl
	 I4q4bwF8k8MLBQi+iWeJuNKpRxJEE1SbXprajmgWRsoDCrs53rI3dbajekhGejiT/DBiq
	 +bHOb7VkqR2nii2/UWI1rP3InGoK26t6FgVrH4WoPJ2ScTO6GSK8AIvZEYvDfFZ+FbIXS
	 N340QmTKE4AJOVwhAkiDi4eVsi/HH8GQY2A3a5x2aprQipDPKDyaQceOh4J8W1XJv0Vm+
	 IP4PqzcFNHWDBSwk31oxD0BxMt8tMxgmUESpyC5rL0+fdaTMlQ1ogZYZ96yLfrNy6BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=aP26mE5O;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70161606A31F;
	Thu, 31 Dec 2026 12:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70161606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=aP26mE5O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=hqzLiXo1tf9UkYFHhAh08X2OoU8rAbnrN/AsVeOUW3I=; b=aP26mE5OFi/9
	KKfXzfrg1zpy4536uQZYC2A/sBI9c08Us+J7V2WQw0+uSJ617PBIsBVn9dx6P6z3QOEHJ7HZ/gsQt
	bn8Qh3Z/TAkYt03ZDQATHNXHliX5hJCe813+/XrO1ij1LXyeZP0YWTQ/6m3wuUICxaOHM+MHPv/R9
	L0BSiJMd0SKr8nEJjm570an973V1k1+DQk6CBqy6LNOvVDZ41IXDgTCvWLw94jUxTAStb0dWvz88D
	zPwzX3qwAF42Q1eOgpNindZGiw+uft/Qjcce7r7eVhIOWy5uFAKmJRmmcy6x3FYl8Wdpy4efTH7Ia
	D0/I7ZHwmFNcrPz+xcGyBg==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xjFFk-00BWY6-1G;
	Thu, 31 Dec 2026 13:27:53 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	Fabian Frederick <fabf@skynet.be>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf] selftests: netfilter: nft_meta.sh: count December 31 into the year
Date: Thu, 31 Dec 2026 14:27:04 +0200
Message-ID: <20261231122709.978513-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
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

nft_meta.sh fails on every December 31:

  FAIL: icurrentyearcounter, want "packets 2", got

The year rules end at "$currentyear-12-31", which nft takes as midnight
at the start of that day, so the last day of the year is outside both
ranges. End them at 23:59:59 instead. Happy new year!

Fixes: 48d072c4e8cd ("selftests: netfilter: add time counter check")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/net/netfilter/nft_meta.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/netfilter/nft_meta.sh b/tools/testing/selftests/net/netfilter/nft_meta.sh
index 71505b6cb252..8ffe2af9eb8d 100755
--- a/tools/testing/selftests/net/netfilter/nft_meta.sh
+++ b/tools/testing/selftests/net/netfilter/nft_meta.sh
@@ -59,8 +59,8 @@ table inet filter {
 		meta l4proto icmp counter name "il4protocounter"
 		meta mark 42 counter name "imarkcounter"
 		meta cpu 0 counter name "icpu0counter"
-		meta time "$lastyear-01-01" - "$lastyear-12-31" counter name ilastyearcounter
-		meta time "$currentyear-01-01" - "$currentyear-12-31" counter name icurrentyearcounter
+		meta time "$lastyear-01-01" - "$lastyear-12-31 23:59:59" counter name ilastyearcounter
+		meta time "$currentyear-01-01" - "$currentyear-12-31 23:59:59" counter name icurrentyearcounter
 	}
 
 	chain output {
-- 
2.98.0

