Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470951;
	b=kYgSrRHD1GnTm3QLtVxV9ogfYnCrLCVLuILIFrJbVHOfOSMT1k8npvQ7zScnZnA/01rI
	 OUhICEt+d085cywcd7LVVq4nKKmjLgBhCTYNihuuVUvNUqa8IxiV1zppLzIAlAgCPJUJa
	 w7TFsyqsRipH0VBzIhIa6Ed7LnaBn15+sbsKjr2o+XtVUEO9PsC9Gp4pVvdvaZI+u9qKK
	 HE+OnZ1UuzEjXV3+74qRB7ZJJHyAHH6mXWuygap9MzFBrtUBwjxSRuBuHM/MXm5VMKeV2
	 ut1fovzOaFRQlmS10iq/stk4kPFjBCR/+QbvceGD2o41DoydbVLlz6HscUBiyP6mWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TA5bwtRsQeaRgMppvdAGEr7oQx9/uO8oZp+VBtcfCYM=;
	b=SgGOVy6+C6N7yAcINk7aZzX59sUo6A1mbavsPbxBAt1YU276fPZKVbPoKw0L1u0Tu8lX
	 eY8NTtNnLSEzGu3kPprvgHoXWeNykxeE2PwQIo7PN5VZqeYviD6bNqipkOjP+bc2IjH/x
	 k89lncSfTtpuJe1B9oah6KmTArXHITXgq6Xe4B0yrgcFFeI7Zh5b5emTcBkkt4jpDsM9L
	 3yo6fhebfKObARPtARQQhyqLuRDxdOOjSvQ3M3mWeyp9YO0vAXze93USayHlMOlJK9xea
	 Hjingw2QlF7g7bXcf5mYx6uEqqTVo2shNCBKNMyRQhhFIK0FzkXI2mFohztpmw43XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPtHM8wh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA502606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 15:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA502606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPtHM8wh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so44948805e9.2
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 07:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798470949; x=1799075749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TA5bwtRsQeaRgMppvdAGEr7oQx9/uO8oZp+VBtcfCYM=;
        b=oPtHM8whoQizHzF204CNZdQ9LgzLi6daK1oDi3EKZCaFwjRtc7gJlZuMnKYbADOfhH
         3QI+oTywkYTxh/gLk4sRFU0lD5nGBU5vikKx3+HzmuLDD8/jjaKx7bx6NWxQjwlRuXIo
         WABebGrVK691SsIGKShWwCykmTJ/C4OA9+jUkNT+g8cv1kpZE2ndJITWjPihAHFk06DN
         2asp6/NplsUUPUxWJDlcTEjieRtj73QVIHACIfq1E2gGpa74gBnP1hQwA7xzXGAiRRdc
         ocRxY+UMZ14n/TSMpO4Yx3BKgjM4iIcdTai811yxob+xosv4kdzjdhxeb1K0yQ20twXq
         pXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798470949; x=1799075749;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TA5bwtRsQeaRgMppvdAGEr7oQx9/uO8oZp+VBtcfCYM=;
        b=J7DUfNCZa1tS+gA95s09glaBwzwbXmwe0iSaG1XCZm8iiYKqwDZNwaMR7FLMrQvL+l
         3OvA8lwAENCt4VvBsYSGahsnPmEvNNccDNYCsUvMvOUxhlDJRGeueZ8n3m/HrkwguaLT
         1oaUZUuN2Vkw/MyjlLmHYLtWZQuBhOwRXqFQ2xlLskNBbRGY++iT+X4W4Km8axwzjTRY
         fVO6ujOqQeWDn4C7ulfmCWYphfuhBmCzLnLSII1YoN1N66mRbhVyb1WcQRZ0y1CwaTdW
         hZ+ePYPj4YTNMv88ZSfQ4f15CPPgoSND8Z3RPsFbuHe4/MQP3aG//S9aY8tERixFEXI6
         SuRw==
X-Forwarded-Encrypted: i=1; AL+hErHUlRQyijMqe84Z0aL+R0t3vnWv1iLhE7OMgIICFdP0TxVMdzIfwFoi1a8If0LLR58ArCKKBTt75H3M9bRWlAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uERJwokS23Uaf2L3VTHhIw8PDLm8yWjldiaejXzyNYEttKaJmVX
	AkiQZJKGoAym0FDY6Ffp9U20RQ967MjtoOg6E2khp2k2nx1+o9ejmA7W
X-Gm-Gg: AZFdTZeGL8PwzCzq2lQLBPgK8OfT3bgProDNnHWOVGghgmIelf5Tc2gIkZAG17RR0Xy
	MeSWi5BLDVHnKYFffF9tqVbCeCxYGMgxX0eejrziJ5LzVtov5bO2/eSKaANf7pEhtzERIqwg/BQ
	Efx6rjjK7FgtG5L/6EmUJ4U0n61DWoXsFl4bxqXLpDXYPAtwzaFb+rhiv2rpEEUvXxkMqPM3khP
	SyZl0mC5STDEeJ14ymHUlEbu0AjloAlVQ+7vkvfqrtFjfTdUqnJu66PqH49R60tVr/l7ZJJvFnS
	Fs8UI8D0bQzrwCf6bqsrAcKI/J8JSK7zuRlSwQti0Egq0+WVF8a14okPN/2QS/u7vsVIrV2wxOX
	uWOjSIISvv42c/Jaiv74+mf4Qk2f4tmW/+QKEzIyxu3WdijQnvKMSvR0ube04KXl90cBq2ruvyV
	gXoahafO3xs2+teN2VVfYut+PTJkgQj9PBqdeGQjS8BKV9Kl33k761Lo4ZxzZZsvo6tj66Gknvx
	Wnt1KpPGZXZYRVB00552DtGr4m/k/mQNjXYUWmvDI4v2k5Ycy+IKpNJeAFSR6N2nwL12+ucJYcY
	Z2XJQ0jIHtBgZgHfcDoK/GOEavAayErfVsTALbxBrDKsP8XW
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr331737755e9.19.1798470949202;
        Mon, 28 Dec 2026 07:15:49 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm724642345e9.4.2026.12.28.07.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:15:48 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: xt_CT: clear template helper pointer on rule removal
Date: Mon, 28 Dec 2026 18:07:13 +0300
Message-ID: <20261228151525.310165-1-omermetekaya0@gmail.com>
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

xt_ct_put_helper() drops the helper reference held by the conntrack
template but leaves help->helper in place.  The template can outlive the
rule: an skb sitting in nfqueue still holds a reference on it.

If the helper is unregistered before the packet is reinjected,
nf_conntrack_in() passes the template to __nf_ct_try_assign_helper(),
which then calls refcount_inc_not_zero() on freed memory.

Clear the pointer before dropping the reference, like
nf_ct_destroy_timeout() does for the timeout policy.  The helper is
released via kfree_rcu(), so concurrent readers remain safe.

Fixes: ac46f3f35b6e ("netfilter: nf_conntrack_helper: add refcounting from datapath")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/netfilter/xt_CT.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/netfilter/xt_CT.c b/net/netfilter/xt_CT.c
index 205bc6dd9812..40f3736831e4 100644
--- a/net/netfilter/xt_CT.c
+++ b/net/netfilter/xt_CT.c
@@ -148,6 +148,7 @@ static void xt_ct_put_helper(struct nf_conn_help *help)
 	 * already detached (post-replacement).
 	 */
 	helper = rcu_dereference_raw(help->helper);
+	RCU_INIT_POINTER(help->helper, NULL);
 	if (helper)
 		nf_conntrack_helper_put(helper);
 }
-- 
2.43.0

