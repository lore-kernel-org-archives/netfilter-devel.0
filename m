Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621456;
	b=05074NkK/zQ4nG4p7HCXlTa7KqHTLeLSYpmtMQ9YRnU77z0GEDhyN5AEtE0y6SJKxSSh
	 kAU5WlGcQQIDXJfSaDKLR4KyHN5eU7tXWskC0SWvai/vcxGF0vd7Pbac5f7ihEti2dMGe
	 oEOAI5adfH9wqyrVxSpOGy9dBx777LM72uXkrSloDQuuMtihOAyX3mf17TIXUQUeXD5gn
	 rhbO7jJTT6Cy0+osmqFvGe4lIzpSLQEBcExS0GTBk8GupBn3MqjjXD2C9772B+zmghFpa
	 M6G2oTaI7l2dR0jq8k3CCnS9ymaLneV0LCpLaaC4B2xiy1s09mqXR4ZfcB72c/c9y6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ImuEa602UvOXLcqqK6UqdAxbKHgMPHIqRXF1IaZJzC4=;
	b=WfX9LEvovh1+lHhWufSjHVkMbI4196ezLCJ4iGXB9xKHhMoLA9oxHZvb/OykEO0dq/Xd
	 hR8W5I2PsAl3JU9N+XNFfcHLvj7THA8SoffZ06YuW00eaXCee6QI0M/n+qeLnsUCspUAZ
	 SBYCWghlwp6gi6j5HnhQ6UjWIUzr0IfhEOqHrsdIz2vLAXhPyFeJb9PmaIRhos/ro0Eav
	 aaJuZejyj3ojDwPadEO+hsMXOXVrUksidb6/nk//zaizu0dRfUcU3GVdz8oVO0bw14aL0
	 S/UeWqOqeYlLHEy3ruBjTtgyOdg+Ks2tE8WYKW/mqh3qTC6lUCILcQcLilxhnVPapyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ak4cxQUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D3E606A685;
	Wed, 30 Dec 2026 09:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ak4cxQUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935871F000DC;
	Wed, 30 Dec 2026 09:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798621456;
	bh=ImuEa602UvOXLcqqK6UqdAxbKHgMPHIqRXF1IaZJzC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ak4cxQUzFRdwNBSfLOSVpv+d51gfbp5dW98A6Ki233EE8AHOskFQiXpMlISISFzaG
	 2yjQrmKgdREMr6Nxp1uZ6FU9AmX7rHVNKnOQeHcmXy2QldYIaTMKJMQywqP2ACDhz+
	 Q8U0RkiUN9TK/ZYJADigDJj48MtmtcoPxQKInEUg=
Date: Wed, 30 Dec 2026 10:04:01 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Ali Mohammadi Ruzbahani <security@ioarx.com>
Cc: pablo@netfilter.org, fw@strlen.de, stable@vger.kernel.org, phil@nwl.cc,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	hadis.karimipour@ucalgary.ca, ali@ruzbahani.com
Subject: Re: nf_tables: request to backport 1e3b9e1c77fe series to 6.18.y
Message-ID: <2026123031-spill-baggage-950a@gregkh>
References: <712EFB88-68B5-4B4C-B026-3DCA84C4B9E8@ioarx.com>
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
In-Reply-To: <712EFB88-68B5-4B4C-B026-3DCA84C4B9E8@ioarx.com>

On Wed, Dec 30, 2026 at 01:44:12AM -0600, Ali Mohammadi Ruzbahani wrote:
> Hi Pablo, Florian, and stable maintainers,
> 
> Could you please consider backporting upstream commit 1e3b9e1c77fe ("netfilter: nf_tables: call set ops .commit when building new ruleset blob") and its related commits to Linux 6.18.y?
> 
> While testing frequent nftables ruleset updates at IOArx Inc., we independently reproduced the interval set regression previously reported by Adam Tulinius on July 28, 2026 (Message-ID <589d243b-3d88-4138-9786-1bbb4347e79d@app.fastmail.com>).
> On unmodified Linux 6.18.71, newly installed rules can briefly observe an empty interval set during a ruleset update. In our tests, this resulted in packet verdicts inconsistent with both the previous and the updated rulesets.
> 
> We tested the following five upstream commits together, in the order listed below.
> - b343ededb3f9 ("netfilter: nf_tables: move set_update_list to nftables per-netns")
> - 1e3b9e1c77fe ("netfilter: nf_tables: call set ops .commit when building new ruleset blob")
> - 132a02beb46f ("netfilter: nf_tables: set on dead bit when performing early element removal")
> - fc04229727d8 ("netfilter: nf_tables: remove leftover set_update_list")
> - 86b6471e690c ("netfilter: nft_set_rbtree: skip transaction elements during GC")
> 
> All five commits applied to 6.18.71 with line offsets only and compiled without warnings on x86_64 using GCC 15.2.0. We tested the original and patched kernels using the same kernel configuration in a QEMU/KVM guest with four vCPUs.
> Across two runs of our address-only test on the original kernel, we observed 127 unexpected drops out of 40,000 allowed datagrams and 127 unexpected passes out of 40,000 datagrams that should have been dropped.
> 
> With the five commits applied, we observed no incorrect verdicts across three comparable runs, covering 60,000 datagrams per case. The additional test variants also showed no incorrect verdicts on the patched kernel. We observed no incorrect verdicts in our tests on Linux 7.4 either.
> 
> We tested the commits as a series and did not evaluate them individually. We have not run KASAN, lockdep, or the netfilter selftests.
> 
> A reproducer and detailed test results are available privately. We would be happy to test a backport prepared by the maintainers and provide a Tested-by tag following successful validation.
> 
> Thank you for your time and consideration.

Why not just use the 7.3.y kernel tree instead?  What is forcing you to
stick with 6.18.y if you wish to handle this issue?

thanks,

greg k-h
