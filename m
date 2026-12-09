Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848483;
	b=Jp1gcF+8RzkV2GFKXyCWiwzcILqNOvZRKudG548HT8tj+5pVXR5KYy2O+ltKL9Pzeiod
	 b3Hrf/9ujEfiNPR2AsvIsmTSGGvNaDpnjlWafm3amGroqUHrpmZvTaKYgJduiPQ1Pq5YO
	 qurEW7RHLX/oIWQ9niooLzP2sbAzUYAAIRdNIZc374LakDQpb+kJWlcJVBsk3X95jPneq
	 JnsY72ipaTDVD2HtD3KCS8eVbxYPLhPULSLC5Pxsp8gXqgasoM4jT5ooBsu4dSQassINT
	 7JZLOebAmaUcg0fvSFEaTQQ66pEAvaOk35g9DfQ1iT1OULQWHFHv3S4jFL/ZDeEO2nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848483;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
	b=nFO+ubq40Aw66OGvJ578E/ff0I+u/TZssD8QMY0II7QVrY1CXSBNcpg0Eu2k/z/V2oZU
	 TeYsIx1uM6WYtwoXkAvuWBisqiygBKF4wEyj/SglDvQIn2ddNBeZ6yZlAbsAD2pCoesyk
	 t3p6eL45I72ASP6JhHBc+LGH4Ob+Xq//NMFA4nH1qU1CsSsN6jITRUDs7urdTfqjThTuB
	 fzxOFvCUVkACE/e/5xUJ3RD2Ietw0OHGDymLBZQr3zjrqLuXwmoudydFC7QJX9th0GO/s
	 o0Gp3d/aYZiw+k5cy8VuYVErzG8BX2ow+7W1OS1E+zm9/qF8KgPxvRkJ/Np5HfxwOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEC6606A6B7
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEC6606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TNFd6oK2
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f11330e550so9196405ad.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848482; x=1797453282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=XFbzndhiltpyLVtH0JymOKjs5zHfbL9CNGndeWgc3J5rnnWwLwF8URmveQjg/nB2Gr
         zONTjQnfoYjdQ4f9vYBtjDQO2FyPjPJGTsxKM4bt3FsPQnvAexQ1yvRL1cS9C6OBBAFM
         n4g2iroI7LyT/43Gj4s7VH/2OPUk1e5/+YZo5zJCsU7ZY+sOWFSI67RHX8M/C7K55WU3
         JqeM7AmiIU0QYxR9GhqdvTfbNfOiL2NmrsJA54J5TmjYNWEs7D4XR3AcR8DyF6vnwB5H
         V5RavxJfGmnAoo7KEpl/ilJyIpwv8Mtg0i0lzw1RBRNrf0+D0pjf0tbjocn9Lv1gpa3G
         LSZA==
X-Forwarded-Encrypted: i=1; AL+hErElDy+hVd1LniAxHIre4RWmse5Ya2CrYKt1GXkfvqBUe9DUzUOa8SrTmMHjehV6Mmr2dDSSWAj7cfnzck00QVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRyHSLONfp8B+jIY3kgbUbSpaz97v+KfFjqZXJJjwHeXOb7U6r
	E7SOzhCos8KnbmpsAf1IBbLiIeYUiEQU9VmxsGm1Kc75yS5c6l+piENuB8HoEXhzvlmu3XR0Zmd
	T45+dSJDMjKBphRqkcJcfse1Ih2a3KOLOzKZXDkRqTD0OL8hvP+D9eJm2xnDnb9d/QyN6d9PPur
	+5lORqMaYMpL2MUk7lu3ZxcqSea7sebTpKN1dckKS92wkKdRwO1ngEE9Sc7nLDYVuQgO+et5k37
	a1mRdLW+Rpf5lw+9fR08graaS+F
X-Gm-Gg: AZFdTZdk6Pr53oWgwdjiyQrjVxhJZub5v8cz1D8RsidFGZY39v7zVBwna3wjRLzYPc9
	MYxinnFEJgwAE1skFb/CyUtXNKc+e9AE1L/7x5qhzbncewr3SwA1FjYtarAjZ6Vi6pIYM4EW9oh
	zPvkY1lP+v5x7BMMszgFMOtSSzwI9rnTcgC1VmPOqVaWI6szfXxJVWsDW1pbaSsGYgn6Iuw9zpf
	PgWfrWw+fGevBzlBGNnq2CbxWgn/lRn5JzPEjlcGwXUo0i6kEPIponrWnzWKkssPLIIwBk+BL62
	rMa6d0HgOjPK9KywSF6gkDkXU0d6fyVzIpy+4f1bk4tKinJq3gPDuRnqotd0iANgxynpwKA8CPn
	aRdEtzvS1cz08Y3p4OtQILLeMcm6lISAuQ0hWqLL3ViRPcBmeFSaeEyqcBhj1kwcTAXIFBVKywo
	jSRXknjT17WHBVzRwY8ABuODzOGOeHKh2sr6anlO/7dPo=
X-Received: by 2002:a17:902:d511:b0:2f0:446d:30cd with SMTP id d9443c01a7336-2f42c43e1efmr42732465ad.31.1796848482081;
        Wed, 09 Dec 2026 12:34:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c33dd85sm1318385ad.7.2026.12.09.12.34.41
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 12:34:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso31563501cf.3
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848481; x=1797453281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mgebzhZGiTbCaeKzw5iBz0ALvbpNGEnwgfNvAvM6VU=;
        b=TNFd6oK2e2AVEjT1dvhu1TjAXDXENjWngIbHf/Wl4t+w52ox4VXyEytjcz9gUViIqb
         qEycOWol9+7vyyChs71bQd/yRFILRMZQHQsSsDAVPwxiWcjk4gSa6RYv7lg9398kyoxY
         77N6deu+gAzckQjBZ5BCtM33BbdJG+0hHqI/8=
X-Forwarded-Encrypted: i=1; AL+hErFGLn9p0FlkdGUTFH0OxGarpMxTM3TwdpiagxTCMJfsQqPxAM3xTKi2IZ1dxbrfVwANbK46advM2YljDljNrm0=@vger.kernel.org
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57654151cf.62.1796848480803;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
X-Received: by 2002:a05:622a:30d:b0:53e:35dc:9be6 with SMTP id d75a77b69052e-55e7da85bf9mr57653571cf.62.1796848480248;
        Wed, 09 Dec 2026 12:34:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c90ab2fsm28693041cf.1.2026.12.09.12.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v3 5/8] net: bridge: allow RCU readers of the port STP state
Date: Wed,  9 Dec 2026 12:34:08 -0800
Message-ID: <20261209203411.1103378-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
