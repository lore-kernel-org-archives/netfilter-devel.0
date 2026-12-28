Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461036;
	b=wGeqkhb0Nt8oYbpYASNbttkQZmRL1yTezFrknEDC/xoPiofOExs6F/IHZhRsyK7dBc1y
	 81AQ68NMzTtc0A6e2IQuTApuRRCfS8zqCIDH7k27Ei9i5mPOq6t7VUfmHQwFDq2ey4o2g
	 yu8Riwak2SSyRNCT9NPZzhm0NTFVrUCJBtZQfFzGaEXnl5Ovk5a8zulVdCwtOCpmkx1KZ
	 CN/AFWfg3c0kEoICyRLhpcdOX5ZhkGwdpF/jt/u1Ax9Lu+5314hDIwhVJmxSq76V006bC
	 7BGAKBt4rAXMV3oidFeFSgc7nliWUG39W0gTDBuIrQZijguYoWB1DlFKnOizU4KlyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kXB0NTGA9dLJHxWFPDItIv94/fhrP0nSkSgnGkoYRxc=;
	b=Zuj1KRA81vrO1Ex4FGtCpyqfOE5rg4ooY1Sv3uL1DCBsMzFcuO6KScu6W0jek9XZqDIg
	 nVoDXn7mYuA3Cb4dffQma+ZiVmw36cPCxjtEFmQ8L6Jw7RNmvpPctH3AfC5uqo+lDXIHI
	 sz6iWbmO/RIL0KFJwFvzzoQIL54wSan3aL0YhyzJLgYd/S1qLU6aC6IanlyaPEBizUOxo
	 zjGyfvvMyeElFublY4grvO09rKJv3YCgquYTjL05E/YNzn99fU4Muo1yNobY055FmvHNF
	 5K2F3R29ZNT5zIY2Hn+kXgO/jajn7fTorp4aaoPbzHyRFqLu3vEM+MJ0XXe7X6LYtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyG0UHDK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C170606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 12:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C170606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyG0UHDK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3901832f8f.0
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 04:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461034; x=1799065834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXB0NTGA9dLJHxWFPDItIv94/fhrP0nSkSgnGkoYRxc=;
        b=cyG0UHDKT8/cpfSyQKqw+qMPTcIzXf0aYI3HY+omcveQYlAAEp3hZw+UfQGxpcCLNi
         rAk5+tI3VM7w79fglpB5mkIxL8sfKz0zpHRkIN60kgHS1rvOF1FM61G5XOYXG/OLm3pJ
         /AEKH9VVQB7laZf3qjDGmen87OkQ2lCs/28mjzQQXc/gu7tlAGIMHu/VWbBSo9Kb2ggO
         bB8G0EHL1FiRVli7F1yvMim6U/Bbhy6n9zMUOrCeGJx15YEqNk/7Q9u658iqK0EDkIXw
         O482oRSTeJG8nklSVrk5MsNxAHQunnGJAEixkWh171hjFQHD/YkhoLpEcH75RddBNu8u
         t2Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461034; x=1799065834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kXB0NTGA9dLJHxWFPDItIv94/fhrP0nSkSgnGkoYRxc=;
        b=kwY4sUfTsrmYtO7DNe2UEUNnHDExa8V6bnmARlkVQaikyLOzdFFIQDRof098BMqbGS
         2P42t03csQqW+mO8Q869iWEkj/aJYJlxAgccnWn0xEX37IT9k8AZTkf/7dX+z68eJQCI
         kLOGOjz9kyPC4SiShS/QgE6h/N0Ka8Tt2Qrrnm3iDNto1/Ua9QaQbJ14bVHAFvPWIuIU
         wp32xBvTv0vukTcrGz0GPi33hqphCOitVmDPBI7cGxgblEIgZ63uuT+Wx5NF8BXQJnqo
         OHkvgWcPv3s8G8ncwNUHPFQQRDwEEzaANnd1Z6Wk2lO5lYNVDyQupx4SkcOVNHyeHUAV
         wo3w==
