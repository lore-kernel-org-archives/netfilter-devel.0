Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707811;
	b=Z++2+JdDtTYJpDTo5Eoz5HoX7X1kqndEnwaiG8zmi/jUIycn3borFTKm7ooaxzuK1yfF
	 SZv8olI93xeuFcoNljBJAUj95JnBIZ/lLLCkkkvCnb4r+ijhsjLO8rhHaTyZp9g7oqDwk
	 /LIZwxhIrv7hvtcuysDAQ7Z37SpOWBRHBgyjgOhwPvWOW7jKsuENHWAdh7Yhjjk/7eFc8
	 +COblmwdHAUnABSoGBDYxDBhfTDRYZ8sCbfkKAbyhD3qzhCfP9AreFd69qSNENyRLM2oG
	 NWF9DZ11Io0++Bzq9L2jq3Y2dJL4PnpMybemPvZ+x63wz0lUkQLKzQyGFSSaxbXVdtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707811;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=YCfOx1gO3SPE0DO1L1nXFGQukOgzEEL/lW4O5AD+g2o=;
	b=NIVpaAdA0+uwS1OVEr60J/D9nO+8NNltTP3osm6UQCRi5VbG8QYM2FBPIPhThfxaOlHa
	 11pTmczvDEVu5gqNjYNQDkjPCVJzXOgwL7lztyVq1xRsP7BP4TyiXQn3pwpf90fiiOB2A
	 FffBIEOadOoVE2YOi0oCk4LWv0YalhKCqORgFicvf+lo6LKmHOmdH9H2iMdncCVX5ebwZ
	 p1lbPkJuEW8hSWozX1sQfuRBAG11ROVBxlCatANtCI+oMLddzoHsCq+EztPTPXtET0Pd5
	 +0y6ZTRBJj7wZ2Bv3DbkFrS2UK3yNSEt7vEZiITCVcoNo79I9YayfKkN0IIjlGAKz5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=JAVV4FTV;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 49F77606A333;
	Tue,  8 Dec 2026 05:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F77606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=JAVV4FTV
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, <netfilter-devel@vger.kernel.org>,
	<coreteam@netfilter.org>, <netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH nf-next] netfilter: conntrack: run the gc worker on a dedicated workqueue
Date: Tue, 8 Dec 2026 13:29:54 +0800
Message-ID: <20261208052954.2282-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc4.internal.baidu.com (172.31.50.48) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796707806;
	bh=YCfOx1gO3SPE0DO1L1nXFGQukOgzEEL/lW4O5AD+g2o=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=JAVV4FTVh4IAHQMZSakViEY1VlvvRoZDFe+WNTFMP5vV+EYB1nH6x37RQbegc0OZA
	 wC4HrREB15O5rskn4emoNmy4L96zTCzgzO9+EILPtZXkaiNkDfSWI08ab9Q//xQAXR
	 RfNNxZLcan1AD2HPkQjdpihiHfJ7HjDIS03i9mGw5JF5Q/LxdG80PKgl/Td15+fSWr
	 oPV1bkdcMZn30UIyApI6BXpfiAnhXaRgxxeibHxUcweVsHk5GbqFYzE3ZZz+kTWJi+
	 0DoLyVoCnbQ2bzrzsDf50XXOysO26GkRTlAwp+MJg+jMqAs8ZMHLqzyVlrFIla37it
	 sM+FOAFXspMcQ==

From: Li RongQing <lirongqing@baidu.com>

The conntrack GC scan runs on system_power_efficient_wq and shares that
workqueue with all of its other users, so neither the dispatch latency
nor the priority of its workers can be tuned independently.  This matters
once the table is large: a pass is limited to GC_SCAN_MAX_DURATION, but
the worker immediately re-queues itself until the whole scan is done, and
the early-drop scans keep running while the table is full.

