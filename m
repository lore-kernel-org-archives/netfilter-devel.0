Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364197;
	b=5tfRPxNNqotRteV9v78h/TD3B3m6EGg+cJsescXhY42INN7md6CFZC+rNat4tAdcGN/u
	 vrYU63CWYbMhix9hBMX0OVaxDdp5OdPnaRpWDkD5q4MLpn8dvVfCwAsYsxClc0HcwbYd2
	 u7B5loCHlwAgOIOc19LpMDzyLPoGajQryVhQGxm5IB5WNv9y9pPgTdEGEh1uxdDY4tkC9
	 YkHLbOn4Js0DP3OcJVaVKV5OWpLtbKhuVbfSEbAfP0yEJteVF3pGY5GmpYgj8Vmywd2c9
	 7RPbbvxX8EsymTHIXNb45RBd6d68gqOJZWdD2hx3YIq2qC7mA4ojkjNng+9H2gtGE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364197;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=H30qx53xl5J44VQ5NpqhSuN6kAQ+IRtH64+f1hoscHQ=;
	b=Qq/a93WEtROGXstCkFt6hqFvoHHrB9ry8JyWHreDzUDRKgEzlKUWnI+Ns7Eaw5bh9H4Z
	 GD4AesNYttnRJXstYZxeFWzTHgFrVai5OIu8DPeH+8kN8IldjGi/lcmc4qKZAfhhJlf2K
	 P6ViCEwnsSdpPLWdiXW1WIXr4LN9wE8P/Vn6JjGCoyJsR8Tt87csNBOC0OX+L3R4Chrd+
	 uVieRL1Zg9Fo1IboOLRL38V9mUiV8EWM3qMd3R+MgCaRbOcws/ObZyeVyGim5jstHN+X6
	 YEUWK/5c7mPxs5CW4XKgA/DEM0G+gIE7MfCpAeW0R0kUjgZ8Tr6VvbrANtyiXRaODCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HMCngxwo;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E992606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E992606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=HMCngxwo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797364194;
	bh=H30qx53xl5J44VQ5NpqhSuN6kAQ+IRtH64+f1hoscHQ=;
	h=From:To:Subject:Date:From;
	b=HMCngxwo0iiFvtvq6NF509JQj0p9zK9toixNQAmrT5/ZXPrucUjhQPPzDvJ92m0pz
	 iI5hNrNqLpicvvEkXFlmLfCk93xmztB9HPkiTRS6yG6qUHirU+R2aZqJa6LJPLh60d
	 KNwpzPJng0bLLomU1D4G+8hhT5UFVVSQ6dItssRuHxk0VavvNSNvv8RSCtaitcvqoy
	 nxYG39LA+DWJR5GCWT6LQpdyHb6Oj+vqw1CXueLXOFOfKmplbFlZJo9g6pt3V+i6uT
	 +9hlJADPL0CDz9HgNurTt7c75c0+Ia/pH6sRqbErsiMecOebq9jYhWllNVtoZIiP8z
	 GcaKQHHfG0QUQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 1DA236009E
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 20:49:54 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next,v13 1/4] netfilter: flowtable: remove redundant ifidx field in tuple output union
Date: Tue, 15 Dec 2026 20:49:48 +0100
Message-ID: <20261215194951.3116937-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

The XMIT_NEIGH and XMIT_DIRECT types use an output ifidx field to
determine the destination netdevice. Remove the redundant ifidx field in
the flow_offload_tuple union that represents the output path, use the
existing struct.

No functional change, this is just a preparation patch.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v13: no changes

 include/net/netfilter/nf_flow_table.h | 3 ---
 net/netfilter/nf_flow_table_core.c    | 2 +-
 net/netfilter/nf_flow_table_ip.c      | 4 ++--
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb140..61ac43b17dc9 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -160,9 +160,6 @@ struct flow_offload_tuple {
 	struct dst_entry		*dst_cache;
 
 	union {
-		struct {
-			u32		ifidx;
-		};
 		struct {
 			u32		ifidx;
 			u8		h_source[ETH_ALEN];
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df..a7b4fc5766a9 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -142,7 +142,7 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		break;
 	case FLOW_OFFLOAD_XMIT_XFRM:
 	case FLOW_OFFLOAD_XMIT_NEIGH:
-		flow_tuple->ifidx = route->tuple[dir].out.ifindex;
+		flow_tuple->out.ifidx = route->tuple[dir].out.ifindex;
 		flow_tuple->dst_cache = dst;
 		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
 		break;
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748ab..115c54ad4633 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -867,7 +867,7 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		rt = dst_rtable(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
+		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
@@ -1196,7 +1196,7 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 	switch (tuplehash->tuple.xmit_type) {
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
-		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
+		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
-- 
2.47.3

