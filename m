Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863178;
	b=pABKXnKfVMgsXpgh62FcbS6/+1wyxXzcFPdZsUVQg6LQ6HNjRmmEBcDSx7Xq6KoLOBop
	 jHB3TUqMuCwFzV2cXk9XAYZag+tzwF2ouGCYsvaj+1ioImgGjkR0CTVj4a5k5DyBv1Sn4
	 5v2KQOGSaLT+HNfp8ninPjRIll9Kd7W5Fsm2sU0rLCjmfLjN3+lF3Y2M6BxsLzs7BDvxQ
	 KUesCP06wQHQmyye9O/01XCevoUnCzSN5nxjYLcNjLbInAqBp6B5h+2kbTvbcitc/+Qv0
	 6iYP+57t9o5N2fmEFU2y2I3+Hor04vYl4y77mK2FBLlKL5tUudmAa6fqp9cxsT+J8AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=c8jrNLNu2HyeBYCx109+rVGIbhDdSc1SDBBlkke5FLo=;
	b=qmDWkf66X3/RaUCwQq4obu2P2wfKFi68x8M3VIcgvX5qzAKx/k+w+XjAc2TWM0oQzDA2
	 z6Cqs0396lit45wivJK4sO9Ox9t4nugHnTPMtDwffDZHB6gHuyVYiiln24xOQO6h63yrw
	 1Bff6wXW+/zscDAG5RuskDx7vesJswYNpr9YmTVflVogq1b7TIEo9Yne5CdIv2nU5tUzT
	 6PDCdSnpfX+jnqfuSUMpAKwE4ejug8vL/J6BmlQ/RyFqgGX0ZNMlJibrayE8pDe0M6kcf
	 3CWba4XDlKyJmNMcjJuciqGUBajaydBI/mYo/yLJDObamePPXDS8BqCtIiqbzL2Hp1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=OQ1aReGI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC74606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 00:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=OQ1aReGI
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b090e41eso868810a34.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 16:39:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796863176; cv=none;
        d=google.com; s=arc-20260327;
        b=I+InF4qkBK5Mf9G2wOjZb66YZOZ2lPUxKC/3JteI3kR/IB8lKcd4HFGyeIU6FxYfYq
         HnYOKtZVadwl0C3B5nU1vT+9HWLRjcO1vy1CcqYEMwDJtoezVDk97mevkRFoaNtE17s0
         VUm9rtindO1UcnZOaP3mIpYPORcKMPFBPrM6Xl9D/txY6nOZflg3GasnhaDoMI6ViMDr
         q82gKhBmmsT0Fr4YGxV3W7Z7EAGTt2HkTVumicuhTPPZ5xVajhPJ9BRHdhDiR9m/YiZP
         GcKw8BhpVUo7QVq+yP6TzxIeMy0/ME9Nk5p++lN5W4KQW3s8HH2VqpWpKmhvaW2GA85n
         492Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=c8jrNLNu2HyeBYCx109+rVGIbhDdSc1SDBBlkke5FLo=;
        fh=IJzsnPo39T2p6wxU8OtwIV6Xj+d9uwBrn2LRarYXBpQ=;
        b=T6bTV5cHcTzWo2Kn/egxNNI9g8BiKL6xeGuOFsGF9px/ElwraBzhJ0tVcjzsvE1ro8
         4vxqZFWPivwQ/wf1H9YkLNIjpd0HUjeyq/6n07JMKQhx4BTT2SMj3P8A6hOXBD2BHu5W
         GsmTa0JrCJrboczDxk7xSC8tEuEnoSYdlMnhebZVgJrJ47wZMhd/xUz4Z1nZ/LVqasDM
         eK4gZbcXZiwVGMSulvfwZrDJzvIga3Dck1sLQvCHq70H3cIFfo4D08XIlgEqVAuoLFyW
         HHlz7VZXOljnb/ml6GeZVILL2mdVPtmhlgq/QVJ0S5HXdksOMmuJMErnPblNTk+nIBgc
         V1JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796863176; x=1797467976; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c8jrNLNu2HyeBYCx109+rVGIbhDdSc1SDBBlkke5FLo=;
        b=OQ1aReGIZWVtbAejNy/d30xkmQY+1X1CI3DlF52Cfb6Y58JNj6z4op/Gr2cQ3Ycpo6
         TpFXE3Se+KQs3EKp2gQa/LiPQjP0Z7uuQMlA1uwG+EMD/w4Wf1wO04BciAMhGc9iUPG2
         DGt+aTRW3OGzTTWS89PBvlsTobH8F5u6B6XHAKw/0k388Ss8cjbtpxXjINj2lPT9/DKL
         64IKEByBGyS6b1+fNqKkAShk2jPwkXqP1HVALBQx8toX7ugqIXVkSEWKHBQHz7qiYk2v
         Ha9VIRjXWYE0q3jjHMQPrA8kkeqlMOXFiRveal43mEk4ndcJKKn91Hg7+EmrqVRymTM2
         e41g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863176; x=1797467976;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c8jrNLNu2HyeBYCx109+rVGIbhDdSc1SDBBlkke5FLo=;
        b=tnbrIKqhTbY7cVUkNrskEqFcrLYu973/HlQcUxsGkzWN2VDj+mhUE0XSTDahiZoToq
         vXuJs7FATRHFFrGjwyOyFtbRgHKsczNxOGXGZExFqEEJJhBxrn9WksoGkWxR7KB0crCJ
         ajM3aZ8+vNz+7inbZA2KAoVbaZ+Y71Qn0P9l0xbr1DwR29IQLJy+WfD+ftkxKFkJEnvt
         MdtIDMTF5za2eeEYTDagNwg+Z8jAoVWOg6Xulz4SPQZJac4/zF7QDOUA6Rr5z/1klxiW
         ucaUJEC9N5rGHVyTuv5ncJd7w70MmAEpAVqkvRytYA3kSB2hq8T7pwgTGESESHugvzJm
         YS7w==
