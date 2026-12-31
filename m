Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729620;
	b=36xZpzkigDKMDrZkeQrYAU+5/8ItknJY1ZHp53+hxB0mym2pz/t6PrhHB34peZnucZ+R
	 fWJc6xb78724JYEkboVs6/ppX2WwrzZfaR0aGQfR3IEl9FH1b/OcAdOd5ZqzIQguG6nAP
	 ZXoUp7Y/asbhA8mNRuuPcqu3M3/YzTAMrDz5zZem0PqUEvVSylccygY+hP9wQU/Z2cAgF
	 u3zmvmApm8M7uUW+b7arGbQR2QeJKurdW+R6opQoKrxOt8/X3xtwCwn8pUANk4rAaLZWx
	 LGwOKuU9A7bfrdc7aAgDMWgjJA5g3XrM9GpzCLVJlWYsLoqwlT/e+ZSbTMKyxsyRTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pB9WwcxrKBqv9mKjxs+6id3ipQUZVkGSV9H/oQ9k0Yo=;
	b=DGM0D7XEZNVGTYWLu4Oe7cdIpJbRNCpX1zRMtwgMGKDdu/ZcK7tuZcHlZELMxlWr+Rr7
	 uMjilFCQpK76WC/oAh5LLg3vCuyd22ffbxco3vc76IEz3iepqEOAZVTUHVp9tYG9IQMlU
	 gJI8Ut+vEpmE01432HAj+iQ4inLblxbAI3sqRNHLu6isozjefmbGfsz1aA9bW2TSxtaRf
	 vhFjBZpsWQ8HxmL7IDfxuYjUbOLDrhOlj1kTeqEnIYJ8WEtIV+IspGJgWWxhNSJwdYwUf
	 34cSN1vceGyRfSiFz8yHS4AYJa3aGmSvywhTa5441iJaQe6CRc+S2ibg4x7ZyD7r+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJvsi+1i;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E238A606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E238A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJvsi+1i
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso58340475e9.3
        for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729618; x=1799334418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pB9WwcxrKBqv9mKjxs+6id3ipQUZVkGSV9H/oQ9k0Yo=;
        b=nJvsi+1iUmz/pCfSuse93lAlq4n+SlFaN9jQVVqCt+w1go+4i3so6paIdsP9nkvpUx
         ZetuLTu70k5d5CTNx08vC4/CaqLbsTvW//Iu7+rekBwmqzUihf0LM4Ry/gGNghUAgXbp
         O8rkYK990i230DMfATV/nU+OgOwWc6Q7tK3gdUOHu63tWO8pqeWmuSncIGUMdziL4Gjd
         BNl0c5s8AFqp8FykvK+jqeh7XvsNv+E2QasIz+YQ7x0jP8cviy4x+Mic13SEesn5kb3V
         sQleqIM1wSPKKBPL5d/HCBwO9QUxdvJ77smkxuxnrdtU+K5j4XkIlOoxB+a6EFOnlPKL
         89Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729618; x=1799334418;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pB9WwcxrKBqv9mKjxs+6id3ipQUZVkGSV9H/oQ9k0Yo=;
        b=KdCYYWArluTVZmJbPnp4QYzvkuy0Q0QQN9m+hAhHATs+UbhLLFMulEQlSz+rmuZu/d
         1zDii+ZvG2EwZTgKrQnjLQFYstpAJrRg4sKzhshgX+2gaTDc/4IacQCMgmcSvlMd1RiU
         vN5WRskOV3WK9YH/ZColm15CwsO2ByrcuEi9qj1BnA8b+mOoxtv4Y0/oOeznZFyVRApN
         nDIvMPz15aiIbemfnp7avyj+vyGqeBVUYvc+V8hyUQ5RxnuSgF/joEP/JJXbVpC5diGW
         4/9kdqspEfoX4Nnoetgw7O4D7GKUMELvjXrwPyid5bg7tTquB9fNTeTkJbL6d8I16qAd
         OrKA==
