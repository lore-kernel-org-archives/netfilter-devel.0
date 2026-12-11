Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969256;
	b=H/wZWQfzqur9LbposQnroPPvoPJAL0l/7PTbwjTAffXmKFZsIpiqMy2HUThbbybf/Rpz
	 0PD/KR9d1U2X1W3LmZcRFg62p5K7PxOxHO4hRucLPEyTvxc43s1A/b0Fx5iV+I6IHuH5t
	 NtRu0JZ421ZZEwh0oIKB/AUetuGl921bdzmQrhYfrCpuV6m6po7G4MR9cZIczt9T/BEro
	 wh3Taf8IiZB7CWs9diwINpddxVNHMwCXLu9JwWMsIzt8ylwvo5Cze+WFpoXWrC0eoI9Yz
	 GkAhx+YDnfZ7L2E8TEHq2oQ0Q97nnKY+HsAvZWoLebxQRME/A4GM/LxUkKVV9UIC/9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969256;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aMR6BwtfWlM3EHR6S/EO2GMXnhNFaCkNDod4YxB9DVU=;
	b=PRq4y06cQXKwHYMvlgnGwHpnVOoTuu0uaLfqUuMDMOz2tc27UxcOS6kQ0F6YHVhsxdCB
	 yDDTyPxxd6bLfNMiMPM2Z9c9cMyRo1cRP++yyhGY2tK02B1kuKVKuzcaKIV2XhJyRbvRI
	 YC+iZ4n6ypIU4Piy0sMaOikyfKY1hfXtSqH5/+8J1Sg0kaVF5o+87xWPaJL8eYCprrVGk
	 c9yaFxiMMUhrqgkBCdHMJ2rvd4iIIZ5Rm1AN1SMhXS8weEOoID9YqN7LzPeQzZcotrMoE
	 kt+pWtWnJ9a0W7TzIbKvjXfLPWKK0HlVT+ODgUNTamb0PgBsesJUplA+lbWCjDqUa7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QJ/0r1Fg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039C9606A330;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ/0r1Fg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969255;
	b=qdLM8n8+SUnBiqC7bcpXGu2x2TeZYTqrqmBzhJRokA9OaryLtDhF8eNciReH9u9/8j7K
	 RhnKW0S6FdVV3y7jFD5LBsxGuO3QG2m7eHUurSRsNzH3N2RjINRxi2s8a+1YogSjRY5MR
	 3JcKAYVHnWZ5VdQMDS1gvhfjaXh5Us33ekI9fop6wunlqvG5aStqJS62zpG7gVpt7F20j
	 eNqQJfTgjjtMIQvqtkDycxleVlqbHZd9ukz/qnW+Nw3SJHdp3znlLcD860iPb7+bJQZvQ
	 GDmlpKCEEoINIg7JpWoZtpjjea0fgndSFNR3ACGdoefmk/mfx9Cb8+Qw5qBJr8mOqjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aMR6BwtfWlM3EHR6S/EO2GMXnhNFaCkNDod4YxB9DVU=;
	b=GTl5eKto/Y8kz40mmA1FFObeTqtDsuwIKi2wilsKmdP91zDLjRtPMMnlzkcqtLNF7NYS
	 nbdAHuM8O7I6PvEQO8Y0Vf9LPlQILVhnfIvIWQoOpW44WPNniITITl/YnvDkLS7R6/0/p
	 qh8lh2OyoNdDDTbpKWwKxlE+FHj2rAtKKpenZft4dtp3UddRyAOqRu7vipUmKxb7IglxB
	 RRfkxiX/ulMnQqvBydUDP3IbRX2mUFmpNCMmoVu1rPLdvzf8Y9GYgkf9ze5bpvOK9rb5a
	 iuGSBJ45EUufpduG7XeCxy67JIl8Vnos4Ijm8xKwJ/35qlQ7U+TkomA7tGDj4Ssy3wA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E6881F00A10;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969255;
	bh=aMR6BwtfWlM3EHR6S/EO2GMXnhNFaCkNDod4YxB9DVU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QJ/0r1Fgy2whWD6Ly9pxqqUOfh/iWS+Ohq3FQSs2ElBaHNU+mSwWENHUhFsalVqcj
	 8rMm7T64FSvq1eiPljEHi6uRjmRdLKcKqHKgLVdz/gtS2x0P+FUPf6Qo3vF7KQc7yA
	 hA6sf2oQTcrF7djqZr/6DCv9ScjQoPZW7S+g0oNjQJe+ysWMeHcqjcMIdoD8lZLB1E
	 tRdA+q2+Y89OSA/LU3MshuJRnwr2dZIBRObh2LtF/CMRpJk/oRsy3UiD6XJRIXVXiz
	 cZgc7XiV6WbOxHE2vANpphhsYzd2irVRyeTPpvBWbnq030/FbBGcWiAy8faih+sJzk
	 N4lMc77nXUJHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA7B752533;
	Fri, 11 Dec 2026 06:07:34 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 05:46:04 +0000
