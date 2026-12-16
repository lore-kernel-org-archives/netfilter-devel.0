Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388415;
	b=BN5/jvWLnSM0hxYMDqJvjbh+ELzlTKYRxEHwwzVP1WoRcvVLRFzHV/p++3uQ76uUM/9x
	 w6AykFEwQSntNNBqzdc5x6hIkSil66ldd0g+SwYpD/NLqXZQ7SXpflmahy/HMMnQ6lIWD
	 zcpW3omCQ6S75JuMsKaW9z4tDPSD8QKFZiB7fJySOP0dOt8i0E7pH2nFvJvtbEOrVjexl
	 WeHy2cLn5wBsGCOmNrTbV94IVDEbn8rciXNV+a+nfCaTt6SMSRPoxdrT85neDFWb5TGfq
	 A5vEDNS7QrDoFGyGgsPYiNHEAdAJQcYB7QfRlKeaYpU+IKn28v7/mc6H8RrADt9orsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wCPjlOBF4mOgW8dJfNNMHJEBo4pDN+oInyx2iThCnUU=;
	b=hVc3fi+uALsT9ruGCv6OTm3oLTiEEjHZEhMFc8LV56p91t8h7KFzHNjo9+CZxJEJsQej
	 Zk+wqoC9Ho98tIOO+iNpqQ7Wv88SPRTsFlm/pyxCCyF3ybR6V5f7/oi4/lHSygCEgaOCQ
	 ft5uPYYx60aeSUY0ss8D8aSy2PP8g9PPRcNe+b3gO7Z6UD059D5OSel5jY1lmArj1zl0g
	 lF6PlP1w978vZkr0SkxdvaWYXwz67yIIxA1fK6VSFMGPAf8Dfxy/ggfqbjoZjUV/JCogt
	 5QhMSudTecs5AhyUcOSSUhKE0evJGRXTBWbyDqdU8VQPrFI4IAKT5nIf/re9dIo7buA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fckNVd9m;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441D4606A33C
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441D4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fckNVd9m
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c567aacc198so8616466b.3
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388411; x=1797993211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wCPjlOBF4mOgW8dJfNNMHJEBo4pDN+oInyx2iThCnUU=;
        b=fckNVd9mMrHl42mVj2Ty4ly2dFVWDN4GLd5e6Ire1bNkBoFNKY+iNZND0H3kO5/ZZ5
         lfFeLxCVw98aj3SvfFfLgxvmGnHVtIW7BO4A5KhRtpVOh0qWGAuF0rUxF6RyMZbISNdk
         quLR1jAKCozNAGfu7xkgLOrKY9q1dyb3BSE80lT1++ayDQjbDDMP0B0FYXhLI1DL/295
         /M064MLjUnd3U5zvYltPT5vW49F8ZhA49Ixc8VfYBOscwoUHApIf84M7XYwSX7wSzGyn
         tv7xa19gT16PinQqcITgyUdfixM3Q8df3+09itR1CLCUW5N+u7tydGs5Cc365kfG1GWu
         qdJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388411; x=1797993211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wCPjlOBF4mOgW8dJfNNMHJEBo4pDN+oInyx2iThCnUU=;
        b=I0L37h8gwayE5CUWpWqe8aJpxBsiyjEbuSexF18Jr/W0Tekzx2OCMPg7iohMIg+uNX
         mKa3RfB6kNtfZ4lrKWyP3FkR4tKxL3gx+JQl7gNUNuyvyg8rwxjJhv043M8TXKqVjHDF
         P5frTHDU6OB0M95T722kOxqTMmi08oIi/xQ7m07U83JfU9ntOBicqynDip/GMunsUgl9
         pk7kzuiKescvC+NFjgLe7cDco2VOcTgjjv08jzlKSrAmDYXJt7ZmhOL10ghFnvLqMO7G
         KiQynuZXhgCwE3J824dCBlCyfF2u2lld35UOOap1bkKQExoCUZdsR+g3LLTXMS7ZgFqF
         mhHw==
X-Gm-Message-State: AB4q+uGGuaVHL4wbNpeRUB734DU+oatEjNC2fjuyG9eDrkRkQn5JZ5Qd
	qSYVM81CRJK6A6GsjMCkpLMpWCmTbbdpG7SOYMA4fMfemkU8o+J0CAZPh8I6UIObql8=
