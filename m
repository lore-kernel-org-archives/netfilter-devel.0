Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653217;
	b=t5UFruYbVhXR9Hm7OhY2DrVHA8BqkzRgpOvalbDKf71Q4wpGSZ9rmr2w0e3E7JfUQKv9
	 nalDcBgaWRe1BpArVLNZexluGN2pQbW3YKpfiubxMdKq+j+UGP5M8Pm7c8B1ezNx/rtcY
	 K3KHQ62yb95Nxw6jM3tnraIxt0JIZSKfGe3qEr/I0/xXwStzeCMesZS1/bN+mTeXjhBXi
	 UFwYqBAAVJC+zMK75E7uRwt++p5JDibreiIa8FTk1kP1nXYJ2rJQif9dzLGCK1qPFLMmB
	 gpgbzbfNpgrJWh1jkiPvIDXIOb3PaTfF0SgwBbx96+l2s015pDxyZViApp8iVt/ctUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653217;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=OUhlVEBLmYSaPIjqLrCRRUqdU/BPPzToXF/iWLXnz7k=;
	b=e7jRvrE9v07RC/8oz6hAEXf6mPJrW1ds0dKaE1n9AH6Jbfouut/ONh2ERSM5YxaBFuMO
	 hUrLqBwFyE1hsQutfqBb1xTphrqieZWMpfYwtOmgA5OV0JhmOnatIcjVHQvZagLOcU9nX
	 HPfgiEU6mABGVk174YIBkgkX5biobhQDc06E4Ih2DItzSLVYvCioP6L5IoV4jEFn/OCjo
	 UQyRyyPPjtCH4oD6m6tyu5kf4t9i8WRP4oM0fH0j1O8sTfXZBclb/sC6LFbGkCr8G6WB3
	 f5zaSFz9fcTANfHeyLUIAFKz6so7BdjteAtuilSVFcQeaK/MrOZFe0DZd0EKesza6yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=000ty.net;
	spf=pass smtp.mailfrom=000ty.net;
	dkim=pass header.d=000ty.net header.i=@000ty.net header.a=rsa-sha256 header.s=protonmail3 header.b=f2HSLJdh;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FBB606A68B
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 17:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FBB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=000ty.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=000ty.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=000ty.net header.i=@000ty.net header.a=rsa-sha256 header.s=protonmail3 header.b=f2HSLJdh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=000ty.net;
	s=protonmail3; t=1798653214; x=1798912414;
	bh=OUhlVEBLmYSaPIjqLrCRRUqdU/BPPzToXF/iWLXnz7k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=f2HSLJdhzt33UMFXWuf01MV8jr1RlKAl+GEQyKh9MtBkIA384zxRRh8Lm9aJWeslS
	 iH2/1eGZaE+hDYw+IVz6+e0+R1wikjmnjwUS8SfBYvsfYIual6GujHyhsfyJFxwZyf
	 tYGAPC6QKC3JjMB4ZYQHOJbj/dj4lHhJ+iPJ2OWnZwIredd86aMv6HdS7xnfUca1wV
	 i5lqUh0xPieJVUucN7U5Hs5szoOXOI7Y1RHDitEnN7xscbDp7sjRLGVi90B/9wD9sy
	 aZ6TStxIi1O6yX7dQ0n6cH5S2Vp4OB669z1Y5aum/Ju+GsUd1LRAPwxN/zy218EJYS
	 KeRluFRYtcYNQ==
Date: Wed, 30 Dec 2026 17:53:29 +0000
To: yigitturan29@gmail.com
From: Tamaki Yanagawa <ty@000ty.net>
Cc: netfilter-devel@vger.kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org, linux-kernel@vger.kernel.org, ty@000ty.net
Subject: Re: [PATCH nf v2] netfilter: ipset: don't mask the element in place in mtype_test_cidrs()
Message-ID: <20261230175322.329-1-ty@000ty.net>
In-Reply-To: <20261230162257.494841-1-yigitturan29@gmail.com>
References: <20261018052340.29588-1-ty@000ty.net> <20261230162257.494841-1-yigitturan29@gmail.com>
Feedback-ID: 168296199:user:proton
X-Pm-Message-ID: 630cd061e54e3dfa3281124f75ef4ac7d6cf491e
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
Content-Transfer-Encoding: quoted-printable

Yi=C4=9Fit Turan <yigitturan29@gmail.com> wrote:
> The IPSET_NET_COUNT =3D=3D 2 types are affected as well.
> mtype_data_reset_elem() only restores ip[1], so ip[0] stays masked
> across a retry. Your fix covers that too, only the changelog doesn't
> mention it.

You're right, I missed that. I'll mention it in the v3 changelog.

> Would you like to send a v3 yourself? If not, I can post the rebase with
> your authorship and Signed-off-by kept, and the changelog updated for
> the two-net types.

Yes, I'll send v3 myself, rebased on nf main, and Cc you.

Thanks for the rebase, the tests and the reminder,
Tamaki

