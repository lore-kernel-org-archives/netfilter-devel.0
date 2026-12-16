Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388416;
	b=z2BuIQH4HOhW0I75tIg2P7TZdNQqYietl1JDc2TZAgmW6evtYxbk2O8kBst/is0gc16n
	 n1dpCq9e2JUH3a1lpGX5sv9f/NcT8sTcn3q7lTTOtVN3RCrrZHYmXuBhgxY+JphtCETqT
	 yAitrv19YzTXz7GDcLOsFKBwZK+5/SP3psjPKndJl0S2Q1N6ERCu9aBOl+S5xyJcHZUGt
	 JOfH2S6ihQ9Pc9DZHYIH1sMqlLk7d7TN/1rUE1CgngADYoQuNnRznv7Q9+C+CxexrTLoJ
	 BusP9eTM88Weoth7uEziiNYFfrKJny8Dg1OOHv3bRyOOK+fFok/RblLA1FKVMASFFpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lq3XasIf1alS7fxeAtJ6lsIlj6a4kTwLLxeiVpSoChI=;
	b=OG+Z1sQtq5pCnxDzFC3fIt/M+Tk8iiLOqfUdKh9oWtHNMqnusc9939QXyg6YlcIojuUS
	 tlh+NQ5R+1gxINPxNfcMDAtjAeq/6vMyRP4VCqBSlGToN6lII6r/FMjHFA626ObHPSkOc
	 m23ai+Hlq6QKKBYctD3z61qBl9p5KBVcZoOxDQtFgHeMkVR/12i7FMdHnmusSbIQ9cQjN
	 b/qaXZJkTVKNj8bSV1Ya5QM25o8EwlfwXfq7TrSy+iCplZ3zfMzPKdv78oaZ936S02kkY
	 SymUz3Qx4BuncmQWYpnKSomIotWAhwAuLNKZsTVwbrArEPb78oVytKdC8SLIeJ6KZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfm0KjS4;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BE0606A684
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BE0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfm0KjS4
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5336a723adso64495666b.2
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388410; x=1797993210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lq3XasIf1alS7fxeAtJ6lsIlj6a4kTwLLxeiVpSoChI=;
        b=pfm0KjS4QAjI4mOi1ij5uT/4n+0tOI3hrtF87MeZldfcQqnH2i1WG0otYFuW3lR+zq
         sSj5X7fSY9iAooYW2p2HJo+IjXxg303MN3m8pNNjQp1eyH6rRE4qeXIdfIrW/jE9YoRn
         /evXlo680i5wIot8dqgHg+y9UtcmVkAK2IlrGNdKVuGCHmt5hMe9lvpdQXixM4A+w3qV
         4wKXThVSZiiDfbWfic89j1zYIcT+HOzpkWNit4shQvDF/qTtgghQHQNF+PM5nDjk4rHb
         Ex+ANqh3i0zLiUmE3CZx86ktOlmHKBg8xfnTySzoPXmAcTxvLEyFqukgDKUumMIZMtEC
         w+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388410; x=1797993210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lq3XasIf1alS7fxeAtJ6lsIlj6a4kTwLLxeiVpSoChI=;
        b=C3gi9BEUuDwcOqC99J8K7mFichOOV43yCjOeJCjgWCsoY9L0+q+ygIhE5elcupFpBp
         EoxkylvoGp4y8Zxc+aD+JkO8d8+/1fyFolZHHMy5p7BUKgV+x4hFt++j5/xtW9UqCgHj
         3ldti4pagGiTqvLq2xVuJWfbvcsWRu1ez30i3YGoxHt0bZTvn68K3Uztkpt6yMw0yV52
         XEIBKIpHfH7AYIAxuJr8r2k8ME8EHISpm/UPz0sTWwN0ttmw9ggXUaGlFocZLJa8PwlN
         k84/p1E5kW3/FN58zaV7mLfRzO7E43mt8AFB2CGTWROO10525MFe8mcNL67NoVGtwAtg
         XiuQ==
X-Gm-Message-State: AB4q+uFyu/lR1GxmfowMy90QR0k4WJeqduIrxzN7qhNbwLPP8rKzYI0s
	0vKHQJ13VLSNQJ7h7Nm83T+jsqwY4b0bOpBW/rJ7vpVMvvY0AavW6wGJ12lvdY7gX6k=
X-Gm-Gg: AZFdTZc/WBVy0Tp1IZvByLfTMKStC/jAe+FKGzMEKJXjL67VrIqmzuN+9LbCyIAxDqj
	33n90NzyuctqbA9c/I4MdlkJ9SY3SZdrNHyx3+FD3eXj7hh829V72vNsFEZyFiNMuMsi4WAIc/u
	2BdsgS/Gk5GNV/q6t9rhqPUMXxyGYxW3cxzt4aRXx7+UMzXRhzFwz+5t53qq1CYU3HVamGedg+p
	DV9ShiYfUMEkOXjgr6PQfIhuBj8jdEPBCiMGeYQcyKyxlB+yDBfHi86QYxoIr3y2FT7G+G4N++P
	Qu9rW4Ro1UyajRaASde2b5r9e+jy3x2YS5xzZlWxgUX1Z54toKi1OqAjwYd8+Yk4MIyf2zpw2nC
	aGCU3VinEJU6SF0LnQ1fCFk3A7oLOMMpaeG0/l/MKf9lxzU/csMNphUqmoUIzHe3M09BMc65PV4
	yPQtiOvgv6eSiAuYABAoXmgbr2fiXcy9QR4P2O/4G6az4lKOdj9VUU5u7pxXBODEX4lENPICRxF
	LDCvFBjZTQTm7HQnlooMAefKC8+e3mB8BplA6+nCiWlNAEGazHy9LiGUoJVU+RhsXBiVZd9jLhZ
	TS02CIuROhuVoycNtAR0z5QR7oPJMKbJxfplYkTWSsK8nI3tj13ObPN1hU3M4OL08loyJwQYxwI
	EN8yhyqzb/aLpUxJn6WZ3suECISLoChK0zgA4EvozfXTtaTuudAZYGLCgqr+wf2G5uypNDkmoyJ
	KhZ98n4Nk=