X-Forwarded-Encrypted: i=1; AL+hErH5W56aPFeqW7QkJX7ov2yzfpkE1QTqRMm6b0/y0FUo7CZYIv2t3CteHaU9mqwNkfnYw2TsOrIE4E5UWoDxR14=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCVUK71K23o8UaUux6WAuMhNAO3YpZRSbe2cK8y5nFh9aHeso9
	Dp2USWMt9aeeduvlYBiPRDie1Fz+ZJPer5eJxKbp7azZBZmQKL6/k4x/
X-Gm-Gg: AZFdTZcoYugwQOjEwBXPG3pC5CiATetqS98wImVYfcQWbDKuzG9sjU9RzfiHuj25YwF
	/49DuXAbw/Nq2JO26Ucj1RRvcZedKUEfBvT4VDNgRd6m5P7k3vGpniQhJEzsilxFfWXNSgmHdRh
	4yJtkVORTqfuHes+G5BwJ9584FgW6eyAOkUOXz1OECI3fRIx7m5lwsY0/9cv8mvtVvbdddmMt/Z
	OsWEG7U7XbDGuftpgyjZ3HKjDInwJCaN/UIQD2SQrdg41MP0PAD4LTfwHddvdo20mZJ6juup/9O
	j82cFwJ9+W0u0EY7/vVIUKdhJUGaK1Fitx6gxCWS4k2gC4daGzKwMJ3UpjIjtGY/xodpyerziRJ
	eLEJWt/FgjtZ1LFTKcSx0xMjXvtxbUrEi04UwAM0hI0xNx7FuwXvS3M/NLA44ub8QdJariRfKve
	Q4aNVEY0XFHsizUCUzMC+G38PdAP2PnyrD3JzGVkaKNtAuINO+jqy0NU8qYPVzIzknb/M1JgWKc
	4qQSGDVnwX+TVNOUhaBSYKL/Y4lGfTm36RpIvSCmF195Nj72XvhnJ6iGkQ365VfLRfxYWCUo3WQ
	p5PpW/iS+KGfJaSnSYyBRrwhtIaQhMj/+Tri6hMeKQv4KVoI
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr362173115e9.1.1798729618174;
        Thu, 31 Dec 2026 07:06:58 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm60931691f8f.13.2026.12.31.07.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:06:57 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: stable@vger.kernel.org,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_inner: always store the parsed tunnel context
Date: Thu, 31 Dec 2026 18:05:27 +0300
Message-ID: <20261231150641.382225-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nft_inner_save_tun_ctx() skips the store if the cookie matches.  The
cookie is the skb address, which is reused quickly by the allocator.  If
a new packet gets the address of the previous one, the first inner
expression parses the packet but the result is not stored.  The next
inner expression sees NFT_PKTINFO_INNER_FULL and restores the header
offsets of the old packet.

Store the context unconditionally.

Found by Sashiko. Tested in QEMU with the rule

  udp dport 4789 vxlan ip saddr 1.1.1.1 vxlan udp dport 100 counter

and 1000 matching VXLAN packets whose inner IP header is 20 and 60 bytes
long in turn. The rule counted 501 packets before and 1000 with this patch.

Fixes: 7b1d83da254b ("netfilter: nft_inner: incorrect percpu area handling under softirq")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: the rule above, with inner IP headers of 20 and 60 bytes in turn on one CPU; the counter must equal the packets sent.

 net/netfilter/nft_inner.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/netfilter/nft_inner.c b/net/netfilter/nft_inner.c
index 97fb4eea2d66..3af5ddd5ff32 100644
--- a/net/netfilter/nft_inner.c
+++ b/net/netfilter/nft_inner.c
@@ -265,8 +265,7 @@ static void nft_inner_save_tun_ctx(const struct nft_pktinfo *pkt,
 	local_bh_disable();
 	local_lock_nested_bh(&nft_pcpu_tun_ctx.bh_lock);
 	this_cpu_tun_ctx = this_cpu_ptr(&nft_pcpu_tun_ctx.ctx);
-	if (this_cpu_tun_ctx->cookie != tun_ctx->cookie)
-		*this_cpu_tun_ctx = *tun_ctx;
+	*this_cpu_tun_ctx = *tun_ctx;
 	local_unlock_nested_bh(&nft_pcpu_tun_ctx.bh_lock);
 	local_bh_enable();
 }
-- 
2.43.0

