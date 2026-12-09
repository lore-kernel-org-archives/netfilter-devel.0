Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815539;
	b=do5mRaWgjhpq0qWmeYQrq7fjSOipZwI+3whLN3WVKcq7kBLhqoAlDg/tGWkSlM3j3pRT
	 /CXF0l6JO/Q1X/egDqbmagww83BTeiCJ8UeyBqzZqnd8ekeWpXcnYUr0LJLDaDzX/mRlg
	 K8+ruGifc3LsTL3PDt7HAfgHUr/BCWPOup6yU7h2p904h9WATV+BN3rWVIEHbmiPheXXk
	 0AYCMWSETruSjQuxVVomq8XyvxTfQMnjLsuaj6zEak1gK2rKb5l0nSjPXJbb+3fyVnxZu
	 UfXdbObqpQDuqBms3Vg48LjJUcPUSp1WQJAbLD+ddCYWRCAIyQDj2x5UuINoD6NkPig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
	b=xnIUyDGVOwuBB6ROoK6ecSQnLqVY8jVDKA9ghvNboeCDPxMmCjo+vjEmIo4TViUI7vM7
	 It5Wl1oGawehJFfWJkMz0Ty9CFGKtMIlwlVlLNZJd+D6rxSxi7jp5Twq7agGVEx6WGI4E
	 vQbIm128xB3iXpK9s1FOw1QQc7laKaNCHXRo8EiFTzH/OrzTiXkRABAEqzTo9ot17MP7i
	 Ll88GB5Qn/SNGLZrnxD5peg0bUcWbLVID9E6FOMIzItmv67hVL72nzI8qGr4TpLDXqP7g
	 6lmA4F8/+WCcZMCoLkAPQDHvIlAvCvv9yI7o0XP3yBdrN34PNdQGvAvdR8poBN8lcRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVeuMUBT;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CDC606A32D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 11:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CDC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVeuMUBT
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5671005e9.2
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 03:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815537; x=1797420337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
        b=kVeuMUBTk8fmLKA0Eef+2E+36f8Wfx3gSU0IvnG+7dFO2LANWYRhOfqcL16oCCu5ns
         qGYfaYTR4evOOqum4lyMgn7ENszYEwi7+TSKxa3TldineCzkjhwhUcAbJGNiZca9UJF8
         OJTvd7poEfBstdhfWrV9ctE1OgplYKMDUkQPANmvAYeWiZCMvAVkGSuIzJOm7ft78S8O
         JNDPp/KwF7cgVat/jUDsacUXHX4b2m/iTos3de7U2Yalvb1VDvQ/5aAHvH0dsGmGO6wC
         qGyXDdlIClgop3MA33p/kef+5CbV2p6SeM8993F0ADtVPfJlf4M+p8duZ6s1B9vv2Lul
         V8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815537; x=1797420337;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
        b=kXsUOvO50fvTUs2uN+q6KgH3zQMIdx6BWCnwWCkVMW6By2yOPNPnBcVpmtqzHLjjTu
         i64jQjwfJGbzWtnCd1kILIGlJ68LOK+mHqMxWb6rBV1FtLXWr7su9R8cZgIP7TjxmO1F
         Tf7TVIS+4GrF6do3AjbBtw40qDyA+y4BNS83a/ZfPIhgfxa0KL5XHwPaEgHAM5UCCGrN
         ABkaxsarad8diQlhddIinXhUhR2L7Oepu5Jr1YmahsLPBAbEgtqsLMlkMAbmzbOysu+m
         OfcufR/QGdgnfcMTO9j5nzP31jU2d0ZD+QbLlb8SsK08RMg0oMh6nwR7e9NTA8rYjaUH
         pbDw==
X-Forwarded-Encrypted: i=1; AL+hErEfT0c/Y+WqKfZBQcZKv0YHiBS+JG7fNMZSDGTSsnNqe2jWLhoCXeXTmWdXzv/jjMaHCXAm7iOwBiovazW9S7M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k6sXycmbrmzrlWm0DJ2p8vRIWzYR0+viC+hi6nnta6Hg3+0PB
	UXmZr87wg25D0v1hmqk/Jc7EgfplFlQrdLQFiuju72Djd3zPDj0277Xb
X-Gm-Gg: AZFdTZdJmsxh0Yba2ciPERHI0wzAJV3v/N+4IB7oBkBmNc8KYrlAEjLvaCt9fz5UZrM
	zuT1NFy85+XOzXNbteQ/BCIkwuk7oFfdEZojQgkG/v7kLdptDDO9Wh6JkWeHtXCUY/i/+TKsOXy
	yNPoa4UOJpJxzVK4x52H19avvEMWDAb1SH3bZsZgKQh5zNs7WUzlvdS62XeMl+c/h+za/dJq9ff
	rQ5i0PLeiqRGjHd9OvIAmE3sE1cam/Kuz198dddJ0/9Hj5Fk/HPezXX/SFeHc86spWItzcb/ayl
	rYpq3XG5xypJsEglGU4u8/0wnWfmu9gYJOXtaFXneEnzu6DqfGTVCBXIcooLT59uD0RsoMUGCLI
	Okmf/EEZwyBzOksa2wzl2vlto0lJw0HPJMR0as0B8/lEnfeu+iy1LrnfDAsSLIn3RFgNcvXcrJM
	cSwTHVmeq75PxbWy20kciQEK4Oer8YU30KXxPeWAA6rH4L8fggJkzgo9iwaDMQ5xY5MnyWB3MgQ
	VhgoENX+Xn8t9pEFh54cZpdXrp2Sdx7xp6ZESj2Gnv+NTZkTpERlETaDWLSD+o2RGl+ML21TKAp
	rYIvdplRxoBnbYOojrq0+94cVaLRDkcQf1uiDrkWXTckWGHgn2MzbhO92wWeP95G
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr46137895e9.22.1796815536984;
        Wed, 09 Dec 2026 03:25:36 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm5448295f8f.21.2026.12.09.03.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:25:36 -0800 (PST)
