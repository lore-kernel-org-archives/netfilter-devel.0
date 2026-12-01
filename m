Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123766;
	b=J6V8buibWgKQHGHqe1EP4pH5bGpq0E0TfGcd5miW7wAYJctsFhD0+gnq6k9SYbvF5TTa
	 scIOVc+Tch3SDsFKqxthUjWFX8UHHYc0oKO8j+juWlPA6wsC9x5pLFIQDBXF5VAUtdWWe
	 GPAYiwlaWXNY8O2TwMUCHT165atP5ffMdb95aourud0LToandpLqkUVbcKLBSyHcMO35A
	 efIj1nkMa38157QHpZNSv5YNOoClpDUX6AuVzWxSUCyoHsc8HAKvRLtWgTkHZLLIm3tfd
	 s9fKf2Ud8WbgdBZouDTggwrX/7NZxQOqsVSMGcwryUROzKIJeYwA0tZQ+FPS3XRvVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123766;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=lgNEgo1hlQvEAC8UKhpln9S7CpNk8FMR2PcrsDmdDI0=;
	b=gmguCh/yR/45OAcOFWNuSpKMoqG4iWpmxX8931mIisl4WnAeB6RbRRW0QhU4ryyv+REq
	 xuTFLtcG6b66fgjgXRTNsxmz8RTIbLQNkpioRRoOtEAJw+E0YGYgBjt93cjq/0nuHBC7P
	 zHIkUDQDyiWUqJ5ceFzNXUDNqd7Zbd3KHmNlU95KMPeGHYFQHh+dIdUHqEuX23wwi7Uo6
	 zSWmBBUV+T/7XK8nQDxoGVEQrxB2zH/Uam4/7AhpdZ2VsFJTHbcDoO/Aa5nB6j0Myqpgo
	 oPutAzI1WSXj8/+j6pPJpjPekfq3veReegz30YS+WCBc4TfBuRVmO2paAXhAaJgko0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HTk5hf4r;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11B9606A33D;
	Tue,  1 Dec 2026 11:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11B9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HTk5hf4r
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2BAE41A189B;
	Tue,  1 Dec 2026 11:16:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EC041603CB;
	Tue,  1 Dec 2026 11:16:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C134911EA13BA;
	Tue, 01 Dec 2026 12:15:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796123758; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=lgNEgo1hlQvEAC8UKhpln9S7CpNk8FMR2PcrsDmdDI0=;
	b=HTk5hf4rgpgZWMqzC9qHPVK+O4dqf0MxuddYjemoR0bbyBzzOqU/ZlVuEuhUFoL1d/IDTo
	9OMoQAnF7e0M043FDSeyQjep9Xm7Dqb57iadohkIUzQ7JuOFSYE0Az0s+4q0wnEvtdDbTp
	VN+652wVE8JoXEb7rqp8yMEtpDmxkzbG8gLr8xgO06GS2Q184cvwfGYxWc5E2/MgNz1TU0
	4CRk8YKNOqG9BzBwLJGaboR+Hf0TM258vq2u0eBasQx/1MgyDqXLZ0pfYsekbOagI1G/+5
	ue7zvPTHQvrUPCU8om/8wjmq3L/MDvCCQJ05PNYJWUBbMPqasaOd0CmiuaJRcg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Tue, 01 Dec 2026 12:15:53 +0100
Subject: [PATCH net-next] netfilter: drop redundant 'tristate' in 'config
 IP6_NF_FILTER'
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-ipv6-netfilter-fix-v1-1-bab5551befe5@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAGisDmsC/yWMwQrCMBBEf6XM2YVsWiL6K+JB062uSCxJWgql/
 95VjzPz5q0oklUKzs2KLLMW/SQLfGgQn7f0ENLeMrzzgb1j0nEOlKQO+q6SadCFutBGx8cu8Km
 HHccsVv+kFxhq+FJx/S9lur8k1q8T27YDJNwiz4AAAAA=
X-Change-ID: 20261201-ipv6-netfilter-fix-463c0174619d
To: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
 netdev@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 stable+noautosel@kernel.org, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Drop a stray '<tab>tristate' line. It is parsed successfully because its
type is the same as in the prompt line just above.

Fixes: a9525c7f6219 ("netfilter: xtables: allow xtables-nft only builds")
Cc: stable+noautosel@kernel.org # no need to backport; it fixes nothing
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 net/ipv6/netfilter/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/ipv6/netfilter/Kconfig b/net/ipv6/netfilter/Kconfig
index 81daf82ddc2d..6bfdd23a89db 100644
--- a/net/ipv6/netfilter/Kconfig
+++ b/net/ipv6/netfilter/Kconfig
@@ -198,7 +198,6 @@ config IP6_NF_FILTER
 	tristate "Packet filtering"
 	default m if NETFILTER_ADVANCED=n || IP6_NF_IPTABLES_LEGACY
 	depends on IP6_NF_IPTABLES_LEGACY
-	tristate
 	help
 	  Packet filtering defines a table `filter', which has a series of
 	  rules for simple packet filtering at local input, forwarding and

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-ipv6-netfilter-fix-463c0174619d

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

