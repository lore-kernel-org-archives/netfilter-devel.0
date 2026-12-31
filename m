Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729839;
	b=Pk8u+M2X/0S81Z0moluu9YdgdY8UelL4q46JM7lXi9Nz9ZF28ujVGxHy/g4Q74MudNJz
	 9VwGhnU+b4ZT4leXCJ8AASGFHlLOenFgKiNQ6yaH0y3OD1oLjOoK9ReabZCiwezkNqRs/
	 NGEtk+LMasUa6LqoBLPGaog0r5+ABX9DL2eypc4WX9Rr9QbK8InYSsecqk/+KU3HswbGH
	 apedNcb9NPaN5/na0tOP57ImLxq39xF3uCmepsUlaiTwNrYZ7nk1Ef89Z5ml0hBPoQHE7
	 fRJxwNgdq8CUujgYR4EYH6IljSm1CE6CBf9ipfrSonlbnfrhi5+hq87yATlO7b+fwsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kWRuh3Wsz9Ik6kUUyEZfb2DVbu4emuDmY26mVozw00Y=;
	b=tdA9b8+rE6W5vk/wZjjoa6evSGtxx8uoHD5mKfZsu+Esdk/6ZhmDuABHj8pESbUtFSBB
	 sPfDRTPvW+WD/XQbDP8G+VnXxAAjeZUWhfaNtVo+7tWVhe9UsL1f49M9Ank+MG0ztrY29
	 Yqka1P6LaalQPwoFgsuRN0gr1qh6oyMyDZWWPSwl+4j6WQC83CAla8pFoLtJlRwHah1Et
	 aOlWsd4jbaX66pgZwCirZa1HW2sB9ZqqfI3N7idK5HhWcWbhla4AmKxxgdEsXw5bitm/q
	 Wyn7G+cYgqwRIN8cynqsWKUAEqIAuVco14U0zMwb1WEqK/N4iY0EtPYxdVr4slKcpTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXlZTqzR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A95606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 15:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXlZTqzR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso4082735e9.1
        for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 07:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729837; x=1799334637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWRuh3Wsz9Ik6kUUyEZfb2DVbu4emuDmY26mVozw00Y=;
        b=vXlZTqzRoP3mhFx5vxqeGwZZj6n8pc+TW1N38+LHZXPsVRVx/7eLef+FwxqBaG1kQw
         nu+DQgyA0ireBhqVkHyK4ZAGVTQK7MiY645Mp3GmZM9yv1N8BV7trqumEuMXmiXVdOaA
         ay5Lk490GWHZsgnkIR95PGTDP2/Ua9BIm/GqatMd7yHFrSFRVT8b6an4msXacuKIPx7G
         4J/IVjR7NxEzIF4BzxN/N4CdK5eoRQA3JF8hj4Le1XP+zR0iiPu8ASFLONuPiisxh8Y7
         xxkuu/mPjx4VnpKCgZt83fZhbVh9OwX41Od5Y2umfA1zYePwnCkJImQMqC1qC4MZscP5
         03jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729837; x=1799334637;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kWRuh3Wsz9Ik6kUUyEZfb2DVbu4emuDmY26mVozw00Y=;
        b=Xkdk9qalG0xmKRB1zvp5YXz1PSObODeKOM8kMzxnDjSDQ6AudOhwtVepziUupC3Gj0
         b8vbqriUjRA7hWirVHq+gtqM8ZdVKv/N+U54epGnRe9ZJnkwtBOMR4x7Ak1BLAAp8NE9
         xsz0KdZXqi5xUiHdoI6tw3M2I8eviENtPxelLHvlnrBAcSpdbuJykDwgOWT8FipLbYrq
         njGmrWReAahETjPSIkaJrcMxzyikI9pi5UH9PppmefqLK8+qXOSLAm/y6DtULgjLBpbg
         WejQrAIdk5SvBMN0Ohcghrv7ybVM+uuaciPBEXY7EkGBAMf5nlhOJX6Nu/Ihvj3DJwtk
         Gtng==
X-Forwarded-Encrypted: i=1; AL+hErG+UxqU1FvJTDiFoX+toluVFFGcLlUeHsqbGb1ycRSdFFexmQfWRaoU1jQr2h+vr9oOKsNTePo7JbmZQ9Rzlx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr/yfTj9ILQZqzKVi9ppwtICAin5rTPc2chQeUkXZ4AUhGEnod
	rSjQ4hhRF8BLNIt++T0XAJN7z5SuImv4JlplH9vvK1UPHbCx2NwAy+f7JIV5moqL8o3peQhl
