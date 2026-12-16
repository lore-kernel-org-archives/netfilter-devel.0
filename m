Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388416;
	b=nA3x7eSiBpF8njbhexH40SyCWRy+6/zLS1ZqZIDrRiKf5tfhlFBmnCWCRzNEw9/8v8dD
	 TPREWvut/GzoAz4pkRqYVaQad8nUBxrUw3Ru7ip1CrBH9JnziEU5+JzPwFRyE0zcouPR0
	 od1P0tJvPHyj3f80UgNL2j3yTE2dshvXW4ACfkCzdvpUrYxP9kVcEpc6FxC8KCLB3wGV4
	 1T6yBKI5hT0bkVvL4Jx0BzoAGPA2Wn1+A83HG8EQYIiUf3otUKSrNOn81dCNG0dk6RcJU
	 MZRYiDYcpdX1/MvtOCC/hEgs0WyuxQqW4nF+61XYiKOFlvYRNINJ4vabz1xPlp/n8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Xa1A5nmVRmsyuWcal5eHqLoXK3Rd8vvgkpzM+KXsAU=;
	b=zqhupj0LhJH8hPfKEH8phodloPQw2vBOcDOsTW6tngty4g1jYAcdM3b0gZA36u7FiEUJ
	 acsQl6VEBybVQNCQIyViOeODaj70YlK/bXGdpeon5Ql6utM0EaRAp3FgU90xr3Op0SyYh
	 kfjeurvg8sRqJiTLmB+DSip8EB7IRChedMST1eC+pRneILaOwjsT8E0LPJBcuGkBq63f7
	 Krjhfzq33HKCV6GKxQz/57fl9Hf7kOevH2Orq+ihFbUo2TYTc++vPGBXP3TsgNRBjHT9m
	 ixnwX1RWKFnkXatmhmeqncLecOkNNo2bS6b/NWEbMJubkAO0f8/yBSNzAcoeSA48IOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/nS2Wcf";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA02606A6AD
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA02606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/nS2Wcf
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c526cd606f0so237405666b.3
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388412; x=1797993212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Xa1A5nmVRmsyuWcal5eHqLoXK3Rd8vvgkpzM+KXsAU=;
        b=q/nS2WcfvS5yo+YhlTNUvjFVqEXJHxhMaV4MgtWj0M3Q+WHxmImwCWHMtZE/OuMr5I
         MYzou5OwRe5JZDxEr+gblkGKsXtCHtEKnHPiyX2AGvQE9rRXw4N6EypFwiDLFNJ9P9pm
         SAEkJP9bQdrs81gqZ9D1KnK+LfWSueTkdNOZ4cOl4BAS7/Wur5iNSYAB54AwTARmxLdV
         2xcvTYk/1eiboE6jwp2n2/0FZO/ote/xInduq254hejEgpEU61b7g64HalWv6o44AaKL
         NrkZuIixNZ0pAV6TburLMMYrSjjR4FhMcrcnYhw5lrERKpAMAbXhDDolqdVqnBWGs8aF
         rjjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388412; x=1797993212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Xa1A5nmVRmsyuWcal5eHqLoXK3Rd8vvgkpzM+KXsAU=;
        b=fXKzsCkvaCg3vu5K6XkOrQcH+u6Lo1zZOxtknPI37AKSYu0x0bDYxuWJNyHC6F504g
         F5oHqCiwRnVDL6W5fCgje01PCLMZo0U4fjlrmMg/7P1FKhQ1fPSKWZtFLvn7sktpMseZ
         OLbn4nDjTO9TlwBa2hZvHRUJmkD5SybFBwapiQkAXjenQnZ+o4B/frV8UMPEDCPwVq/+
         SxMbCWoVD7WKjWzRQj0TmQbHPsOIlHjDiDkdNMeMrPfBEc6og3vx9DldhMbMfFpzI5aI
         wteL5kExHyO8O+rTVurdCNpKg/AaWdg5zjLYq2ugOcP5jItfI6TcTqoEXn9Enwye7XjA
         /ZSA==
X-Gm-Message-State: AB4q+uG+tq63JCbSvPiisxFaL7ep6KnGkzBg2052SjA0H4uT0NRfJ1ZO
	/GDYdOZQFEn7YfeHhGOXjND+O7RW8OpGw9oAyuT+ynZNlnXjPEGLkRkUiFRDiclcnyI=
