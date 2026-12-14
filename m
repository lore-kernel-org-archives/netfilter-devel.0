Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288479;
	b=lP1gm6tQBx8SFMZ7HieBw3SoDWYyruql6txuJpXB7m0O78pSi6cZhRIOrAJ/abpkClmA
	 bkSBvXclI79YEMCRJO7H/DW81NBZbgNhTm3X7YJDh0mhvA5ZUPu0KeYO2RkEbKDY4QQbT
	 B3Im8hqWoHSQ+dUgB39jRtmnvxo7OAUrKzxVy5iebWbLRefnZzm8yGfQvy46KAMsZsFTj
	 SUBAd4J6DNxGD7T4ccH0nYPmDsccSYSRPgd4MPXzX666Pbk9Plk3MClmdLjbuCUP/vyd1
	 acNw5sxq69gXPqaRQLj71tWGpDbtewOzuv2qvTcRF8p1resevuKTnicgelMxFUg5qWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288479;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wDn4///NMywoSmLV1kQT6MlEdY9xl2UO20NnqduZ988=;
	b=DkowudCaVxZ4UUjwCZab/4AVHcxtm43XoINnA1P+4Vcnugd90nfw8tt1Z2TdmciiM41y
	 9p3L5d8qVqlukoBxtuj4ss0Tl2xCY3jQ+HHjzcgZTIr/tvBMJGTY3zS5WJ0OboW/V3DgD
	 Gg0+NP8thYA181nhDemQOkYinZeZyrdcgj36SJ/wPT8oI+lTJVN3HNbWHQx/cciO4JajX
	 pxFzs5Lprm0hAcHZuBwsfLcd9Dbfmzu1fJ6Xsc+E5LDDyClEM1cxVkTH1YahowE40CDaB
	 uTA+yoWR4Yw0YblMBA5bEKz2NuGVbEhTeeecstC605ewTJACazvPxhlMqtmTaTQuWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BFE606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 22:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 4E4066028B; Mon, 14 Dec 2026 23:47:56 +0100 (CET)
Date: Mon, 14 Dec 2026 23:47:55 +0100
From: Florian Westphal <fw@strlen.de>
To: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf-next 3/9] netfilter: ipset: remove last region lock
 usage
Message-ID: <ayByG3Wvqt8NEFdS@strlen.de>
References: <20261210150436.15105-1-fw@strlen.de>
 <20261210150436.15105-4-fw@strlen.de>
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
In-Reply-To: <20261210150436.15105-4-fw@strlen.de>

Florian Westphal <fw@strlen.de> wrote:
> Move lock responsibility into kadt/uadt/flush callbacks and remove the
> last .region_lock users.
> 
> core only had the lock wrapper for ADD/DEL, so TEST is kept lockless
> (resp. locking responsibility is with the backend set type).

This uncovers another latent bug, I will send a separate fix.

Patches 1 and 2 are fine, I will not resend them.