X-Forwarded-Encrypted: i=1; AL+hErGLjbnft4L5g4wWpzpEBv2laXO/WDeQ65MbehkfOUVHOwUCoLc8OekdrDQIjESnHNXupK/MFBMmb+AfZ+NJGOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1BoDHIUR5QSdphjv5HyOLKpy48Oh/OVdebG+tn5et6GCmuwBk
	1bv2cDZSd7QRUWbvBHp8uRplrNGYNkFo/J5VCp1msq/34BC9WY4Jml4KT16QtVkB
X-Gm-Gg: AZFdTZe+d8u30lFMDU10ffZht7HRPDiSchYKiKAAZtXty7bf+hTGEZj7YOeHtem8c5l
	ntCUtAuwev1n7K9MbyUrJBbkpIHf+AlXbCDKXlA5to4TTuDLj/mQfCNlkci1SMO6Gb0YtrNYMVi
	0nuakrG8egkRql1ZCsT+IsMxRC8Ggmw0kdAZp0KxKFHpTTBbzvGBEv+TW29aLc8fvbe3zXSlZqv
	Q5/Bh+YO0jRuOlTKfqeRBzCKC/zt9/t+HgZkBWtIFjXrryG5k4uIgmpKtdx8djFp1Z3PnoFAZqh
	GNbBuM1lrOdOflSagi7aQvh3xXJvYt1PR7NfmPS8d/kQZE50NuqLS1NHBUOWmV4QBW3g6pgLkcU
	hUjrqJ+BpjSXKhEOVEUZ3wYc83iMRep1qmZrDHjBgENYh1JjCERH5xWLQbOTztr4e2B09EW7D26
	Dn2uzoMJsjDCta5xdzIVJMhYwzRPcAvFqqFB5seJPhvXyA9iJNMHg7ZvKVM0rTgr269XyQYSojD
	wEt7q+WEVZHjomcUWsLbClYzPWyPmu7UANGlvyy5CImkc4H+2ww7g7IeDdzi06M/JnNdxGReZoh
	mjJ2Akz+1aBYHZ/Yd1i6zA8sxgHTCHVfd0DlfpLtwGXIJOyp+JmVIR5qEh9F3lRsIg==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr17908682f8f.57.1798461034247;
        Mon, 28 Dec 2026 04:30:34 -0800 (PST)
