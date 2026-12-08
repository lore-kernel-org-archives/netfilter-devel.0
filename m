Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726273;
	b=gY1+F0SqkDw+iOYkuw8R6V1vLScHpf4oOEXWxFvxGnTOJK/BT9AttZgP/L3g8IbgE4mH
	 vc9schA/Jp0VjlHak5b2zld4RR+m1NCv2QyALnw1QqsOfwdhKZQD23fTXJxOiQQRHwhtb
	 eU8MJzUe0VIxysD/Qd1S3Htk8AlDr+UAMF1vkAQVubuqw7PKlPZco9MjWckzqRij2wHHI
	 UUBBmxuHwtZZM/ma2mvs5t6nGWJJ3BlxHIyR1AOo22XlDeQlRIOaVKmAlBDTrnCJznoPK
	 uk4ln5XDXlIHzAzoCcfduC3XPkGQdl9NYwwAfJOF49ts323PG+WHs9USwoVFEzaRJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726273;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRC2Y41eV50YwpdBlpNyXaRobONUeAiB5NoOWbTPUGk=;
	b=vkD7JZMUmMDHDZsXajCTgC5Ycxoq6kAE2rFiZjQLlCy1PMSCZZRg+UvxqfTqgafJJV7b
	 g0Vl3zIl2QNTV92CRd6GDuTu528/MGrkUmkXt4t0KO0nK2NXOhSvWtChkL3y49zGXSWzW
	 yNveOckSzLLC2M5BO+YWT9J/VYrTzJORErd8+exY7wgiWmq4gC06WY3Or0E89hbUO68Zj
	 wpDdkfoZWOMTc8mKKRSsICUZHXDFbsCTB+A20CAiG7pt8YbaSjsXWcfPdBZae3Run65M2
	 jeBPES5J1ZYvZYFwh3Ta35OHK/4MGAn+0fHS+xq/XETSgYc9A/+QL80lDcSc8g2eQ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7B4606A31D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 034FA60322; Tue, 08 Dec 2026 11:37:44 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 0/2] netfilter: nf_tables: validate hook for ct
Date: Tue,  8 Dec 2026 11:37:29 +0100
Message-ID: <20261208103731.15259-1-fw@strlen.de>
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

Decided to split this from the 'ct helper hardening' series to reduce
its size.  This change is not new, previosly this was just a single
patch in that series.  I did split it so that the 'first' patch can
carry a dedicated Fixes tag.

1) Account for chain priority in the nf_tables validation cache by tracking
min/max validated priorities. Skip re-validation only when the calling
base chain's priority falls within that range, fixing bypassed
priority-dependent checks (e.g., NF_IP_PRI_RAW).

2) Add a validate callback for nft_ct zone set, restricting it to
PREROUTING/OUTPUT hooks with priority before conntrack, non-NAT chains,
and supported families. Reject unsupported hook/family combinations
(netdev, inet ingress, bridge OUTPUT) to prevent silently ineffective
rules.

Florian Westphal (2):
  netfilter: nf_tables: take chain priority into account for validation
    cache
  netfilter: nft_ct: validate hook and priority for ct zone set

 include/net/netfilter/nf_tables.h |  4 +++
 net/netfilter/nf_tables_api.c     | 51 ++++++++++++++++++++++++++++---
 net/netfilter/nft_ct.c            | 42 +++++++++++++++++++++++++
 3 files changed, 93 insertions(+), 4 deletions(-)

-- 
2.56.1


