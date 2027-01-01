Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813304;
	b=GY9R/xNeG9CFiaZLU5al/oJfXehqVN1x6e7qlOnon+tu9KroNwXCJYSta+SUDnOhr2QT
	 Rrmyc8QbIv4Op5LNZtQ9kK1jA3StIT1fHslJ0NiPtmzz1nX1+o2yaoNPLsQhyvRTXtifM
	 AqdWBQmIi90fqOVDy+pg+htCnDzjrQku/FoWFtfBocM07UH3yfM5indpDNkXrLqofseYp
	 VTMakwX+YcSuotMZhLfEel7GSGDidrJzCcklpYpenMrPebA2KRhapaj1HQkkl8ne1gOxr
	 dN169UMEvdJcW8lWGGWBJ+0i7tPllOVvd4LUyY+kzVe4dLKKJs43RwFymRFwYaHfPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813304;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IdbgxF+BKqNZziCVwGquAVhRRxDic8AzW0DWYr7yujY=;
	b=GA1s3CUoBogZLodOwQE07pe66l45nlmUwbAV0Fhf1Jor426BvhjXTEGgZ7OlWajGXAyE
	 wQQYYPerUJGLAEgNHrWmd/yE+ddrLBG3u7EQ3bf+mwTgFWyeV1Oj6fazWt8hwzMhsOEC7
	 FjcdrWyvqZrIoxg05mmOrSwh3ScBDdEB+5vNSZTrIH+fSCCthLqVaaQyAdVTel0oGHrBl
	 kQ8LtZay12vhGL7eOhmGkJGy07lHaZhuzJk/xElgFtLu66Vd86EE2mhdI/N2KyVkq+ENI
	 ZHY/F5rjFYi3Cs8eECi8cSTF5DA+87P0JRx3Roq32eD9FwGKri+qpS2iJKQfc1OyuxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE48E606A31F;
	Fri,  1 Jan 2027 14:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE48E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 248E9603DF; Fri, 01 Jan 2027 15:21:34 +0100 (CET)
Date: Fri, 1 Jan 2027 15:21:33 +0100
From: Florian Westphal <fw@strlen.de>
To: Danila Gornushko <me@okhsunrog.dev>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf 2/2] selftests: netfilter: add IPv4 route UID selftest
Message-ID: <aze2baUqprmkrf1y@strlen.de>
References: <20261229010014.897129-1-me@okhsunrog.dev>
 <20261229010014.897129-3-me@okhsunrog.dev>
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
In-Reply-To: <20261229010014.897129-3-me@okhsunrog.dev>

Danila Gornushko <me@okhsunrog.dev> wrote:
> Check that an OUTPUT route chain which changes the mark keeps the
> socket UID in the route lookup done by ip_route_me_harder().  A UID
> 1000 socket must stay on the default app0 route after the mark change,
> while a UID 0 control socket uses root0 through a uidrange 0-0 rule.

Would you mind addressing the nits in

https://sashiko.dev/#/patchset/20261229010014.897129-1-me%40okhsunrog.dev

and sending a v2, targetting nf-next?
Due to large amount of crash fixes, we currently try to defer
behavioral bugs/nits to -next as often as possible.

Thanks!