X-Gm-Gg: AZFdTZdLz1PMqaAoI3qQrkTBgRxmYX6/+ODHVVFUwu+XdPvDgm5mx2dmHllgtPhlzrx
	27hkhDLLt0svgMiMTVp4kzOhyGerrHWECDFnY/ZC+w3WQ/JXOTRJuRk0cmhrr8EAHP6Ac2oIJ6p
	/yfStQuhcU6It6bBqvJNMmWWabNctn1M88XIGu5hvwrWun0h4zeo2GiRnIpM7FEIRpUWaqrKZc2
	WAbpeN5eXkn4kpEFqUtYaPEoH4jIz2mFpJrML977F2WPZggPpP5AxaH38Ry9yG+KaAilwzd335H
	JoBKb89wduFbB40Sy+DOUPBDypcIWrYJD2JbZ9j/W3fcPsYfSHh/DZD4vbD/xGWByaiq4+5IPJk
	hUXAfLs+MoXhqvWgV+Ii+Cd9aw9eH6J2DDZviEdFcbLAnChsveOi98yPHkOx71e9P+ms1sHUkUB
	86tpZH5Ekx6DDP4rnGfF3beL6W5syzRZghNKetw4WlL53aApe7BfCrKBdwau41Wkmys2V+IJOjj
	n1iLA81CdB532Ykdk7MMjNE2ihnJP/6eFm6Ni6jH/lFQIPN4pMcaGnjJalTUcPDiRtLyuRO4yNb
	/6Mok6KEO3RjmAV95HuB2kG05JLwrX0sRR2VZtdDE/ht2YH6l4Pr2r8j7pilERn8OubKkro+g5B
	Yi9UqRLDYEarYEQTg+b7fS7lgapJvJRpv32KWkiFdH0idohiyQ/12Ufe/a+8t6w==
X-Received: by 2002:a17:907:3f1a:b0:c55:71c3:b7a0 with SMTP id a640c23a62f3a-c566e24b59cmr112503766b.6.1797388411619;
        Tue, 15 Dec 2026 18:33:31 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm34429466b.38.2026.12.15.18.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:33:31 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 5/6] mnl: allocate ack/echo receive buffer lazily on demand
Date: Wed, 16 Dec 2026 05:32:23 +0300
Message-ID: <20261216023224.49556-6-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216023224.49556-1-GermanAizek@yandex.ru>
References: <20261216023224.49556-1-GermanAizek@yandex.ru>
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

mnl_batch_talk() unconditionally placed char rcv_buf[NFT_MNL_ACK_MAXSIZE]
(~72 KiB) on the stack, even on the common success path without --echo
where poll() returns 0 and the buffer is never read or written.

Allocate rcv_buf with xmalloc(NFT_MNL_ACK_MAXSIZE) only when poll()
indicates pending netlink replies to digest, and free it before returning.

Measured on OpenWrt 24.10.5 (mipsel_24kc, musl):
- nft add+delete table peak RSS: 1792 -> 1664 KiB (-128 KiB)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 src/mnl.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/src/mnl.c b/src/mnl.c
index a6d8d3d3..02f0ebdb 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -403,7 +403,7 @@ int mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list,
 	struct mnl_socket *nl = ctx->nft->nf_sock;
 	int ret, fd = mnl_socket_get_fd(nl), portid = mnl_socket_get_portid(nl);
 	uint32_t iov_len = nftnl_batch_iovec_len(ctx->batch);
-	char rcv_buf[NFT_MNL_ACK_MAXSIZE];
+	char *rcv_buf = NULL;
 	const struct sockaddr_nl snl = {
 		.nl_family = AF_NETLINK
 	};
@@ -441,18 +441,24 @@ int mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list,
 	/* receive and digest all the acknowledgments from the kernel. */
 	while (true) {
 		ret = poll(&pfd, 1, 0);
-		if (ret == -1)
+		if (ret == -1) {
+			free(rcv_buf);
 			return -1;
+		}
 
 		if (ret == 0)
 			break;
 
-		ret = mnl_socket_recvfrom(nl, rcv_buf, sizeof(rcv_buf));
+		if (!rcv_buf)
+			rcv_buf = xmalloc(NFT_MNL_ACK_MAXSIZE);
+
+		ret = mnl_socket_recvfrom(nl, rcv_buf, NFT_MNL_ACK_MAXSIZE);
 		if (ret == -1) {
 			/* Too many errors, not all errors are displayed. */
 			if (errno == ENOBUFS)
 				continue;
 
+			free(rcv_buf);
 			return -1;
 		}
 
@@ -461,6 +467,7 @@ int mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list,
 				  netlink_echo_callback, &cb_data,
 				  cb_ctl_array, MNL_ARRAY_SIZE(cb_ctl_array));
 	}
+	free(rcv_buf);
 	return 0;
 }
 
-- 
2.55.0

