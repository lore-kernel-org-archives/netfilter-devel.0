Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461039;
	b=fAsTGAQCqhwtihO3Z9KLLHzWn0MtTYz1sjqZnuicUBhKUC7MH2plwU7v+PaPS6BtDgMe
	 bHncXzRADfeTU1n0tQL4vVpSZQkZeXgonyXgc+K/t1Zev41jMJv5NbE4V5lAF61b6NF0s
	 //UJCuE46h+vQA28n8ZZB9Fqi+gAaQo9LSeslCas7UsIw340IwjpFyD/FRN+vHEt00K0R
	 nYKBG+e/P/G1m0fND1Jnwa+WXLhneZhnvUyawLU3SB3G1bRf65b44SuU5aWU9mvhU5CVu
	 jAAkCWebWcLSYIBZ5pUEPVp0Er4NY6M9FhPt8VfBEnFlonyp/Db+KE0rGLf9Z39sR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=50WTxdwecfTVM615BqjkdKMvm+pN6XQDe1JTxvx2RQ4=;
	b=ZmE202KIoNJtBGN7LQd4TJjLEZ74IfrRxr602Ew+y6MyIC3WPZdQ/1hlp3VjwmDB85pm
	 52WkK6HJx5eKz8J86wy/9DSFCx/njyJyrT+JamAFjnNPpEXDFroqnTvkTL4UsY+/S0IEw
	 JvyD8EcBdGo2yYNArw1RIgbawSOSHWHHHcTA8vEr3dQc+aFuF+Ff9AiFUUc21/MgdntKT
	 TcFRMmIPngTEbLWZ+o/GCelqaltXOWVebobcbkjHLw9tFhf5mzR6ca8xSKoAKzOyO5hk1
	 QpDqD+D1g7RMBiAKWL7enYgDXbtkxbBsnBxKIvIKlA61GeKCmILpDnHZLZdcn6RILNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJnyEmA0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F26606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 12:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJnyEmA0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so36895575e9.0
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 04:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461037; x=1799065837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50WTxdwecfTVM615BqjkdKMvm+pN6XQDe1JTxvx2RQ4=;
        b=QJnyEmA0vBBCQZ0uYkNuJHqn/RbgCiDQEQqMeS2EO05YWruCfOofNtTQF68XfCB+PV
         4qTv13MFyXJ6wXuoV3Nfud6ShPLpyvum+SQTVETGHOGch0LE78qRdG4Qakq93E7h1wJu
         igwRzd7LHgyIUAoUUUwVb1ufkB+elD2BPIygDeoFkowbEoJVFB/cQzAFe+h6++Zx/PI3
         qqX7fV5cDNcdqFPaBXBX5ji8oUAVLPnDOZrldZg4d+fwbpyRxt878EDNt2ywJ71YtFJa
         X94ptwYZqE0rAV3x9X1NK7nt1dgfjWPXCgpKNoJ0qpfmG8Fik5J1lPJ9PM/PpMp0Fn+J
         TGWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461037; x=1799065837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=50WTxdwecfTVM615BqjkdKMvm+pN6XQDe1JTxvx2RQ4=;
        b=1a6oNhH8kdG4KQuPQioHasFTKQUsLesyZ8dtHUMJvReFkX2n2Bm3hBUn8lhf43Pbtn
         /8sDOCz2hdm69MSQTC1FKIAosmEOTAQcepNmUqThWoEYwpVxjKMf4vuJx4nbYCZ6hoDf
         6RLtodCC6N3Q1VTo3SCZ2kAS1HTxx5njHT5CheFesF2etSpSngZLo8XRvUFwajqph8JC
         Q3SXZMcBEAbv24ojEV9GudxQVM2AIJjpJ0OWjHlAxZSlLxDRCdH7nKzmCOGWHV23kDMr
         5QykBThJI1rASKYCSJztcOo4MYWD6j2yzT0QVFwSACZ4yogj5Kvh0qi7uRWnz7VDLj/X
         VSTA==
X-Forwarded-Encrypted: i=1; AL+hErF4/JJWjE2L/jqSBjG+Hmz3T0RWRGJUYabI2tUa5J2AlZfgxYKUFWGz5Cx4WKoqLossQoSnph/hOF6KQ/f6RwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGehKK6IFLzf/hE9mjY6nDmUljbHD2E5QehWCyRoE1xx78ZhULF
	F9Cp/xfF7kpJ+C15eaif8c0NCzTSUG7HeDeQyFFBz66OzlLAgLxLDR+kSbaBdwg1
