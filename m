Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=140.113.235.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798488179;
	b=EtTeSMSglLLFB2bbPTn7CtHJ+YqPSszuYE9lOdqZRELAifyXjawAwBBaj4UIVy5DDpO2
	 fjdnvcYpSeJyVLyFXlLccMSwYTCp2EY3s5HJOkIrpnrZqMNhqWk2hEiuwM6VIx3P2Li7t
	 h86FqVC3ktmkqIxfDCpzWJiubZofXZPKHz0ETMg+oaVZ6xGvFmHFqVKNKpKHv4pMxGouw
	 XMWHKE1gm5FIZhDt7RqLTxVmSDf5BCUBW5ZjvSuIZkwrDQP+W7X29UiT8aqmN+cyjuVef
	 aCXC89C34t4UyyKvP5mQBvXuRdsj6Yb5irC9mbY983Bh3Xbkh76t4xa3OFcOBLJs4yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailpolicy:X-Policy-Status;
	bh=B/FPepCwn53cYbJxPL2cuACytlLAF/TyHBrl9wIqS4w=;
	b=YIX754zOjB5R2YTvlVDLxOmS6xIiklcDRYV/+ioIPZBUdl2yVwGuLtENwSk4hyh+jdV+
	 sKA22hfvNNwOhbt6wOLYf1+Vffim0OhaMoDb3yUkg0kQpRHC8sXWED6DTW+rzJFGTwZXO
	 BYqY4AmEiMfmd0ogEu7BF0Re7/XuwajDCbKYWSXemmw2BGNUgDlEZaXegxokR1JuPZxky
	 NYJjPp4o4SLjUpvAa7HBiRCcFuf8aZVpWv1jaKXTEkqwABTbDgvGDU09+0hImSniDxHlE
	 5oFJpQLN20UfFdXfbWASYsafFoZ7n5oPQrXcYIwPpYNS9sc5zskOXgRRZ2mxW9nepnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.nycu.edu.tw;
	spf=pass smtp.mailfrom=cs.nctu.edu.tw;
	dkim=pass header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=SYoNiKRT;
	arc=fail smtp.remote-ip=140.113.235.122
