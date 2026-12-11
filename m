Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002962;
	b=snDxCSoN8F1JG6/D3YJPeEOgaeqizqW7idPl3ZN4XFVfXgHWemd+pc7cOAcjWrdcnhIL
	 fR9+bg7b2GufEX2PWj1Lv/brI6hbUCiNk4JgljDJvTGnbUhtLwNOEMrQU0r2S0TgUk8aQ
	 myh9oJhAord8fm7XgrLxGoYZc8JiGsBni7kohTH/n/TSauHaFt05xJBtpZMAPJn0bo6kg
	 F7KiyXdMxS5Ll4PthVXlHbq8blCEUo9CWFbYEo5ZjLYwEynUl+n57l5AdyuwUS+x6zr3v
	 HUwxvnhLsls4PvN8zULCmzh1zdibtwx05U3O1ZWQiHKZGJiYhAOWjuJ9cGSpL0FLM0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+jj2UtJAE+Wt1cdh/5+B2gcuhu4PXcSIohuBZ5+D+r0=;
	b=u4A7BeWmW73iPmMRewQ7kX3BHqe99gxugO9i3U+vdPJLIokFg6NS9kwE3GsJlAsdgHMK
	 qKsHPc6Z5sYtLutIa7ha162YvEONDjlN+gp9DIMloyBQKogHjhASJrbKkDQolUcjgg6E9
	 e1gtCr+jCxR/G+m91mE33zZVrep/yw2Uk9wOOUnmaO7DVQjqzExsXMogzeZo+AA+kjfaT
	 PZ2dYfV9/wggn6D1U8O4vDuIOgibSOiMd22xmL51MhcVqHoBusdn2Rn8INEdHeLV8Tl3I
	 +9RnP04K308QRiytalY3g+EGOSq2BGJmOBEh65A0gRcNvVTD6qCIhzF2q8fcQWL9pNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjJn92Ly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB24606A31A;
	Fri, 11 Dec 2026 15:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjJn92Ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9355C1F01562;
	Fri, 11 Dec 2026 15:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002961;
	bh=+jj2UtJAE+Wt1cdh/5+B2gcuhu4PXcSIohuBZ5+D+r0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IjJn92LySazk0OYYxXVBI46w8VDhRMR0c/+db+iTKMJaeXmX1rEAym3EPrKTZxEmu
	 /gGkJ013uQYyCvdFQ4Z2loXwI1m2iC3JzOg4apXLQNs6pg2LofQcW6/C3DQkHtAQ8p
	 M4/akqZ1xmk1K9pQDD9iRfMNbxNnF5YmZkjoBO8nzdWcTf4K43NVZv79p5HfWSpQ8D
	 8pFAmj4QqRAv/njqeykP6wTi7KIL/wO5n/6ZPICOscZ90xZez4WCIB+iUKRsQjVNQY
	 u3j4sKfMtbbk3Ew3b0gZEDvG7Lia53R7+g9Bx1N1HUDnLOygRKzkoK5kyMIfiVfK2M
	 JfZyOxOJ3ys3g==
Date: Fri, 11 Dec 2026 16:29:16 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tristan Madani <tristmd@gmail.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, coreteam@netfilter.org, 
	netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2 nf 0/5] netfilter: pin file with get_file_active
 before reading f_cred
Message-ID: <20261211-regress-klobigen-antennen-56b3b18c08e9@brauner>
References: <20261127001637.1026589-1-tristmd@gmail.com>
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
In-Reply-To: <20261127001637.1026589-1-tristmd@gmail.com>

On Fri, Nov 27, 2026 at 12:16:32AM +0000, Tristan Madani wrote:
> Since commit 0ede61d8589c ("file: convert to SLAB_TYPESAFE_BY_RCU"),
> the file slab slot can be freed and reallocated within an RCU grace
> period, so these readers may observe stale credential data from a
> recycled file object.

Seems fine. But Fixes: should point to the netfilter commits that
stopped taking sk_callback_lock in these paths.

Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
