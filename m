Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769540;
	b=Wn0ZJaAUYl0NyuAa4legYRISquQ/9TeQ6HoOZYnNVI8JwBzAiNwjSLacOKRLajWvLPNG
	 3CamBMKIOdYe+/mp1X2x0hSO2zw5qli0m7I0L7mEC68taljp1GUl+iQEbCUDeBfnqFOT5
	 Z25VIF6Ncqi1qLHXkiODxJjpd8HxOjqJz3ndwHuaacoWr5yxCEuDMAuvcnWcwMeI6Jvzw
	 +T4C91eMFQTQPJC4tE+rO8xM8ovm+DfbqnLc5gNi4tnSezV1c+M4lFkWfOAGex66B5Koq
	 nNHI1zeF/jdpFCvGCmQqK+a+uhAaC3HaWQ//KeXU/Ub8csleUQAA3HIsFf433Eo+m5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iH/hCyiRioJDpy7NEm8F4r8WiK/JbGEk3YEZl86uTSc=;
	b=0IM+aT1lWK9TH79B2yu7M1dXphr0aEm3wpJPYp1DsjvwYgk4IlmCCoWzSEvAN7ruGX+a
	 gcO/l7+go1R6Rk0q3kxmK9z38XVzieMi+ULptVo8+D5iU/vWHEYhvF3bJWEReMxvkdezN
	 XvYAdl+EmqCzB8M5TseEoRH7/rPv0+2nRE5U0jOSfPq4oIbc1hNIec/DruLdMOuXqlV/H
	 wjGWvo7aexfKXkhJ4zHfo5VvWCRqQaU1PAKno7oIdRJwgX7LFbSjA2IKi+dKMCMY2MmRL
	 ybIEduIazzTh00yhKxN+o9e+T8zMp+bRXWZheIYG5RYyzn6BV81Q3Cd0n+BxdEK/xEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WFRZ/pwR";
	arc=none smtp.remote-ip=91.218.175.120
Received: from mta0.migadu.com (out-120.mta0.migadu.com [91.218.175.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F821606A32F
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 22:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F821606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WFRZ/pwR
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i2dgM220K8kmcFt4BjSbzeP+pyfk+c1Lph1DNKHXS9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769537; v=1; x=1797374337;
 b=WFRZ/pwResQVpgvm7rqtyY1RBkFKgF6JUTdA/Odf7h9q9mD2m/nIYfhh2F8NMfNkxwLn1HLF
 ORLx+UGxqQKCW7FWCHD6bUxkGBCv2Tp0iA7mdLTQ3MrHgjPYQyg3jJeHfdNCOfGM3VpK0XYTtz/
 7aejxyh1XyiUrD8zHl2jBtkg=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3343c85f780d93e4;
	Tue, 08 Dec 2026 22:38:57 +0000
X-Mizu-Trace-ID: 3343c85f780d93e4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:38:54 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org
Subject: Re: [PATCH 1/3] netfilter: xt_hashlimit: don't fail reads of large
 hash buckets
Message-ID: <axiG4KuBIkm04HCf@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-2-usama.arif@linux.dev>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208222408.67218-2-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:32PM -0800, Usama Arif wrote:
> dl_seq_show() and its v1/v2 variants print one hash bucket per record
> and return -1 once the seq_file buffer is full.  seq_read_iter() treats
> a negative return as an error, not as a request for a bigger buffer, so
> reading /proc/net/ip{,6}t_hashlimit/<name> fails with EPERM as soon as
> one bucket prints more than the first buffer, 4K with 4K pages.  With
> --hashlimit-htable-size 1 and a larger --hashlimit-htable-max, that
> takes about 60 IPv4 entries.
> 
> Return 0 instead.  seq_file then sees the overflow and retries the
> bucket with a larger buffer.
> 
> Fixes: 683a04cebc63 ("netfilter: xt_hashlimit does a wrong SEQ_SKIP")
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
