Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931250;
	b=CL4N3mIxWSMPLmsDi36DQTN1EbHMSQt1lGpREol2Cxcaa9txLdss3K1sCLzO0MR6lLU9
	 j5VTWXxv8QZu/Efk0l1YRc8jnPYalZHYpvX0ywFt0v+RvDuYeWd+tUeogTWDfg6YTHvc+
	 ZfxEQASfNwH3UMsChtkgsihFbm3O7aD5HJPmPnHWbedANEw7OjuZyYPvkWTazK6+8j3ww
	 Yfk+2OBSwoxq0KishB/Rxp3SUDMqes1hdj4dcwBVwOM3Ad+2j695NpgFdyWc5pTM8LN4d
	 4pmzwWD6GpgGX7wQ/kPziabb/jZ0RdmqSQxYv6Z9yOrVtnkSLqAxXIKNQnuQImd343g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931250;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nSv+rM0a42cA/hNi89YXh0R7nGKv1m4IzxjECMzCFgE=;
	b=4OzHaY2XViOaXWYE2poCx47g1kCZJwqKCDXBR5u7+yWCavPWitdALwvZvsKFWP8dDHY3
	 iQGI5BrQKZV+ZghTrAo57p0LnagbupbVNOJybn9QvuqgpQ0q3n1mSBFjcKMSWZEosQt4I
	 7YN0fJsRbP/j0RCChbPh/O0xba61N+DXhYyGGgp5+tjAyqE3VMOtN/lGMLCDd59ljtfXe
	 CPVXeHOSeVr5cIefNDKvk1LzQby0aSCiRi1m/sG5MzSmhd+XYqBxLpqFDTapAZisfxG0Q
	 n1zuP2rFb+a1hCvPGWBGp8SD7l6djbk1WsKeThguqbyr7zYqs0yMM7QjSpZ3JXHluDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ptswZ6wz;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84CDE606A337;
	Tue, 22 Dec 2026 09:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CDE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ptswZ6wz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ptswZ6wzYA8rweRjPXzZ3X04bvCzXvtcT9gTkTFTzVWZTaUc2x1HHmgjAgCghmd3p+9eHPJOSuQfS
	 XEiFmNFLZp0Yj9DY3AnTiicBW6MO3rLp/lmE68pOqSTQRhizKJu0qgfJerejM5fUCOg1Cn+2pfCxjx
	 uNbAopTWNdqvIcaA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b2a40e8157-e6c88;
	Tue, 22 Dec 2026 17:20:40 +0800 (CST)
X-RM-TRANSID:2ee86b2a40e8157-e6c88
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b2a40e44a6-10dc1;
	Tue, 22 Dec 2026 17:20:40 +0800 (CST)
X-RM-TRANSID:2ee46b2a40e44a6-10dc1
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu@cmss.chinamobile.com
Subject: Re: [PATCH v6 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Tue, 22 Dec 2026 17:20:34 +0800
Message-ID: <20261222092034.523533-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179790720566.3133.16978575382806044617@kernel.org>
References: <179790720566.3133.16978575382806044617@kernel.org>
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

Thank you for the review.  All findings are accepted, and most of
them are already being carried out - the series is being withdrawn
in favour of the net/core helper fix this very review asks for.

On the Medium (fix net/core instead of toggling ip_summed per
caller): agreed, and that is the plan.  Ralf Lici independently
suggested the same direction during review of v5/v6, so the v6
series is being withdrawn and replaced by "[PATCH RFC net-next]
net: handle LCO complete checksums in inet_proto_csum_replace*()",
currently in final preparation.  It covers the points you raise:

- the helpers check whether the updated field is the offload target
  before taking the CHECKSUM_PARTIAL seed branch;
- the target test runs first, before the GSO type check, so the
  common non-encapsulated path never touches skb_shinfo - your
  ordering suggestion;
- the seed semantics is preserved for the actual offload target and
  for the SKB_GSO_UDP_TUNNEL_CSUM seed;
- an audit of all 55 in-tree callers is included, and the
  open-coded same-pattern call sites you list (nft_payload, the
  IPVS UDP handlers) move onto the fixed helpers through delegation
  patches, so tcf_nat, OVS, bpf_l4_csum_replace() and ila get the
  fix through the helpers themselves;
- the same-file gap you note for tcp_manip_pkt() and the ICMP
  handlers disappears with the helper fix, which is applied where
  the deltas are computed rather than per caller.

On the Signed-off-by findings (Medium on patch 2, Low on patch 1):
correct, and simultaneously caught by Ralf Lici's review.  The root
cause was making the commit with -s on a message file that already
contained the --- changelog, so the tag landed after the separator
where git am drops it.  The replacement series has the
Signed-off-by above the first --- in every patch (verified by line
position).

On the Low (comment does not mention the GSO seed exception):
agreed, the comment overstates the predicate.  In the replacement
series the rule lives in the helpers and in the accompanying
documentation patch, which spells out the three states of a
CHECKSUM_PARTIAL skb field (offload target, GSO tunnel seed,
complete checksum) and the GSO seed exclusion explicitly.

No respin of this series is planned, so no cross-review request
follows.

--
lvjunyu


