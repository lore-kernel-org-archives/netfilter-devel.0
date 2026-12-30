Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636690;
	b=Xszghz+CAagQzRtwCI75ZlY/wDb6gTwiMH75mT5xFiXj/wXax+ZuehAj0w3U1nEK0Jgw
	 M60Y+U0AN2zcAYbLK8z3Fz0MvmkWlSMXnu7cfgT4U/G9bh55F46/ujicrw7mHDCKMg8iA
	 leAky71EQBssKtOYaqhEgggKDRgb7MVz9o6sGSMrSDw+asyh/r9z/Nbtu4/3wG8Es6LJf
	 RDe7IqxCwYdJ8BEP3WhqE60EwCcDo3rEU+oozJdS15oKEXMcMui9CDyWgjoDD7w4/Z8RN
	 BRROgTDNixWuxf3bXxmIqwWO79PODaU8bxNwY4DgN6SmkIHYIRBdO5CFu8oE9Y2Lj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L91SgZ4bHBlpaDPGjeIjAGVfJqsBCECFvOp360dF3ts=;
	b=k44GZhKwE9Gj0uLLU/BnYQdPfTSRpXAXWOaepxRnpU3JkJhGG5o9vPizolSaEIyYbrcE
	 ZfcUCMNZOIot7OCVzY2Xy7flmh/ou+ji1Gc2zqalhVGum072o22VAdigvv9/2XRR1yNr4
	 LqNMva8kG4wBBjcV+7c9eJKlodFFCHoYpddxItw2hbYUc/F4O90eKI2GKn4qpdup5nRXt
	 Y4ZrsQBa/F6It8/CegXsbUmbNciFOSBiJjBfNTurZIUuoJ5oemnhR1wTgCawS/C0vhyW2
	 F0M/mWohZ2Fq1WWPJPdo2m7N+tk9QOcGFRjW9/jtj4G93AxcLn71qqv7Zb2jGwRSZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HM/X7q8B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02490606A688;
	Wed, 30 Dec 2026 13:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HM/X7q8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F561F000D9;
	Wed, 30 Dec 2026 13:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636689;
	bh=L91SgZ4bHBlpaDPGjeIjAGVfJqsBCECFvOp360dF3ts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HM/X7q8BH38bQvOVEsm8//hpAFfvssG4sXfBEnKo9qT5ZGhzdBh32k8nwm4uYFxaP
	 rSBt/uJzpD5t1kZ3yVepmIJFjMoHHq32VPf03KoxOkqfiDCH0EclyJc8pZyB+/zRMD
	 Tfm26Sdqiulu32pg57xdFiBdTFePTApLYyBQyWKw=
Date: Wed, 30 Dec 2026 11:18:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Ali Mohammadi Ruzbahani <security@ioarx.com>
Cc: pablo@netfilter.org, fw@strlen.de, stable@vger.kernel.org, phil@nwl.cc,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	hadis.karimipour@ucalgary.ca,
	Ali Mohammadi Ruzbahani <ali@ruzbahani.com>
Subject: Re: nf_tables: request to backport 1e3b9e1c77fe series to 6.18.y
Message-ID: <2026123035-synopses-famine-8586@gregkh>
References: <712EFB88-68B5-4B4C-B026-3DCA84C4B9E8@ioarx.com>
 <2026123031-spill-baggage-950a@gregkh>
 <6459AC40-F1FC-47C9-998E-CC9F51025B6F@ioarx.com>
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
In-Reply-To: <6459AC40-F1FC-47C9-998E-CC9F51025B6F@ioarx.com>

A: http://en.wikipedia.org/wiki/Top_post
Q: Were do I find info about this thing called top-posting?
A: Because it messes up the order in which people normally read text.
Q: Why is top-posting such a bad thing?
A: Top-posting.
Q: What is the most annoying thing in e-mail?

A: No.
Q: Should I include quotations after my reply?

http://daringfireball.net/2007/07/on_top

On Wed, Dec 30, 2026 at 03:10:37AM -0600, Ali Mohammadi Ruzbahani wrote:
> Thanks for getting back to me.
> We have no specific technical constraints preventing us from moving to 7.3.y, and upgrading is certainly an option for us. Our motivation for requesting the backport was that the rbtree interval set issue appears to be a regression introduced within the 6.18.y series itself, starting with 6.18.14 (commit 36ed9b6e3961).

That this is a regression fix was not obvious, sorry.

Submit these, as a tested and signed-off-by backported set of patches,
and let the maintainer review them that way, making it easier for
everyone involved.

thanks,

greg k-h
