Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419304;
	b=a6QkTpsDscD+7Zw75scxHsgxpoHrvYlEVAe1DBsGFa1H9+kHE9C2WCY+3B0Co8W/r4jE
	 pubB9RBDHjjGtpS9ko2NraUDVg5GcVQv+qLl6/Aanesn69i2IT5Yy6Tu+uxlhSHTPMRLx
	 are+1Bx4oZ0mmEQDX8xzpcNXLJP1MnT0OKe662LKUsRbDyD+oYdDtWt1M0y+KYitKAHSY
	 oFcWLK696Q0PzTXNz3iNTYkrmYBiNJyAK+CTYA3YjZWw/kEr/dEmGsgWliZDfSLzWSCi8
	 FAPIcYwP5Vf1N6jWJ9cVHjgyLUOUZS8isvN0jVw5+A0EbV7PjAsQxXS1uOBnYQQYkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419304;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=wKP24cbTkTLV9kQPbQveIUZwGIOHJgm7EBcLAzJHKHw=;
	b=rlfUFIaMiLplAzeh9LjrkNIspcrwK2y8M8/ydB/GRczQ+Tr4xXnbq+0C1w1FYsONEsnH
	 /DUllLdeMtHGfeHoHHAee8ZD1qwvnLCnFDYNIv75142uCh4JPxhYruJkq4QPLP7Ad78ZQ
	 Gfgl3BafjgFmaWEGh+wBwELWhGWkxc2+FzXk5cC0fNppiIEks+/JJVtANziR9M7ZqyfrM
	 2BEdx+wLMJiVQ07JuMUFjUKMfyPVUOIdHb1AsK7u8Ls0pFI4Te3hnh82Q0kAcEysZXRaN
	 xI3+cGRfjQIR8gMj8HawZxMYb2Py5roPL3LcZK0ddfR3NsOGXzV4OdvMi1PLSKB8tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b="uovMnUe/";
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2B3606A32C
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 21:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=uovMnUe/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796419293;
	bh=wKP24cbTkTLV9kQPbQveIUZwGIOHJgm7EBcLAzJHKHw=;
	h=From:To:Subject:Date:From;
	b=uovMnUe/yQNLH0Cl5kbri3+AArFScURe/Tc3YZHkh7tfZ2q2a9wBtAKxoT7jZBfib
	 VSbM0KrmsbCtCavyHFrxS4U0fQwCI1xOi0yFuv657dQw3IqE4hhngoYHGmARW8uLmT
	 BNO8/K+DKsDXrJgitwy7HUY9yH95xwQdPThb8JSfb1cUAhm8KdDZFxy4uT5LxbiAde
	 SHzXvOZwPU7wxw0kElzgXjbRIHk126Fa0qXX4faMH37cmm+haPHoS2VdcNKBGvBcKp
	 RUhSOTkZjBH2VrW6BXMgqvkwd5mcwg/4q/fa6Z/J2cXNSWfnxfYnaknoFXBmk+MDBw
	 PTmNvvZ1TO03A==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 369B760054
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 22:21:33 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next 1/2] netfilter: flowtable: unify hardware offload handling in GC worker
Date: Fri,  4 Dec 2026 22:21:28 +0100
Message-ID: <20261204212129.1757393-1-pablo@netfilter.org>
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

If flow is in hardware and not in teardown state, check if flow needs to
be removed due to closing, otherwise request for stats updates.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_flow_table_core.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index d5652e45ee04..fd5539bba88e 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -605,12 +605,12 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 		} else {
 			flow_offload_del(flow_table, flow);
 		}
-	} else if (test_bit(NF_FLOW_CLOSING, &flow->flags) &&
-		   test_bit(NF_FLOW_HW, &flow->flags) &&
+	} else if (test_bit(NF_FLOW_HW, &flow->flags) &&
 		   !test_bit(NF_FLOW_HW_DYING, &flow->flags)) {
-		nf_flow_offload_del(flow_table, flow);
-	} else if (test_bit(NF_FLOW_HW, &flow->flags)) {
-		nf_flow_offload_stats(flow_table, flow);
+		if (test_bit(NF_FLOW_CLOSING, &flow->flags))
+			nf_flow_offload_del(flow_table, flow);
+		else
+			nf_flow_offload_stats(flow_table, flow);
 	}
 }
 
-- 
2.47.3