X-Received: by 2002:a17:907:968f:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c566e598670mr114095866b.33.1797388410434;
        Tue, 15 Dec 2026 18:33:30 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:30 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 3/6] libnftables: only initialize netlink batch when commands require it
Date: Wed, 16 Dec 2026 05:32:21 +0300
Message-ID: <20261216023224.49556-4-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216023224.49556-1-GermanAizek@yandex.ru>
References: <20261216023224.49556-1-GermanAizek@yandex.ru>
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

nft_netlink() unconditionally called mnl_batch_init() (allocating a
2 MiB + NFT_NLMSG_MAXSIZE batch page) even when no command in the list
modifies the ruleset or writes to ctx.batch (such as list, get, reset,
describe, or monitor).

In nft monitor mode, this 2 MiB batch buffer remained allocated for the
entire lifetime of the process.

Check whether any command in the list requires batching before calling
mnl_batch_init() and skip batch begin/end/talk/reset when unused.

Measured on OpenWrt 24.10.5 (mipsel_24kc, musl):
- nft monitor VmSize / VmData: 4604 / 2348 KiB -> 2484 / 228 KiB
- nft list ruleset peak RSS: 1920 KiB -> 1792 KiB

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 src/libnftables.c | 39 +++++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/src/libnftables.c b/src/libnftables.c
index db9ee388..d46b95a5 100644
--- a/src/libnftables.c
+++ b/src/libnftables.c
@@ -31,19 +31,42 @@ static int do_mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list
 	return mnl_batch_talk(ctx, err_list, num_cmds);
 }
 
+static bool nft_cmds_need_batch(const struct list_head *cmds)
+{
+	const struct cmd *cmd;
+
+	list_for_each_entry(cmd, cmds, list) {
+		switch (cmd->op) {
+		case CMD_ADD:
+		case CMD_CREATE:
+		case CMD_INSERT:
+		case CMD_REPLACE:
+		case CMD_DELETE:
+		case CMD_DESTROY:
+		case CMD_FLUSH:
+		case CMD_RENAME:
+			return true;
+		default:
+			break;
+		}
+	}
+
+	return false;
+}
+
 static int nft_netlink(struct nft_ctx *nft,
 		       struct list_head *cmds, struct list_head *msgs)
 {
-	uint32_t batch_seqnum, seqnum = 0, last_seqnum = UINT32_MAX, num_cmds = 0;
+	uint32_t batch_seqnum = 0, seqnum = 0, last_seqnum = UINT32_MAX, num_cmds = 0;
 	struct netlink_ctx ctx = {
 		.nft  = nft,
 		.msgs = msgs,
 		.list = LIST_HEAD_INIT(ctx.list),
-		.batch = mnl_batch_init(),
 	};
 	struct cmd *cmd;
 	struct mnl_err *err, *tmp;
 	LIST_HEAD(err_list);
+	bool need_batch;
 	int ret = 0;
 
 	if (list_empty(cmds))
@@ -54,7 +77,11 @@ static int nft_netlink(struct nft_ctx *nft,
 	    nft->afl_ctx_stage <= NFT_AFL_FUZZER_EVALUATION)
 		goto out;
 #endif
-	batch_seqnum = mnl_batch_begin(ctx.batch, mnl_seqnum_inc(&seqnum));
+	need_batch = nft_cmds_need_batch(cmds);
+	if (need_batch) {
+		ctx.batch = mnl_batch_init();
+		batch_seqnum = mnl_batch_begin(ctx.batch, mnl_seqnum_inc(&seqnum));
+	}
 
 	list_for_each_entry(cmd, cmds, list) {
 		ctx.seqnum = cmd->seqnum_from = mnl_seqnum_inc(&seqnum);
@@ -69,6 +96,9 @@ static int nft_netlink(struct nft_ctx *nft,
 		mnl_seqnum_inc(&seqnum);
 		num_cmds++;
 	}
+	if (!need_batch)
+		goto out;
+
 	if (!nft->check)
 		mnl_batch_end(ctx.batch, mnl_seqnum_inc(&seqnum));
 
@@ -126,7 +156,8 @@ static int nft_netlink(struct nft_ctx *nft,
 	list_for_each_entry_safe(err, tmp, &err_list, head)
 		mnl_err_list_free(err);
 out:
-	mnl_batch_reset(ctx.batch);
+	if (ctx.batch)
+		mnl_batch_reset(ctx.batch);
 	return ret;
 }
 
-- 
2.55.0

