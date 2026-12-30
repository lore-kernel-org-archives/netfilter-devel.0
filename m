Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647782;
	b=ZDvgqQhsFlSW+Y/GflDt0V18dBWifLT3KIrWJssZ9TfiOrk+B/CPTY4J1WAIbgxhocQw
	 HFCi42ceouZXwFhzb8j7y1SCbF4b5gkopBtDaQA7p2vueUUdgAnwlfhC0ic6U5JrW242y
	 v8iyxr2JRM3EEoEeuKD7mYc+hZjuK1851QI1pHTINy83X1BB/6YVRLfb4Fck6gA67X5gE
	 flkPyqQXW22+U6KWE/8oRkyC9lRDhEBUpChH/YMBoaw6Svi6uBgn+VRL0VI4+DC5jfXQj
	 qUr76Z/vwtuTHJksHt9HmrSDXZ7ZyJpwyDVggSyhrjg3WVgNw2jeqgH0FSyyMA/DbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sSwGul6/pHMs1cA2CM3OHPoQNnNgnrfgY/EwYng4MPM=;
	b=E5LQ9H+iY3SX2tkuCDkDozLkuv2wa4CNEGLioBgH2nmrLf2xqX0B1HKJ7vD6y79/QeIV
	 0329mDZVb64ch7dNGtSxjtUWLD4MOgkMCl3jQXG6r1Laey8JhQdxOnVzXM5nYs7Suf+oG
	 gGCOsxbx16MkaGEsBWzIEZhk/S8BS90imx+6KbSAgIDGfoLPYiCeQOd1GsC6qfGwdlkKD
	 k9cIv8Xmm8P8r/AxayLFZibAuqHHPn4OrmmP4XsKLybzx8PKfSPNbBm2shG4HeGnT5SqC
	 O+0xSCL8EJyahCTaErHzTSoxsjsOfMA9olvJd4wTGKzwLA2SKXBzupNCKe9M6IEArxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHohIqIv;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BA7606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 16:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHohIqIv
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf40abf0dbso1595115e9.1
        for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647780; x=1799252580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sSwGul6/pHMs1cA2CM3OHPoQNnNgnrfgY/EwYng4MPM=;
        b=nHohIqIv7/ljfEyW/wyUixOIabjMj6dZaO0zgRasHX0wVBUPnV9fAGPcJ9+CWLyclc
         ipxyS5cldBptLnDNHVm/evw/07VVkOK/O79TLi9bIq2MBCdLkKhdt1kJ8ZXNg0RRc2sF
         TCfm7oKyCj2H660Qqr6JYoJbwrDlmQSw8pQvO0VB6jSBUjo/nE9CKAUz1ohSx3ko6bKZ
         tab4hYLe4ThD994tv12QnX4WeOphEszEV51TT2LKSIVWbHue9tZSd2qUzNFA23tBxpkw
         50VxmKWcjt29XbTiKvqTtXowYR4dfXdQQjcIATwZywISm7A1bSqGWoassqAchJ30nOMg
         78uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647780; x=1799252580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSwGul6/pHMs1cA2CM3OHPoQNnNgnrfgY/EwYng4MPM=;
        b=bMtOZNWa6Dn7oYhfu0WZblHqqKC2Yjn/vu1GrMia037ALzU9I4V7DQMjqeQRoBYhEY
         6wjh+QI9ylhNNPxXV78J2H+QWDOUidybdMSynmztVK+yE77rUyKZ2EDoDcAR3YvbU7G0
         92rxo5jQTz4BylDonNU8FifBoTETi2Qtqu2GxzbgtmXf96JQfsJ6DCFoEBvIw205tFu1
         ewBIOzP1Z8Ltxmp2P4OESUjWrtPaRz5DYJsaZw/KrEZPYjD0sR+hED8eCtMhMWK4TI7D
         ERJ3xGtU7SR+wWqXIQZdod7hsYoz72Wu+vnbB69di1Iu4ytfGG0OkWLkHG+mhXOW8MC6
         rpBA==
X-Gm-Message-State: AB4q+uGhCQm4UhxUwaUxb+3j3X3fc4iZ4FqGw1idWUmVHVAXpJI8MU9M
	QtndNZnj+yWGdq+ddM5WSGSL6U8oY/mYTlOHS7vCImIskx/EeHWl721RTfOQSKQg7ZQ=
