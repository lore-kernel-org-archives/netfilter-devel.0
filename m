Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771459;
	b=ePTGzXfmS2Wn5JGofecdz7lTS5ISZDvkPw3Vxx5S44wmN+q/yt2xDP7O31SMT0mXG6QC
	 z6IbhtuhT71yGzkQyWwXnTOxK8VfUrksIsrFF4q5rkfPkVFAmLH00FfH2MSpsqaMlUHKP
	 OuutVCWQuZAAleaPTg3o5iZ7YfuVscvP+oQQyku6yvFL0cl0EQBnXqpsgBMAaRI0OGyit
	 Gb6n48sMLnf56MetlsjCCzTipQsQrrlTSoXGoCEOWgeFakjkhusmkbXGNmosJayL9nOPn
	 3V3zV7QN5128Rov+qE1mJnrGVkx4Zt+CYBrMaMiDoRIb2Qf0yRabZNA8HU/DveYN6Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771459;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SpUXd+NrAnAvIPUxEBnoGElokF6yvkU4y1qRpyhdPgk=;
	b=vRZM+9HD+bvXZhzEjgnpdjWAJ7AGcpnkef2rvrQa9wuWFF0l4G5RmdcP/l4Jq/BITgeh
	 IBTMeePkO20cyJlOui3YEXch/Yie+Stfh6vpQ/izrAgCkJTOArIcXZhmcUxXJ6hIFIjmq
	 CtoQwzY3s4AfHtLy7oe4wemp8aGwrAzsRAjoZlEpXFhtdPET0wEa6rUiFfs7461pL3HsO
	 GJDGDFFq+E94E+L+AiGqGe6Abr3BUPldkpiKUP3coFI/FXXHDsySQJuMXj0xP8YRHnDdS
	 es1FAVEe/piDQyUzS+x8iGlA9JoKSvMsIei2j0x4FC4+dxLAaiL2iXws47ine2X+w7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiTwqRwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45AF606A31D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiTwqRwP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796771458;
	b=llrgA+YdqUrfZnKFzA3EehYdU/qXSu0SMjnqst285cdCxBG1+ZpkWwg7TNuXF05RKMCP
	 IKlUNT7z4r/mvvyorDQE2hoTMuDyHkC6VZ/fht6serQtiSdadAFCnEelT85EXSi4b7agz
	 FRTyj4KeYiRYdb6Ich7kSxVxdMmeJOGbGFCupGmVpmmXHWFm9AQY2rPkxMaty/PkH0Vub
	 NrIFAFbSCQdREs5hgxJamokfZTHC0BjBCYd7VdxgqR8yuhhAtns87lwXerP2C/figeetT
	 dNZvwcV3QvrAxDuXB7eRsPWMs+z0j+i1/n7MhdlSYkqlCT6DNxqtfdnKERaanhvq3tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771458;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SpUXd+NrAnAvIPUxEBnoGElokF6yvkU4y1qRpyhdPgk=;
	b=SfrHFhJ55UXr0K4C+PjSHJVAz8tmcLd1R2q+4ucHyiVL46B8QpLBa/hsruRVJupBy+lR
	 SYLzUXtnqTwjYEJfG7tpG9LbJ2NnMzRZ5OARJ87LnwJyk7PEv2Py4EF2uIIIMzOHkFW2V
	 +CUcWBCuA2GhMA4FVcURMZnnNpdIGaceE1ugGMrTba+x08mV7ng4pfH7vcRNbLW4hRfrX
	 /g3Td9zRW0vReEU4P3zznhNcwWjBDrEYcqL4LNG0XYrT2GPl0V661KYFq6Lbl9q2HCR2y
	 R9orT/pegUlVvIkIOOEjC1dW3zQlh0TCu9NC6A/9vVggaHWuoQ8dGhG38wfoFKCo5Pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 652361F0092B;
	Tue,  8 Dec 2026 23:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796771458;
	bh=SpUXd+NrAnAvIPUxEBnoGElokF6yvkU4y1qRpyhdPgk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aiTwqRwP6MOm5on0FHxG8ycOPtUgsQGe0SIisnxZDNP6OFg0eVodEzZgbnIab8FKL
	 48JY7Ga9nlgLBYQrUouUUI5HiZKJK5nOI3ebJuJg8DeFjPrMGNROJtKm7QJEZaOr8a
	 dVPooaTo6bEqH5zcOoljc/GQWSdIv7Tw3fpis1m8NXI2Cq7Tu9M9l5pQsEQ8yHeCl6
	 jPcAAZOFkgwKUb7b7Btsri7SIVdmbzaECEQoEA4jE50/J1dCaLclyLCsrha7pgZf33
	 6U5XrGUO597SMmP4/N89SQKUDMLNg+uX28EUo9j2h60E/Y8wYKhH/ME9EJ71EsmXck
	 iprsWF0064p0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC5DB5160C;
	Tue,  8 Dec 2026 23:10:57 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 23:10:56 +0000
