Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649336;
	b=zpPu44Ec75GTJ1UydgURD+xkgLFHG6pXYwJqr1nSQYs0gUjQZcI5kkfun68sRPXh/lwO
	 uMJMWjYUnMliiWTBcXWxTt3eOrMmnrhnWmzV6dJWKwQdQV+0uE2WEmuqbgcQMmzmnuVdh
	 pG7Dq41XIS2XyV4NH4DR8z9SLXIaUKRLywszwIO4gG2nyOrf6jlcXi3OcYHjX16XSLZff
	 J2cHoTah1RJp6eGpqJ/R5SfOoGvXFRlaoll+PGcMwDtC8oruM9exrYLWQ7cmLRGDmqDZZ
	 11FUWDJLmDTAM3RnWXtZlx7J0/zU9JICFtD9auvYk0lxT2OtPdDT8UF/rxQQJX0AwbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UInVwIh6KzYf1guysdCgHwe0WjKYMXR0KpiqB8AbF8M=;
	b=yNv2MRdDCnwHEt81bwUEGbJeadt1dQpt0/nlwP4QvZ21iRo2J4PCL+h7hdiOqGw/Fjse
	 yo/Bmtkh4MxfFI4/4D1qCQEnpcndexrO03OuU+5/SaG9V/Au0ZROZDKj83SH1nm3o2jnL
	 c1MtPzq1mJDHZpaXYMEuRtCa5LNKWEkwnwhamAsyUEi/6+jY+W8agBZOvJDweBTinVg8Y
	 syLjt6fsEFwvmuieOf5cR/U3qmQTLa3j2bLWaJp32WKdoi5F4Wyl4nRlaYhRFfyPEnheF
	 yQ6IuxYvnvhs/ixdLXVuQnrRpdCswaRG9LwqLHWysi+vz9H7jkTKDXUpf9PYvOjNWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trYLVNdH;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC4B606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 16:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trYLVNdH
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so8421740a12.1
        for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 08:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649335; x=1799254135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UInVwIh6KzYf1guysdCgHwe0WjKYMXR0KpiqB8AbF8M=;
        b=trYLVNdHJT3LAKLRDzbUtAVpsMZPa9HpYKr0UFBV49tTVdH2kFl1hgtYdr7adqsrzx
         6yhM7yDb5d4ctOQIB5iD10r/U2+ntNzyx2T3hPX1M/WMZOXMHHu2eqWxeRl0ErIBQ1VH
         VCThNSfA26asEYjn6a0eyU3FUMWZ6MDfOE7/KN8qs3r5vngK/GGdQ9oQSGovwMkwh9wH
         I6ZZMHBMsqhAyICGnLFafGW3R1BLiCYk7OGHkBcjHp/2lN0ihp27k5hnX2uWyzmsF4fJ
         0bl/a3vfS5nz/B2GQeoxK6viGHuUcGWPkpnbxW51PpEgmsSjpFzUwUyqsZnnxTAnoo+n
         o1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649335; x=1799254135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UInVwIh6KzYf1guysdCgHwe0WjKYMXR0KpiqB8AbF8M=;
        b=JyJJHA9D4KibFpdqDcp4Rozto4ck3GPo8Uhz0GouqLlm0qTVBcRg5F7OH6aAvFziyy
         FqwV+bEDajujAkTT2YQwbPiFFLUPiqmye/DwlDKeV2Z9J87Jsrmj24yFmg7Zp4pzdqBZ
         tPixiyIbkwWdyYYACbTjzJ9aENaicSOeqL4dNGBGAW8JTB72DhJE8D/sBXQJf8qn5IEo
         iimexIAdYA+ENSmW6ffnsFZtMYcFwzMSxf7+QGJT4GRAwod8Nk1/jcKlHzIzVqB5+2O8
         8rLBo+5dPb9cAH7lA7AFr1m2Q2a/x1PXOVQH9NhhDwSozP8w6tVChs55WWhpnDR8TAr3
         UyCw==
X-Forwarded-Encrypted: i=1; AL+hErFWbt0XC7vfPHZes9/wM6DMxtI6oyTRFbGAC1zhg0on6DCsfte2SOYdttNNZqik7fhC/Fyk+2z7PV9VrmXkA6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwaGKiKYxBtEIEYk+B88CMO15Htdf3ZcL2VMaHDTFyqxwU4zsC
	xSfoU++Gc/olt96MvHj2gj/NDOqlpzUf84gzBM0ynzlWNHh5n+q4T1k9
X-Gm-Gg: AZFdTZfVL4E2LaWMIeHKTGTG7rOAn1t+cNqufs3qTnWcHo7yS1nTkGScqUU6S+PwmC9
	2CRPH7wK5hrjy5R9di/ada3liUxLqGHThf+e9fZifCwvfhQHsM0y52hYfGzba1ZOG9ywvC9FsLa
	eKtWFqK94qpW/W64alBVsV2F+4ueVcVBisxoQ4Qt42enTyb9QZWvOiU2piCLtbL6k64Bu6zLwWF
	Nlo0NUJh5xMePzJ3EX60j/kp2780aV4NJLEIbZXm4s0O1/3OHqWKQfj/BjkuOhdK6BH+yQ2umHF
	v4ZvUOklzbx8fAz6MZ2p/w4CVpj+oDBtwOGn9qtjDzjhXlAK87KLRa5x80YIW72xBZveU+z3tua
	v+18GY899Cn3+R1N+7oYhzpIGnZo9ZS9o1hrLDxMgMnm0u+StZ9mrsn5J2UFPNBKuQ34G2dwSPo
	1FGEyRtf5wQOtdJV4V3L6b6CRge3uleZacFyiPyJC9f8jp6YLhcmqd/EsECvHFFOineC6zHVPjt
	bDeCuEh1PDqlV8z0pKElnttiC1wSTEHMIcSRLXOX4h8ZSgfMbJFvuGFwU1w92RTTn7CVY26Q+ny
	Mp9GRHYqFcy9+b48zJAJ+pjgIslxptS3DdWzhafbnfhs0hXSWixxvveJUY4LpyZrm8o=