Subject: [PATCH 6.12.y 1/5] net: ipv4: Fix UDP length overflow with PMTU
 discover and big MTU
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-net-612-v1-1-e8e468317c58@certik.com>
References: <20261211-net-612-v1-0-e8e468317c58@certik.com>
In-Reply-To: <20261211-net-612-v1-0-e8e468317c58@certik.com>
To: stable@vger.kernel.org
Cc: Alice Mikityanska <alice@isovalent.com>, 
 Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Jozsef Kadlecsik <kadlec@netfilter.org>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org, 
 coreteam@netfilter.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796967964; l=2730;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=cy+eegFt4fcekqoXmdhAMfTnuqYm6gy14wgfjyQMxIM=;
 b=rPwQ330WpqFXd2KjH/ij8SqLMs3nbfHWI3bn8xm+2/KPIAnn/Ka1d0ESurvKkCwWzOpgoU/he
 h9O3GkuETbGBcm21otjazCaxpIVwNC2sTZPPhQxqPVY+QajHKZr3RUl
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Alice Mikityanska <alice@isovalent.com>

commit b83641e0ab8b20eefcc4cdc5a059f897375291a2 upstream.

This commit bounds cork->base.fragsize to IP_MAX_MTU to avoid a
possible overflow of UDP length that triggers a WARN in
udp_set_len_short when setsockopt IP_MTU_DISCOVER is set to
IP_PMTUDISC_PROBE, and a large packet is sent over a netdev with an
unusually large MTU.

Steps to reproduce:

1. Set device MTU bigger than IP_MAX_MTU + 20. cork->base.fragsize will
   be set to that MTU in ip_setup_cork.
2. Set IP_MTU_DISCOVER to IP_PMTUDISC_PROBE. It lets maxnonfragsize be
   set to device MTU (cork->fragsize) in __ip_append_data, rather than
   to IP_MAX_MTU.
3. Send 65528 bytes of payload (+8 bytes of UDP header, +20 bytes of
   IPv4 header). Device MTU allows it (it's only one byte bigger than
   IP_MAX_MTU + IPv4 header, and the device MTU is bigger than that).
4. The UDP length in the built packet is 65536, which overflows the
   16-bit length field and triggers the WARN in udp_set_len_short.

Note: IP_PMTUDISC_DO with IPv4 is safe, because ip_dst_mtu_maybe_forward
always clamps at IP_MAX_MTU, unlike ip6_dst_mtu_maybe_forward.

The Fixes tag points at the first commit where I could reproduce the
overflow with IPv4 and IP_PMTUDISC_PROBE.

Fixes: daba287b299e ("ipv4: fix DO and PROBE pmtu mode regarding local fragmentation with UFO/CORK")
Reported-by: syzbot+ce13c07d96d04716eaa2@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6a6a966c.86abc875.e5c3d.0054.GAE@google.com/
Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260901195714.673548-2-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick.

Tested on v6.12.121: x86_64 W=1 build of the touched object, base vs
patched, no new warnings; under QEMU/KVM the udpgso selftest passes
on both kernels. The large-MTU overflow itself was not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/ipv4/ip_output.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index bae2133f38aa..ae3d176a3f8a 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -1310,6 +1310,7 @@ static int ip_setup_cork(struct sock *sk, struct inet_cork *cork,
 
 	cork->fragsize = ip_sk_use_pmtu(sk) ?
 			 dst4_mtu(&rt->dst) : READ_ONCE(rt->dst.dev->mtu);
+	cork->fragsize = min(cork->fragsize, IP_MAX_MTU);
 
 	if (!inetdev_valid_mtu(cork->fragsize))
 		return -ENETUNREACH;

-- 
2.43.0


