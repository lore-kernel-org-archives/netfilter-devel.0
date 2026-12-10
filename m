Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897473;
	b=LbVtYPyokV0yr+rLjQyCS0llsjr1pBvWaIEIWsNcVrJ2RE3yLqtGMZWbakoZHq0kr6HN
	 pgJ/dfQGGw6MTUG+o1SK7xRap9a/yNde+4KpO7+SG9ggbNfnbieAAZb4qANiGB6PEn82e
	 305HL6HXU4T+FXP//wbirp0ghEeQEuo5IEeDEfE0uulQGvVq2fmijVcFuLxy47Rg9d/aJ
	 +Z9yYz7Ctv7xbHYT1Cz7+QNQMqIPgs03eho6E3q6yN2zPdpIi9O9i5g98khEGz/Z34yqC
	 gd0Hgcg7rqTo6zK/kJCGjUZiifViB3JeqCpR6hTyVoeXyxC1m6f7i2vm4MaxmV12M5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897473;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nYcCAn3grHicV5sI88+gfsneBGPmU/6pIlhPfBrHMOM=;
	b=qamdsX3J0WKYfJd3UV69yru8IWTvRCRe7ikkVuK4oQMisJAquQBHEnrrmtBAzEMWID5u
	 QJwI8MTzIGv2cZAid+PfPbmzS8n64nkDfb5OEzy/NT0A1RaTMx484pc3Ahca0umW8QqFO
	 y/p6IULLs4u/MT94RsDo5wMzr54qXL2bdHnhU7c02zknEANdtk4bDocKF5VLkO8uh5jcz
	 vV3ZDd7IEJ/YXtQeCqmCh6rRSohgD99cvzt5XOPEjNvH4BvdG2UYDNe+/SA7vA68KfP4z
	 yOcTDT8vt/GZtqeMTsO8QWul1+6G81TsmquUjWw+uNwqx3am5ntGb0YI9ctGKRORm7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K+TP+Jl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4695606A335;
	Thu, 10 Dec 2026 10:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K+TP+Jl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23EF1F0092B;
	Thu, 10 Dec 2026 10:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897473;
	bh=nYcCAn3grHicV5sI88+gfsneBGPmU/6pIlhPfBrHMOM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K+TP+Jl4rkIn96QO6terY7Nrt6gTED6SFSvV/ESgwDHxGCXFVWLmhtartKZq5Rap3
	 TZVjr9pmKLrTYr+SOku4e7MzRHQ8OFPJOgg3Ro1+0cRNLsxoTra2mb9ocDr+NrSkrt
	 EJGyFEhcrGj+AG5wDscjdQzReMCQBRK56bfpsM5s=
Date: Thu, 10 Dec 2026 11:11:11 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Usama Arif <usama.arif@linux.dev>, Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org, jack@suse.cz, rafael@kernel.org,
	dakr@kernel.org, johan@kernel.org, pablo@netfilter.org,
	fw@strlen.de, phil@nwl.cc, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, riel@surriel.com,
	shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <2026121025-yield-irritable-e7ea@gregkh>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-4-usama.arif@linux.dev>
 <20261210091812.3323044b@pumpkin>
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
In-Reply-To: <20261210091812.3323044b@pumpkin>

On Thu, Dec 10, 2026 at 09:18:12AM +0000, David Laight wrote:
> On Tue,  8 Dec 2026 14:23:34 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
> 
> > The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> > 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> > init_on_alloc, all of it gets zeroed.
> 
> The sysfs code may well zero it as well.
> 
> >  Most seq files are far smaller:
> > on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> > closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> > status and cgroup files, yet nearly all of them had a 64K buffer.
> > 
> > Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> > PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> > A record that doesn't fit grows the buffer by doubling, running ->show()
> > again for each step, and a read() of a multi-record file returns about
> > 4K at a time.  Both already happen with 4K pages, where nothing changes.
> 
> I don't think you can change that copy of PAGE_SIZE unless you also change
> all of the other places that PAGE_SIZE is used in association with the
> sysfs_code.
> ISTR that sysfs_emit() relies on the same allocated buffer.
> So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
> can be changed.
> 
> Even after changing all the snprintf() to sysfs_emit() there are a small
> number of files in drivers that need extra changes.

Yeah, let's not go there please.  sysfs files are tied to PAGE_SIZE
implicitly.  Let's not change that unless there is a real problem here
that this is causing, which I don't see happening here.

thanks,

greg k-h