X-Gm-Gg: AZFdTZcrNd481DHy0+oD84A0zJkK3o5yJceKkYzeL0lfJFBftb8eeqjYG1yYsqShuWg
	0utT/0Zqe+yRHyED93THnbUY3oiu8ifdmzywmF+rzc753rLI9aoQr1uZA5gDpuUVTFnveonD1CG
	z+Inuzi3qZqR2Vm6oCZsa5tsBba+mk/ZfkwML8rDLoi3UFiI43KaYKFCzssNJlouAebbxTf3ipF
	mZM2tSEsmSGNTKkGouqBONI22gtMWBuR9rPFNa4G+pxV+10lz/N22sxZIPFGEsBZ32m4kQ/T2xi
	NBK5kPCEWC0CCRPZRSXObVgY8G3Qc+rnEXftFi93NeUXeK89GpkXoubQuYyxmEpMdFWrJRSjXO3
	nADXj9PFTrxNikR608ZOWn3VtplSqQRDcEZ1kBO9trfv6uJ2+5+EHsYx8BYdQsne6o+11lXQZc8
	4HnyzX9YN/5euH+38o5g4ww+2MHeq3nopoGcFSNBsGgIoIXxFkiuoUdjI6+tPcGe+gmdDzHgVdX
	zvljibYoL3MVaIH5MajYH2A4qOA5jMxzk4OtJucIAfj+nJXWS4WC2C2TTIWIQIakRBWXC1kOL69
	hpK4BPS/pdJhi06yLOb+ecFM2LH8+16rXy16MC5CdUqgoRgGgzyQUzii4262BVHzVMrSwm2epQH
	Dvj87xh2l1JmFOBRdPP4fLgPrX3JhyhHuSH8snTDZ+0scfHMi952hok476/kdKg==
X-Received: by 2002:a17:907:3f95:b0:c51:3b09:f7f8 with SMTP id a640c23a62f3a-c56751951eamr38846966b.25.1797388412150;
        Tue, 15 Dec 2026 18:33:32 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:31 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 6/6] cache: only cache chains and rules for monitor when tracing
Date: Wed, 16 Dec 2026 05:32:24 +0300
Message-ID: <20261216023224.49556-7-GermanAizek@yandex.ru>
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

CMD_MONITOR previously requested NFT_CACHE_FULL, caching every flowtable,
chain, and rule in the kernel ruleset for the entire lifetime of the
monitor process.

In practice, monitor event formatting only looks up tables, sets, set
elements (for anonymous sets), and stateful objects; chains and rules are
only needed when NFT_MSG_TRACE is enabled (default 'nft monitor' or
'nft monitor trace'), and flowtables are never looked up from the cache.

Check cmd->monitor->event and cmd->monitor->type in
evaluate_cache_monitor() (since cmd->monitor->flags is populated later
during cmd_evaluate_monitor()) and omit NFT_CACHE_FLOWTABLE as well as
NFT_CACHE_CHAIN | NFT_CACHE_RULE when trace events are not selected.

Measured on OpenWrt 24.10.5 (mipsel_24kc, musl, fw4 router ruleset):
- nft monitor rules idle RssAnon / VmData: 264 / 220 -> 164 / 120 KiB

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 src/cache.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/src/cache.c b/src/cache.c
index fccd22a6..78cc6605 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -486,6 +486,19 @@ static void reset_filter(struct nft_cache_filter *filter)
 	memset(&filter->reset, 0, sizeof(filter->reset));
 }
 
+static unsigned int evaluate_cache_monitor(const struct cmd *cmd)
+{
+	unsigned int flags = NFT_CACHE_TABLE | NFT_CACHE_SET |
+			     NFT_CACHE_SETELEM | NFT_CACHE_OBJECT;
+
+	if (cmd->monitor->event == CMD_MONITOR_EVENT_ANY &&
+	    (cmd->monitor->type == CMD_MONITOR_OBJ_ANY ||
+	     cmd->monitor->type == CMD_MONITOR_OBJ_TRACE))
+		flags |= NFT_CACHE_CHAIN | NFT_CACHE_RULE;
+
+	return flags;
+}
+
 int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 		       struct list_head *msgs, struct nft_cache_filter *filter,
 		       unsigned int *pflags)
@@ -528,7 +541,7 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct list_head *cmds,
 			flags = evaluate_cache_list(nft, cmd, flags, filter);
 			break;
 		case CMD_MONITOR:
-			flags = NFT_CACHE_FULL;
+			flags = evaluate_cache_monitor(cmd);
 			break;
 		case CMD_FLUSH:
 			flags = evaluate_cache_flush(cmd, flags, filter);
-- 
2.55.0