X-Received: by 2002:a05:6402:13d5:b0:6b3:c089:5806 with SMTP id 4fb4d7f45d1cf-6d2fce4b3d6mr13584373a12.4.1798649334738;
        Wed, 30 Dec 2026 08:48:54 -0800 (PST)
Received: from Csonic ([2a02:8108:8721:1300:46f7:9fff:fe45:1ba1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm9557570a12.29.2026.12.30.08.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:48:53 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>,
	John Morkel <john@morkel.me>,
	netfilter-devel@vger.kernel.org
Subject: [RFC PATCH nf v2] netfilter: flowtable: offload flows only between bound devices
Date: Wed, 30 Dec 2026 17:48:49 +0100
Message-ID: <20261230164849.118304-2-1904cruz@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230164849.118304-1-1904cruz@gmail.com>
References: <20261228230337.983633-1-pablo@netfilter.org> <20261229105811.4420-1-1904cruz@gmail.com> <20261230132353.41091-1-john@morkel.me>
 <20261230164849.118304-1-1904cruz@gmail.com>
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
  flowtable with a DSA user port deleted       5 of 16    0 of 16

12 connections through act_ct are offloaded as before.

On a BPI-R4 Pro (MT7988, mtk_eth_soc), 12 UDP connections from eth1 to a
WLAN device, rules were left in 4 of 25 rounds after the flowtable was
deleted, and in 0 of 25 with this patch.

John Morkel ran the firewall restart of OpenWrt in QEMU with airoha_eth,
two VLANs on one port and no added delays. Rules were left in 4 of 4 runs
without this patch, and in 0 of 16 with his port of its first version [1].

Found by reading the code with an AI assistant (Claude), which also wrote
the patch and ran the tests.

[1] https://lore.kernel.org/netfilter-devel/20261230132353.41091-1-john@morkel.me/

Signed-off-by: Manuel Garcia <1904cruz@gmail.com>
---
Applies to nf 4fce10a18a46 plus "[PATCH nf,v4] netfilter: flowtable: force a
cleanup before unbinding flow_block", with or without the diff from my reply
to it. If a device is taken out and added back while an add is waiting, the
check of NF_FLOW_HW_DEAD under the lock from that diff is needed as well.

Our numbers are with that diff, before and after this patch. On the BPI-R4
Pro, the flowtable module was backported to a 7.3.10 kernel with other local
patches, one of which makes removing a rule about 100 us slower.

v2: rebased on v4 of the cleanup patch. The former 1/2 is dropped, the lock
    is now held for the whole add.
v1: https://lore.kernel.org/netfilter-devel/20261228123005.9087-3-1904cruz@gmail.com/

 include/net/netfilter/nf_flow_table.h |  3 +-
 net/netfilter/nf_flow_table_core.c    |  1 +
 net/netfilter/nf_flow_table_offload.c | 71 ++++++++++++++++++++++++---
 3 files changed, 68 insertions(+), 7 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b0d608df2..d61cc423e7 100644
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
index 619e9775d4..c6d3f7d3a9 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -723,6 +723,7 @@ int nf_flow_table_init(struct nf_flowtable *flowtable)
 
 	INIT_DELAYED_WORK(&flowtable->gc_work, nf_flow_offload_work_gc);
 	flow_block_init(&flowtable->flow_block);
+	INIT_LIST_HEAD(&flowtable->offload_devs);
 	init_rwsem(&flowtable->flow_block_lock);
 
 	err = rhashtable_init(&flowtable->rhashtable,
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index ea1e2b7637..e2014d430b 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -974,11 +974,51 @@ static void flow_offload_tuple_del(struct flow_offload_work *offload,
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
 static int flow_offload_rule_add(struct flow_offload_work *offload,
 				 struct nf_flow_rule *flow_rule[])
 {
 	int ok_count = 0;
 
+	if (!nf_flow_offload_devs_bound(offload->flowtable, offload->flow))
+		return -ENOENT;
+
 	ok_count += flow_offload_tuple_add(offload, flow_rule[0],
 					   FLOW_OFFLOAD_DIR_ORIGINAL);
 	if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
@@ -1219,7 +1259,8 @@ static int nf_flow_table_block_setup(struct nf_flowtable *flowtable,
 	struct flow_block_cb *block_cb, *next;
 	int err = 0;
 
-	down_write(&flowtable->flow_block_lock);
+	lockdep_assert_held_write(&flowtable->flow_block_lock);
+
 	switch (cmd) {
 	case FLOW_BLOCK_BIND:
 		list_splice(&bo->cb_list, &flowtable->flow_block.cb_list);
@@ -1234,7 +1275,6 @@ static int nf_flow_table_block_setup(struct nf_flowtable *flowtable,
 		WARN_ON_ONCE(1);
 		err = -EOPNOTSUPP;
 	}
-	up_write(&flowtable->flow_block_lock);
 
 	return err;
 }
@@ -1302,6 +1342,7 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
 				struct net_device *dev,
 				enum flow_block_command cmd)
 {
+	struct nf_flow_offload_dev *odev = NULL;
 	struct netlink_ext_ack extack = {};
 	struct flow_block_offload bo;
 	int err;
@@ -1309,6 +1350,14 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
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
@@ -1321,12 +1370,22 @@ int nf_flow_table_offload_setup(struct nf_flowtable *flowtable,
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

