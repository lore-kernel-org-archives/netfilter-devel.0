Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969256;
	b=CW//wJJeFLBAWaLh+0UtjcwXQVHE125cEamf7kioIj9lAtIzaOazNUSvyr1d88eYScSN
	 Gjl9z6AIV2ZTHrB4uC9kf0RXp4kK77XQGgLl7UW1akJNLtBiz1qZkhb80MoWmVUK5X65x
	 6pYb+5KX3zCCUmfuAehlyk38eYrwxra4DnPdbUJlq3PQ26zTI54c3GlovWo/YPSKUgqQu
	 g7O9tRjlPcBD9YBDS/dAa3GZIsRB5lxZaNf8NOiChVBorFIgnWRMrLdAyhRrAxRKwrdhv
	 zDZF/LpDZ/pp0yr4nC5opEU+N79NQZoTR3N+tMQ6dm/biSMlJQmCsPdBszGyba8y/oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969256;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3+fTPXO/ABkGJIw02wKon2MYSg44meZfnAyt8tJ0qvo=;
	b=Bf36bN/sfy9NNPR06hhzB4vJQJlTHP0FMxuADoihVlBfGFbZ74OkzylJ5B08paX6BsMa
	 +rIhwMWmsF4n4WApyvxzdcVNiBFtEFZwGS8AC1eqERKiFIh2zcvMsDcbZaTjVlbazG+8S
	 o072AHNpjMngaZU3r52N7tjUszvxWEy/x3DzfFHkxKKmgGfBizTWnZbho/p28WQV5asek
	 JqaW1M+xw7/BY+d7mKubLBrKAZ9kQQMdHOHXTsIC0ukr/ftDtJuXn1MVz7e3tCnhsbKFB
	 61I9t53Zlbw3LGxle7yIGH3PzrPxxmrr2vK9ql89+MY+FvKjlXnbs1fIhRSXdPftlSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qb/aOSEU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CBE606A339;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb/aOSEU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969255;
	b=or1w2G+JAdEgHIWcsBPnHwYRoe4PdIQg8qknvSJ3fNkvcypfg9XnU0ltrBRxMSkXNg6s
	 b0flpNA+ZHzi6Af+wrS52s4E4E8zHFxqI0UW9rm9eFqoXYwzoCIK8kzQxtoUS3XQfH+34
	 Ui32r4OTZD4pcXRIHD3YuM7z8G7NHyE2TKs1msjQMyPmqtC/WNryLqtS9tc6v1nLbibb8
	 joBeTySvuH39aYly/qjXxUeUUofALaaD6qpH0YqxfdgMi6hg/Gm9TiR9+dMVluYbo2rsm
	 oXpSvT9p0N8Cvo7MwolqV+s5rn3WwkP1ENvqz0IQIrxSItlses5/xjIK2zpe2DR6LiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969255;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3+fTPXO/ABkGJIw02wKon2MYSg44meZfnAyt8tJ0qvo=;
	b=kAC3Fg+yVqqK5CqeSwNNr2+DDdloOetn9RgZZwldIG8RHBGMPK4Z1F3s0wltl96aF2nu
	 fJ40TXsp1LT/ljroGiusQJ5cFNK//XpOCKGli/s3K5QzpUvTarCN8iec8xQrCSDI+sxKG
	 v7/lNX7jLPCAWxryJH69VRmvXbDrwkRHMULJ5Flafn6B/jgfXtP671Emn/w+CcOkziXpM
	 1Q+x+f5oImDwumWuDHi+SoRyEYdhrzkOwJAakZ1/XPAiN0CysXRtEtFuL7ammpXLp4sq1
	 c0p0q/9d3PV0YiUuMFkprawIRYmBIOipfjuwcDGZzDEkxNaykj/8dVi4bPIVrSY0x+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31E041F0093B;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969255;
	bh=3+fTPXO/ABkGJIw02wKon2MYSg44meZfnAyt8tJ0qvo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Qb/aOSEUESO/qnbaRz4rl9r7YpJ61MhOC94gj3y6GWWKHu/uHxNKiyJ8sHiPBquDT
	 WjrqjZQgQsVae1jY9n7bRXUOAhuFa+9EyyuIdJ1n5pGJeF59lrfNF6W3zG+XRDkfue
	 SK+t+VSFuvMgoxAp1IQufmB6qv5hV9+How8TD1HXWY+4h/pkS4wE7pt9jtr+4mZL23
	 W1EaWERwuZL+qfCHlZExXBnEPMrLAokZzLyuvbdiXiBi6wwS/HvYkwdwnHNkho+T4t
	 3KFFb+SB2IDsCgqr7pfcgItcyHuhJNSVR2gGzEeoi2fum8QuASlwhUvIhjsD15ZJ8q
	 1lIOf7FB0MzvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 831265253A;
	Fri, 11 Dec 2026 06:07:34 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.12.y 0/5] Five networking security fixes for 6.12.y
