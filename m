Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768657;
	b=t4it7dYbjmMwfIL0Abm3DddsZQc8+oLa9Wpco/jbP4EzLQhz6s7jVvW190oLTG/vYff1
	 maGbiCQqD+aP4mTPlAWs8lVeV7ojLrQmmUZWavziimOuuZNlXfg5tEWQhzlL9NjBUTavB
	 GevKMwmin+Hy9P/+Nexm2plJeOvDeRHq/613raYyjppnjmHekMSQw95pycNlcj0J1vXHg
	 AntlyJJT4T3zEFPQneFer645S2QMaFIjRAH/GwKA+yU65TVuyKO0VKTIBwKVugsPmkjl5
	 zfA/0v2G8Cjup4ZewyjVOoz804PT76+V9KZxnwiqSVXY9602wMTev3SdTsWLXS1ciog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u3UYr5ahEARqO2LEQFn0RkcP2qDjImPNw4UqfJpaLEc=;
	b=i5OM1vR4Z0MfCHOxlXLA4W14H8Rz4u8228dU6JTkx2EGFBzMKcgTDNXQOW2c6YShNdes
	 4soCX2JkBHVArYltXvfbOYU4GNHk1HQQnx5S4k2nqjMkqKLgps0XxvXdfPAn2sUh2CPP9
	 TtQqRAyWCEQ398h1WDLhBkxVV5rOwYG8Vxzz0+60u5esGuSHm/h6uUIJhjzElRy3g9Kv8
	 TjmC79xbEmpm5S4adTlmbmFDwY+KFIhd87H+vFHRyqGmjf/cpYY4pYVVtdQrW7GXjg6p1
	 U13DHLNm904C5bfgPlZdiVhHDNkG534jhpQqeSmTcLmMujmvslWf/dCMzGHoUpQ9zjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsyXiFT1;
	arc=none smtp.remote-ip=95.215.58.5
Received: from mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97277606A68C
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 22:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97277606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsyXiFT1
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5L7Tpjw81GakFLUog/haqtD0+mYUloz5FpC4iFqWODo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768654; v=1; x=1797373454;
 b=fsyXiFT1qRIXfHxQDlB5jnrdPXmglbctgWJOy0lJkFvYgfYw+epGi5pwj8AVkFLYT1RILkDY
 ZdvL+xaJoITGZYzqF6gfAGktE25yddRc9A/Fxyq9FQIY8c8epVllOkyxOBD1G7dlnYHcfFApBjW
 RBJgACy7iSVYOBHiqIaGjb5c=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 012fb0d8c5435cb8;
	Tue, 08 Dec 2026 22:24:14 +0000
X-Mizu-Trace-ID: 012fb0d8c5435cb8
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 1/3] netfilter: xt_hashlimit: don't fail reads of large hash buckets
Date: Tue,  8 Dec 2026 14:23:32 -0800
Message-ID: <20261208222408.67218-2-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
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

dl_seq_show() and its v1/v2 variants print one hash bucket per record
and return -1 once the seq_file buffer is full.  seq_read_iter() treats
a negative return as an error, not as a request for a bigger buffer, so
reading /proc/net/ip{,6}t_hashlimit/<name> fails with EPERM as soon as
one bucket prints more than the first buffer, 4K with 4K pages.  With
--hashlimit-htable-size 1 and a larger --hashlimit-htable-max, that
takes about 60 IPv4 entries.

Return 0 instead.  seq_file then sees the overflow and retries the
bucket with a larger buffer.

Fixes: 683a04cebc63 ("netfilter: xt_hashlimit does a wrong SEQ_SKIP")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 net/netfilter/xt_hashlimit.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/xt_hashlimit.c b/net/netfilter/xt_hashlimit.c
index f4b443ed42ba83..d23be405ad8956 100644
--- a/net/netfilter/xt_hashlimit.c
+++ b/net/netfilter/xt_hashlimit.c
@@ -1194,7 +1194,7 @@ static int dl_seq_show_v2(struct seq_file *s, void *v)
 	if (!hlist_empty(&htable->hash[*bucket])) {
 		hlist_for_each_entry(ent, &htable->hash[*bucket], node)
 			if (dl_seq_real_show_v2(ent, htable->family, s))
-				return -1;
+				return 0;
 	}
 	return 0;
 }
@@ -1208,7 +1208,7 @@ static int dl_seq_show_v1(struct seq_file *s, void *v)
 	if (!hlist_empty(&htable->hash[*bucket])) {
 		hlist_for_each_entry(ent, &htable->hash[*bucket], node)
 			if (dl_seq_real_show_v1(ent, htable->family, s))
-				return -1;
+				return 0;
 	}
 	return 0;
 }
@@ -1222,7 +1222,7 @@ static int dl_seq_show(struct seq_file *s, void *v)
 	if (!hlist_empty(&htable->hash[*bucket])) {
 		hlist_for_each_entry(ent, &htable->hash[*bucket], node)
 			if (dl_seq_real_show(ent, htable->family, s))
-				return -1;
+				return 0;
 	}
 	return 0;
 }
-- 
2.53.1-Meta