X-Gm-Gg: AZFdTZdZnQrGm7NbKrW5rJK2iXRgjbpUai9EH03VBJDzWp7L03DCMfYI2oPwFXFCYSv
	kEPPrSKnDSLQF7Z1LxpYSb089kVoy7AISxey2buMHWTpSoQCcSO9HGsdqoz5yW0MVOpZOl0m4Tz
	accBhg1XsvQjX8s41YqRMop7hDE4Mh7SQQCF0+UviJoN22oKqZer36YLhWtM9UlKkuOFTvF2arW
	fA/zbsEHhToJcdLlgf9DX+tlf5JfRfvJ0oi/qzuLXGqx0EPihg2vPcYE5kxhcmRdcW1VLUtdSR1
	LBNgeQBtrqiVIbjV1Fw8MBQdyr8G0xgbjTY5bSvY5UEHSfMzJDfsJbEbCVfVm6nXiIanQHhtW4r
	mlR0rm5Fo8EVQqZSbdnYishyVvLYzDgsVNutYLeES1fCyjMkiTujFr2QkbvctK7t1Sad+G8j3nQ
	cpo0RY4AQJjeAQrCcR9NvgTxMez63jyjn9Rtq15w6SvIToJxI0kPKXAv1Xy8wq2yZIizSEaQ3To
	9Nr/CU9OsvBxhSXeC7VMU85Y9tb+63mItKwowb4dKJnIzdlO/YII1qZ7V7ZpH9f6O+9KBfNqmVE
	+AgTSttBAj1ZGxpE9FvU/g5KoZzCcUEtn70sGwvbWGxC
X-Received: by 2002:a05:600c:e41a:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bdcf85bdcdmr253690405e9.1.1798461037143;
        Mon, 28 Dec 2026 04:30:37 -0800 (PST)
