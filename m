Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577474;
	b=szAMZlSvcqws9pPJYtXONx6hdohQXo9O868eXK21+cIh10Y5ycc1WFP3zO8qKW8ybmXh
	 5eC1zOX+9EyM9FcPr1ozndBqqgARVWdhEvt+2N2OtQzqHWkA56+OEWwtvoP2QHaks4YXL
	 cOuW3NuHuYEZzCHYe9AiGgiJejdb7KL1JdlByN4nrbQf6OfclAAJoGqVgUsUqyKE9fVrz
	 36aRTuRmTKkEid4l+rhvE43dDwEJznFCOcwFy1+Rn3nKzm/vhZ0MY08CJQBHYEdM2ttkG
	 aRcxLPui6SXm693w7MOFLDV6gEq80ONPiHFxBX+dz2GKJk7cu7DUOswtVbCDGnCs7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TBGgmBgSUPYdwGe0JUy0IlalMwA+Qjc+vf81QQ2JrZc=;
	b=ryBsPNY0v67FTzevnOxRpWPQ2UFgPRFzpHe8sxmO18SQt9KhApni2oWj7oskftS/CPuD
	 lo4Pno/4qavZPTveSoWN7/2UUsuHBZufMjtplxPDIvqkU5F7rhTPHGN4xel9YrpWugoEa
	 81JZo1umGOw17Xcv/wTEU794gXfeg9mc9NfcEUePNF06aTeDoYNBSr4jifpv8XzdPxJ5n
	 kPFabUW1RgtUKiuosSVExkbwrW2z5b6/HtjIgbUJAsIyRP07WLo7kmZVyb1SV3QR/CWLa
	 M2H9RI0DKLDs9+PmQx8MLNqeuQA8g3pmeW+wEu3Aif6D6dCcf/WcOQXYDAwNQqB1stg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVdx+xHy;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB10606A31F
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 17:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVdx+xHy
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so85311e87.1
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 09:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577472; x=1797182272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TBGgmBgSUPYdwGe0JUy0IlalMwA+Qjc+vf81QQ2JrZc=;
        b=hVdx+xHyfOmHbfuBVzlTsX2LJV1e2MMrQvFGs2xiljNTXjfeB71w6WT9SLA8o9O77K
         R3ZxLM6awFl9ul/GzPcm7QMwhfisbvNBqgUjIxxPiUov7slFyuDsKV1+nn6VIJzfjq5Q
         8iUpFB0vt4SrA83ZHvxfbIR847+M9qtRF8PXs9jtAAoJH0OX7WduVMnMitreyeRQybnF
         WUaaVjCQPLIzrHU4YsR3JHc01LS13ADsGiI36vr0rLP2HVG/ZdY2GKMbiGNv/TJlPPI8
         Qp8QdWox2H6/N6v/Epw4yB2pYOD9fExizS0MePk8gJD9adXZ+GUsNhXYQoliq2Ukl9UD
         DCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577472; x=1797182272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBGgmBgSUPYdwGe0JUy0IlalMwA+Qjc+vf81QQ2JrZc=;
        b=tIPZ4G/H5vI1k8qaHiupP9BO/fzf0tBwl7E0xUI82UzvmdhcRuvek+L91MWcYNTr4z
         M5XdOFft1Xt9EFhlJVWSr6HfGB6JnR0hhub0/vvqCi6gM27J606XaZGW0U/hmGd7jUQo
         sQKnLzE2OeIb8AQBqLRgMBtjXLCg15Q+cKFGRLsho/QuGdlN3C1jFtvwrlKHRTcmLlAs
         UNqdmIz1xVKK18PiSgPEbTiGn8DX0WYc5wyEHTewDzLet/JhOr1N8+KodpZHA8KnBpSd
         LLqPzv8lxLQHf4FDaaj/bLBiiyPNxN8sVdumnSb3MK787rIqIk9Z2xL3FWc0uNy5Lx2r
         G0Ew==
X-Gm-Message-State: AB4q+uHJKDkDJB9vIWcervHh0FiNfF4Vqaa0254+stxRwO7h/IA4DCeP
	K8OT7XQEtfQvYUsO/pbhwTTpNR0ErbEYBlmZMrU4ClG8fqq1AfFNGTReKUsZ3z6RxME=
X-Gm-Gg: AZFdTZf3E5WfcsrKdVo3t/5KpEIo6B2DtY4FX4hHocwh1sKEkEPtcrC/lH4NkwLngnx
	svCeM3k8JsZsRU5Pu/CIXxUdE89crg+IK1xs2IAYycrL/ytxMC83/mwCngYVORCIFcIypqtypHA
	dvfl/TEoSH9W0a94MD6wrYED1fu9dxpCe3krvTCs4yBHbkteatACokO2L7tjUNtMnzcx5sOPmTt
	EoBydaqE4I67KkzYILl+X5dEgDGp+4U02OH+TlZ9XuXMnl44PII79YqC2dLUlKmtST7mNOcpypJ
	x1lMIhx8ik7t2p+eFmaNYfVD6Y1WTmofhzIg8cp7BHNWyP/1RSSNoP53PJHGtIaDX8vR6p9JU+8
	E9KF9emK5PxrivbBKLdUc96iVWtQ5hKrU7deRpg9s0goOJQNkYUsw5tmnOUvb1jSKScqHdfO+WE
	sVFfzw1Z0yzbrBdSOScl1d21GWdFNPZ26nPPTUtma5C8n2/9UzyPrhJjYJSOgJVP4hgoXX4Zyr/
	B6hnfm2Z0zmt5e5ICLE2ikR/grVQ9dCjXwUpV8OTbVgk2kzxlc6C9wpWPAfdWVO2SgIaWtQ8VFy
	rZH5+rFFtvZd7LrupuQb0TfnLX5v0oS4G/KFv7MpTxywcgl+g3wxKUvL+H4N
