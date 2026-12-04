Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391671;
	b=PE8NejozILYBio8NTJPpB2Cv7OQ2XFDagR/2A9q8s3FTg+M6/QstlXGG33kxsAbCZJfh
	 s136+aS3JgkqfKlboRf/JaHlk78FN0EfXgLgOqRRD9qK3woRok/96sOrou61wYvPmjLKp
	 93Wt4HinI2wFve0IeiKB3mohOk8JLvapDvIkWT+QQIABJQTGoSRP0bxDgF4YSOn0dblHa
	 U/A24h1MZ10iFipHHOyTCmf9IT/Bm3NQ8ZHQXEsXDxHjnDot9IkKs1lyEFnXYTvvNvt8L
	 a2uk4tpUd1G/orNynYKQLO90VhKx7PQe4F6IJ5Pcxn7ZxyQyJOgRrgjZdC0/cWyVlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391671;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=oq/RULe9d9OZ6ir3BzlttKpo1lxGbDNesKLO0a3d4vA=;
	b=PfALuVOi01UR0KijP6gWccp9TBaWnej9RiUi0jDBGbs2TrIBamVWdEci0RGSE2mRWF/m
	 /Ns84yjiU5ui0k7Knrv8XLfi1LiIcQYVjOEO3Q+uwjrj1nT5fPiJOokPRczV+V57T6gLx
	 QPcLSCMqzDPzyUn3TXjuarED6AXdPIOIdz88K7kGUVjpcoYkfo6OOA3e4AI6PhY2ez5X1
	 O6hFHsQT5+1EP66/sMQ/3V6CWUzR4wNZTHfGK0cPtd9N2NDz5IKFJ3dt3TXjSiUCu6mZB
	 D9MKdccdsiay21n/S9YQSE7SRx+hBGEY7z2tlUw89CCTaXOVC/c4um0nbvvMScGTvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=ZosFb3I+;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C430D606A32C
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 13:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C430D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=ZosFb3I+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=oq/RULe9d9OZ6ir3BzlttKpo1lxGbDNesKLO0a3d4vA=; b=ZosFb3I+oKNYXlyDj6O+aklQ8u
	Y4/NSY0TNIZMDpNIFFIHLIZGdAaMdGuF+shPvzz7IOjyvwaiduZ+QlcgY8rg7XfCPO09uBPdleWBG
	hZau2PXz9rdaDQ5BV9FmzpDh7noKiSgRt2aXYZbHEhdBDxxz94Jo/FN0oaObdPf/SM1wRG4NlLOqd
	mv/kAhOdtb2LmAoglrya8Bati9NnkUOeTrbG7hgwJ2brXMD4egBLfcEnhKZ7ujURzt07sbAoZYjwZ
	FKqv4Pd//Vy6ROWCAyFK4fQz5Oi/ijHJWvis0dy2I9zbO9O8QYbohM5NudMjY4e9lrayHLVyfFfLU
	lfzk+ifg==;
Received: from n0-1 by orbyte.nwl.cc with local (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xZTX5-00000002aRa-0WWV;
	Fri, 04 Dec 2026 14:41:03 +0100
Date: Fri, 4 Dec 2026 14:41:03 +0100
From: Phil Sutter <phil@nwl.cc>
To: "Geetha Bal Rohit (Telenor Sverige AB)" <rohit.geetha-bal@telenor.se>
Cc: Rohit Geetha Bal <rohitgbal@gmail.com>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PATCH] trace: Fix incorrect ICMP code representation
Message-ID: <axLC77DN0ef2jXy2@orbyte.nwl.cc>
References: <20261125195405.2279-1-rohit.geetha-bal@telenor.se>
 <awibX916hTQGJi81@orbyte.nwl.cc>
 <AMDPR10MB992174199F4356276E01F84062B74A2@AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM>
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
In-Reply-To: <AMDPR10MB992174199F4356276E01F84062B74A2@AMDPR10MB992174.EURPRD10.PROD.OUTLOOK.COM>

Hi Rohit,

On Fri, Dec 04, 2026 at 11:28:22AM +0000, Geetha Bal Rohit (Telenor Sverige AB) wrote:
> Sorry for taking you down this rabbit hole! :( Looks like I might have been testing with an older Ubuntu version. I'm running nftables v1.0.9 (Old Doc Yak #3).

OK, I'll declare "downstream issue" here then. Do them a favor and test
on an up to date Ubuntu before reporting to them if it still happens.

> Thanks for your patience and for the helpful feedback!

You're welcome!

Cheers, Phil
