Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688816;
	b=BEMxcx5rR6W+edsoFfvzGw9A2p7loYSPRkjc8UwYdwT3P/FVjIuPtBwGKkYOPrxpBxYa
	 wXd6ZmDilaEjfYU5ibjD761zBxiZ5STXyqOuIDHnBWz+P18m7TxE+T6o6KUBQ67mxqIhY
	 mzWVu5/mnurn1zolqK/3Zb5q2rspDVQQEjwmlMIkHMkugpt110/7jTmgNIMUT+icGqoy/
	 D5zsEkSCwxUF5kROZhrXblw4hyOgUsvl8TUR2IQtIlLn+ITdqJvGMAY3w7Sno6FqJH5yS
	 wqblbdNiun6IpHwzOLFmZICer7/TM8eVF0MgpSmpFSDTuMpISbrze9Nxoc4Oh7N0WZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nqDZb7Mz9moR6Rs9V1E94+yZbJzM/SHC0etslSEVslc=;
	b=jzK0DQNNbPgfKv1HYEu5Si8c7rU3HE+PTawr0GJPmhpUMSodq0+nux+ESqTKj9gPoRzs
	 tU8VbQlDnGQ5viUVryxy0Vxo4+obzcabZ0vqZZKpu4g9ixsRCb1afZkN5dzJngCGmog/Y
	 wwIXXdf5fkOSewz9XzZDk1iZC4NwIw6rdL2+4Hkr6fOD0GlU/jCcP6asI8CoQojyuZUaR
	 p26LklUt64a4fOKJ/Ql1OV6C3z7wN2qqrin/XgqYQv5RilBS7JSwtedp89XC7vD0Hgao5
	 L9ZmoLaxBV+x/2QUSjfRePCNLpDxEhjJBYyeC67zxx654wDjIqn6NVF+KLKseKcS6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6TCdgvM;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B53E606A332
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 14:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B53E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6TCdgvM
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2297321f8f.2
        for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688815; x=1798293615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqDZb7Mz9moR6Rs9V1E94+yZbJzM/SHC0etslSEVslc=;
        b=w6TCdgvMB8ljPmGj/D8xwmDM7AcxHLUrbXSlkYbEwOPJhXreX0cm6WrUAwvr0FLXNI
         hW7yc0Zrk3A6L1SOQC1v61GQQBwPd0rH09jT5dgPyZXILg34r+zAssCGw1FjmMuumUhQ
         IInjHw8BPjBE7lgXVUC1P03dYzExTn8nnui+Il7aPVN20VtBZvjCBBJaVlJiCoywDDTc
         1Ndf21WMec69thTiWjjILy3QXIgzqm9JRzNltNf8T5JU72uVcHMDQVk89B5D9SIp3K5F
         Z0gYHGZ/tGKKB8G6/rMQ48ajYr+EGCHc78J2hvHsTE7G5rFjKSlxc3pt2lBRoeEBhZ7k
         IqpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688815; x=1798293615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqDZb7Mz9moR6Rs9V1E94+yZbJzM/SHC0etslSEVslc=;
        b=X1teUJO1r9mSCQvFvkFW4HBABR8E9psfwt5OINyX1n87Gqga5GzRQIMkWlc7TAwc/D
         Ccnx/YIXMBjWk/yFsAe8ozUAwuhRsHnlnP3rnhYtOsqPjHirccFNLvSOXDqxFcARb18W
         JI/cxtmPaMB8xlTfTa2bnPbDOXjoahzlyRZRKiP98i4+bLvVzWSrnfEftdY4KzfyxgCE
         GmD5MDLv9w/IrIhE+VtsrJvt4RAst+A/YO95/LPRiR/+nplm4HpT0EHf1SVqT9IgbIia
         0g+EAFqvhOl2H2yyCtYn4kuDU8hN9j0HJeoP0Q4+7FfsTw9+wy0vsXA2ND1OzcLP5ydn
         +NXA==
