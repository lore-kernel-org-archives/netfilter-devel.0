Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849992;
	b=ZcnXujWDWxWWqKyP2VUBXeJhwE7qvZqvuQVJR3rOfrCbxdhOtrFFE5ByvsCpKwL8rPd9
	 7uDc9dXItYLwORtRPUkkuwE3dpBjPk7GrnJv61XUd/ETvPfMO8smN/Z/kdOjXeK2Ukkmo
	 eqpcLK/UpA/FaToZLtXOInJ5zNPDFx0Qsn7pkqV61eejE8pnEXRScWIrg/sav3lJnpsdE
	 Z8dD0/jo4ms4V9hOjmVz0eMql/PszVz5HA5jSsYePOEttyiXwqBzj45jMG6CgLtxAomNJ
	 jUbNwa9yktiyRChxY/QOZLWzzKZZ7U29KXyzOur8FJNP3wq2VJzoyPJr7KmS8l4ADMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849992;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/erAbkZGbhi17LKSNq/HaBKokpsTFqvMsGynjG40+kE=;
	b=VqDrPfdfXuMWHdArck2gc8gDzD0Ocd5LaQMQ5FKHxwNAysKbNsgHjcnejnmfigDiWGlc
	 Qqeerwc8VzDeLLgmSmBN81W+hIZKet53nnYYktjfcoO1SanLj4iPpg/LryXOdKLzjyLWQ
	 e4b0hAyPqCFFLhIn/4LHpixf0fc8DOae4RUaJWlu9iF2Ebe5E3U35mp7+9kB/enN7VeSb
	 iUiVYgJ/e6CSc5LlP/MVntBxathuOQU0IJJTYjdGYEYR2+r9x8yRUZrO0Y2zAEgK2vEnQ
	 AkafooUTFeGp4QgV63vwmtoMAFwTH0OsDIZRjiHRvtzsUuPIkI8AU7vTDI+kQrsIKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=okhsunrog.dev;
	spf=pass smtp.mailfrom=okhsunrog.dev;
	dkim=pass header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=uBniwvku;
	arc=none smtp.remote-ip=51.250.60.160
Received: from forward100d.mail.yandex.net (forward100d.mail.yandex.net [51.250.60.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2511A606A683;
	Sat,  2 Jan 2027 00:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2511A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=uBniwvku
Received: from mail-nwsmtp-smtp-production-main-68 (mail-nwsmtp-smtp-production-main-68.yp-c.yandex.net)
	by forward100d.mail.yandex.net (postfix) with ESMTPS id 34066C009C;
	Sat, 02 Jan 2027 03:33:02 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-68 with ESMTPSA id wWAhU5TR8W20-Z69bAJ8i;
	Sat, 02 Jan 2027 03:33:01 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=okhsunrog.dev;
	s=mail; t=1798849981;
	bh=/erAbkZGbhi17LKSNq/HaBKokpsTFqvMsGynjG40+kE=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=uBniwvkuglQYbx1PyCMB9aLfYsM/R2kEMS7dH6PlK1eWzl4N0XJWpeVFwwkNH+24+
	 Jn7Y7vsfo/au5gewUKecU8PynA3YpiaYB5pUdFkZLIZvjtRXih2mNWtCOjwcG2I3NB
	 0FIRSJ/uaWCfnBRXsOxMXgzoRZxVncH6FMbcUg/c=
Authentication-Results: mail-nwsmtp-smtp-production-main-68; dkim=pass header.i=@okhsunrog.dev
From: Danila Gornushko <me@okhsunrog.dev>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danila Gornushko <me@okhsunrog.dev>,
	stable@vger.kernel.org
Subject: [PATCH nf-next v2 1/2] netfilter: ipv4: preserve socket UID in ip_route_me_harder()
Date: Sat,  2 Jan 2027 03:32:56 +0300
Message-ID: <20270102003257.1267715-2-me@okhsunrog.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102003257.1267715-1-me@okhsunrog.dev>
References: <20270102003257.1267715-1-me@okhsunrog.dev>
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

After an OUTPUT mark change, ip_route_me_harder() constructs a new
flowi4 but leaves flowi4_uid zero.  A packet from a non-root socket
can therefore take a route selected by a uidrange 0-0 rule.

Set the flow UID with sock_net_uid() as ip6_route_me_harder() does.
This uses the socket owner when available and handles a missing
socket.

Observed on Android and reproduced on unmodified Alpine Linux 6.18.71
in an arm64 KVM guest.  With two dummy devices and a UID 0 rule, an
echo request from UID 1000 switched devices after an nftables route
output chain set the mark.  No routing rule matched the mark.

Tested with x86_64 kernels built from this tree and booted in QEMU
with an Alpine 3.22 initramfs.  The reproducer fails before this change
(marked UID 1000 packet on root0) and passes after it (both packets on
app0).  The selftest in patch 2/2 passes, including the UID 0 control
route.

Fixes: e2d118a1cb5e ("net: inet: Support UID-based routing in IP protocols.")
Cc: stable@vger.kernel.org
Signed-off-by: Danila Gornushko <me@okhsunrog.dev>
---
 net/ipv4/netfilter.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/netfilter.c b/net/ipv4/netfilter.c
index ce9e1bfa425..6d1ca6757a6 100644
--- a/net/ipv4/netfilter.c
+++ b/net/ipv4/netfilter.c
@@ -49,6 +49,7 @@ int ip_route_me_harder(struct net *net, struct sock *sk, struct sk_buff *skb, un
 	fl4.flowi4_oif = sk ? sk->sk_bound_dev_if : 0;
 	fl4.flowi4_l3mdev = l3mdev_master_ifindex(dev);
 	fl4.flowi4_mark = skb->mark;
+	fl4.flowi4_uid = sock_net_uid(net, sk);
 	fl4.flowi4_flags = flags;
 	fib4_rules_early_flow_dissect(net, skb, &fl4, &flkeys);
 	rt = ip_route_output_key(net, &fl4);
-- 
2.56.1

