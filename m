Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541896;
	b=0YPlmtRwcKDR0I7Qa9hLCOQop6+P34UdUAd7M911LtABbmbzErfR+ufBVG9KMQ7/xrcR
	 T/ZW7V8zteS/D0gvj94zekVDyKPnm7d7u/s9NcOn81DbXOG9cJoqZkANjYwmTIg8OIkRq
	 qh0aPmlagSWPfotNexx4OqqF/vv/eEQUVLiC1SvKK/bJBg5S4CgdtUrHsJzDKXz6Ouu/T
	 hD0UWkvMlWAgOyeiLVk9qfT5CoAxmn19HRWDT5hvH9pxbPGcY0Xpo/MX72Xv3WBqgG7rX
	 lPqjawSQlE8tK1vtzfu4bDhTYJfnecA9bvE7etqwibkkpyw1/uQEaCrCPkmPoQ2sCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PuxZns6NF+mM27nZXq8oELFhiK/vkz2vjKh9BYXFsrU=;
	b=PmEuXYDwuc9dgkHMfmxV3BBFwYp3DprmAAhyeVujmkw/pYddINwaEO88l5E1pKplsvlq
	 Jourj3qhrxdtSCFVycXz0yd1P2O38YVJI9iolWPyacxCWGCqh7AgtGj3Kkv3lVSJmrWlF
	 2HUqox/AtHw7yfw801Eh/kzc3fzfJyt+o2AlJllibo7/UM+vjLPRRW45Ud94p2uWBkynV
	 hjA9OGVKace2lz40itcYxckc1E5J0UHn/WQC63KFJMAUVYkP1elh5GQA2r8s95U6H5NrZ
	 vpplrDVhOJvZcEaO4OnxK9eIS8rGqI+4UK0O2/mIDzir4awlC/ahQz57P3eflFiz/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDfsOcwf;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E380B606A31F
	for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 10:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E380B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDfsOcwf
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a81651150so24072966b.1
        for <netfilter-devel@vger.kernel.org>; Tue, 29 Dec 2026 02:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798541894; x=1799146694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuxZns6NF+mM27nZXq8oELFhiK/vkz2vjKh9BYXFsrU=;
        b=ZDfsOcwfN+Hx6eON3xFDyWogcndVqUPPPgTDZAS3cEHM2VvezXyC/gU7NO8IS10+gg
         kYe1slNBhKnqGV9SNdSFxAFM1x7OxWI/vy2nmlH1B+aXRosZUtOrEO9HvPu2y7OFJ+ys
         Me74cQjV95G8FZUq3g+xGWiCQPAXqvOlpTiFZ2RE3ZdynONYLywoy8rCPEFAnimfEJ95
         02I2cbRw3YmK0sn5CcLDiggK+8O6jtjFsBhjykB4BLOSq8lKC6c9VYU6OjyaH3g3kdyA
         saBH+xe0b0ky63z9TiKQtJJWDz7aWVu08jnD9vkokFq0rcUagSkDUtLTYMPWbrNJjW1U
         EZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541894; x=1799146694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuxZns6NF+mM27nZXq8oELFhiK/vkz2vjKh9BYXFsrU=;
        b=s6+y/h95IakJkDXOkG+8VcTMp8IWi5DRZzLJuc/qWOgvx9rxczqUD9Za5UoTXGE60N
         pzY+f3GLZw7ZF2OpNyqtGQuKy00eEdN356gQom+pzRzKQ7JOjSjpNDu1nqAluk9YuMcr
         0Y9a1vmo7eI0g8gYPmZ4ZismDQV+Ne4cg767LcaXexwx45cZh52dzyK4KF7uZdGmlUVf
         02CJBTrukm03KIefs047jrxjxFl8XfYZm92o3PW9RmHJgU3r4tkYt/bJdCoqpdOAQGxl
         2wdWzLNVeTiYXfscHqHIAET6DP+tcy9koGcQITo/TFepgv9J1JRlbi6ed/jbDR1cu6Cz
         T4qg==
