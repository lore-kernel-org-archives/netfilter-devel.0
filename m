Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560466;
	b=AqhCUXklh1RoL0ms11EFv3jUvCAprsXACkiCJPj7pSeCwodv/S8oxuXp+X+n+Vx+f7C/
	 VA2Lreu+TLj8qffBTfKX9RpVO/9+nzqWupJCYm8dpzk5gwZxOSqkm3Xs55CCnasIuhqgM
	 CK2Ytg7N6VzxbwWiNbl3CaoYZBt8QgH5wzk1W4JZOVXhP2NFPEbTTIMni287jYu9+5CKi
	 WDHu9gY/hiSicBXmgPw4CprKkoeAkhvUy5OVuN2RP6n338He4kUAvuzx7juALMzhostzA
	 RvjHJbanc+N9qcGMzxlj6t8necxnqP3OpdZJNQwi+VqN739qC238is5tI+M2wJJKgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560466;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4syxMaFPjenVvk6KnJnkrriKpaSDk0wOn/zPC+XvUw=;
	b=182OqmlGs9xBCZzVSAVfNE6Be5zabchFidaZVS35NWKSjkJi2gvmZv0vt71nqIZIr774
	 5Cv9sRQBeJDJDS1i8UNPZIFWkv5zoGdSjm7l9ZGuWlyw7G+JDhGyMtA9fY/NUTRMvyVsr
	 qLtVQjdJKTiMq0BAkaGOzElQL4R66TJQxZAV0AZESb2yEN6QyYEVbzHeR1Z+5s+LQKujZ
	 Wm0B67AxCqIc1M/IYHEfG7O53LzK/UXr6P8zKmhq7yW5/mqAleooJHVw41hVB/alcj1iS
	 eRnwXAA6wMP8hfCdg4PBObImHBqbBgJl9FjGdhYcnSaXT6Gw6vzvl3GXclyTNO3JbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IEcuxK9q;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 061CD606A31D;
	Fri, 18 Dec 2026 02:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IEcuxK9q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=IEcuxK9qcwdO/+3+hGLoMJprXmR1tcj9xqYnWJ2M+vHfHvF9burcOa6XpVv9TjhZlYMYVRAimy+vP
	 VRXF71eRfCtA0/iVF5SERWqyhCjkT2520wcVNnMShoWEhcbCAy+7K43/w2THJ0g+gSi/2c6I98Xe7p
	 eXJFE0jIqtEe/3Ak=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b249885d3f-ed2c0;
	Fri, 18 Dec 2026 10:20:56 +0800 (CST)
X-RM-TRANSID:2ee66b249885d3f-ed2c0
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b24986e6a0-cb591;
	Fri, 18 Dec 2026 10:20:55 +0800 (CST)
X-RM-TRANSID:2ee56b24986e6a0-cb591
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com,
	netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v5 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Thu, 17 Dec 2026 19:27:37 +0800
Message-ID: <20261217112737.303525-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216173654.894971-1-ralf@mandelbit.com>
References: <20261216173654.894971-1-ralf@mandelbit.com>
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

thanks for the review.

The comment is shortened in v6 as you suggested.

I agree the CHECKSUM_PARTIAL seed assumption in the helpers is the
root cause and I have a net/core fix under preparation: the same
target-pointer discrimination, but living inside
inet_proto_csum_replace*() so every caller (act_nat, OVS, IPVS,
nft_payload, BPF) is covered at once.  It comes with an audit of
all 55 in-tree callers: the behaviour only changes for
CHECKSUM_PARTIAL skbs where the updated field is not the offload
target and not GSO - the two cases that produce a wrong or stale
checksum today; seed users such as TCP sequence adjustment are
bit-identical.  Your suggested skb_csum_is_partial() shape is
very close to what I had; I will take your ordering (target check
before skb_is_gso, so the common non-encapsulated path does not
touch skb_shinfo) into it.

Until that lands (it needs its own discussion on netdev), this
series keeps the fix local to the netfilter callers so the
observable bug is fixed on the netfilter path independently of
the net/core timeline.  v6 mentions the plan in the commit
message.

v6 incoming.



