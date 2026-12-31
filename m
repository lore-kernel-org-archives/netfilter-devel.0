Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683314;
	b=ikPTkwGWifyWPn+Yces0+tXrE3pS5UMJuaDXZ5d9x/ROGnNFiv47WiGD5Gggrtms3vNC
	 JmXOWHibwmK5gTQLV9xya7lvR+t2g+C6WHkbFVop3HuvyJ007TSdvVfUa87EqgjAqKcfo
	 gO1cyReOUtVH5wRBvKMl0UIWek0FXObiTzvcVJCqkUL/bke/qVfVP1QFly3kxGL5Ow5l1
	 N4Tr38+5n2ER8IBxsdwCRVjN8dElF7s7YtLrr5AoHkkFUoug5v+BPG3N6eCtkk9CJjuSB
	 ER+MPJMcIY712qZyBmktHrlM/YmnCfhugUiLPEaoFH5IsMhENV3kblnbNr09ABkAUcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683314;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OgNvxYxaHLSQZNhFqq0WfkjdotlFykOdDig2fcYG5ug=;
	b=zHdZ7C4m77yXwSDm3RuEWQAeUoVxP5xdYVKRmtBGiD24rCqQa8iwdnwapz8P8LM1HS33
	 SMKB+A7uqn3uzFV+P6fv+VHqtKW1u4mX6qbEn2P8UYnGKggRdzsAXwurnCOlRmlmRJNYr
	 Mbv1xsM7GVNnFp/lIJTYhBdDK2PrTgUNH/N+lWHvS5aEbfhPBZHMKEOUtjt9C3LcLNEga
	 9WtwzvRcpuGAE1/YvP+zzbRs/Fx+zq3jefUUARqHYoDqHuCIDj7CYWgHKmDJRlikhPXyp
	 5bj6UD3qi/0mPtkQNler4NHnqhBocG40YscDgSxhMde7LZ58pMX7P5sJ9DMSDivKamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fvh9Z3q4;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AE1606A686
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 02:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AE1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fvh9Z3q4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Og
	NvxYxaHLSQZNhFqq0WfkjdotlFykOdDig2fcYG5ug=; b=fvh9Z3q4w2eQA89zrw
	a9nJEzW82/shVJDtyFLRRNCf09ISOR6lzl49xYiBfBHaFSvznzQrwfrvLC1W0p8v
	ltxSKW91S6zYJc46y7UiUoy6S0mTGeH5Sn6mhTMySGy/1oOCBQhc1jYD9mJ/kdXQ
	NoPPm+MLANAD/KtBYibTbS9XM=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD34X6EujVrjh7vOw--.60927S2;
	Thu, 31 Dec 2026 10:14:28 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org
Subject: [PATCH net] netfilter: xt_recent: widen maximum hit-count counters
Date: Thu, 31 Dec 2026 02:14:28 +0000
Message-Id: <20261231021428.1002264-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PygvCgD34X6EujVrjh7vOw--.60927S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryrCw47JFW7tw1kWrW8Xrb_yoW8Aw1Dpa
	1Ut34rtw1UJ3W7Jws2k3WxWFWrCFs3KFnxWFyDA3sYy3sxZrZ8Ka13KFWjqa4UZ390qa1a
	vF40ga4UAay5Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UJ-BiUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QT3Bms1uoRteQAA3w

The maximum accepted hit count is 65535, which gives each recent entry a
65536-slot timestamp ring. The 16-bit index wraps when the last slot is
written, while nstamps cannot represent 65536. A check then scans only
65535 slots and can miss a fresh timestamp at the omitted slot, allowing a
packet through a rule whose configured hit count has been reached.

Use 32-bit index and timestamp-count fields so both can represent the full
ring capacity.

Code inspection found the wrap in the maximum-hitcount path. A QEMU test
aged out an initial recent entry, sent 65535 loopback packets, then sent
two probes through a rule set to hitcount 65535. The baseline accepted
both; the patched kernel dropped both. The test used ordinary iptables
traffic; the kernel was not modified. No xt_recent-specific selftest
covers this path.

Fixes: f4ebd03496f6 ("netfilter: xt_recent: Lift restrictions on max hitcount value")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: In QEMU on IPv4 loopback, a `--hitcount 65535` rule accepted two
probe packets on the baseline (DROP 0, ACCEPT 2) and dropped both after the
patch (DROP 2, ACCEPT 0). A 32768-hit control dropped one packet on both
kernels.

Reproduction material: https://gist.github.com/shaos26/fa27bf26742b4fac0bdc45621711c08c

 net/netfilter/xt_recent.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/xt_recent.c b/net/netfilter/xt_recent.c
index 2f5deac34d5b4..ea02932108d12 100644
--- a/net/netfilter/xt_recent.c
+++ b/net/netfilter/xt_recent.c
@@ -69,7 +69,7 @@ struct recent_entry {
 	union nf_inet_addr	addr;
 	u_int16_t		family;
 	u_int8_t		ttl;
-	u_int16_t		index;
-	u_int16_t		nstamps;
+	u32		index;
+	u32		nstamps;
 	unsigned long		stamps[];
 };
-- 
2.34.1