X-Forwarded-Encrypted: i=1; AL+hErGad0D60q7ZIQaGzU5tBqBymNeUmRpEvxu+V0q62I9B8ukYbAxASVlrS86Ox8XTh1cdKXNKyed6t3oV2syJPlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmyuGgyN/0wE+78kCGpX3QtZGj9GA0Q4RcGVMl4Hq5WLg9ZLaV
	pC310D75LR/EWKBJW7d2Bv+zL4AkTe/CcIMT0E1PFD7Y44lKVx9I+4xZWROT7KZyIPkFQw==
X-Gm-Gg: AZFdTZcg1tha1fnN0Zn04qmfmhjF5COMacXdplEBISKIHhBaPhIi0tpQbVnPCF3eYYU
	J5z94UD4VJ+9xXTANRxgtU40XxM/+XyCZcDGFN6xQwO7tWz6HZ+8ijpLs9xKliLIVjZYwPH9jJp
	MI5j88RyYR5/ulnfWjHLsdYQrgfaWPWRlBb5MMlgH6tu64eAcVdyWbRI5Tabj6VzyWBjaCqbleB
	fP4aCfYbWEkEFgRB88DhdHJ7LHZ9X01LPKbbpTSYnq2wBhKv5Mylp5auF2XtiQbHqoTVW58mPSv
	/t+RFC3I3+PDBHlevSfudTOflHUo81so2WQq0jsynJFn5mqFkihMeoKUa1dmIZSLS+hcwswm2mi
	wZTHzSvftlR2CT3wx/SQuOAR59TjJtfjNDZ7ysJY4nl8m/XOUi0G3gS+dsMucwekYgu7Nvv/voU
	cmpIxiP/fy6Kk4UEdoMRD1wmmPmGZDGTgTJCJM96IqFdenwFiHKPCIy7fFSRbHCXkIR+LYr8I+U
	L15dd5m5LQRyPv2ri6i66dXVSKYrJLtnE6WL+tlY38eysOmm+INDKL53MTbRqRPwjtlglt8oLQH
	wNexeeTc2DJHuYEPunXjVA9B/CoA/24vtTZ3kSdIsj85dg==
X-Received: by 2002:a17:906:a49d:b0:c27:420b:7c79 with SMTP id a640c23a62f3a-c59ea957a55mr1280594166b.48.1798541894049;
        Tue, 29 Dec 2026 02:58:14 -0800 (PST)
Received: from Csonic ([2a02:8108:8721:1300:46f7:9fff:fe45:1ba1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm697129466b.70.2026.12.29.02.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:58:13 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>,
	John Morkel <john@morkel.me>,
	netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v4] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Tue, 29 Dec 2026 11:58:11 +0100
Message-ID: <20261229105811.4420-1-1904cruz@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228230337.983633-1-pablo@netfilter.org>
References: <20261228230337.983633-1-pablo@netfilter.org>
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

Hi Pablo,

thank you for v4. I tested it on nf 4fce10a18a46 in an x86 QEMU VM, with a
netdevsim that was given one simulated flow table for all of its devices.
Idle flows are now removed completely, and lockdep is quiet. I found three
remaining problems. The diff at the end fixes them in my tests. Feel free
to fold it in.

> +	if (unlikely(test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags)))
> +		goto out;
> +
> +	flowtable = offload->flowtable;
>  	net = read_pnet(&offload->flowtable->net);
> +
> +	down_read(&flowtable->flow_block_lock);

An add that waits for the lock during the flush has already passed this
check, and is then installed through a device that is still bound. I made
each FLOW_CLS_REPLACE take 250 ms, removed a device or deleted the table
while four flows were being added, and started eight more flows meanwhile.
16 rules, two for each of eight flows, were left after the table was gone
in 16 of 16 runs. With the check under the lock, in flow_offload_work_add()
as John suggested, none were left in 16 runs.

From reading the code, the goto also skips NF_FLOW_TABLE_STAT_DEC_ATOMIC(),
so the count_wq_* counters would stay too high.

