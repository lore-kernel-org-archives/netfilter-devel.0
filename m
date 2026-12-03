Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298613;
	b=UcdLhzqq/9+RfoRNIau0HxsuyKmP/IL4j3UcQui7BwK7RqVl94YDyq78bKzkV9xarhNK
	 8JmK7o0O0PkWQa+RYCvfX82cz+swfk53NB/CDsCHc0XixGJvoagQ/KKOy4LCQna1EO5vp
	 LQKKHSkRqcGxGirL7Al6NlbsGXgzBpXmmls/J3eHBNn3+kaT1+kNOdB65HIVCoSR72sH1
	 oOIzZzOEAYJ4FXHsBpBDSTjbmsPthHOzBweaasxJYoXdXiz6V5atyeBzMBohlzgmkldKd
	 gMIYLjk2MncNRwBSopLb2QfHEBa5g+NAW4wwGfIan0Y0q6RW/7vcnvD8uCqwXCXNBLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298613;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1mF6HRu+VAFpub5lzhxrlymMl/6O872eLnQqC9SxQCg=;
	b=usQqNUXTWnAgFrOwK+NS+1odt5yJ/EkTdZ7XoswLWpgPubz8nav8bS1qkEvMz7DnSwS6
	 rpnrnGxKwxu4j27vPXb31U7aCoabyGEKLhVYALeE1/O2+PkaPPBkOvEFptVvl02LA3Sue
	 dkx4/c7AaoCHFLVHD5Nxg+V7CMfWamI6rVmvy5GvTy/2XWSpFfAq9cuFBPN3NPVZJ1Ttx
	 VGujk16JStHZln9ahUKYD+O3i0l5EFELNVA/RJHNdwuHb8ud9HjLiQTfeLkxx25NVwGbN
	 LyPPQyWw8kKDhnJndBPEvDJGUAPKAuIUgS2xv+ksCFGh/AqI2CcPhH77rKLuUC4OaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9F6606A322;
	Thu,  3 Dec 2026 11:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 9815360302; Thu, 03 Dec 2026 12:50:10 +0100 (CET)
Date: Thu, 3 Dec 2026 12:50:04 +0100
From: Florian Westphal <fw@strlen.de>
To: Vimal Agrawal <avimalin@gmail.com>
Cc: netfilter-devel@vger.kernel.org, pablo@netfilter.org, phil@nwl.cc,
	coreteam@netfilter.org, netdev@vger.kernel.org,
	Anirudh Gupta <anirudh.gupta@sophos.com>,
	Vimal Agrawal <vimal.agrawal@sophos.com>
Subject: Re: [PATCH nf] netfilter: nf_nat: do not link a conntrack twice into
 nat_bysource
Message-ID: <axFXbG7KVUxbTHP8@strlen.de>
References: <20261022105943.4003353-1-vimal.agrawal@sophos.com>
 <CALkUMdSvyg9eOUfsZPy-uvtwdednnavtX3k8BU4mbxYzkr5NhA@mail.gmail.com>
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
In-Reply-To: <CALkUMdSvyg9eOUfsZPy-uvtwdednnavtX3k8BU4mbxYzkr5NhA@mail.gmail.com>

Vimal Agrawal <avimalin@gmail.com> wrote:
> Can you please review this patch?

Sorry for the late reply.  I've applied this to my local tree
and will pass it upstream along with more unconfirmed race fixes.