X-Forwarded-Encrypted: i=1; AL+hErGtj0lzIeWgo8iTOOk+vchKN+v9tj7nlavbcv7dtJEBGpJ7pHpR4kPD2H7PAAqorEvgEPXkQztS203Ccs2MQoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRyfdOs128Ahxn2i3C4HWovPMSHgN/RUoi9goK3NmVTnQwK2R9
	wWoR26fQDAfZUk2O+Gbxkvk2AcOLBep+6n0jbJhMRV7a6OaCF9zc6wKvwHe7ekJvCbi/Hezlckr
	JxclSppTBrLaq36UAL5V5iRDCKMj+7ykxH2odngQxbcU=
X-Gm-Gg: AZFdTZcDOZWSIFlpUC04iXSvT6YjWa8+BVtVbds6N3/3fmqC2cAtbOIAD/Tz9Tn6MNg
	Krv0IZvkmLN6DunKaQDTq+nrv/fOMaYBa4A8IAZ15cqE9L9veGg2jn42xj58LpvuPsolnOC55d/
	TnwUeEuHj0a+IsCzmuWViTjKHGmOUIYHHVVXxa14k5uZBZqIFn9gd0tH+PV01CCBa3F6UgHh0Z7
	UyPbFuHIujEq+b8QarRMJQ+OEs68Fkry7rlXhiK6apiXtAkLll4CQFnGL00Xs3XzEgyfxJsxUw9
	tXi6zUTkz9ffr8rExHxY+VhDnHpE5TBzaypuPqwBWjv99Vm5DkAmb3MrPnFBo/jQxwUlJGD8ubM
	kxE7C5m0lGewtsfbvz1KzSNnfbpUpsaEQ0r3ZvJoZC8CvjJoiqzA8C+3uxVhjw8Npc0e5ySxb3o
	A084zcXLZqCgjXXjdnvaroVnDwbmxGtJtEnhye3ra9jaFyAeP3IUOQbm5xsaoWwdU+mu+jQCZ43
	21GZAybWwvf
X-Received: by 2002:a05:6808:f02:b0:576:217a:6740 with SMTP id
 5614622812f47-57f93d61c18mr4451830b6e.22.1796863176632; Wed, 09 Dec 2026
 16:39:36 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 16:39:36 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 18:38:13 -0600
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 16:38:07 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <awEzz5uD-pHSFgQL@strlen.de>
References: <20261121055253.1801718-1-ryosuke@ikotaslabs.com> <awEzz5uD-pHSFgQL@strlen.de>
Date: Wed, 9 Dec 2026 16:39:36 -0800
X-Gm-Features: Aa3M54rDtvyeQXOOUt63_HYdqjXX180y4D2Cidi5MXlSkhhYyhiYOoceSIpjSug
Message-ID: <CAN2NGG7U7=ehSuRU86dhkuprAe83emwO+d6EZYk6kJmJMEH3vA@mail.gmail.com>
Subject: Re: [PATCH v2 nf] netfilter: nft_exthdr: stop the TCP option walk at EOL
To: Florian Westphal <fw@strlen.de>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, 
	yuichi@ikotaslabs.com, satoki@ikotaslabs.com, yudai@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

> Why should this be changed?

Right now nft_exthdr and the Linux TCP stack disagree on malformed
packets that carry option bytes after EOL.

For example, with an input rule that accepts a SYN on "tcp option
timestamp exists" and drops otherwise, an unpatched kernel accepts a SYN
with a timestamp encoded only after EOL, while the Linux listener
replies with a SYN-ACK without a timestamp. With the patch, that SYN
falls through to drop, while a genuine timestamp still matches and
receives a SYN-ACK with a timestamp.
