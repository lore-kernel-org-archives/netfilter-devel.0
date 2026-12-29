Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506026;
	b=qtSQLb7fvYyAM1l61/nOxzNXl+o/G55dGji7mbQCTC5HBy1S0iil+YCn94yuDnZJqd2b
	 iSX76oFPZSXY8J5SsmmwWuZer/iLq5B1AY6N8tm249fZwVfxGfqJ+NT1yQKZFX+94KPKt
	 MCvkavheLxS7n1Kw7hVLCipPi5C6cImoMm6XZJUa0x7LqqsK3fySisCWzVlRE5JvdPc0v
	 kD9h7sxbhqnMm1PscJD1Mw0bNDhUtbJnsSJKcD5jSYVyEx/8mEuNw2/OeK168ihfEwDm+
	 wV0g0CpUdbuoGsEDzGKyjNPvKI26DC+9tuTG4TOrIgJgzBU1MoQ+jF8GoYsbwOZEMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506026;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFk3X0hVYVrOSYjBZath1RbAeAmu1KhlciTWWm/FqlQ=;
	b=xWaUNPAMBAEQuWZDjbuJUNdR4XfabdfUwGtQj5Nf4Vx6dM/CCKUsYuADhBN8ALzzHTVt
	 g5YfUsYdzlZjps7ETreDi5CEt7YZuS5ZfBsRrS8CgqrjOcOJ+YCrnwxmSIEK0TBS7C56B
	 h40YYm0zqLae3my9VOU9i+KAYgz6NO4ztaMzpcUtcPqUES/5023vCf1OH3ojarSFNOmNb
	 lO97yEWlKQydb0XK+BhVpCdB+HO37MaPVxUCESbBfC1GhezMfNyqjNATF983ZK+xN/RXW
	 3rRPJfQdTxOU5BjdOz1ZvIGJrOAtFW7LEB217hfwvI47eTSzVGnVMtOZNH+em2XzX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=okhsunrog.dev;
	spf=pass smtp.mailfrom=okhsunrog.dev;
	dkim=pass header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=txIFSmcy;
	arc=none smtp.remote-ip=51.250.60.161
Received: from forward101d.mail.yandex.net (forward101d.mail.yandex.net [51.250.60.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B165606A31F;
	Tue, 29 Dec 2026 01:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B165606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=okhsunrog.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=okhsunrog.dev header.i=@okhsunrog.dev header.a=rsa-sha256 header.s=mail header.b=txIFSmcy
Received: from mail-nwsmtp-smtp-production-main-55 (mail-nwsmtp-smtp-production-main-55.yp-c.yandex.net)
	by forward101d.mail.yandex.net (postfix) with ESMTPS id A4BCCC0041;
	Tue, 29 Dec 2026 04:00:19 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-55 with ESMTPSA id E0aNXujYjiE0-hiKkmhLR;
	Tue, 29 Dec 2026 04:00:18 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=okhsunrog.dev;
	s=mail; t=1798506018;
	bh=lFk3X0hVYVrOSYjBZath1RbAeAmu1KhlciTWWm/FqlQ=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=txIFSmcyVxXgGNJO6N6RhOqHOpjB5UTTHEDWab/y+BZbfCCnNIjfzy0RkJ/3KYy2o
	 yVqRJdxvCOkHkZ/rXCFiuBJRAbxNPBx2UMZDSfSQ5bD50c+d/Xt9gac+XkFthe3wYJ
	 d5JQjRUeSdcSe5kW6VNevouxEBOZx8+rs2i1/YHs=
Authentication-Results: mail-nwsmtp-smtp-production-main-55; dkim=pass header.i=@okhsunrog.dev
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
Subject: [PATCH nf 1/2] netfilter: ipv4: preserve socket UID in ip_route_me_harder()
Date: Tue, 29 Dec 2026 04:00:13 +0300
Message-ID: <20261229010014.897129-2-me@okhsunrog.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229010014.897129-1-me@okhsunrog.dev>
References: <20261229010014.897129-1-me@okhsunrog.dev>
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
index ce9e1bfa4..6d1ca6757 100644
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

