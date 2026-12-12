Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076219;
	b=awfbFHq1qY6MptdChsWb6g/V2uWXefKxAvbXqKwk3xjKPsO7/Ip9GVXvq6qeYmt/b5f5
	 NmIBm0PpcZOIodD6mMiiIqDhACow/o3tZc3/P89sxp91AifwLpYcyVtk81Rq1PXxfuXte
	 w7fzlUvNHyaAGsEd+oZzYQL0Q7loq9q0tFlunYVUzqPPI3uLNXXrKSJQNB79MvcVgeHRw
	 XG2BzIw8E/vbvdzz1qkN+kMAv0spBOue7/T/yaEgFVrb0hQmejJbuxmECR1Hbx//uEcc9
	 eOD/Vk1q/xBRjTigJXv004W/g+AqpTgpduUXgTvozspaZsugcTI6f4dIs/kcUKFWKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076219;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vgZ317CLiIEz029tMiHjonXs5JIgGSecToaONLaRAbo=;
	b=uG9Ic8egxUctIwTA/GYR7mO+GWprg7VFqbP1sBSAX4gkV1GtitKaBt+p3LFnVtImpS3k
	 1DvWJN7aNuJd42EMRtaZlQpxi2VAJuU0wqXJLLNbH8x/i3/s4OYJXDvWxNCvFNXmhCNk1
	 yTdHeYurcVm7909WZmWbCVnj2/tW0FzpclxVmSu48XtLFTqb0GOtzRfT/ycnhRXX/gt12
	 bzvKzkODlX4Zpihe2oESks6LpecHYLtQYcG31v0550XOXUJXNWE5joOVEjWTESrR96cLA
	 cCptNqxruwC0CbnSnugoxTlf8EUd3wsEsdrXKSY62AjOI3lfWJeie/pDLKRlsHbuGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=FMONJ2TK;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099D0606A31A;
	Sat, 12 Dec 2026 11:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 099D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=FMONJ2TK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vg
	Z317CLiIEz029tMiHjonXs5JIgGSecToaONLaRAbo=; b=FMONJ2TKUlZmrsl/J9
	6a+qTECs2uIg+m8Kr/yA+LnpHYzBJuZsjUpXr/G0ItNuMjBNJcwPijaAZYsbFdlh
	Q0HQDAxyQhepYjrqqwCvAnalRaydi0mED+X6adi0dIsRPaY6WRV3snbu7/Z7R0LV
	epkP32zN2486ZEfYISleUBvO8=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3H6q+NB1rFncCCA--.19321S2;
	Sat, 12 Dec 2026 19:49:20 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH nf] netfilter: conntrack: serialize hash teardown with hash resize
Date: Sat, 12 Dec 2026 19:49:16 +0800
Message-Id: <20261212114916.1436095-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3H6q+NB1rFncCCA--.19321S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1xGry8Aw1xGw1UZw15XFb_yoW8tFW5pa
	1rKry7tr17JFs0k3Wjg3srZF4kA393Ca1Fgr13Aa4rCwsxKw1YkF4xCry7WF98Ar97Jr12
	yr4UZr1UAFy8Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zipuWJUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlwBf5msdNMBMNQAA3V

nf_conntrack_cleanup_end() should serialize freeing nf_conntrack_hash
against concurrent nf_conntrack_hash_resize() calls during module teardown.

Currently, nf_conntrack_cleanup_end() frees nf_conntrack_hash without
holding nf_conntrack_mutex and leaves nf_conntrack_hash non-NULL. Because
module_param_sysfs_remove() removes /sys/module/nf_conntrack/parameters/
hashsize from free_module() only after ->exit() returns, a concurrent
hashsize write entering nf_conntrack_hash_resize() can walk the freed hash
table and then call kvfree() on the dangling nf_conntrack_hash pointer a
second time.

Hold nf_conntrack_mutex while freeing and clearing nf_conntrack_hash in
nf_conntrack_cleanup_end(), and abort nf_conntrack_hash_resize() with -ENODEV
when nf_conntrack_hash is NULL under nf_conntrack_mutex.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/netfilter/nf_conntrack_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/netfilter/nf_conntrack_core.c b/net/netfilter/nf_conntrack_core.c
index 0cb5320883bd..f2338895b055 100644
--- a/net/netfilter/nf_conntrack_core.c
+++ b/net/netfilter/nf_conntrack_core.c
@@ -2456,7 +2456,11 @@ void nf_conntrack_cleanup_end(void)
 	RCU_INIT_POINTER(nf_ct_hook, NULL);
 	synchronize_rcu();
 	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
+
+	mutex_lock(&nf_conntrack_mutex);
 	kvfree(nf_conntrack_hash);
+	nf_conntrack_hash = NULL;
+	mutex_unlock(&nf_conntrack_mutex);
 
 	nf_conntrack_proto_fini();
 	nf_conntrack_helper_fini();
@@ -2560,6 +2564,11 @@ int nf_conntrack_hash_resize(unsigned int hashsize)
 		return -ENOMEM;
 
 	mutex_lock(&nf_conntrack_mutex);
+	if (!nf_conntrack_hash) {
+		mutex_unlock(&nf_conntrack_mutex);
+		kvfree(hash);
+		return -ENODEV;
+	}
 	old_size = nf_conntrack_htable_size;
 	if (old_size == hashsize) {
 		mutex_unlock(&nf_conntrack_mutex);
-- 
2.43.0