X-Gm-Gg: AZFdTZe3tJeY2A7GpjgQjtFZ80BK3jvpVfN/J9T5QFiBSLg5+Vv02wpLY0hA4lL6N4M
	qyzdjf/DNAQXQys1p2Ke5rqaPLw1Uc303qxxVX8vNC8fXqO0F4FQG4rG+A+UnhOtFn0tlERoc2m
	kHyOIzQLqpwyiZXm5E54n+lrPTOzgkFNGYUAZb6H63Fx6pss+51f0vEYFE4d+Pvf5aaFF7GV6m+
	q1ML1HC9QfuYG47YVi5lUB5xDyMoHrxIDOVCy2MSL04Ahv5b6bJdCvmDCEkLNVk0xWiZ1GplyL2
	ovWXnPinfWEWyoWWcg4KFinYPTTQbwcig0EOyCLLaNChII7g0YO408jSUSSpFkq7cEmuqCVHL84
	IFOW9rbou6/EI1sTijpQjlzidt25MKi03uDRxpIgiRsNqyEMfamhhMOpBm1HOYGH3FZfHt1BF2o
	5zVsswQ23p8PFjgbwvC+BCH08il5iHgOxRyB4iBncjpnVu+iMFoqonE5LzyACUNf9NEKtHbdwle
	tuBaA7Qt5E1JJLoxbUWayUqhg3KvE68hfGo2K+EmQd05rl1KXmdUNLg9BqLlkXUfqYuTuDpUjCe
	BUib22IC/k0ofwQchpi1GS5lcNe02AL91WFV6DWcfLHFX7L/
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr456981365e9.26.1798729837234;
        Thu, 31 Dec 2026 07:10:37 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm931675765e9.14.2026.12.31.07.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:10:36 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: stable@vger.kernel.org,
	Phil Sutter <phil@nwl.cc>,
	"David S. Miller" <davem@davemloft.net>,
	=?UTF-8?q?YOSHIFUJI=20Hideaki=20/=20=E5=90=89=E8=97=A4=E8=8B=B1=E6=98=8E?= <yoshfuji@linux-ipv6.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nfnetlink: fix stack overflow with long link-layer addresses
Date: Thu, 31 Dec 2026 18:09:04 +0300
Message-ID: <20261231151023.383639-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hw_addr in struct nfqnl_msg_packet_hw and struct nfulnl_msg_packet_hw is
8 bytes long, but dev_parse_header() has no notion of the buffer size.
fwnet_header_parse() copies FWNET_ALEN (16) bytes, so queueing or logging
a packet received on a firewire interface writes 8 bytes past the
on-stack structure.

Parse into a MAX_ADDR_LEN buffer and only report addresses that fit into
the uapi structure.

Found with Sashiko. I have no firewire hardware, so
this was tested in QEMU with a veth changed to return a 16 byte address
from its header parser: KASAN reports stack-out-of-bounds writes for the
nftables log statement before, and nothing with this patch. The change in
nfnetlink_queue is the same, but only compile tested.

Fixes: 6752c8db8e0c ("firewire net, ipv4 arp: Extend hardware address and remove driver-level packet inspection.")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: KASAN, log a packet to nfnetlink_log from a device whose header parser returns 16 bytes.

 net/netfilter/nfnetlink_log.c   | 8 +++++---
 net/netfilter/nfnetlink_queue.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nfnetlink_log.c b/net/netfilter/nfnetlink_log.c
index d923f2cb1398..d38a55746ab4 100644
--- a/net/netfilter/nfnetlink_log.c
+++ b/net/netfilter/nfnetlink_log.c
@@ -590,12 +590,14 @@ __build_packet_message(struct nfnl_log_net *log,
 	if (indev && skb->dev &&
 	    skb_mac_header_was_set(skb) &&
 	    skb_mac_header_len(skb) != 0) {
+		unsigned char haddr[MAX_ADDR_LEN];
 		struct nfulnl_msg_packet_hw phw;
 		int len;
 
-		memset(&phw, 0, sizeof(phw));
-		len = dev_parse_header(skb, phw.hw_addr);
-		if (len > 0) {
+		len = dev_parse_header(skb, haddr);
+		if (len > 0 && len <= sizeof(phw.hw_addr)) {
+			memset(&phw, 0, sizeof(phw));
+			memcpy(phw.hw_addr, haddr, len);
 			phw.hw_addrlen = htons(len);
 			if (nla_put(inst->skb, NFULA_HWADDR, sizeof(phw), &phw))
 				goto nla_put_failure;
diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index 331c36cb2dbc..2f6610ec1a49 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -920,12 +920,14 @@ nfqnl_build_packet_message(struct net *net, struct nfqnl_instance *queue,
 	if (indev && entskb->dev &&
 	    skb_mac_header_was_set(entskb) &&
 	    skb_mac_header_len(entskb) != 0) {
+		unsigned char haddr[MAX_ADDR_LEN];
 		struct nfqnl_msg_packet_hw phw;
 		int len;
 
-		memset(&phw, 0, sizeof(phw));
-		len = dev_parse_header(entskb, phw.hw_addr);
-		if (len) {
+		len = dev_parse_header(entskb, haddr);
+		if (len > 0 && len <= sizeof(phw.hw_addr)) {
+			memset(&phw, 0, sizeof(phw));
+			memcpy(phw.hw_addr, haddr, len);
 			phw.hw_addrlen = htons(len);
 			if (nla_put(skb, NFQA_HWADDR, sizeof(phw), &phw))
 				goto nla_put_failure;
-- 
2.43.0

