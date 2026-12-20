Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750902;
	b=Pj/IBvEA2Q3I90Gip1Dt8cPFZ1b3gziBR1S9hDFEcZPqiDhzJ14QSdEnHD7DCufVPChQ
	 TmEYt2YiQgCcYa94+EFESn1z/qbzx7Vv+xebb0uXCpOkJTu4HBD2CTKpDQkY/CfT9SjA8
	 OOKvu2Di26cOU9V2qaEEvKBtzpQpsdUivzBEZrSKa5TDjpTFnT1hI/B3UOcWWzZqNPXAi
	 29pUhUV290a56V9jUhlYks6KcuEbCdmfRxVW19NqFGH1TGCoXYYhvJU3QcG8TQtAWoYwY
	 MeeYQdogztz5Ua1/F8a8qrfxI+kJHqoijvHOTPOyDMDcs63edsU76ucc+7iDxJ184Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750902;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ACuuk6Ecl9riaFJuQepRM6DWphsGscavcxQcVATWL08=;
	b=xl25LnscxUWMBg5s/0TrzcoYDrkT9kyfzHuch4Ee8zstjZ7FmUNu0PbVAG2i5CaPlpvV
	 WCaN6sVybyQPEPGN2XWKu+KRAmfTn7XZyCd12TdwiNVo1I5KEnUFZ6u41Z7usn34VaZyg
	 2ftZ9BN6emWLdMhXLVZmSIw7C6cy92hOghP3QpyfnISD6z3zR3gsCS3JHI3qL8mlHXiEx
	 Z7lLY316yIVYCg1TvVSiE6cVkIFWkQqr4BzjZfrPAhLvknf6ym2Olh+mw762fkMrERFiz
	 TDEpV925gUvO5rtXELOes+p3Mxm294aPpNKHgNvjSUjHwyMdXCqpulat76N4U0t43VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ceHVGsxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C578606A32F;
	Sun, 20 Dec 2026 07:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ceHVGsxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DE61F000DA;
	Sun, 20 Dec 2026 07:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797750902;
	bh=ACuuk6Ecl9riaFJuQepRM6DWphsGscavcxQcVATWL08=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ceHVGsxzEpW11ueeoilbrLqirmCAzwgxRz2wTDvBgFYpEVFKA1+eVZMyek4Rku7BJ
	 IoKF5sgFbGBPjuyjo8Q4R8bRlN7kHDne5iN1tNJWjERyU5zvoBcwBchizUy44QVvg7
	 lngaUWUF0IDVjISFHFY1sG/3MyypxcZf2BU1XaWk=
Date: Sun, 20 Dec 2026 08:09:50 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: =?utf-8?B?5YiYIOemuemTrQ==?= <liuyuming918@outlook.com>
Cc: "cve@kernel.org" <cve@kernel.org>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [CVE REQUEST] netfilter: nf_tables: slab-use-after-free in
 offload stats dump
Message-ID: <2026122055-unrevised-parish-4609@gregkh>
References: <MW4PR20MB5398D907B853A3AC152652869D5B2@MW4PR20MB5398.namprd20.prod.outlook.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <MW4PR20MB5398D907B853A3AC152652869D5B2@MW4PR20MB5398.namprd20.prod.outlook.com>

On Sat, Dec 19, 2026 at 05:59:55PM +0000, 刘 禹铭 wrote:
> Hello Linux CVE team and netfilter maintainers,

<snip>

this is not how any of this works, sorry.  Please read our kernel
documentation for how to get patches merged, and read the documentation
for how CVEs are assigned.

Best of luck!

greg k-h
