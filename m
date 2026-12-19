Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642294;
	b=zytp0ECS20sBEUgcz6jp0YPlbIHK07xBbVY/ShfpNNjwq4exBC6+MYHWUuZ7sGxpRk/w
	 SeouJworMQvd2DKb9hvha9Cqtf9NHuqOeHPwg5m4ZTDT48UayT1qEb3TOepEb/4vZzDA4
	 IfjtuwDdT89nLAqCG7gAvCAMfUBYHvW3v5MymQNiAUqcyQv2zDB6bdn31MXB5gvOn7XHf
	 IrTu79+cnuT1A9YmgYZ3LbckMczxuq/fvKT0Y9+UdZ1ZeXi3EJ1KjwppPwUvj5jA2CppL
	 PoGsLXZmep8gTXOGqRCwexR5kyYfoaFQCZoCPKchKASNEmzfkoPt+VA/9QlqjIXkeqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642294;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=kuaqBvVrBQDCALhCjxQLXLpx3D+2iqqWHfTOSYxwqHA=;
	b=1nZtAk4mgKfk2x3pFfTjiHBwRfKpjPCRo2cclGKP0v5ErQtvxa12NWWGqAvPVBRKIy5z
	 kyIwxgOe534jC9kZg+d5p/Ef+/JJks1zC3LtJ89ZO+L7ultbqjYyYUn6JtFRe2FqhPurw
	 MUUH2N70gDeEdNorO+qgeYtV3iacPdK28uff56uVVYGtoORwDHjUKp2OIY2B16dWCRfze
	 iXMMLJJew6HRNWOcMAwIWz/Ws4CEc70RXA5HksF5lbSNHnQk3qxsroqD4omFN8KGypMH7
	 S+NJHTFSPuut9WknUPYphs3jmk0xBJ51uyinscwxbcpAoV9B1g5TQX5zAjkIoaQ2Yeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=gJih9x3k;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FDA606A32D;
	Sat, 19 Dec 2026 01:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=gJih9x3k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642291;
	bh=kuaqBvVrBQDCALhCjxQLXLpx3D+2iqqWHfTOSYxwqHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gJih9x3k53f9gaM4JS7s0kWUsPkb1OVzWH4VpZfYz+AlcPQTKO1MTke0rIcF2yCBk
	 MBvEcjC3LEdxzXaeO7q/3PfHLx0UXyTgqs1L7fu9iXK6vWFnuMKOOIxvlNLr8xtNK6
	 7IpTzr/UL9eXGlJfwMkfPdTSlc0FmYE9Yzb+/kblW3khMiOo21wIvuNcMoz475W+4i
	 TMcYi3q4KBW1ZoHM2fM0PsKpkbPGxJjDEEE/GiNPalwUQ8WxracQEY6Xa99ogCp3bw
	 6+nBNc+Ibns0FfnJ2tFRPC8yvdcw146NI6uJDDAHSMVmB+E6cFp8vhXh905P3+cIxr
	 sQIUaAGBpS4Tg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id C294C603B2;
	Sat, 19 Dec 2026 02:04:50 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 04/14] netfilter: ctnetlink: support port filters for SCTP
Date: Sat, 19 Dec 2026 02:04:30 +0100
Message-ID: <20261219010440.3670534-5-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219010440.3670534-1-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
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

From: Shashank Mohan Jain <jain.sm@gmail.com>

The kernel side filtering of ctnetlink compares CTA_PROTO_SRC_PORT and
CTA_PROTO_DST_PORT only for TCP and UDP entries. The SCTP l4proto parses
these attributes into the filter tuple, so a filter such as "protonum
SCTP, src port X" is accepted, but the port is not compared and every
SCTP entry matches. A filtered dump then lists all SCTP entries, and a
filtered IPCTNL_MSG_CT_DELETE removes all of them.

Compare the ports for SCTP entries as well. The SCTP port has the same
offset as the TCP port in nf_conntrack_man_proto and in the dst union,
so the existing comparison works unchanged.

Signed-off-by: Shashank Mohan Jain <jain.sm@gmail.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_conntrack_netlink.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/netfilter/nf_conntrack_netlink.c b/net/netfilter/nf_conntrack_netlink.c
index 3faa8f0f8f35..a553102745ed 100644
--- a/net/netfilter/nf_conntrack_netlink.c
+++ b/net/netfilter/nf_conntrack_netlink.c
@@ -1127,6 +1127,7 @@ static int ctnetlink_filter_match_tuple(struct nf_conntrack_tuple *filter_tuple,
 	switch (ct_tuple->dst.protonum) {
 	case IPPROTO_TCP:
 	case IPPROTO_UDP:
+	case IPPROTO_SCTP:
 		if ((flags & CTA_FILTER_FLAG(CTA_PROTO_SRC_PORT)) &&
 		    filter_tuple->src.u.tcp.port != ct_tuple->src.u.tcp.port)
 			return 0;
-- 
2.47.3

