Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931239;
	b=TXsu/+YbCNnl8IVSs6arNXGhx7pAoG9nzKG9/0q3ExbKnVH9QL4Y6m0mSgwXC+MJzSG6
	 OxfOphJCcPS8T7lmdA5Zb4x72vjGrVgJE6rQwQAXRsCX1Q504S2AgVSBGmfYr8ff790Q7
	 TUti0NlOgFq+tyU6sQNcUoi6jKnoLcaOMlHi3Aukmcmaescuk1lIDQCZ6S07Qn2nYDhcO
	 UGdPKsFDam+v7hY9UTU7tuukCiCfw+wWPzFe9uZLwcBrDFJ2XwSr4neuvFKZcnGQqZ5yQ
	 CNi7mndcnONVDNwh8+4zPZfZ2WBpRgfJQxP3wCZzhDwRggG2XuqEv6EuoIDDA+DCMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931239;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MIFT9jcnhE297oVSfR4ZHg7dt2JPKTREKFX+Uc3FZHI=;
	b=RnCEYRNbGCxdKglfd7JNhduNtU51lwGiWBpsztnAaU+IdgwQlss+kfQ75xAykZ3IxTke
	 qRSPalYNfqveS9y4Y6Igo3mMn8HxuD4lcHKWjl+5hG3k3jkYVMyCYeF0XijUhXLnXzOUX
	 ZdruGmNuRCZgsyIQx5PTAM3BXfUvzxe5im6RK8dMW8eWIpkud/mrqjIk9DJS1U1a0AJCP
	 88NmzwolqY5wRoRRQtI63pbN7A5mRYoOYdmLUptP+9iOEShJgLYzojsunyAgf7Qg32MrV
	 mIAjODnhrFZnZbZnMV190LVTshX+SJ7qC4zT2jTiC1PHNOjODfLxwWcUngxDBP0ndWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pKvF0ivb;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C557E606A31A;
	Tue, 22 Dec 2026 09:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C557E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pKvF0ivb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pKvF0ivbIAWNXkKdTEbltFMzMXhMtq67t69YY5ZwlPzEdtXCB2SPdTBQ0oP6XstPtNx8JzftBbgOP
	 I9zDjkxC3cnNKpK1fWARHrQJKw5lXGtgbCBD618itAQbXv7E4CwcLCIBkjtNlK4/yTZORfJk5IGLNZ
	 lRRHm3o6l+UVCT/U=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b2a40dcdb3-22dc4;
	Tue, 22 Dec 2026 17:20:28 +0800 (CST)
X-RM-TRANSID:2ee16b2a40dcdb3-22dc4
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b2a40d6c70-6ba8e;
	Tue, 22 Dec 2026 17:20:28 +0800 (CST)
X-RM-TRANSID:2ee66b2a40d6c70-6ba8e
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com,
	netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v6 0/2] netfilter: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Tue, 22 Dec 2026 17:20:20 +0800
Message-ID: <20261222092020.523483-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218074911.62758-1-ralf@mandelbit.com>
References: <20261218074911.62758-1-ralf@mandelbit.com>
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

thanks a lot for the review and for the offer to review the net/core
fix - you will be Cc'd on it for sure.  Having it independently
suggested by you is a good confirmation of the direction.

On the churn argument: I hear you, and on reflection I am withdrawing
this series instead of sending a v7.  The caller-level fixes stay
correct on their own, but you are right that landing them into
netfilter + stable while the net/core fix is on the way creates churn
that Pablo should not have to arbitrate: the blamed commit is 10
years old and the bug has been latent all that time, so a few more
weeks is not a real counter-argument.  The withdrawal note follows
this reply.

The net/core fix is being submitted as "[PATCH RFC net-next] net:
handle LCO complete checksums in inet_proto_csum_replace*()".  It
keeps the seed semantics for the actual offload target and for the
SKB_GSO_UDP_TUNNEL_CSUM seed, updates complete checksums in place,
leaves a zero (nocheck) field alone, and comes with an audit of all
55 in-tree callers plus delegation patches for nft_payload and IPVS
so the open-coded call sites move onto the fixed helpers.  Your
cacheline point is in as well: the offload-target test runs before
the GSO type check, so the common non-encapsulated path never touches
skb_shinfo.

Both v7 points were fixed along the way and carry over to the RFC:
the target comparison now runs first in the predicate, and the
Signed-off-by placement bug (git am dropped it, it landed after ---
because the commit was made with -s on a message file containing the
changelog) is corrected in every patch of the new series - good
catch, that one would have bitten at apply time.

--
lvjunyu