X-Received: by 2002:a05:6512:2396:b0:5c3:973c:d9f1 with SMTP id 2adb3069b0e04-5c3973cdcdcmr487483e87.38.1796577471884;
        Sun, 06 Dec 2026 09:17:51 -0800 (PST)
Received: from whiter.lan (93-44-241-198.ip99.fastwebnet.it. [93.44.241.198])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39b76554bsm480147e87.83.2026.12.06.09.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:17:51 -0800 (PST)
From: Dario Andrei <wouldgo84@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	wenxu@ucloud.cn,
	coreteam@netfilter.org,
	Dario Andrei <wouldgo84@gmail.com>
Subject: [PATCH nf] netfilter: flowtable: fetch hardware counters before removing an offloaded flow
Date: Sun,  6 Dec 2026 18:17:37 +0100
Message-ID: <20261206171737.2174019-1-wouldgo84@gmail.com>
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

With hardware offload and the flowtable counter flag, conntrack
accounting is only updated by flow_offload_work_stats(), which the gc
queues once 10% of the flow timeout has elapsed since the last refresh,
so roughly every 3 seconds with the default timeout.

flow_offload_work_del() removes the hardware entries without asking the
driver for its counters one last time, so whatever the hardware
forwarded since the last refresh never reaches conntrack. A bulk
transfer that closes right after the last byte loses up to ~3 seconds
of traffic, which at line rate can be the whole transfer.

On a MT7622 router (mtk_ppe with accounting, 6.12.112), a 100 MiB HTTPS
download that is closed as soon as the body is read ends up in
conntrack with ~40 KB in the reply direction. The same download kept
open for a few seconds before closing is accounted in full.

Fetch the counters before removing the hardware entries when the
flowtable has the counter flag.

Fixes: ef803b3cf96a ("netfilter: flowtable: add counter support in HW offload")
Signed-off-by: Dario Andrei <wouldgo84@gmail.com>
---
Notes (not for the commit message):

I tested this on a Xiaomi AX3200 (MT7622, mtk_ppe with accounting)
running OpenWrt 25.12.6 with kernel 6.12.112, nft flowtable with
"flags offload" and "counter". The test downloads a file from a public
mirror through the router and compares the reply bytes in conntrack
with the IP bytes received by the client (rx bytes minus 14 per packet).
On 6.12.y the patch needs a small context change, since
flow_offload_work_del() does not set NF_FLOW_HW_DEAD there.

conntrack reply bytes / IP bytes on the wire:

                                         before    after
  100 MiB, closed right away (x5)         0.04%    101.2%
  100 MiB, 8 s idle, then closed (x3)     101%     101%
  60 x 10 MiB, 6 at a time, closed        0.3%     101.2%
  100 MiB, 40 s idle, then closed         101%     101%

No new kernel messages, no PPE entries left behind after the tests.

The extra ~1% is the L2 overhead the PPE includes in its byte counters
(Ethernet + the VLAN tag on my WAN port). It is the same with or
without this patch, and it is what Daniel Golle's RFC about the byte
counter semantics deals with.

One thing to know if someone tries to reproduce this on OpenWrt: its
mtk_eth_soc carries an out-of-tree accounting patch for L2 flows that
returns stale cached counters once an entry leaves the bind state, and
counts idle flows several times over. With that bug this patch alone
makes no visible difference, so the "before" column above already has
the driver fixed:

  https://github.com/openwrt/openwrt/pull/27266

As far as I can tell mainline mtk_ppe reads the hardware counters on
every request and is not affected, but I could not test a mainline
kernel on this device.

Ahmed Zaki's series "Update (DSA) netdev stats with offloaded flows"
also reads the counters in flow_offload_work_del(), for the netdev
stats only. The two should not get in each other's way: if that series
goes in first, I am happy to rebase on top of it.

I can share the test scripts and the raw numbers if they help.

 net/netfilter/nf_flow_table_offload.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6..a233fbabd969 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -989,15 +989,6 @@ static void flow_offload_work_add(struct flow_offload_work *offload)
 	nf_flow_offload_destroy(flow_rule);
 }
 
-static void flow_offload_work_del(struct flow_offload_work *offload)
-{
-	clear_bit(IPS_HW_OFFLOAD_BIT, &offload->flow->ct->status);
-	flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_ORIGINAL);
-	if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
-		flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_REPLY);
-	set_bit(NF_FLOW_HW_DEAD, &offload->flow->flags);
-}
-
 static void flow_offload_tuple_stats(struct flow_offload_work *offload,
 				     enum flow_offload_tuple_dir dir,
 				     struct flow_stats *stats)
@@ -1034,6 +1025,21 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
 	}
 }
 
+static void flow_offload_work_del(struct flow_offload_work *offload)
+{
+	/* Fetch the counters that the hardware accumulated since the last
+	 * FLOW_CLS_STATS request: they are lost once the entry is removed.
+	 */
+	if (offload->flowtable->flags & NF_FLOWTABLE_COUNTER)
+		flow_offload_work_stats(offload);
+
+	clear_bit(IPS_HW_OFFLOAD_BIT, &offload->flow->ct->status);
+	flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_ORIGINAL);
+	if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
+		flow_offload_tuple_del(offload, FLOW_OFFLOAD_DIR_REPLY);
+	set_bit(NF_FLOW_HW_DEAD, &offload->flow->flags);
+}
+
 static void flow_offload_work_handler(struct work_struct *work)
 {
 	struct flow_offload_work *offload;
-- 
2.56.1

