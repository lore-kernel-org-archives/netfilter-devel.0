Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797392462;
	b=swLYXoksdkrP/ozupbf2M1xLHvP8j0dsmvxzpb/x886XjjpiPPaRgBUHH+xn59hiL9+3
	 8HVoV7lNw2Bp5FjEn6m5cPiWzMW19LReVBDuwvs2bM3NArFFm8tSzx0WKv6UPMCTU0Bk6
	 QVXl1cZdbxQJGDRzl6m6JO/FYYBLb5iqJ9EuJoTIlq2U4lkiP/D6XRWPqT0KmQPhc30lH
	 sStK9qXW4K0rHala8vkbmf8M+lcedro7JGcep/UFm/P90Qs0wM7akAeksz4bL4AAXpYZS
	 0UTLfClYhWZkSZf4XsfCA1ot2wgX9fIAdmNjA/JmZ2+bqau6plvGZ59EHkQ0uL/dKVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vWbhLzWQfAIWJd/9HOuONnDS4ia5W1dRkkFRDqheZIo=;
	b=uSqnaAZoxHXwj63Ax+nOycxqyniajl9wt61SCk9fhUCKt448H5Ce03Bqcy6ES/i/o9q3
	 CPHcpR0LaLcOiJDkBsxmopKh0GDgFMdEq/hkJf3THoTrVvvrSg+iD2O3S4mi6nJ9lVahg
	 hYRrKJ5EWVzf+dXJe1Ys6fM13mJptyoPRPqJmI4b/W01HOndVZlAmpkWfC1ScfC0aYzV9
	 8DqlWIy/vLoHuheVlt80KEvCHNVDGxX7dyFmztdSDxFHRAK7uuvJNBbb2buk1lK9MfpE3
	 ds59XJIdO8Dynz5GI8lTns1Yc1geE8rSNoJwdD8MtihF+673yURpaSu2JDiqmQh4rWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ro3Y4loX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1A2606A31D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 03:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ro3Y4loX
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1641921c88.0
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:41:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797392461; cv=none;
        d=google.com; s=arc-20260327;
        b=C0wuRi7cu8KZ3H4B+cSzBI4ooUpCV5zdlH6fcnYgrBqenBzGys6x9bIuQ1e6OBBz+W
         sWOQ8oo2cz/mrX2WKo53USwU+QarJu7LSsuXsI3V4e/n/00eyxKctoizOdSikBIdFjRq
         29L2ez4L1WVkZ98g2KHEhN/rfEkfy96q4q3v1aw8/3bL170JLazGbrYSpLqgnV/RevW8
         KAnYY7UEacJ9xnxoFpYAfp3k2obt+VGhn8Z/xj+iDbti7XukXyNAS9qsVtgmuFBmUKtA
         FnIGM7xP7vQznDCGz8H56imSpXkGLbCIuyG6Z3rg51y90jieYtulv5KtwAKXN1mJ/AVM
         t8Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vWbhLzWQfAIWJd/9HOuONnDS4ia5W1dRkkFRDqheZIo=;
        fh=EKklJEo3oOFpMRdqaj4HR2QUK8/vpPZYD7DoEgypXmk=;
        b=G9rIvhqOU4FlcsnT9tVEXgEI0NsnhWW7Ob2XPmL7BYxLc4dj78tZFuOuUc0Bw7DDHZ
         KLcpeSBdDcHEs1GdOzRDVksPhoW8MEGKCzV6KPbRmJlAiLWkx/8d8DkjhzmHehpSPaXg
         GTJkc7l0CFyll3xxC0fXyDX/iELUKESjXirpHMrIpo+vTGcBpAm1UQTnWM/3PgxwmTx2
         s+Q3chNOI5EfJfzdiWiqTfPe9OUUlR5fEZG7UPFfumVKkRB0gbHkOorpUxFz2A503znY
         DeiK6QTG6Dus22du8taZC3X0HYnYG7OOYccdQ4YP0MBJDljfIqqBlH0ALTcnl+6ZAeLC
         sKqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392461; x=1797997261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vWbhLzWQfAIWJd/9HOuONnDS4ia5W1dRkkFRDqheZIo=;
        b=ro3Y4loXKuDkogwb6T768gaShgua7HqEcFTo+/Z1RSVWsD7i95F+xoIKZBffBrv4TV
         01u4Pnl8ynx1bIh92IWOpMOfd7T3cMUhEJ7Wh6IPZ0D5XXX7PJX9d/busbBa+ImPMdEG
         oHZdjkFzBlkOdKLy/LYrbDJuXfJeRGGhr/Wqz/b86267INFQ5VTKfArlKNvzFVarNdBL
         ta2lhvvoVDgODSkSCgNEF6BMy+NuXv3D+zjBSuLkgserhxtWks7CETd/Pt7wvLkSpBAl
         uM4iOC502K0wl/jnPw4bgkkr21DTGXe98Ap4eyiAoPafr0QbULuUM5/TWZiWL8p/+u75
         xo7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392461; x=1797997261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWbhLzWQfAIWJd/9HOuONnDS4ia5W1dRkkFRDqheZIo=;
        b=ERdAV7TLid4dV1lOX9fZgt7kh/51WRcrUaWDLzGS2Gd86aRql1Q5VPN66qyuxvTWSr
         yiQPoIIs7uubNtzOS7We8Wwv5tvditOzoi5C7GMHpDosZnrAlhEeL/D0Dczil3zxpWgv
         88W2hai4lxjZ7XMJSfvy2GYNDPxjx0CP6ZOy0fcoXywiYn0jP+6tjtk+7Y9ypRB7fdUE
         x6S/sWtifQo8Nwq3Rqj1wQ/5RLRBxnOmwu2qzzXcvQ8biLUmxvE0YHSd66FppP/dNYxl
         ktPCPPypW+nbtUWgI1mRaSiAX67JAZFLXUtVU+XiNIiVCnkgAQxjzUGKe8nYi8wEinvy
         f5/g==