Subject: [PATCH RFC nf] netfilter: nft_flow_offload: invalidate flows on
 MAC address change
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
Message-Id: <20261208-mt7620-nf-flowtable-mac-submit-20261209-v1-1-6cc35ef76424@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NSw6CMBCGr2Jm7UQoBNCtiQdwa1xM61RqaCFtU
 RPC3W3V5f/8FgjsDQc4bBbw/DTBjC6JcrsB1ZO7M5pb0iAK0ZSi6NDGthEFOo16GF+R5MBoSWG
 YpTUR/7091qLuKsGialqC9DZ51ub9JV3gfDpmz2m4/qK0frCKmZQDSYFRenKqz5bjqM0Q2eM8h
 eiZ7M6ScbCuHyu/IDzAAAAA
X-Change-ID: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a
To: netfilter-devel@vger.kernel.org, 
 "David S. Miller" <davem@davemloft.net>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 coreteam@netfilter.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796771456; l=2396;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=+VkoH5U+4+C0JRr6U7FFnCq5t7jHjfoNWqHxwddUyQo=;
 b=X8eHsSvF0I7MLoeUA4EhJU/sIkDf56fwkO3A2BCAvM7afGP3oDBSY5YSZ7oLA5DM9PEsQVMF1
 1sDSN63Y3w9BekZJDRkFZC+uQgTjT2xU74ujT/YE4kt0GvrpYrtnm5O
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Flowtable hardware rules can carry the egress source MAC in their
Ethernet rewrite actions. Direct transmit paths also store it in the
flow tuple. Changing the port address while a TCP connection is
offloaded leaves existing rules transmitting with the previous MAC.

Run the existing device flow cleanup on NETDEV_CHANGEADDR as well as
NETDEV_DOWN. Subsequent packets can set up fresh forwarding state.

During MT7620 PPE development on a WE826-T2, changing the LAN MAC
during a bidirectional IPv4 NAT TCP transfer updated the switch FDB but
the bound reply entries kept the old Ethernet source. Updating the peer
neighbour and repeating the test with flow cleanup rebuilt both reply
entries with the new MAC. The TCP connections continued. This was
tested with the MT7620 driver under development. The netfilter kernel
selftests were not run.

Fixes: eeff3000f240 ("netfilter: flowtable: add offload support for xmit path types")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
The test exercised a standalone DSA port carrying IPv4 NAT traffic. The
cleanup matches the changed device against the two ingress ifindices.
On a stacked path the device supplying the source MAC can differ from
those devices. Is that match sufficient for a first fix, or should the
flowtable retain the device that supplied the rewrite address?

OpenAI Codex (GPT-6) assisted with diagnosing the stale source MAC,
preparing the change and comparing the hardware flow entries before
and after the address change.
---
 net/netfilter/nft_flow_offload.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index d3c5651dd699..79299b3a5691 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -245,7 +245,8 @@ static int flow_offload_netdev_event(struct notifier_block *this,
 {
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 
-	if (event != NETDEV_DOWN)
+	/* Direct transmit and hardware rules cache the source MAC. */
+	if (event != NETDEV_DOWN && event != NETDEV_CHANGEADDR)
 		return NOTIFY_DONE;
 
 	nf_flow_table_cleanup(dev);

---
base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
change-id: 20261208-mt7620-nf-flowtable-mac-submit-20261209-424832e2367a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


