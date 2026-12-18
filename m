Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622990;
	b=1tiSyRoLZGJ2YoejNpr4ii01mILdqrVN0qVftww4GOthrB4ZYfCnp+thjyjvvpuQN0pq
	 Jm5fILEAvj8qggvT2Tb3VCArTGcAXl+bNP5jvSWyeK6lH2yQV+lYrBfkGhJ9Rnfxna4HC
	 G6mcN1wWzPdawEtzRlnGN5mKHpHViY/2BUMvhEHjlnSrbR1/LQXIfgJlPwPpWV4pHyoB8
	 I9o7wb/6uLQwsDmEz/dhHC5f6oXHjr9s1q33zv0Fz8OW3hfnrSuDj2u0FprYQxQNvAwYi
	 s95VYlD7pHQLgffe3VNp/GTmESFNN4TpVu66nq7lJwwneIo6BSLDNHafNrLfI649D7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lSbJnU5fvNgWRKh8phrociGJIUCMGhzUxc6nDmQwFXM=;
	b=2YAvpEr6jKPp87LojaXq65tIoby69xMxofuLXcyy1JmuIv8O/6QHEwZBtVE/R2twbUR6
	 oQLBSfKUXmzVLgqdcd82VOz5Me8YbTPtRSUn4eNhVM566SmYCFd5gzQNEX33vC7L75y1U
	 1b3W/9RqYvmC6qYM7LRquKItjm9WTVc6neqHV/ksjrASwc2IYeD9Zoy4JZUr5CUe2V80n
	 jnFxm8KWVGnQWiIcm1Yr7Ws1YF8q8Y9Eeodxne6BYXviO5kc/Y+ZrpBchuQJAwZjFWF8+
	 m7ZvvkWJIv7bgIbxX2lfK4360WwEBHl+eqstNw47Z6LyV8W89JWQnjLPmsqR8iXPI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGwU1Wwd;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73F1606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 19:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGwU1Wwd
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso54775766b.3
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622988; x=1798227788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSbJnU5fvNgWRKh8phrociGJIUCMGhzUxc6nDmQwFXM=;
        b=zGwU1Wwd3j2yrc+iUTRXkdH0tIAewbNWL124Zd8Fmvyfnww2B9Itx9EKt//IQ75qjP
         argu3ZrLFVFAcn7T/eS/uVlqHmoExY3YY/jeN/knE867iZqJIDt/U1GFPeSN9U7MWdYQ
         +8NWmQ32kqrlIjp5JxS3ueUqAPOuvrRtQHgTMoHZWWNevms5WQJTVZ6Smq7mmVC07zi5
         Ebt1zL6OQxFFrOqNm1MxEJ8zWWsbA0ds0ddamc7K7PYi9dzY2xbq6uTxZEJ8YrZHyKK7
         B5mATCMWieO2ok7Vjg/Vu2X2S60WWIqnLJlzPGEWpnu6LXh1ec1XzAzwpUbUiPVSTnGm
         AxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622988; x=1798227788;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lSbJnU5fvNgWRKh8phrociGJIUCMGhzUxc6nDmQwFXM=;
        b=0gO04Utv7nEbiAheHPghBafGpac37DfY8NGy0J88+6esVauJzj6hbgZsmHzTyVMmja
         mSGjviWGBFADhVr8f+NnvH1EiJM1qWyHwJlAFEmloVObY5t2ZcXZIRBScyJlwUHtpBWL
         EMv7HqyobrndboKdFxKQ+1KPudcNTuIqICJ0F6wLPDrVpJ3VgCgJT7aM9LWw3dMMq8wG
         hZck6wt59IyKZ1iw/p/RBc7XQn1VHhInGUqV2vTDQnGMEoDVq5Tc4X7qO4OQxCYvxqlB
         nSTfGuZQR3gUK/AaxBJkSUqWTIfg0SpRbJVsT/w7QSlIfvxINEiwzayme4XUe8WIku5U
         YaQA==