X-Forwarded-Encrypted: i=1; AL+hErG20KBmJEQN2nXZe5qb0qGNBtEON42bDS2lU1SFPM28M97E79Mi83JojSJa24TxHVHVm9rw2BB3BhWjoKW3IVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjtriRaK/Jrcmojz9zCN6XKVd15Wio7tqcHxCb5QE7BKLvmCLz
	sDssog23u1ouTbevYya/N6M44ALm+i1UwQQk3mY7c/uLs2H34ZFBmF4plSj5q4aE+XfFt0emZP9
	w3uimskHZU1VRWYiPfGnQ6n8ii6sQ9b8=
X-Gm-Gg: AZFdTZfw8P6hdQ9A+kkU8zIFx4GsU4Ce7g3zNvy78uKE8b21gl5fCZn1PvKKNc5qbDG
	tYcZEbDvYbH6vgYwsRhysEV0DKqBow6yGUWY/Y8yj1jmYrqQlQFRn8xl9/QWssE1d3t/tsorPfq
	8pdjmHuFvNnOo5t5lXIssS8GFdfwKpsEBHFsXAsJloa0zMrsOpRg5VNmLH+oIeQYZvo06C85UTx
	ImjphN192xuFqpl2w4YxoohHYrf2pKlqL8SgslDeOUJH0tCU7QUldbpn2FuSfZEiZZep1urROjR
	P1M+9VJ7wf9HZnITrOEVgEBhes6aIi0f54eFAX6BavtBYIck8ruk4rS2znglEIeNrUthpeOwCVG
	rocN0VMp1d7iJuvbwirAtvFHlJ4i5FoDN6GUTbLuPnpvGa0SbKv4UPih5
X-Received: by 2002:a05:701a:cc01:20b0:14d:c7ae:85dd with SMTP id
 a92af1059eb24-1b8eaf720e0mr874009c88.7.1797392461339; Tue, 15 Dec 2026
 19:41:01 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215083850.2124079-1-quan.nn24022000@gmail.com>
 <ayEixfohr8fMmCCc@chamomile> <CAPdv2cuCRYOqW8F1FwcWAE22bxckC0Wz7geCNyEV5ZyVwPqzeQ@mail.gmail.com>
 <ayFxhyvixGQGNW2F@strlen.de>
In-Reply-To: <ayFxhyvixGQGNW2F@strlen.de>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Wed, 16 Dec 2026 10:40:47 +0700
X-Gm-Features: Aa3M54q8GQhkBX9g0gRkp4CEEik7j2lYoCfK2RCggydVjz_JpeFhOp57cX9pl8c
Message-ID: <CAPdv2cud=49pqF7pfQUEpWBLVbnh=oTS1iA7n2zcj0qxnjHpMQ@mail.gmail.com>
Subject: Re: [PATCH nf v2] netfilter: nf_nat_sip: try the next port pair on -EALREADY
To: Florian Westphal <fw@strlen.de>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, netfilter-devel@vger.kernel.org, phil@nwl.cc, 
	coreteam@netfilter.org, katrina.xiaorz@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Florian,

Thanks for the review. I sent a v3, the changelog now has the test
information and says that an LLM was used.

About the review comments:

- Attempts: the search is now limited to 128 pairs, like
  nf_nat_exp_find_port().

- Two media types on one port, and the port of the server: both comments
  are right, I could reproduce them. v2 announced a wrong port and media
  was lost in one case. v3 only tries the next port if the existing
  expectation forwards to another endpoint. If it is the same endpoint,
  the port is kept and the expectation is shared, as without NAT.

- NF_CT_EXP_F_SKIP_MASTER: I kept it, v3 needs it to tell an identical
  expectation from a clash.

Thanks,
Nguyen Nhat Quan

On Tue, Dec 15, 2026 at 11:57=E2=80=AFPM Florian Westphal <fw@strlen.de> wr=
ote:
>
> Nguy=E1=BB=85n Nh=E1=BA=ADt Qu=C3=A2n <quan.nn24022000@gmail.com> wrote:
> > Patched, the INVITE of phone B leaves the router with m=3Daudio 4002 an=
d
> > both calls have RTP in both directions without loss.
> >
> > I can send a v3 with this information in the changelog if you want.
>
> Yes, please include this information, we are flooded with AI generated
> patches and its often impossible to tell which ones are hallucinations
> and which ones fix real, observed problems.
>
> v3 needed, see:
>
> https://sashiko.dev/#/patchset/20261215083850.2124079-1-quan.nn24022000%4=
0gmail.com
>
> Can retrying on -EALREADY turn colliding SIP packets into an unbounded
> softirq loop over nf_conntrack_expect_lock?
>
> (there are more AI comments in the link)
>
> Thanks!
