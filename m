Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052691;
	b=u6f/cE79pWFeHL0WnRX7nUsVDbndMgcE6zsePu6G6Xs6Vc5IjnIG2PiVdLuMkfUOKEbT
	 PoR4+6T8km1Q9Unk8eMvsi8yMejQ+KEA7CwUfGYD5uHlkNXNTfcg4DNs48ApveEqgEsZv
	 n0efon/2vZtQid872NZu2ay2aS1yfBf+bB4nsv6oSwoS+u5ZC3eqqjCp3MZ/Y26g3snz0
	 XPFkVotsdFUoRiHvtybJztWEYFIYLQpQdDq5IYq0OtH3VXK1PH/6BJKC7sv7YpmEbg50X
	 Z+EFuSqXSDQXvBMTU30C7CauD0R0E9y1h+oKmPpbTwmKvc/G+B2826LF5LRW4uwHN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052691;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jioklBnDht3O/odB9HUnm4AEQmvNIjbapEW5vOrP8m8=;
	b=SNEbRQ3xrYyIRml+xqjGvGK3UszyyZNV/+9StcA5d/n992zJEPIUKTC++VVLbzTjdRDf
	 YwfcShX++qtF+k2ie0fy2CSU+NOZfc6P51zEBf3o9Czp/6pZtqdR1dqoymKgYR1EthSVF
	 d+LgKX2jyCHErwzowLuSuTPY7bmlZf0IfrwLkLnl/SrNsD8djiHkvupsBbycq5UNmQMc3
	 yLV9zSn8sfghcU8BN0wtDIv8Z7IGVFosMr1ATUwtsQY3vlVoswazw47aBRPp4OoH7DTIr
	 WjdWVgTHuLXI9x/LVTg4z3HZF55fCd+fKGDvFAM95DTjunjRLNREFzxKKj59eKay5Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760FF606A31C
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 15:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760FF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 7C36C60331; Mon, 30 Nov 2026 16:31:26 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH ipset] tests: hash:net,iface: add a physdev test
Date: Mon, 30 Nov 2026 16:31:19 +0100
Message-ID: <20261130153119.27550-1-fw@strlen.de>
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

False-positive AI review of rhashtable patch set:

 Does this early return change the matching semantics of hash:net,iface
 when only physdev differs?

 The old hash_netiface4_data_equal() evaluated (++*multi) after the ip and
 cidr compares but before the physdev compare.  An element with the same
 ip/cidr but a different physdev therefore set the stop flag, and
 mtype_test_cidrs() did not widen to a broader prefix.

physdev is part of hash key, so such a 'stop' would only fire with
very rare hash bucket collisions, it is not intended behavior.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 Passes on nf:main.

 tests/hash:net,iface.t | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tests/hash:net,iface.t b/tests/hash:net,iface.t
index 03fc70f12605..dee09f517b23 100644
--- a/tests/hash:net,iface.t
+++ b/tests/hash:net,iface.t
@@ -372,4 +372,18 @@
 0 ipset list test | grep -q -F '192.0.' || echo -n "Notice: expected at least one new 192. element"
 # Full set with forceadd: destroy set
 0 ipset destroy test
+# physdev match: create a set
+0 ipset create test hash:net,iface
+# physdev match: add /24 physdev element
+0 ipset add test 10.0.0.0/24,physdev:eth0
+# physdev match: add broader /16 non-physdev element
+0 ipset add test 10.0.0.0/16,eth0
+# physdev match: /24 gets widened to /16
+0 ipset test test 10.0.0.1,eth0
+# physdev match: the physdev lookup itself matches
+0 ipset test test 10.0.0.1,physdev:eth0
+# physdev match: address outside the /24 still matches the /16
+0 ipset test test 10.0.1.1,eth0
+# physdev match: destroy set
+0 ipset destroy test
 # eof
-- 
2.56.1

