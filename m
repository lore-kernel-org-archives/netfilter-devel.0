Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642295;
	b=WnJSHCHNkmusD56laRhz1q8ZMA0wieh9lILkSMGNLBkmg2K42zk8iYN/KSmbAlUp5Wfy
	 2HH1EZzhQyOq3iikcX66tW4WOMehCTDYDh4RJhZspsiMP74h0NjzavxyYKQTIAyLcnSzM
	 mV6AzelWkScJi87HkQ+qr7dv/B17Sz6yr6rFmJ3a907GVFAX/7nIFGZ8T/gVndC3jSffW
	 7XsDhYzD0FnFJD7CJm776ZRSE4EjElft2NxVZoZRNSQ4n+qhPTnSZCAd+Adkig+SFZ2KU
	 B6uwXal9gWAf0gkCq+zYMpKSJtwgIeAbmcCyfIfLq8WKVvAZMw3srHf8As4aea5/Hrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=P1ISGVdssUS2Zv2YLq9ze5uY6YhKUZmLoMmA58CdAn4=;
	b=NOVnbXrM6c8auVC5JvnUsHMHzPjVowSP9ORsLoy7GH6cJqz0H+7/c0J9A8bxnj8x51W2
	 z39T8G+qBPUH07HXk114vr6USxF1JT3+xDkbRNwwGvWBvN3Ped6cUapffKPUAuM3hdfYP
	 p8476OWobYeFhJ0NL/W8o8REEMMYg66D+KLKQGsJEh/iNR5PA5cyRHaCLEMgdpMToPNzc
	 e7SXmoovnczjCBmkFEb07DGC1DIwSodQNXLs8d5A6FVSX6SiF1qIfLUrDL+pQaxhoi/dJ
	 P5PsI46mh2ABYlaRVrS0mINpp18X6GPNNpCLq+4InWsnbGnurtlBdzXsw0Z+zhj9qKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=MfbiGSXr;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE486606A334;
	Sat, 19 Dec 2026 01:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE486606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=MfbiGSXr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642286;
	bh=P1ISGVdssUS2Zv2YLq9ze5uY6YhKUZmLoMmA58CdAn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MfbiGSXrCwI085z0YhqUJth0LsRtRWsJVexry99/YtAVOQ+amWVCqtbbX6kHXWpoP
	 rT9HNBQoGABxm4aHqo2f7iBtLPbL+ynYHrphRzhJhRrAKbioMt0l3IBDCY3QoTs7T8
	 FciFz7L18gb4X+g6EwOAbbmlCflV7cKKRJ1EZIaAl4/vnRlpWzXM7wkpzWKFh3N1Zk
	 87NSy3aUjp6XO65e9UuQYlLXE7vKVimB4lD08mhoFU25BzuPX2VIEfJALsV9XMxzsq
	 o4nN3sAl94pxKs4LLxh01zH6xfhc9rpPNA//LZUYc2nFV5ojudQxgOHYA6eOBUgM2b
	 aPwQOBfD4Y3og==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 4C87E603AD;
	Sat, 19 Dec 2026 02:04:46 +0100 (CET)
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
Subject: [PATCH net-next 01/14] netfilter: conntrack: prevent nf_conntrack_buckets race condition
Date: Sat, 19 Dec 2026 02:04:27 +0100
Message-ID: <20261219010440.3670534-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219010440.3670534-1-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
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

From: Fernando Fernandez Mancera <fmancera@suse.de>

There is a race condition in the nf_conntrack_buckets sysctl handler.
The implementation uses a single global variable as a temporary buffer
to parse user input. Because sysctl handlers are not locked, a
concurrent read or write can overwrite this shared variable after a
writer has parsed its input but before the actual resize occurs.

While this sysctl is only writable from the initial network namespace,
the race can trigger if a monitoring daemon reads the sysctl while an
administrator or orchestrator is writing to it.

Fix this by removing the unnecessary global state by using a local-stack
table instead and delegating the locking/serialization to
nf_conntrack_hash_resize() function.

Fixes: 3183ab8997a4 ("netfilter: conntrack: allow increasing bucket size via sysctl too")
Reported-by: VEGA <vega@nebusec.ai>
Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_conntrack_standalone.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/net/netfilter/nf_conntrack_standalone.c b/net/netfilter/nf_conntrack_standalone.c
index 299691d7ac1e..4492c7046755 100644
--- a/net/netfilter/nf_conntrack_standalone.c
+++ b/net/netfilter/nf_conntrack_standalone.c
@@ -536,27 +536,22 @@ EXPORT_SYMBOL_GPL(nf_conntrack_count);
 /* Sysctl support */
 
 #ifdef CONFIG_SYSCTL
-/* size the user *wants to set */
-static unsigned int nf_conntrack_htable_size_user __read_mostly;
-
 static int
 nf_conntrack_hash_sysctl(const struct ctl_table *table, int write,
 			 void *buffer, size_t *lenp, loff_t *ppos)
 {
+	unsigned int htable_size = READ_ONCE(nf_conntrack_htable_size);
+	struct ctl_table tmp = *table;
 	int ret;
 
-	/* module_param hashsize could have changed value */
-	nf_conntrack_htable_size_user = nf_conntrack_htable_size;
+	tmp.data = &htable_size;
 
-	ret = proc_dointvec(table, write, buffer, lenp, ppos);
+	ret = proc_dointvec(&tmp, write, buffer, lenp, ppos);
 	if (ret < 0 || !write)
 		return ret;
 
 	/* update ret, we might not be able to satisfy request */
-	ret = nf_conntrack_hash_resize(nf_conntrack_htable_size_user);
-
-	/* update it to the actual value used by conntrack */
-	nf_conntrack_htable_size_user = nf_conntrack_htable_size;
+	ret = nf_conntrack_hash_resize(htable_size);
 	return ret;
 }
 
@@ -660,7 +655,6 @@ static const struct ctl_table nf_ct_sysctl_table[] = {
 	},
 	[NF_SYSCTL_CT_BUCKETS] = {
 		.procname       = "nf_conntrack_buckets",
-		.data           = &nf_conntrack_htable_size_user,
 		.maxlen         = sizeof(unsigned int),
 		.mode           = 0644,
 		.proc_handler   = nf_conntrack_hash_sysctl,
@@ -1156,8 +1150,6 @@ static int __init nf_conntrack_standalone_init(void)
 		ret = -ENOMEM;
 		goto out_sysctl;
 	}
-
-	nf_conntrack_htable_size_user = nf_conntrack_htable_size;
 #endif
 
 	nf_conntrack_init_end();
-- 
2.47.3