Received: from mailer3.cs.nctu.edu.tw (mailer3.cs.nctu.edu.tw [140.113.235.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9BE606A684
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 20:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9BE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.nycu.edu.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.nctu.edu.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=SYoNiKRT
Received: from csmail8.cs.nctu.edu.tw (csmail8.cc.cs.nctu.edu.tw [10.1.9.25])
	by mailer3.cs.nctu.edu.tw (Postfix) with ESMTP id 5A256182468;
	Mon, 28 Dec 2026 20:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nycu.edu.tw;
	s=20211117.mailer1.cs.nycu; t=1798488169;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=B/FPepCwn53cYbJxPL2cuACytlLAF/TyHBrl9wIqS4w=;
	b=SYoNiKRT6hfMKVjKrne+QEkhQyAVmS+MSuSsKDIOJsuK5m+TWgT/aD3zWWMkPvocpSNp7C
	HhJnbtElNCjbd3vA99U0SSiiaWArIWRKuQlVx2JlMQbiXAFC9+ll4cHdC/C/Umk3vzW6le
	N9WdoaP6c0Zx/s2uzPvkNXM7IF7tgwk=
ARC-Seal: i=1; s=20191018.mailer1; d=cs.nctu.edu.tw; t=1798488169;
	a=rsa-sha256; cv=none;
	b=W08BT0p2Q5eEc3x9TFX62WxdXYDjgpBakogT6SVnAK1FGd/Ad9S+sUecBCYL9+ETpGeGch
	ZHCtqXY7sDoxlAniThvX8WKA3pz9ytReIQakDLzlMNXb99ARJefxD3tr2J3KEXeUe0e+PO
	bI1Wp5Nwqd9U9f+HUUiSENVjTDeoTgQ89tH8OHQEfBYgFFbx0iDN1h2/s4chsm0bz9/y+M
	gxt2ZgEgCZgLJE1t6oJVy6EleAdrRewPfypFaWe8YL5v2CyT0Xjr/paXhhgTU2XYDQqwjj
	KOXBS+h0+/Hsf+sN+BQNkVMi7RLmvLf3uKlf5tvAaR/VngEeJsdnZbx8scvwyZJhJ3VLaf
	tpEVYeR070Z8VrcyJFLOK6YDZNPZFZVUggAN8gzbc9GZiyPpPnZsa1fBvmm3aFTr+iG90w
	3Nzkj/t1SVYa4dGh8UK+IHvVRcX5LFy+38Ebc6RE0pntKohqMUqqXajJnf9hmpWfKwpc9s
	56nhiLnVh1UvwZStsqsx/phk2I2AKo3o4BGGI/b0wb18JDzmADUTGIGKCzRYGL4jXc2idq
	RbYK+396oLhSLx7O4YhtK0gvgPjsAs/nYhQJw7ogr0gVQ0KQT0LTafPrnkh0nXNO1+NU7m
	T6JyM7QFVUdb7bWn6ReAJCOmLvBkj7ZDpQzrAbU1ecXlFQkb/H/2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nctu.edu.tw;
	s=20191018.mailer1; t=1798488169;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=B/FPepCwn53cYbJxPL2cuACytlLAF/TyHBrl9wIqS4w=;
	b=gclnL1B/yTjxaP1zM8hpACuOo0obwiQEzNMntynPWCs+PBa1qwOafqYkxlD4Eltlv4EpLQ
	dMBj9/5SwjsVwfWQh5qyKbnyxp5hKu3lTTAaHH5fV9FJkiboUiMxiTxEmschAQir2Vv850
	VblxSzSwttTMpRkyGBscTsztVYJVA58w2/hAc3aBbFozKpHjvH+Y9vnxt6oAorA6sXVfYr
	SprrOUIavJqpLfZ4CY2wj5xhddwQPK4pEvQ9YraRWZK3oWR0+uCadB+jX8chx/VKv3Dk1C
	cOjhik1ArT+8X0hSYFN4k0FQpVWTz9ySPyc2J6QaYs1XiqFrhQk/zlICwKLI5PyMIyHq+v
	FExaxj5ayFHihP0RbTv8nRvJlnPiEct9co0NT3/4M7DFQuTbI7osMpzVE5L/vXLzCvQCJx
	VkDgu0yrYTLZ8r9aFLCVBfDhr1e20RJLg+JmQbNCHRGOFKo8x6TS49p0uyY9YMr+9FpDdg
	jSi3JlcAdPfLZeMQqpOF09qR07LuuGXHANgOgK2f97QiSHpqbQUOz3hBqfUgXIcCd5bB2I
	zwGP3SrUZxxqlu/PIvJwfVey4HwWizzuq5CE1XTq46ANZ+q4jRV9E3XiopcguVugOWHfWS
	wyDLicpQiiVBzBr/DN3g6G9sDfJoS1pWCDenLDFZGchtIlpJPW3/o=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	none
Received: from localhost.localdomain (unknown [140.113.105.19])
	(Authenticated sender: hctsai1006)
	by csmail8.cs.nctu.edu.tw (Postfix) with ESMTPA id A2A107FC59;
	Tue, 29 Dec 2026 04:02:48 +0800 (CST)
From: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	Hsiu-Chi Tsai <hctsai@linux.com>
Subject: [iptables PATCH] nft: set SO_SNDBUF before SO_SNDBUFFORCE
Date: Tue, 29 Dec 2026 04:02:48 +0800
Message-ID: <20261228200248.1455500-1-hctsai1006@cs.nycu.edu.tw>
X-Mailer: git-send-email 2.53.0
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
X-Mailpolicy: cs.nycu.edu.tw
X-Policy-Status: accepted

From: Hsiu-Chi Tsai <hctsai@linux.com>

SO_SNDBUFFORCE fails with EPERM in an unprivileged user namespace, so the
netlink send buffer stays at net.core.wmem_default and a larger batch
fails with "Message too long". SO_SNDBUF works there, up to
net.core.wmem_max. Try it first, as nftables does since commit
375505a4a806 ("mnl: set SO_SNDBUF before SO_SNDBUFFORCE").

Signed-off-by: Hsiu-Chi Tsai <hctsai@linux.com>
---
I tested this in a rootless container on a 7.0 kernel, with
net.core.wmem_default and net.core.wmem_max raised above their defaults.
Without the patch 66000 rules load and 70000 fail with "Message too
long". With it, 80000 and 160000 rules load.

 iptables/nft.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/iptables/nft.c b/iptables/nft.c
index 63955f70..0579c48d 100644
--- a/iptables/nft.c
+++ b/iptables/nft.c
@@ -163,11 +163,23 @@ static void mnl_err_list_free(struct mnl_err *err)
 static void mnl_set_sndbuffer(struct nft_handle *h)
 {
 	int newbuffsiz = nftnl_batch_iovec_len(h->batch) * BATCH_PAGE_SIZE;
+	socklen_t len = sizeof(int);
+	int cursiz = 0;
 
 	if (newbuffsiz <= h->nlsndbuffsiz)
 		return;
 
+	/* SO_SNDBUF is capped by wmem_max, do not shrink a larger buffer */
+	getsockopt(mnl_socket_get_fd(h->nl), SOL_SOCKET, SO_SNDBUF,
+		   &cursiz, &len);
+	if (newbuffsiz <= cursiz)
+		return;
+
 	/* Rise sender buffer length to avoid hitting -EMSGSIZE */
+	setsockopt(mnl_socket_get_fd(h->nl), SOL_SOCKET, SO_SNDBUF,
+		   &newbuffsiz, sizeof(socklen_t));
+
+	/* SO_SNDBUFFORCE needs CAP_NET_ADMIN in the initial user namespace */
 	if (setsockopt(mnl_socket_get_fd(h->nl), SOL_SOCKET, SO_SNDBUFFORCE,
 		       &newbuffsiz, sizeof(socklen_t)) < 0)
 		return;
-- 
2.53.0

