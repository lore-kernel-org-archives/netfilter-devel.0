Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426109;
	b=JTpd/OxBwIgbdHUrWct9QFneB/wevgGIkGGl1u7UHZI0cNoBS2XNUf5CrnmsUXuZchzN
	 vr76ZpGHoD3CYF9ZRFrR1QT2NOBLGIkweEDoweJA6KmPFpvi5G+wLybl3plC+CoR72WT4
	 m27KYAOOjuSwsfPLuT5uIvMM9lrahzoL/ftzZrE6n5JGVXrFYZp32v1ef68YokNSv8hps
	 oECmb3OG5xteBb/xYjcX7ELiRqGkVUdhoLZo8xRstv22wtcoH8oqE1Sh5AC5/yq/Uj+JA
	 RGBd4s5EkShC1nKNsgUSjf3hJ4rclgcoyivq1QQRh7IWUenSouE8Dxaw1RBKHwFeTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426109;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AJE4VQwndhinPPSdjJa8ONw/bLSBdYW7nkocF1Rjso8=;
	b=wNTC0Hj9KyS7aLZvEjhlrA0L+c9xko2wpheafrAReNNAh8xYUWd10TaQfTjM4fuB0+OO
	 OSDcgdO7j0OjkpLrEkHiHd5YhoeBu81KV/rHT8wIC3qdnMJONTBbr7JmOrcO8vYyxA4Ha
	 uPQDHg3fMr8EIpKOUb/kkF0ljhPUV+ReoV1C7HWVxmoIGa9kJLzU7ZXU10359JyjdFjhJ
	 3QGIne3AMHY2Aeb1be6neIfsSj2gDF+WMVHD2igG9cH23pBym8x3CcQpRGjauD/Zd0Z0a
	 QDPLPFv6DOaXBydoV31uPSG+Z/30lCN8m7I66Z9nVuC2qFF98iq9InSKLp9oBnIwjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pyAUr7Rq;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BDB3606A6A0;
	Mon, 28 Dec 2026 02:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDB3606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pyAUr7Rq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pyAUr7Rqks0Gak70jG5BVPR3kXeGUy1Ro+sDCyGPcLIhMOxlUsNVDULGzEZzJVIZ5qqDGo3qLYwku
	 qmDUD7Yhgx/cCmK/KmRzI9yIiOsH9G7WJHI8ZpvWVyeGj2H8zyJlg0YCuxTF3NHO7QJ26woopIUVYW
	 GyHKjlwUWjBFJr/k=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b31cdf4b3e-402a0;
	Mon, 28 Dec 2026 10:48:20 +0800 (CST)
X-RM-TRANSID:2ee36b31cdf4b3e-402a0
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31cdd8760-3221a;
	Mon, 28 Dec 2026 10:48:20 +0800 (CST)
X-RM-TRANSID:2ee36b31cdd8760-3221a
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com
Subject: [PATCH RFC net-next v2 2/5] docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
Date: Mon, 28 Dec 2026 10:47:46 +0800
Message-ID: <20261228024749.1312869-3-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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

Describe how the checksum rewriting helpers tell a pseudo-header seed
from a complete checksum under CHECKSUM_PARTIAL, and that the helpers
do not treat a zero checksum field specially, so callers that may
rewrite a disabled UDP checksum have to test for it themselves.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Cc: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 .../networking/checksum-offloads.rst          | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/Documentation/networking/checksum-offloads.rst b/Documentation/networking/checksum-offloads.rst
index d4ded890011b..7a221eedb5a2 100644
--- a/Documentation/networking/checksum-offloads.rst
+++ b/Documentation/networking/checksum-offloads.rst
@@ -116,6 +116,38 @@ This does mean that the 'middle' header will get summed multiple times, but
 there doesn't seem to be a way to avoid that without incurring bigger costs
 (e.g. in SKB bloat).
 
+LCO and checksum rewriting helpers
+----------------------------------
+
+When a header rewrite changes fields that are covered by a checksum field,
+inet_proto_csum_replace4(), inet_proto_csum_replace16() and
+inet_proto_csum_replace_by_diff() update that field.
+
+Under CHECKSUM_PARTIAL, two kinds of checksum fields hold the
+pseudo-header seed that the device combines with the checksum it
+computes, and both are updated as seeds:
+
+  - the offload target, the field at csum_start + csum_offset;
+  - the outer UDP checksum of a GSO tunnel (SKB_GSO_UDP_TUNNEL_CSUM),
+    which lies before csum_start.  After a GSO partial segmentation
+    (SKB_GSO_PARTIAL) it holds a complete checksum instead.
+
+skb_csum_is_seed() identifies these fields.
+
+Any other checksum field in the packet holds a complete checksum, for
+instance the LCO checksum of a locally generated encapsulated packet, a
+transport header aggregated by GRO, or a transport header embedded in an
+ICMP error.  It is updated in place, in the same way as when ip_summed is
+not CHECKSUM_PARTIAL.
+
+The helpers do not treat a zero checksum field specially when they
+update a complete checksum: zero is a valid checksum value, and a caller
+that chains several updates on the same field relies on a zero
+intermediate result being updated by the next call.  A UDP checksum of
+zero means that the checksum is disabled and cannot be told apart from a
+complete checksum of zero, so a caller that rewrites a UDP checksum under
+CHECKSUM_PARTIAL leaves a zero field alone unless skb_csum_is_seed()
+reports it, as it already does for the other ip_summed values.
 
 RCO: Remote Checksum Offload
 ============================
-- 
2.43.0



