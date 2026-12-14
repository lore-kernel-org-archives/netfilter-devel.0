Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270388;
	b=OxS1p2zBtVaNCukvmn+To4ylMZibAyyuYSoH52QMOicDROImQ9rpeAmL37KITYEGxdUq
	 VCZLGnCK1fk8/CAqCZ4BPS8CNpySMogxj6PTNMfurZSPD2/Nakb6rRwU66QcV9Q0akVPq
	 0C6WW3bQTZ7SQ3ZjpuNAA7vaaI3Qr1E9FU9OEUdMEeWWhTSxzz6zsfPrJWEah2X4gKjZi
	 Y2N8w/BMMxESgK3NFQe/fpgbw0PsPfHXv46aDliM7711Uo4rsm7NMwIGKKmd0YjtTvHpi
	 Ps/7rThqk62EuEtC0BHqEu8ab3OsI6XNaHud3gnZ7MiVtYHT3oG79caVR7627V4wChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270388;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rsDX8XmxexRJ5mEGeQ4CMhDPwC+qgnzl1HsZa8V+w7w=;
	b=FVj7iTY64JKUPWFCTyBXiar90A9VvCNAseu3StVRVDM5UfGFcW75NiZcsn/6YjedNG5v
	 +aqQ5WS+lKKjEhpd2r5F0Y/dp02vJeSYkxPaQ2sdroRopKnh8Xh3NOUnmTNBH3QP7v8r7
	 cvwYjoND7pFivHu68UtdSBJcxWbL/b3aXUYugyjZl1oMpRyReadQcuqD1aTAuLC8vmLeB
	 siuIXsMySFtoAaBaJhMHFQUz5b4tDqgHsWI+cgGMpUbd3s1+5aDRjsYIT6niNOpOK9B6i
	 Uxelnywnt6cbOH45kyuykzrvROHclDQZx2WGfN1aprmypcNhxbiUKEhiCUMk3A2/Igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89344606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89344606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id BACCD6028B; Mon, 14 Dec 2026 18:46:25 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 06/15] owner: fix type mismatch
Date: Mon, 14 Dec 2026 18:45:44 +0100
Message-ID: <20261214174553.4796-7-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214174553.4796-1-fw@strlen.de>
References: <20261214174553.4796-1-fw@strlen.de>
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

LLM finding:
inode is 'unsigned long', don't truncate to uint32_t.

Fixes: 6d085b22a8b5 ("table: support for the table owner flag")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/owner.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/owner.c b/src/owner.c
index 65eaad3e46d3..3cb16287cb5a 100644
--- a/src/owner.c
+++ b/src/owner.c
@@ -157,8 +157,8 @@ char *get_progname(uint32_t portid)
 			break;
 
 		if (ret == 3 && portid_check == portid && prot == NETLINK_NETFILTER) {
+			static unsigned long last_inode;
 			static uint32_t last_portid;
-			static uint32_t last_inode;
 			static char *last_program;
 			char *prog;
 
-- 
2.56.1