X-Forwarded-Encrypted: i=1; AL+hErEg5viquYbAJIZ8ks9DLjHQ7xIbZ5xpgbx1aoGYATSoZGmS8AJiEjfyHN6MIQEKzHT/bbVxrknZ4eRlrFnMwOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ86cQWpbOGCu3ZEI2qmGgrQLnipJP9NIKepaTH4s1xsaaoy8G
	WdDzAh8q3+RqgRCIlDT/AmLBGN7lr61YDmlXf3P035k7B9Z9+ROtNCYIx/QS4qeWzQg=
X-Gm-Gg: AZFdTZe7BbylJs19h2cI5chLbKSZnl+dn3PCE46sAvkpBdoIW5b8eFy+VV032yt3Yug
	uDnPLGOIPqq80PtlrTxxEWO3AZve2pjQpG21K9HaBqE//0z4TDPpqaJq+rqshO2o/AfzLHCGq3B
	u3IR7d43lZi/myZZ0DcA3RX+goQNJkLak3F0My8k3WRBJexUBQJ6x1+d5WdCUQx+0YojMNfgTo6
	y3IMYKKuqwiWFYjkTfXOzZlKlCoKUMIC0X5Gyh88IoI4xlbBkgcnWmd4Qd/+hTWRC0Fhb4Lkj5o
	auaQwWgFlzVp26Uihb3vj5KZT+tANVvv3bL8rEpBcDy/qw/QskcbuDQ4YYXwzeCjS+xUl3hJ+KT
	L57wcM7tr2v5SNp9cyRmkXWQoGhVV3rI/+h+uKi8BJ/3nAeI6AghD5PTJ+v5CArEsylqFlegY+5
	kGle2sIngRBofQbTD98wk/4UI19jTOjiBDCzYV1OTkVAPdEIB+XN0Nw9SOUBr6u/KDbTxywgB8p
	WY4kh3MGhrumphGoUSThLJwsWV2cJu1wpano6MHS64S195I6Vp2j5qq0awmwoCtOFH4okB9CZZq
	bxok7/LikZwy5J1AVDl9OL7/Kr2STbcpGttXNafZnKe37YCNpW3rt7FAXA==
X-Received: by 2002:a17:906:c102:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c56a35824e1mr496348466b.17.1797622987729;
        Fri, 18 Dec 2026 11:43:07 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.224])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf1fasm286215166b.52.2026.12.18.11.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:43:07 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf 0/2] netfilter: flowtable: notice route and policy changes with hw offload
Date: Fri, 18 Dec 2026 19:42:43 +0000
Message-ID: <20261218194245.2895380-1-matjss3346@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the offload flag, existing flows ignore a changed route or a new
IPsec policy, and packets that should be encrypted leave in plaintext,
for as long as there is traffic. edd51a233438 ("netfilter: flowtable:
tear down flow entries with stale dst from GC") was meant to fix this,
but direct xmit flows have no dst that the gc could check.

Patch 1 fixes a wrong IPS_OFFLOAD bit that shows up once the gc tears
down more flows. Patch 2 holds the dst.

Tested with IPv4 and IPv6, changing the route or adding IPsec policies
during a UDP flow:

- nf main (7.4-rc5) in UML, with a veth changed to accept the flow block
  but not to offload anything. With the offload flag, 8 of 8 runs kept
  the old path. With the patches 16 of 16 runs, with and without the
  flag, switched to the new one. No lockdep warnings.
- A backport to 6.18 on a Banana Pi BPI-RV2 (Siflower SF21H8898), whose
  out-of-tree driver offloads the flows to hardware. Before, the old path
  was used for all of the 40 seconds that I watched. Now it takes up to
  a second, and after a route change the flow is back in hardware.

Mateusz Trzesiński (2):
  netfilter: flowtable: clear IPS_OFFLOAD only once per flow
  netfilter: flowtable: hold the dst in all direct xmit flows

 net/netfilter/nf_flow_table_core.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

-- 
2.47.3