Date: Wed, 9 Dec 2026 11:25:35 +0000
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
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261209112535.1abd1229@pumpkin>
In-Reply-To: <20261208222408.67218-3-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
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

On Tue,  8 Dec 2026 14:23:33 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer, and a record
> that doesn't fit makes seq_read_iter() free it and try again with twice
> the size.  sysfs_kf_seq_show() needs PAGE_SIZE for ->show(), and with a
> smaller buffer it forces that overflow until the buffer has grown to
> PAGE_SIZE.
> 
> Let the opener set the size of the first buffer and have sysfs ask for
> PAGE_SIZE, so that the default can shrink without every sysfs read on
> 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> seq_preallocate(), the buffer is still allocated by the first read or
> seek, so sysfs files that are opened only for writing, or never read,
> don't pay for it.
> 
> Since the first allocation now uses m->size when it is set, clear it when
> growing the buffer fails.  Otherwise the next read would retry the size
> that just failed, even for a record that fits the default buffer, and
> fail again where it used to start over at PAGE_SIZE.

If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
code can go away for readers.
That would let a whole lot of 'slightly dubious' duplicated code
be deleted.

Once the buffer is allocated (by open for pre-alloc, or the first read
otherwise) it isn't freed until close - so it doesn't really make much
difference to the amount of kernel memory a user process can keep allocated.

David

> 
> No functional change intended.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c            | 32 ++++++++++++++++++++------------
>  fs/sysfs/file.c          | 10 ++++++++++
>  include/linux/seq_file.h | 15 +++++++++++++++
>  3 files changed, 45 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index a4644cdda7e646..f4acbb8f9f2d35 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -39,6 +39,14 @@ static void *seq_buf_alloc(unsigned long size)
>  	return kvmalloc(size, GFP_KERNEL_ACCOUNT);
>  }
>  
> +static char *seq_alloc_first_buf(struct seq_file *m)
> +{
> +	if (!m->size)
> +		m->size = PAGE_SIZE;
> +	m->buf = seq_buf_alloc(m->size);
> +	return m->buf;
> +}
> +
>  /**
>   *	seq_open -	initialize sequential file
>   *	@file: file we initialize
> @@ -99,11 +107,8 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	if (!offset)
>  		return 0;
>  
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			return -ENOMEM;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		return -ENOMEM;
>  	p = m->op->start(m, &m->index);
>  	while (p) {
>  		error = PTR_ERR(p);
> @@ -137,7 +142,11 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	kvfree(m->buf);
>  	m->count = 0;
>  	m->buf = seq_buf_alloc(m->size <<= 1);
> -	return !m->buf ? -ENOMEM : -EAGAIN;
> +	if (!m->buf) {
> +		m->size = 0;
> +		return -ENOMEM;
> +	}
> +	return -EAGAIN;
>  }
>  
>  /**
> @@ -207,11 +216,8 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  	}
>  
>  	/* grab buffer if we didn't have one */
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			goto Enomem;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		goto Enomem;
>  	// something left in the buffer - copy it out first
>  	if (m->count) {
>  		n = copy_to_iter(m->buf + m->from, m->count, iter);
> @@ -244,8 +250,10 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  		kvfree(m->buf);
>  		m->count = 0;
>  		m->buf = seq_buf_alloc(m->size <<= 1);
> -		if (!m->buf)
> +		if (!m->buf) {
> +			m->size = 0;
>  			goto Enomem;
> +		}
>  		p = m->op->start(m, &m->index);
>  	}
>  	// EOF or an error
> diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
> index 02b98c109bbd1b..52be3f93e02b40 100644
> --- a/fs/sysfs/file.c
> +++ b/fs/sysfs/file.c
> @@ -79,6 +79,12 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
>  	return 0;
>  }
>  
> +static int sysfs_kf_seq_open(struct kernfs_open_file *of)
> +{
> +	seq_set_initial_size(of->seq_file, PAGE_SIZE);
> +	return 0;
> +}
> +
>  static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
>  				 size_t count, loff_t pos)
>  {
> @@ -224,6 +230,7 @@ static const struct kernfs_ops sysfs_file_kfops_empty = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  };
>  
> @@ -232,6 +239,7 @@ static const struct kernfs_ops sysfs_file_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  };
> @@ -253,6 +261,7 @@ static const struct kernfs_ops sysfs_prealloc_kfops_rw = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.no_splice	= true,
>  };
> @@ -263,6 +272,7 @@ static const struct kernfs_ops sysfs_no_splice_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  	.no_splice	= true,
> diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
> index 834daff48b7da9..a74415e75214af 100644
> --- a/include/linux/seq_file.h
> +++ b/include/linux/seq_file.h
> @@ -90,6 +90,21 @@ static inline void seq_commit(struct seq_file *m, int num)
>  	}
>  }
>  
> +/**
> + * seq_set_initial_size - set the size of the first buffer
> + * @m: the seq_file handle
> + * @size: buffer size in bytes
> + *
> + * For ->show() methods that want at least @size bytes of buffer from the
> + * start.  Call it from ->open().  The buffer is still allocated by the
> + * first read or seek.  No effect once the buffer has been allocated.
> + */
> +static inline void seq_set_initial_size(struct seq_file *m, size_t size)
> +{
> +	if (!m->buf)
> +		m->size = size;
> +}
> +
>  /**
>   * seq_setwidth - set padding width
>   * @m: the seq_file handle