X-Forwarded-Encrypted: i=1; AL+hErG9z67V1lqV9AuP1/eH0eUwqyylrDgseJtrsjRlUXR/QlLbs95DF4ISDjmzAnul2OF2pqgDcRfSxd/z4sNzvJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0o2PoZoij5vvbqxFQjRNxySTS9Ox04EDyLm2kZIjxXAtFL1kU
	yTgXMbe4SNVkR0r2nrMvvmqF3s5Pz94xxG6D0S9Kci2R+60PJ4sdBzir
X-Gm-Gg: AZFdTZeJXUhdkbt0XDTLdvd0p9M2n1xhzd3kyik9eiqCvL8QF8cnRT8QURXNeZgfKZC
	YLVJtg0lXfhObxwVXXdR+DRtTRSe4uQf0uqVSMCGkIIoJ9l2lpPvOUVGgJYBqexvh2F5swU0Sjl
	lQpVpBXTVvW+01BOlS2q5+BtYQlRwvsa2w7e+NUhZT1ZtYoGGBPXFGDqmdasJf9I/asqfQdqW2A
	I6zT70E9VYbf4VWL9JOWN7wrmzP7L+hhLhWnJWm4ND1X8+RCOFI3tw1lw6fPZlFYpruBKK/RMNE
	EmBCwCyLIl8Qft8JnChlNDo1UYRIqINM+v0jSSUpvuST5BYegNwP7HwMcmgNWCLc1Ynm2oRTD+W
	xkGNLqdrb4XnyjwfEHF2Ht36mYGaeYdkja4mWc05F3hLWMnPv9TCz1RSVGrh7HAy9Kph56bfxwt
	l2+QDdRqFsKUq0kkDNQmxIqN9NSNnxb2KSwzE3OZi2AwwyWgeiyDQvUyDs541yZ46A09Yi3JMwD
	KAeYSS3DmJ2bP4QOHpRiaKf34Nj9aNGyA58duXnedJb0KxMGbBrhsObp6I0fbCtjdZdPHHvS6or
	CLErDEUWELjQn5NrnyPYg9TEUSj8mld04VViBAHFoyQvcsq/BQkTeWxeYuUYiVjXaBIFc1KB7Rp
	J8E7O++Owfc6htvV8pKHV+w1qKeI4RbRmooo=
X-Received: by 2002:a05:6000:22c9:b0:4ee:c284:bd63 with SMTP id ffacd0b85a97d-4eef68ee502mr2820124f8f.31.1797688813983;
        Sat, 19 Dec 2026 06:00:13 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm655401f8f.44.2026.12.19.06.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:00:13 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH nf] netfilter: xt_LED: restrict to init_net
Date: Sat, 19 Dec 2026 14:00:04 +0000
Message-ID: <20261219140004.142846-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

LED keeps its triggers in module-global state and registers them with
the global LED class, so a rule in another network namespace can reuse
and fire an existing trigger, or create one visible to the host.

Reject LED rules outside init_net, as done for IDLETIMER.

Found by LLM-assisted code review.

Fixes: 268cb38e1802 ("netfilter: x_tables: add LED trigger target")
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 net/netfilter/xt_LED.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/netfilter/xt_LED.c b/net/netfilter/xt_LED.c
index 3cbb8d61d417..aba77387a1d9 100644
--- a/net/netfilter/xt_LED.c
+++ b/net/netfilter/xt_LED.c
@@ -11,6 +11,7 @@
 #include <linux/slab.h>
 #include <linux/leds.h>
 #include <linux/mutex.h>
+#include <net/net_namespace.h>
 
 #include <linux/netfilter/xt_LED.h>
 
@@ -97,6 +98,9 @@ static int led_tg_check(const struct xt_tgchk_param *par)
 	struct xt_led_info_internal *ledinternal;
 	int err;
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	/* Bail out if empty string or not a string at all. */
 	if (ledinfo->id[0] == '\0' ||
 	    !memchr(ledinfo->id, '\0', sizeof(ledinfo->id)))
-- 
2.55.0

