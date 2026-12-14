Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233744;
	b=Gq83YAzMREVv2YudSo03NFYXaPuZUNUmWlfl6zJ/nb3BooasgXtzc3TRBpYrUl+nU6FH
	 ipylvB8lOpyDMc0vdwVvzbbZL0qIECEWvpNaOeOsjz9eUd730ii9EYX+oVPc10cCZ+u9Q
	 PVv76A06hJAffs7dJ95z4Mhb8und0yFhjlV6jh5dkWqqL/W1oTDytH/k9zki4hA4r93hF
	 eClSPmR1c++djV5+MxK1+i9F8wMh83X6Es9s5iEwwPM+CEyjJWnotEuZX2io3wRUWzP/B
	 8Xcvg0u22w0h0wip64Gqqrn/GPmchLF0FD6GdFdPnRN4UZ+5Kkay5kjp7WiflN3r1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233744;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=/oUjhZYfpbohYKEmFdy6hsNeujVDOp+v83IV8kn7vtE=;
	b=do2nYJ9MDt2+tpltIzHv8eNLHv+wx6sqvewm+h3zTCUFqWRvZUcRm9NudhN+IY4XD4yX
	 H4o6LLQnbcElqRRPQMpth0IYKC7Z7mM8AXm4F8/4YYhWw5i+kr69zXtdBJJJH6vw4e5lp
	 OR26D3z9wTMQHYFYCCSlfPfwBVPALKsgBxC1JndT7Q7lx41iK3jd0fZ6u04PuafeltLCM
	 k+ZJKH1jk6dFLPaKyGjrVsvhGU1eJ1imG7qYtFt8EoErT/VlVAvQz438APIsei1bSnz4k
	 WV6L2fLkcTdxElz8D4Fqtgd/NXbFxfBznECBzTG4zbhoJuEZNTTYm1oNNJ5ioV1YwDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=CVZPRyaP;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 29CD7606A31D;
	Mon, 14 Dec 2026 07:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=CVZPRyaP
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
Subject: [PATCH,net-next,v2] netfilter: conntrack: run the gc worker on a dedicated workqueue
Date: Mon, 14 Dec 2026 15:35:15 +0800
Message-ID: <20261214073515.2195-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjkjy-exc3.internal.baidu.com (172.31.50.47) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1797233733;
	bh=/oUjhZYfpbohYKEmFdy6hsNeujVDOp+v83IV8kn7vtE=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=CVZPRyaP9wh0TQVYwUzzUlW0m75x9bVnffWswngBmbXn+wR84UoUCCQQpmWW6bEp3
	 GNfeCd8cL2ERIvNx439PADNC3oWUfqq1iAtF8bsmKAM4zV8NNqQZOKOGcwIwhta08a
	 7ahvuz7k0E2Zn3fckgZSKtoWbpZGi/Rea61HtRtYI7m7oom7VAXs3HStRtYAyhAqGH
	 jI4InNT76VFCo1vSp5QthDgoz2trKV9ljVYRwhMfTlvbIKIYOZZF2PKh9VJFgW+G0w
	 5qRTeZ+4WyTAaMOj2mfF3IwphJxNffsa9WnqRGL5hmWtgTk/7H/uibd/DxiZ4VAIk3
	 UQw7ailzFFxeA==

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
Diff with v1: Fix the error path in nf_conntrack_init_start()

 net/netfilter/nf_conntrack_core.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_conntrack_core.c b/net/netfilter/nf_conntrack_core.c
index 0cb5320..0941c44 100644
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
@@ -2455,7 +2465,7 @@ void nf_conntrack_cleanup_end(void)
 {
 	RCU_INIT_POINTER(nf_ct_hook, NULL);
 	synchronize_rcu();
-	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
+	conntrack_gc_work_fini();
 	kvfree(nf_conntrack_hash);
 
 	nf_conntrack_proto_fini();
@@ -2687,7 +2697,14 @@ int nf_conntrack_init_start(void)
 		goto err_proto;
 
 	conntrack_gc_work_init(&conntrack_gc_work);
-	queue_delayed_work(system_power_efficient_wq, &conntrack_gc_work.dwork, HZ);
+	conntrack_gc_wq = alloc_workqueue("nf_conntrack_gc",
+					  WQ_UNBOUND | WQ_SYSFS, 0);
+	if (!conntrack_gc_wq) {
+		ret = -ENOMEM;
+		goto err_gc_wq;
+	}
+
+	queue_delayed_work(conntrack_gc_wq, &conntrack_gc_work.dwork, HZ);
 
 	ret = register_nf_conntrack_bpf();
 	if (ret < 0)
@@ -2696,7 +2713,8 @@ int nf_conntrack_init_start(void)
 	return 0;
 
 err_kfunc:
-	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
+	conntrack_gc_work_fini();
+err_gc_wq:
 	nf_conntrack_proto_fini();
 err_proto:
 	nf_conntrack_helper_fini();
-- 
2.9.4