Give the scan its own unbound workqueue and expose it through sysfs, so
that nice, cpumask, affinity_scope and max_active can be adjusted at
runtime via /sys/bus/workqueue/devices/nf_conntrack_gc/.

With CONFIG_WQ_POWER_EFFICIENT_DEFAULT=y the shared workqueue is unbound
with the default attributes as well, so the scan keeps running on the
same generic unbound worker pool; only the per-workqueue max_active and
the sysfs knobs differ.  With that option disabled the scan used to run
on the per-CPU system_power_efficient_wq and now runs unbound; the scan
does not depend on CPU affinity.

The workqueue is allocated in nf_conntrack_init_start(), so failing to
allocate it now fails nf_conntrack initialisation.  It is destroyed after
the gc work has been cancelled, both in nf_conntrack_cleanup_end() and on
the initialisation error path, and before the conntrack hash is freed.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 net/netfilter/nf_conntrack_core.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_conntrack_core.c b/net/netfilter/nf_conntrack_core.c
index 931b76a..739e7c0 100644
--- a/net/netfilter/nf_conntrack_core.c
+++ b/net/netfilter/nf_conntrack_core.c
@@ -100,6 +100,7 @@ static DEFINE_MUTEX(nf_conntrack_mutex);
 #define MAX_CHAINLEN	(80u - MIN_CHAINLEN)
 
 static struct conntrack_gc_work conntrack_gc_work;
+static struct workqueue_struct *conntrack_gc_wq;
 
 void nf_conntrack_lock(spinlock_t *lock) __acquires(lock)
 {
@@ -1635,7 +1636,7 @@ static void gc_worker(struct work_struct *work)
 	if (next_run)
 		gc_work->early_drop = false;
 
-	queue_delayed_work(system_power_efficient_wq, &gc_work->dwork, next_run);
+	queue_delayed_work(conntrack_gc_wq, &gc_work->dwork, next_run);
 }
 
 static void conntrack_gc_work_init(struct conntrack_gc_work *gc_work)
@@ -1644,6 +1645,15 @@ static void conntrack_gc_work_init(struct conntrack_gc_work *gc_work)
 	gc_work->exiting = false;
 }
 
+static void conntrack_gc_work_fini(void)
+{
+	conntrack_gc_work.exiting = true;
+	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
+	if (conntrack_gc_wq)
+		destroy_workqueue(conntrack_gc_wq);
+	conntrack_gc_wq = NULL;
+}
+
 static struct nf_conn *
 __nf_conntrack_alloc(struct net *net,
 		     const struct nf_conntrack_zone *zone,
@@ -2454,7 +2464,7 @@ void nf_conntrack_cleanup_start(void)
 void nf_conntrack_cleanup_end(void)
 {
 	RCU_INIT_POINTER(nf_ct_hook, NULL);
-	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
+	conntrack_gc_work_fini();
 	kvfree(nf_conntrack_hash);
 
 	nf_conntrack_proto_fini();
@@ -2686,7 +2696,14 @@ int nf_conntrack_init_start(void)
 		goto err_proto;
 
 	conntrack_gc_work_init(&conntrack_gc_work);
-	queue_delayed_work(system_power_efficient_wq, &conntrack_gc_work.dwork, HZ);
+	conntrack_gc_wq = alloc_workqueue("nf_conntrack_gc",
+					  WQ_UNBOUND | WQ_SYSFS, 0);
+	if (!conntrack_gc_wq) {
+		ret = -ENOMEM;
+		goto err_proto;
+	}
+
+	queue_delayed_work(conntrack_gc_wq, &conntrack_gc_work.dwork, HZ);
 
 	ret = register_nf_conntrack_bpf();
 	if (ret < 0)
@@ -2695,7 +2712,7 @@ int nf_conntrack_init_start(void)
 	return 0;
 
 err_kfunc:
-	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
+	conntrack_gc_work_fini();
 	nf_conntrack_proto_fini();
 err_proto:
 	nf_conntrack_helper_fini();
-- 
2.9.4