Received: from Csonic ([2a02:8108:8721:1300:ab1:5540:f777:5b57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm50932984f8f.46.2026.12.28.04.30.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:30:36 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: John Morkel <john@morkel.me>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	netfilter-devel@vger.kernel.org
Subject: [RFC PATCH nf 2/2] netfilter: flowtable: offload flows only between bound devices
Date: Mon, 28 Dec 2026 13:30:00 +0100
Message-ID: <20261228123005.9087-3-1904cruz@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228123005.9087-1-1904cruz@gmail.com>
References: <20261224170845.440649-1-pablo@netfilter.org> <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com> <20261227104839.90717-1-1904cruz@gmail.com> <20261228073644.19624-1-john@morkel.me>
 <20261228123005.9087-1-1904cruz@gmail.com>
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

Unbinding a device flushes its flows from the hardware. Rules that still
run can add them again right away: a device leaves the hook_list of the
flowtable only after it was unbound, and when the whole flowtable is
deleted, the old rules run on until the grace period ends. The callbacks
of the other devices are still bound then. Where they share one table in
the driver, as in mtk_eth_soc and airoha, they take the flow, and it is
back in the hardware after the only flush that would have found it.

If a device is taken out or renamed, its connections stay offloaded until
they end or the other device they use is unbound. If the flowtable is
deleted, nothing removes the entries from the driver anymore.

Keep a list of the bound devices under flow_block_lock, and offload a flow
only if both of its devices are on it. The flush and the removal from the
list happen in one write section, so a flow that is offloaded before is
flushed, and one that comes later stays in software. If the device comes
back, a later refresh can offer the flow again.

Set up the callbacks under the same lock. Otherwise a worker could find a
device on the list that has no callback yet, and offload only the other
direction.

The list holds the devices of the flowtable, not those that own the
callbacks. With DSA, the user port is bound and its callback belongs to the
conduit. iifidx names the user port as well, so the two match.

act_ct has callbacks but binds no devices. Its flowtable type has no
->setup(), and its flows are not checked.

If a driver goes away in flow_indr_dev_unregister(), the device stays on
the list. It is still in the flowtable, the unbind to come flushes its
flows, and when a driver registers again, the core may replay the callback
without a new bind.

Tested in a VM with lockdep, 12 UDP connections between two devices of a
flowtable with four or five, 100 us to remove a rule, and a netdevsim that
was given one flow table for all of them. Runs in which rules were in that
table afterwards:

                                                before      after
  one of the two devices taken out              8 of 8     0 of 8
  flowtable deleted                           12 of 20    0 of 20
  DSA user port (dsa_loop) taken out            8 of 8     0 of 8
  flowtable with a DSA user port deleted       7 of 16    0 of 16

"After" includes the previous patch. 12 connections offloaded through
act_ct had 12 rules in the table before and after.

Found by reading the code with an AI assistant (Claude), which also wrote
the patch and ran the tests.

Signed-off-by: Manuel Garcia <1904cruz@gmail.com>
---
Applies to nf 4fce10a18a46 plus "[PATCH nf,v2] netfilter: flowtable: force a
cleanup before unbinding flow_block".

 include/net/netfilter/nf_flow_table.h |  3 +-
 net/netfilter/nf_flow_table_core.c    |  1 +
 net/netfilter/nf_flow_table_offload.c | 71 ++++++++++++++++++++++++---
 3 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 2ce38d51a3..82123f69b6 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -82,7 +82,8 @@ struct nf_flowtable {
 	const struct nf_flowtable_type	*type;
 	struct delayed_work		gc_work;
 	struct flow_block		flow_block;
-	struct rw_semaphore		flow_block_lock; /* Guards flow_block */
+	struct list_head		offload_devs;	/* devices bound to flow_block */
+	struct rw_semaphore		flow_block_lock; /* Guards flow_block, offload_devs */
 	possible_net_t			net;
 };
 
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 27bb30488b..07d1b1b49f 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -723,6 +723,7 @@ int nf_flow_table_init(struct nf_flowtable *flowtable)
 
 	INIT_DELAYED_WORK(&flowtable->gc_work, nf_flow_offload_work_gc);
 	flow_block_init(&flowtable->flow_block);
+	INIT_LIST_HEAD(&flowtable->offload_devs);
 	init_rwsem(&flowtable->flow_block_lock);
 
 	err = rhashtable_init(&flowtable->rhashtable,
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 53408b662a..d41086685b 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -997,6 +997,43 @@ static void flow_offload_tuple_del(struct flow_offload_work *offload,
 			      &offload->flowtable->flow_block.cb_list);
 }
 
+struct nf_flow_offload_dev {
+	struct list_head	list;
+	int			ifindex;
+};
+
+static struct nf_flow_offload_dev *
+nf_flow_offload_dev_find(const struct nf_flowtable *flowtable, int ifindex)
+{
+	struct nf_flow_offload_dev *odev;
+
+	lockdep_assert_held(&flowtable->flow_block_lock);
+
+	list_for_each_entry(odev, &flowtable->offload_devs, list) {
+		if (odev->ifindex == ifindex)
+			return odev;
+	}
+
+	return NULL;
+}
+
+/* Unbinding a device flushes the flows that use it. One that is added later
+ * must stay in software: the callbacks of the other devices may still take it,
+ * and no flush would find it.
+ */
+static bool nf_flow_offload_devs_bound(const struct nf_flowtable *flowtable,
+				       const struct flow_offload *flow)
+{
+	/* act_ct has callbacks, but no bound devices. */
+	if (!flowtable->type->setup)
+		return true;
+
+	return nf_flow_offload_dev_find(flowtable,
+					flow->tuplehash[0].tuple.iifidx) &&
+	       nf_flow_offload_dev_find(flowtable,
+					flow->tuplehash[1].tuple.iifidx);
+}
+
 static void flow_offload_rule_add(struct flow_offload_work *offload,
 				  struct nf_flow_rule *flow_rule[])
 {
@@ -1006,7 +1043,8 @@ static void flow_offload_rule_add(struct flow_offload_work *offload,
 	 * the two directions, and nothing is to be installed after it.
 	 */
 	down_read(&offload->flowtable->flow_block_lock);
-	if (test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags))
+	if (test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags) ||
+	    !nf_flow_offload_devs_bound(offload->flowtable, offload->flow))
 		goto out;
 
 	ok_count += flow_offload_tuple_add(offload, flow_rule[0],
@@ -1260,7 +1298,8 @@ static int nf_flow_table_block_setup(struct nf_flowtable *flowtable,
 	struct flow_block_cb *block_cb, *next;
 	int err = 0;
 
-	down_write(&flowtable->flow_block_lock);
+	lockdep_assert_held_write(&flowtable->flow_block_lock);
+
 	switch (cmd) {
 	case FLOW_BLOCK_BIND:
 		list_splice(&bo->cb_list, &flowtable->flow_block.cb_list);
@@ -1275,7 +1314,6 @@ static int nf_flow_table_block_setup(struct nf_flowtable *flowtable,
 		WARN_ON_ONCE(1);
 		err = -EOPNOTSUPP;
 	}
-	up_write(&flowtable->flow_block_lock);
 
 	return err;
 }
@@ -1343,6 +1381,7 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 				struct net_device *dev,
 				enum flow_block_command cmd)
 {
+	struct nf_flow_offload_dev *odev = NULL;
 	struct netlink_ext_ack extack = {};
 	struct flow_block_offload bo;
 	int err;
@@ -1350,6 +1389,14 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 	if (!nf_flowtable_hw_offload(flowtable))
 		return nf_flow_offload_xdp_setup(flowtable, dev, cmd);
 
+	if (cmd == FLOW_BLOCK_BIND) {
+		odev = kmalloc_obj(*odev, GFP_KERNEL_ACCOUNT);
+		if (!odev)
+			return -ENOMEM;
+
+		odev->ifindex = dev->ifindex;
+	}
+
 	down_write(&flowtable->flow_block_lock);
 
 	if (cmd == FLOW_BLOCK_UNBIND)
@@ -1362,12 +1409,22 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 		err = nf_flow_table_indr_offload_cmd(&bo, flowtable, dev, cmd,
 						     &extack);
 
-	up_write(&flowtable->flow_block_lock);
+	if (err >= 0)
+		err = nf_flow_table_block_setup(flowtable, &bo, cmd);
 
-	if (err < 0)
-		return err;
+	if (cmd == FLOW_BLOCK_UNBIND) {
+		odev = nf_flow_offload_dev_find(flowtable, dev->ifindex);
+		if (odev)
+			list_del(&odev->list);
+	} else if (err >= 0) {
+		list_add_tail(&odev->list, &flowtable->offload_devs);
+		odev = NULL;
+	}
 
-	return nf_flow_table_block_setup(flowtable, &bo, cmd);
+	up_write(&flowtable->flow_block_lock);
+	kfree(odev);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(nf_flow_table_offload_setup);
 
-- 
2.43.0

