Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246163;
	b=RX2f0+Ny3NHIOYi8TwnGcDHeXY4x3WujCrjpZXYOG0yDcYRBfJV1MufrTBDdBbQE+Ppy
	 veq4+ndKThYOtkA49xNzJwPj5ZHAT2WPrCnc1yDRxUGYzVLIhJzHM5OdZ21CvA/KMk7+x
	 DyA0u6vfGinRsy+Ylh/O2UxFis9XZM+KDLUoB0Jquv7mTyQW6bm7dWEUOxU8lGB3KGuHH
	 3lytxH/UEGUiXwT+35LrEGqU2eeOD+MVEnea7AuDNZ6eIXArlDLPLfXNFngodv3kuyliZ
	 2Af6pbIXqY9Ia7268LE0qB/Z70Arhx4hg9+oYC9PE1veyeamPR2HLdH2lOOmtVEwNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246163;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PW2MwPC5fYBIfVYVhPtiGTWMZ9tXCu2B+VlzuG4oQaI=;
	b=lwi/bzqPhC1i3nYor5vIG+XTOXtqWLoAl984+PMlQJ4UFNJxwjkHtSK16ALEG+vYMKF0
	 5cy/eebYceCJUYjicZDP7IghiQxsvtKpvIYrqQPkcYdnd8kRmxFOZeyE+lO+YoK8SdDJt
	 hsC+FUEetIs/PPkP9byJSUi79aATyB+9jN46IRGBAARUSodzZmCzJIJwWq62+/ED7unuu
	 ouaR5VGpUlCdMZZnzpaHO5sy2DVR4eCJlvAxVzjR5/jhCfJ8ZftJk4sykGVrhmGiKpCE1
	 j/91GAVxMJxKQY/i9z28EcU5+9AvHEen0N1cErrJt0EbnW2tte8esXknBeo/6vrrV6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=RhtCO3FO;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3021606A31D;
	Mon, 14 Dec 2026 11:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3021606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=RhtCO3FO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=RhtCO3FOXOlL4M4qskw/LAMYxyGCR/NIyWr4PmJ4h4eA9G3G7ssDugXROlTD4LPoc6U+3/Zslt9ac
	 wsYRdP4iK8aahBJHG2emNk61Ue2Uc0wZVFy4vSBviDmH2tmfOOb6NX8O+hvAXSP7gjB1Hs0DX6MDrO
	 HUCFNROoK6HEF6z0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b1fcccd562-c97de;
	Mon, 14 Dec 2026 19:02:38 +0800 (CST)
X-RM-TRANSID:2ee66b1fcccd562-c97de
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b1fcccb310-2c5a9;
	Mon, 14 Dec 2026 19:02:38 +0800 (CST)
X-RM-TRANSID:2ee56b1fcccb310-2c5a9
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v4 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Mon, 14 Dec 2026 19:02:14 +0800
Message-ID: <20261214110214.103002-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179637739377.3146.14147716671486576035@kernel.org>
References: <179637739377.3146.14147716671486576035@kernel.org>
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

Hi,

thanks for the review. All three findings are legitimate to some
degree; here is how they are addressed in v5.

[High] Root cause in the shared helpers, other callers affected:

Confirmed. I verified the four call sites: the UDP case of
tcf_nat_act() (inet_proto_csum_replace4(..., true)), the OVS
update_ip_l4_checksum() / set_tp_port() paths, the IPVS
udp_partial_csum_update() callers and nft_payload_l4csum_update()
all make the same seed assumption under CHECKSUM_PARTIAL, and the
lco state breaks them the same way.

I would rather not change inet_proto_csum_replace*() in this
series: the seed semantics is the documented CHECKSUM_PARTIAL
contract (Documentation/networking/checksum-offloads.rst), the
helpers are used across the whole stack, and tightening the
PARTIAL branch to "sum is at the offload target" would also change
behaviour for callers that rely on the current no-op, so it needs
its own series and discussion.

v5 states the scope in the commit message: this series fixes the
conntrack NAT and flowtable paths, which are the ones covered by
the reported repro. The other UDP rewriters (act_nat, OVS, IPVS,
nft_payload) need separate fixes, which I plan to follow up with.

[Low] Fixes trailer cites the refactoring commit:

Correct, faec18dbb040 only moved __udp_manip_pkt() between files.
v5 points Fixes at 179bc67f69b6 ("net: local checksum offload for
encapsulation"), which introduced the lco state, and uses the
12-character hash.

[Low] Comment describes the offload-target test too narrowly:

Agreed. v5 generalizes the comment and the commit message:
whenever this check field is not the CHECKSUM_PARTIAL offload
target it holds a complete checksum, including the ICMP-embedded
UDP header case mentioned in the review.

v5 incoming.

pw-bot: cr