Received: from Csonic ([2a02:8108:8721:1300:ab1:5540:f777:5b57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm50932984f8f.46.2026.12.28.04.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:30:33 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: John Morkel <john@morkel.me>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	netfilter-devel@vger.kernel.org
Subject: [RFC PATCH nf 1/2] netfilter: flowtable: install both directions of a flow under one lock
Date: Mon, 28 Dec 2026 13:29:59 +0100
Message-ID: <20261228123005.9087-2-1904cruz@gmail.com>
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

A worker that adds a flow takes flow_block_lock for each direction on its
own, and sets IPS_HW_OFFLOAD_BIT without it. The forced flush at unbind
can come at any point in between:

- Before the first direction or between the two: the flow is flushed and
  NF_FLOW_HW_DEAD is set, but the worker goes on and installs it through
  the devices that are still bound. Nothing removes it from the hardware
  again, since the flow counts as dead.

- After a direction was installed: the flush clears IPS_HW_OFFLOAD_BIT,
  and the worker sets it afterwards. The connection shows up as
  [HW_OFFLOAD] in conntrack until it ends or is offloaded again, although
  no hardware handles it. Checking NF_FLOW_HW_DEAD for each direction is
  not enough here, one direction that succeeded before the flush makes the
  worker set the bit.

Take the lock once for the check of NF_FLOW_HW_DEAD, both directions and
the bit. The flush holds it for writing until NF_FLOW_HW_DEAD is set, so
it now sees either all of it or nothing.

Tested in a VM with lockdep and a netdevsim that was given a flow table:

- 500 ms to install a rule, flowtable deleted while four flows were being
  added: all four connections kept IPS_HW_OFFLOAD_BIT in 20 of 20 runs,
  also when NF_FLOW_HW_DEAD was checked for each direction, and none in
  20 runs with this change.

- Workers held back before the lock, one of the two devices of 12 flows
  taken out of the flowtable and added again meanwhile, flows only
  offloaded between bound devices as in the next patch: without the check
  of NF_FLOW_HW_DEAD, 24 rules of dead flows were left after the table was
  deleted in 8 of 8 runs, and none in 8 runs with it.

Found by reading the code with an AI assistant (Claude), which also wrote
the patch and ran the tests.

Suggested-by: John Morkel <john@morkel.me>
Link: https://lore.kernel.org/netfilter-devel/010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com/
Signed-off-by: Manuel Garcia <1904cruz@gmail.com>
---
Applies to nf 4fce10a18a46 plus "[PATCH nf,v2] netfilter: flowtable: force a
cleanup before unbinding flow_block".

 net/netfilter/nf_flow_table_offload.c | 39 ++++++++++++++-------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index f58fcf0366..53408b662a 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -978,11 +978,13 @@ static int flow_offload_tuple_add(struct flow_offload_work *offload,
 				  struct nf_flow_rule *flow_rule,
 				  enum flow_offload_tuple_dir dir)
 {
-	return nf_flow_offload_tuple(offload->flowtable, offload->flow,
-				     flow_rule, dir,
-				     offload->flowtable->priority,
-				     FLOW_CLS_REPLACE, NULL,
-				     &offload->flowtable->flow_block.cb_list);
+	lockdep_assert_held_read(&offload->flowtable->flow_block_lock);
+
+	return __nf_flow_offload_tuple(offload->flowtable, offload->flow,
+				       flow_rule, dir,
+				       offload->flowtable->priority,
+				       FLOW_CLS_REPLACE, NULL,
+				       &offload->flowtable->flow_block.cb_list);
 }
 
 static void flow_offload_tuple_del(struct flow_offload_work *offload,
@@ -995,20 +997,27 @@ static void flow_offload_tuple_del(struct flow_offload_work *offload,
 			      &offload->flowtable->flow_block.cb_list);
 }
 
-static int flow_offload_rule_add(struct flow_offload_work *offload,
-				 struct nf_flow_rule *flow_rule[])
+static void flow_offload_rule_add(struct flow_offload_work *offload,
+				  struct nf_flow_rule *flow_rule[])
 {
 	int ok_count = 0;
 
+	/* A forced flush holds this lock for writing. It must not run between
+	 * the two directions, and nothing is to be installed after it.
+	 */
+	down_read(&offload->flowtable->flow_block_lock);
+	if (test_bit(NF_FLOW_HW_DEAD, &offload->flow->flags))
+		goto out;
+
 	ok_count += flow_offload_tuple_add(offload, flow_rule[0],
 					   FLOW_OFFLOAD_DIR_ORIGINAL);
 	if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
 		ok_count += flow_offload_tuple_add(offload, flow_rule[1],
 						   FLOW_OFFLOAD_DIR_REPLY);
-	if (ok_count == 0)
-		return -ENOENT;
-
-	return 0;
+	if (ok_count)
+		set_bit(IPS_HW_OFFLOAD_BIT, &offload->flow->ct->status);
+out:
+	up_read(&offload->flowtable->flow_block_lock);
 }
 
 static void flow_offload_work_add(struct flow_offload_work *offload)
@@ -1020,13 +1029,7 @@ static void flow_offload_work_add(struct flow_offload_work *offload)
 	if (err < 0)
 		return;
 
-	err = flow_offload_rule_add(offload, flow_rule);
-	if (err < 0)
-		goto out;
-
-	set_bit(IPS_HW_OFFLOAD_BIT, &offload->flow->ct->status);
-
-out:
+	flow_offload_rule_add(offload, flow_rule);
 	nf_flow_offload_destroy(flow_rule);
 }
 
-- 
2.43.0

