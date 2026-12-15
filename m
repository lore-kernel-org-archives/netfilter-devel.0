Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338453;
	b=FTVyG7Hzr9NwAgrkfaiNtbGTjK9eL2+I39ZO+5hkqHzkOtLvDhfUNiWtqMUqF4hC7AQF
	 Qx1Xnuso4ATPBhshhIfIYybaKAFqBxPbWDNriPHz0+qWwO9wk9ByG7hvz25iQyW+v7aDo
	 G8iKzIMDXeOOXU3Arv375o86zS3jt1LPccXUNALvansCl0MsCL6kV7p86lsidQSpYfRaU
	 JdEMNScynm/vL4LqsLaoRWNgxzCZeP4+gQSWD2eIRER4TkBuVelSlriTsHiOn20zuE/iY
	 6jU5EUEl7++B5rnPJM4snvuDzUTOXQa+SW/lPQ7C8eQOjh7w3rv8Rd6NRHJU2jD+pDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338453;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=S/B8ah76mSLbJPCgU4pYVIANEWQrtl5LhPWEQH7id3A=;
	b=jI4QtupT36//Ld3p0HwsAK6ckAKv9DjSOH7Tc924V8/Wdz4HN3E0K2SCzImVVFsSHdxZ
	 3cvp0J0JBze8niwHGazNQ8juq7oKr5wIQQiBsx+fi8ZoGbjjHYYh7LgPfHOI7qOH+I5eO
	 KVjk/5jAkXHL5zoL1jcg25G8cWd55eHlPG0GnE2S5Anz+cgP6l1jTljkwPBiRixHVkXNT
	 e+bykkwcPkjuDOO3VE9zesHH31uUo5qh5bthIj346QaimJH5xI3nR+VIyKpmvxajB4Pni
	 1epQ2GacC45woRIx9Xo2hz+vz3UY0HrDaSaO8hZhhea4F5pngL2ymhJL8C+nSaCUT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=WNcsC5fJ;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 344C1606A31D;
	Tue, 15 Dec 2026 12:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=WNcsC5fJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797338449;
	bh=S/B8ah76mSLbJPCgU4pYVIANEWQrtl5LhPWEQH7id3A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WNcsC5fJq21jGa2zG7R0Sq2p5Gc/A0xE9Dcn+gB7ElqzboFoqGAyuTVikpYMgtQED
	 z+lhnAlzztLBDX/D7FpyFyLGddW8ftV+6VqubPnITfaQATxjr+hcTM1x3ABXRggkRT
	 1DElGkP/rBNpMzJnpjZ9j24JXYYQna+vgoyv+1aKhv3plerq+ns386S5pr+8JAre1g
	 KwBkrfwEiJoLbAUcjx49jyhbendJKtjFDthhykEWqXfF1Y15GxCtFiBHoLLCN9ceuv
	 2O9/JQRo1mwZbNUP+02Tuj48p8RleipKD4W46ZkRWQJa63/1+rk8s7oVrtC5tNP4wY
	 uhVef45a6Fxdg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 6F45860074;
	Tue, 15 Dec 2026 13:40:49 +0100 (CET)
Date: Tue, 15 Dec 2026 13:40:46 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>, Al Viro <viro@zeniv.linux.org.uk>,
	jack@suse.cz, gregkh@linuxfoundation.org, rafael@kernel.org,
	dakr@kernel.org, johan@kernel.org, fw@strlen.de, phil@nwl.cc,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	hawk@kernel.org, linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, riel@surriel.com,
	shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 0/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <ayE1TgVDXfZbfGkv@chamomile>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>

On Tue, Dec 15, 2026 at 01:30:21PM +0100, Christian Brauner wrote:
> On Tue, Dec 08, 2026 at 02:23:31PM -0800, Usama Arif wrote:
> > Patch 1 fixes xt_hashlimit, whose ->show() fails reads with EPERM
> > instead of letting the buffer grow once a hash bucket prints more than
> > the first buffer.  That already happens at 4K with 4K pages, and would
> > happen at 4K everywhere after patch 3.  It can go through the netfilter
> > tree, as long as it lands before patch 3.
> 
> I think 1/3 could go through netfilter right away? That seems like a bug that
> should be fixed.

I guess this is a LLM finding, ie, noone has hit in production is spurious
EPERM, then I'm inclined to follow nf-next for this patch.

> > Patch 2 lets the opener choose the first buffer size and has sysfs ask
> > for PAGE_SIZE, which sysfs_kf_seq_show() needs.  Patch 3 makes 4K the
> > default first buffer for the rest, as kernels with 4K pages already do;
> > larger records grow the buffer by doubling, as they do there.  Patches 2
> > and 3 are for the VFS tree; patch 2 also covers the SYSFS_NO_SPLICE ops
> > from vfs-7.5.kernfs.
> 
> It's pretty late in the cycle so I'm going to put this onto vfs-7.6.seqfile.
> You don't need to resend unless there's any big disagreement.
