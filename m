Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535576;
	b=ucf/vyaPfI/QBOQVgHspbDjUAEZniC+dZifzg8dMRQ7WYBQQLvE7/MWjdMrkUC1lbcL1
	 K/0gwAQExnQ1LDpPG4Z/YfIDPoPYmfy0j/9qf0A5IKsbIrddoinjTqvw+r5EPJo3NXaBZ
	 wmlRLCpY3goToX4HixMPDaFL6RljwYO7Yj7kVrbWeD+ugcYYQsxY/PxTSP5+msIfkOcgN
	 CnoGY4I3ljjiGkb+LG8al2qvx5sXWa2zWzb8h25R1pUzL9GGX7+eOWIobAHQ6Umlgeqrc
	 9rJz19rVdtrMJslu+XaceOKICBeXdUTizVw27U+zmAsTg+X5GOqp44d5l/gpJjTPAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535576;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vn7+DxIpcwqA6h2iLsNDqFRZqsqemuXkjO95QIkHwzo=;
	b=qMLaGXbqn7loRXrdpJN9R0Qp2XjAaccTXnuzRUglbHdnH4Ndhxr3s33vpcohSDf98jMG
	 sZ4J2mhxCWiAWDRvVSl30A85YMEd+Mv89mwkg1QwoUYZoh6ZIIL1LzQyiN1j9ZcDSDsm5
	 8KkLeFX9IyVD9FyqpT6qsv6U+X8wQh6epNnEHlEAPWbeeorP6Th/Z70PndQhxB5/DmbHM
	 kSSKz4xeOvAcSZpgnj4crdlcVbGIWuTS5L2swaGK9dVXy4PgwtcPC+u9f7LLh2vF+0BY9
	 tPk2KODKpXFtuzZukLagDkIEhie3bKIxQhLNqQJi0hfCk1oX3gcIhs9GVebURNqcm1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qAHyabWM;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D2E1606A31F;
	Tue, 29 Dec 2026 09:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=qAHyabWM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=qAHyabWMMg48tkqrwPsN80l1Z9nqrNh6s1DwuEvF7VBDnciu6L5eUVci02a2GnrHip6WUJ9gL4Xm7
	 17U581nMZl1o9Vm1NkHG/YeMi0LwpqgPE2W2LfbhnNkQKUQ177Cssw0tYfItBGlCa9+HbSw07c8DQY
	 hVhNKrifQmrf8UxU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b337995ed3-5f1f2;
	Tue, 29 Dec 2026 17:12:53 +0800 (CST)
X-RM-TRANSID:2ee16b337995ed3-5f1f2
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b337992c7d-74f82;
	Tue, 29 Dec 2026 17:12:53 +0800 (CST)
X-RM-TRANSID:2ee16b337992c7d-74f82
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	fw@strlen.de
Subject: Re: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 17:12:47 +0800
Message-ID: <20261229091249.1523110-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228153148.708591-1-ralf@mandelbit.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com> <20261228153148.708591-1-ralf@mandelbit.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ralf,

Agreed, and thanks for the correction.  A valid UDP CHECKSUM_PARTIAL seed
can never be 0x0000: udp_set_csum() and __skb_udp_tunnel_segment() store
it as the complement of the folded pseudo-header sum, and a non-zero
one's-complement sum never folds to 0xffff.  The skb_csum_is_seed() check
at the seven call sites was therefore unnecessary, and on default nocheck
IPv4 VXLAN/Geneve it loaded skb_shinfo()->gso_type on every packet.

v3 gates all seven of those sites on uh->check alone, matching
udp_manip_pkt() and __udpv4_gso_segment_csum().  The same fix is applied
to nf_nat_mangle_udp_packet(), which had the same zero-check gap under
CHECKSUM_PARTIAL.  The existing CSUM_MANGLED_0 conversion stays
inside that block, so it only applies when a non-zero UDP checksum folds
to zero after an update; a disabled checksum never enters it.  The
comment about a zero seed in patch 4 is gone as well, so the two patches
no longer contradict each other.

Thanks,
Lvjunyu