Date: Fri, 11 Dec 2026 05:46:03 +0000
Message-Id: <20261211-net-612-v1-0-e8e468317c58@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAByOG2sC/y2MWwrCMBQFt1Lut7c2EVp1K+JHHqc2IqnkRlFK9
 26i/p0zDLOQIAUIHZuFEp5BwhzLUZuG3GTiBRx8+aQ73SutFEdkLov9aA971w3AbqBi3xPG8Pq
 WTtS3SrdvOv+4POwVLtdMNa0RsE0muqkiQfR5nm9c+fafp3X9AP+kzsmbAAAA
X-Change-ID: 20261211-net-612-dfb98c07ee37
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796967964; l=1850;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=jpViX6ESqsGAo6uykrIo86YDIOJ0yrqiUuC92U+ENxI=;
 b=hzVKLIhBBUwEbAphmXMmZaOSG9OLvjjvR9Fb9cmvYZfS5JquC30mRhBBP62FiLrH9/R57yOVh
 m34Ub38uUJtAxF4J0CpFagqw2fUsO9SurdQJMqhzSIzhjkC9Kdd8bSs
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

Five fixes that 6.18.y already has, all clean cherry-picks. Each
patch lists the tests that ran on v6.12.121.

1. net: ipv4: Fix UDP length overflow with PMTU discover and big MTU
   (CVE-2026-98393)
2. seg6: ensure packet data is writable before modifying SRH and IPv6
   DA (CVE-2026-98802). This one is larger than usual for stable, about
   140 changed lines, because it covers every SRH write path.
3. net: bridge: vlan: fix bugs caused by switchdev deletion errors
   (CVE-2026-98285)
4. netfilter: nf_nat: unregister and release hooks on error
   (CVE-2026-98321)
5. netlink: do not free nlk->groups while lockless readers can use it
   (CVE-2026-98284)

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Alice Mikityanska (1):
      net: ipv4: Fix UDP length overflow with PMTU discover and big MTU

Andrea Mayer (1):
      seg6: ensure packet data is writable before modifying SRH and IPv6 DA

Eric Dumazet (1):
      netlink: do not free nlk->groups while lockless readers can use it

Nikolay Aleksandrov (1):
      net: bridge: vlan: fix bugs caused by switchdev deletion errors

Pablo Neira Ayuso (1):
      netfilter: nf_nat: unregister and release hooks on error

 net/bridge/br_vlan.c        |  31 +++++-----
 net/ipv4/ip_output.c        |   1 +
 net/ipv6/seg6_local.c       | 140 ++++++++++++++++++++++++++++++++++++--------
 net/netfilter/nf_nat_core.c |  46 ++++++++++-----
 net/netlink/af_netlink.c    |  42 ++++++++++---
 net/netlink/diag.c          |  20 +++++--
 6 files changed, 212 insertions(+), 68 deletions(-)
---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261211-net-612-dfb98c07ee37

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


