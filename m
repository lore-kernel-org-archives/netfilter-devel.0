Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535534;
	b=YvJTJQFDjfH9gXdIuxPSyLYrbODnFxImGdCODaPFGTKGA0oIlt/Abs8SJl5sOZStIikX
	 YmcelV2sd7jhbPd7lyUMjNgUI3G8NKzKj1+ZEvGTpvX5d3hvTWH9qDzd7xKjkW7TM9brN
	 zRMVsNTehqmIi8TM7lxZle8enwgYq1Sb6Wazlfa4cDM6dHHpNaqabmvU3mPeKhpq29asK
	 TqOTNm9UAVe5NeoLvOUVl7JrAnkz+LnvtGbgJ3QxtC8Xf4IGDxfhXLxhio+qzq87mIsPh
	 fBKNJ+TKP62PIOs28GP/HbBhWNgdQRMgQ6JM+vJ1d6NM0xaUBHzwLIV/3zGtXKVe0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535534;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
	b=DCcsEE0yZpMdIt596Jfi0Ao1qtP8VlUnC9hpWw6zS9YIDca2L088iZwsWw4LOSAiY+GL
	 UGhCfQ0jD/eX3CFu2E4vfZaGBaxH3t0wR/9TyTLBBHyGYS+gjHYhAd+98799l4Rglejqb
	 /sfDGfo8q3SmeUoAxt6mmbItHlQhSjHmQ+5TdsxHazBGZ0O38lufn+FLCf0gI2pOvUO+t
	 kb6auYnRfAxQl0Vw9SEKahH7E4wbUoR39AGcwB3tMGs4/F0K5a85+cdom8scEj7lSQ1Pn
	 /d03eUW4l0HxNueTMmuAZtbRGya2mr8LmZF5UqWgz2S+c+RZIVeLHT6GwrVpjZZGwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2498960A2626
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2498960A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so793010a91.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535533; x=1798140333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=b6jLPznJJBLr3oAxuisvdS3tW9q2ueg8Xs7b3iAU58uzfJ8wL2mf/X7jW9irXu/VwX
         XQUJkAvBC/Ops2Yx/FDis4rSPYfXLJxQRzKKEj631J3efOuQ1ESCDbnV6SOIu1oxrHpe
         4l3WfD9Bc9KfL9C4V2ndUJwYXSAhMrl7pUBmnFoXlZhMx5iFDhx2tk0nljH+/bweNIXm
         b0uTNI+JMh755Huo+NgjBqhV7cta4ot4HBBAtwoSpYKI4qZV8RSeMAYAE3OhVYAzy5UZ
         kQ/Qp87xlFAKgnNv27+GhBq+B/Fzo9HkhEbug8M8QCFZuxeQjKtUEOPgtsdZbQKggl0J
         oSZw==
X-Forwarded-Encrypted: i=1; AL+hErFjXQKambLDHpW5bFMQcJQqJ77CXnR2fCdAIWXdfhuVpQoJAXaoxDsmbSm8bHO/VlT/LhAOMTIMhw1A8Yhu2oI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk09r5tKdWCFCZyYpaD1QXhc5sDeGcBwOro21jKmQOzhOkasJZ
	aE+iPYZLjtleqa1MqbtnzRxn1IDrm4Of84jMRQuO/814J0WwR2OVGqrp/iFDtdjeg+8cLtOPtTz
	E1icuw0g9kwvBGyucZemua5iQ3XiPw7bq0rd09kNJTlNFfrdGjMOBMWAGE3CqaPuAwPyNwZfKvd
	+rkA3fbhnoqHDJfqGfL+eN1XMgv76S9kBiFWAdmKd8flPBoRxt2Pm9lqHtzHi6GSOGdF8nfAknn
	c/JdaqdH4i07KFK1YtBKS0d9hm+
X-Gm-Gg: AZFdTZclKZvfm0M/eLRifebRkWMZtzxV7dBjMiu7tMXEwOqmJQI/4BpZJiCvHONZW2Y
	vae22L0c575e0enEapAChDegXJ2RoUTCcNn9wjGlu47IIJolGLLIQDePAGoHC2CcqsU7aqafRog
	PjlzXkfZZZJxKRXUOi7z2qCF6jNU67ZfwO8AQKV6Y/vPRgLFIJtjknoNqx85j8exyvU+TaHLsQe
	8q+nzk+EerrL5lsbJ1TuFDRUX97CBQ/eAYJZtpojkjCr4sOiQ/P0KlMZcBtb/REo9ZHtm4jxd4t
	h2Ai7DHc5eX3oVkozayJmQW0GqOlZOiNoEkfUnZK2tGHf9oU32IQaH9QHtCj9pTmRqt+cd3oe6a
	aIi84/mk1zRp4zURjGZmS6Hnnv4hLyY5fOMjN+dhN6ZFnTExVV0FUTUXqzg6+CkZQWvQuYY1rii
	jOmcHUGKYICNBp6tg1AQj44rxT9t4U5XEq53LQuw8IEBFJ/pO8OGA=
X-Received: by 2002:a17:90b:5643:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b9701a1d09mr1542045a91.34.1797535533448;
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b935089c52sm4041979a91.4.2026.12.17.11.25.33
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso261830885a.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535532; x=1798140332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=ONaFETyD7SMkdSYDlspYwIZKikTwMMOUuGhbe70vM8XwGEoAgURQThaYsUCeF/vxo7
         KZlgfA1B4RlcmmZ9eHZH3j4kJXzQhloZLO56X7vhaA3Ar2c8PznurRsIwVLrIQtq8Nue
         HSu42MGbUtKWU6v53coJwKV5duCD9AnIgv3RI=
X-Forwarded-Encrypted: i=1; AL+hErH6WDaGNv8wbP5EE/QNWm31AJ3GpCtUoyoVL0hd4cVx51PNSdDatbujYSPSKm7ZhrxHtKUSvlfX2jGl6o0RsWU=@vger.kernel.org
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837185185a.23.1797535531815;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837179085a.23.1797535531125;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 5/8] net: bridge: allow RCU readers of the port STP state
Date: Thu, 17 Dec 2026 11:24:54 -0800
Message-ID: <20261217192457.2164510-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
Changes in v4:
  - Rebase without changing the bridge STP accessor implementation.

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
 