X-Gm-Gg: AZFdTZf+m1D8Cp7SnNmm7Yv6unhPLOKKEEHhq47QWah0Phch1kpxHo+DNmqyWrNzmng
	DUAuQggyvb3kBdgWppeXI5zMynlsqii5hvOHshgRimwBeFI+k5BOnd7PmCJLbjsCJGMP/CZFRmb
	67AbBcYW0Joy4rckOg+iph4FpMaTVaqkN0vGjnMQEkK0iJ5N9COi8A1FbSY6+6kjp+/2HBvGgyk
	l5R8xzPtfPmGgOeNyV0aNjNMnF/0rbxMj8JgG8vbAQjYTpoqqxrCk7MmwdnRnlUn04x6A3N4gIp
	Ng4qUGlbC/1V/31cHG+Zh8gaRYm+b3MeOKX9fS1fVEUe6ssOLfHXMGq6jbCE9oi7aEWV5cCw6g+
	uM+Dntnbx9cxsSP0frTr+czaoaD3b/EuK/9RyYLHR4FOmvY84gDKCuz3r40ZrlTe7bD/XqC0DjY
	d3RW3X1LpLrC42b+GQZ4rIQkCZwVRy/sIxbPZp3XQVH4svWgDpeaATR1kEJf2fqnQrSKGw75dIY
	kwfUvGrIbGs7RlDaETZv4NIwjrLIswnFO9TCy+6djOc6INoT9uOndcG5LEOKjM25vj+ZYl+0mJE
	qEaUOFUKoVxS0AXK5/gCsUD58SPaGAfi5o2TyV9aXdvvb+T5wrYnmUd3zQJ1T2Ba5ltz3eNMD/9
	S+EfeDt9PPCwizbs8KSDn9D4HyTjIeQleHSj1nZ18kvKW/LYBPHlw6lk=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr309229875e9.1.1798647780321;
        Wed, 30 Dec 2026 08:23:00 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([151.135.219.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm873809375e9.12.2026.12.30.08.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:23:00 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Tamaki Yanagawa <ty@000ty.net>
Cc: netfilter-devel@vger.kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf v2] netfilter: ipset: don't mask the element in place in mtype_test_cidrs()
Date: Wed, 30 Dec 2026 19:22:57 +0300
Message-ID: <20261230162257.494841-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261018052340.29588-1-ty@000ty.net>
References: <20261018052340.29588-1-ty@000ty.net>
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

Tamaki Yanagawa <ty@000ty.net> wrote:
> Work on a local copy of the element that is reinitialised on every scan
> instead.

This is still marked New in patchwork, and nf and nf-next still have the
bug. v2 no longer applies there: the rhashtable conversion
(d9e64be130e1) kept the in-place masking but changed the code around it,
so all four hunks in ip_set_hash_gen.h fail. It still applies to v7.4.

The IPSET_NET_COUNT == 2 types are affected as well.
mtype_data_reset_elem() only restores ip[1], so ip[0] stays masked
across a retry. Your fix covers that too, only the changelog doesn't
mention it.

I rebased v2 without changing the logic and tested it in QEMU with KASAN
and lockdep, on top of ec4bfec84a86. The test sends packets from an
address that is in no element while a prefix length is added and removed
in a loop.
The set has 22 (inet) or 30 (inet6) prefix lengths, to widen the window.
Wrong matches:

                         unpatched        patched
  hash:net               3064 / 372352    0 / 355200
  hash:net,port           495 / 419200    0 / 458240
  hash:net,iface         5648 / 482432    0 / 616704
  hash:ip,port,net        804 / 489088    0 / 418240
  hash:net,net           2960 / 362304    0 / 354688
  hash:net,port,net       642 / 456000    0 / 403072
  hash:net (inet6)       8595 / 469696    0 / 507520
  hash:net,net (inet6)   5672 / 407360    0 / 502272

The ipset.git testsuite passes on both kernels, with no KASAN or lockdep
reports.

Would you like to send a v3 yourself? If not, I can post the rebase with
your authorship and Signed-off-by kept, and the changelog updated for
the two-net types.

I found this independently in an LLM-assisted review, before I saw your
patch. The rebase and the tests were done with an LLM (Claude) as well.

Thanks,
Yiğit Turan