> +			num_flows = 0;
> +			continue;

After -EAGAIN the walk goes on in the new table, but the rehash may still
be moving entries from the old one. A flow that was collected from the old
table and is moved after the walk has passed its new bucket is not seen
again. The reset drops it, so this flush misses it.

To hit this reliably I slowed the rehash down to 40 ms per bucket and
deleted a table with 40 flows while it was growing. 34 to 54 of 80 rules
were left in 8 of 8 runs, and none in 8 runs without the reset. A flow may
then be collected twice, but the second FLOW_CLS_DESTROY just finds
nothing.

> -	if (nf_flowtable_hw_offload(flow_table) &&
> -	    !test_bit(NF_FLOW_HW_DEAD, &flow->flags))
> -		nf_flow_table_offload_purge(flow_table, flow);

This also cleared IPS_HW_OFFLOAD. act_ct can free its flowtable with flows
in it. After I removed the last filter, all 12 connections kept
[HW_OFFLOAD] in conntrack in 3 of 3 runs. That does not happen without v4,
nor with these lines restored.

One gap is left with the diff. Your new check covers a refresh of a flow
that was already flushed. Under traffic, the rules can also add a new flow
after the flush of its device, and that one is offloaded through the
devices that are still bound. When I took one of the two devices of 12
flows out of the flowtable, with 100 us added per FLOW_CLS_DESTROY, some of
them were back in the simulated hardware table in 8 of 8 runs. My earlier
patch 2/2 for v2 closes this [1]. I have it rebased on v4 and tested, and
can send it if you are interested.

I have not run any of this on real hardware yet. Analysis, diff, VM tests
and this mail were done with an AI assistant (Claude).

Thanks,
Manu

[1] https://lore.kernel.org/netfilter-devel/20261228123005.9087-3-1904cruz@gmail.com/

--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -797,7 +797,6 @@ void nf_flow_table_gc_offload_cleanup(struct nf_flowtable *flowtable,
 				DEBUG_NET_WARN_ON_ONCE(1);
 				break;
 			}
-			num_flows = 0;
 			continue;
 		}
 		if (tuplehash->tuple.dir)
@@ -836,6 +835,7 @@ void nf_flow_table_gc_offload_cleanup(struct nf_flowtable *flowtable,
 static void nf_flow_table_do_purge(void *ptr, void *arg)
 {
 	struct flow_offload_tuple_rhash *tuplehash = ptr;
+	struct nf_flowtable *flow_table = arg;
 	struct flow_offload *flow;
 	int dir;
 
@@ -847,6 +847,11 @@ static void nf_flow_table_do_purge(void *ptr, void *arg)
 		return;
 
 	flow_offload_teardown(flow);
+
+	if (nf_flowtable_hw_offload(flow_table) &&
+	    !test_bit(NF_FLOW_HW_DEAD, &flow->flags))
+		nf_flow_table_offload_purge(flow_table, flow);
+
 	flow_offload_free(flow);
 }
 
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -995,6 +995,9 @@ static void flow_offload_work_add(struct flow_offload_work *offload)
 	struct nf_flow_rule *flow_rule[FLOW_OFFLOAD_DIR_MAX];
 	int err;
 
+	if (test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags))
+		return;
+
 	err = nf_flow_offload_alloc(offload, flow_rule);
 	if (err < 0)
 		return;
@@ -1051,10 +1054,6 @@ static void flow_offload_work_handler(struct work_struct *work)
 	struct net *net;
 
 	offload = container_of(work, struct flow_offload_work, work);
-
-	if (unlikely(test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags)))
-		goto out;
-
 	flowtable = offload->flowtable;
 	net = read_pnet(&offload->flowtable->net);
 
@@ -1076,7 +1075,7 @@ static void flow_offload_work_handler(struct work_struct *work)
 			WARN_ON_ONCE(1);
 	}
 	up_read(&flowtable->flow_block_lock);
-out:
+
 	smp_mb__before_atomic();
 	clear_bit(NF_FLOW_PENDING, &offload->flow->flags);
 
