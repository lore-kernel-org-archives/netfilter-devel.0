Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894296;
	b=EkUwhubZgHdQXQlOw1XCq7XpOoroytocP6MGm6o6Hrk2PxHSGgWBiq0UE22yxj/8nZIh
	 TCggqMJgXhuHTZ8Z1fGnQ5d36hiJPJOhQeuD5AvdzfPIXnvJjZFSbVeasNSdOOck84Ckz
	 v8hybLrlt6zXwp6Horsov7Z2/xZ1V669iGMYw4lYkqy2CFESn+0twEMOtsjjX8lHxZfyT
	 4nF0BFqpGZrmKoDpQyJjivVfeOlLHSQgAZl47c/oQnJWAtJ5K12ir9eKsP8Ggtr3dEdYS
	 Gnf+VUbZ0DBDPips694U+6mAk5zsJ6jHZaeaFdMlCh6DymvMydF5u/5It2QPMI+UKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
	b=OUciohIvMqzObx70Wyt8/EuocLOz/7e9uKN79oWfi/cYXWk8Z9ozzI4FMu3p2l10GuUz
	 g8dg5PdlgFDk+hOGFVNk0t5HKwn9vcAlDnzC8KERuszNaQujePLTPKaW2otejR9kSUTDU
	 kzIQ9OGxXkQl268rplR9tpKvdGlY/6DlZ3k4f7TYz93p5ERtYZ4SskTiQMe2BLJJFlg5M
	 YYTxt7AgIQ02JYJU6rtmztS7nWvZiSq9hfzU2zieTGHjq96zc5f6l6kROYjcQjIUWe1bj
	 5ZrdD1Y3S1VQcASvpUHfUmV928TtJuKYieVeNl/aOKc/02ayhxdWKQ2zqPL3ZQlof1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB23C606A325
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB23C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc20334795so2828735e9.3
        for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894294; x=1797499094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=N3Q61XY4bvZRFM2ZI4n+ywa0CPbu5UuJ7KXdQvGacP9od/qu4hUXRbMkuSDtWBDyNX
         YS8W2WfFoysnG0NGcF1metOsbbuvuv8SqxBgMABzqqSWpcLvqJn36xZR9p37plSv1t9f
         qnMxrlrlgoEyIXb9VzQ7PUT93trfgnpDie1ADYdXdOwVsoWySgndHGQzye3nr1OfJmKI
         l9dwXehxUtgEG2oR4gc1/Zj3Ug6L0Uz+HAprxHN+kRCql0nX+Ec9DYU6RnCNHpPRiix9
         jsYDDAksvVmUxooz/iRxdQdG/MotLcGVuj19vAh/GhQJvTgyZktVt/wGR0UPYES+pQA3
         UI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894294; x=1797499094;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=B3TEQbpB0OG7d79JTm3PG6Yn9TFrZAoG/BAu3anANHt8x92jMamrv+/jL1dBU8Sldi
         kU7lt3U5pWnoJ/SKcT3RFv0DTzbZXpJ9dAl+Mm90xIU5vq1UZYoy1J26ASlrgeLHPyN/
         cODwFE+++IJTo3VubgC0oUgWI5qNOACS3VNF1ti5Ov9PWmmDvaKPZavr1XLN80G9Hnwm
         VrdNjaTF0uTXFZna5kFyaGvCBYtsiPXV3R9ygKsj3GNDhdQFHty5nICAaqpXdZJybEaJ
         qbyuLPHem8hkohLOC0xaiDkvLK7RJ6Lz4lZUKaen8jcgW89rFXX6RK0fg5gSkS6L6a1q
         gtIA==
X-Forwarded-Encrypted: i=1; AL+hErF9oZnO1A/ajFErgLhX3IwRFAYsnLMaJDK4H2Nkcheh7a+CVfWG1mFX/frWJzcUIOdCaIVx1r8kY+6eUQV3ww8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yVrDiW2xjmYMJNDPDgdjh00+CZ5Qm3YG6mGhlGV2g8rXZbxSy
	cCbWsyFTBjjS91MZu+Ry3xKTc4XRASbSxoKHjL7XCWoZkgrMpC0vaPvA
X-Gm-Gg: AZFdTZcwVLUNmrqt9NuwHJH8JnGv2G1qdCeIKcQcfHNx//hIymcmH+mFCFNB+jXjPXc
	C+hFmgRMqH1a7ZEiGsNWXVDNIyqMZcV2z9r8QvaU0rsektqaAImrnijS6aFx+ORFWfyjVMZGrIY
	+DN19KinykJA5ol1/C2aKIsUiFn+/3FuyH40PINZb+KfpEqgGcaFuPKZCz7o3Rj5OsvFVTzJvdO
	qv2sacRdnjDwgYU9CPUIvEvSG6Y9cIKzVOr2YnZg8sCJk1p5Ksv3Oh9yh3v2smFT6b8lhexKacr
	Ttsd7VoqrAVx+uTncBohvOHjQsA7Hq0qZK48LTLGiIq1gvvWQUI54VKHsa9KB7CpLw0mCb30fqr
	23q3v+gXz85RrPavlD7CdvzuIiGhcfh5gx8mQGZny2L0bOLcGA/twQkh3Nf56RuCovMihJnMkmx
	zxtMm+ZnKVA4K4XrJmo9i5x7TSq8Z3d4UWgQoQEvW8HwzDHzUY0Mhl7wG3C5MmdWvlq9BNbhM6C
	ao0zPZrBejTM+tKpJaIHCeKoXtuw3XJpgD1IN+3eZ9eBuTMHJo0Vbwa1+dU+0SPkjk9CunY80vG
	NTg3/BNW8IgWnUwZZXzg297XqbM9iQFaqEPEISgI9unExwt3TEFRD6BOlkd2cq41UA==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc0ed2ed9bmr108066385e9.21.1796894294165;
        Thu, 10 Dec 2026 01:18:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm19173215e9.3.2026.12.10.01.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:18:13 -0800 (PST)
Date: Thu, 10 Dec 2026 09:18:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210091812.3323044b@pumpkin>
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 14:23:34 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.

The sysfs code may well zero it as well.

>  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.

I don't think you can change that copy of PAGE_SIZE unless you also change
all of the other places that PAGE_SIZE is used in association with the
sysfs_code.
ISTR that sysfs_emit() relies on the same allocated buffer.
So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
can be changed.

Even after changing all the snprintf() to sysfs_emit() there are a small
number of files in drivers that need extra changes.

David

> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index f4acbb8f9f2d35..d3fd283fc43043 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -18,6 +18,7 @@
>  #include <linux/cred.h>
>  #include <linux/mm.h>
>  #include <linux/printk.h>
> +#include <linux/sizes.h>
>  #include <linux/string_helpers.h>
>  #include <linux/uio.h>
>  
> @@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
>  static char *seq_alloc_first_buf(struct seq_file *m)
>  {
>  	if (!m->size)
> -		m->size = PAGE_SIZE;
> +		m->size = SZ_4K;
>  	m->buf = seq_buf_alloc(m->size);
>  	return m->buf;
>  }

