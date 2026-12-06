Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594044;
	b=F5goIaMCUjISf+TZhxzqsL4H89Ike00EfXRNIKIcTZtgjIzCycC7DInzt2xHNHmK4h2l
	 O8MrOACASFDBts/oZfIKdSkbXfl2KGv3A7SqTD9TbK9zk8G5A8w6fhIKB42pV9L9I+UiE
	 1hrUNc9vg2Ib4vt3KjPYVMY/Stx/x0A+DNo7q8Wk6t5X/amvM0UW8ImVHY60mJqXMe6Q8
	 NJcYeuqWsLcWgtr/R11iitDDL0GJEYdILM63uIh1Lyps6hHxfmNI/u0OutJRY0BetJiO2
	 aeP9Z62TPuv80iRcyatH3IQDZXznNQw4xUw/y2+IIt/F4YAnim+ipvwcd1kOeAJnIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
	b=Iw0YWvm6F9G97oUarrJAXgi6VFU785lqK11Agz75gZtFR4ckq7jae3CNLOa8B+q9QGZE
	 H15ey9PzyNeMsSU9Ov/j/o/a3JyqFCo9F//0/Bm8RZsmpqY/WuMdqXGKgCi2KUOnGGUqt
	 rCEkZwsP/itjco1hQB6vTYdpaD5gc6EOHLmgo7hxZGcv8YMFjeJFYEQPYCe3I8aeIrUNh
	 P+d+Ad53Tg6Isfh1+3nDzT45LgqWviJb7a9D2Kts0If+avoli+i64NYNw64A/tSejlhdy
	 T/bVEP3q2nfcCzjqQVaeFWVBKkVbmtc7x5XfgWCoETHRmo7R0/qiYlL8ZWU7NPvZETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPG+5YbM;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E9C606A322
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 21:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPG+5YbM
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2257766f8f.3
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 13:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594043; x=1797198843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=hPG+5YbMMK5ZlfJFedT/ZPVax1PWRUrNri/28ZogEuoP1Q/cKrBRoylY4X3F2trspk
         R6AcsDmMDlIIXuKdWmBVXv3uF8Rffm9L+21+aURril8fZDTH+ZEB3jX/nnRA3WF9qPSh
         zfJ/gYw76G1iCZ6ZY0N7eyfj4RQguEfeCANXPB06zjOJfKJLPFYIaXcAPXoMXOZG6EHn
         8a0IgNMk4AFFXcShuncOA2kkhc3iDEr3ez6RzEbyuJdjuIZFvJzgEKWp1AlK7vB8FY8I
         qfGe0pkNqlkOsYdGPC9bLkMiwPc4Ae2ZFDWEzCEleZnI2j7BnqFe5IONCvh9Lfy6u8dj
         r8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594043; x=1797198843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=k6pa9D9WmQRAyLb0G4mVZ+q8w4ZqCbEZbG6gOB5Zz0GOdlsSYEOxofSa7v2VuJUb8C
         hsDq2BrkDVa5OzKqo3zmtuNss16jaVlOnafzRsZ4X3h4CU1jtYTuXgo+KTSppFKNlXuX
         jn8VSt/4b6PC5Q9m9ZJW2gmEJzPYvXUAo96peSCp+qQWdVYClePmRUXoAj/9QGXxUfVk
         m04uFv65gHkSMMGNF98pQy6S+AtVXaibfs7/EI7nyUNLQKag3N8Dfq/g69kObbVbyvI4
         jPCjNejDkwAYAC2uwBRQlEEUJVZp+6NlCGqIkjjG7Pn+v8vk1huhhIEh/dBfvg7o+5ZG
         x2Xw==
X-Forwarded-Encrypted: i=1; AL+hErEBISJqCraOTpHjXb1hDo4KPjN6sgNdJSRxIJKh21pzvICLQnmFNSlNIsSsFRInTXZG6OvuXc2htdDfzoja0GI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UWpGB1a8Yvcbz7i9TViBjSThBAPsylUOSh4KcbgW/j2HeQHLq
	iImveIjnNELBBqh7DARZP1NLlv8CIM6L37+jgazh6V6BQ2Ty8JwjJCGJ
X-Gm-Gg: AZFdTZdO1c49rPzT8aPja4U4/2rdFtHp2lwaNbMoetDbtBy0/BPtFYESPFWwKPT/7vd
	zVpcxyK+LjbSttKEiiVgtmL4RT03V37epU3R52sBx8L5w6RVysdj5she9+n8INnOhGqD6FhN+7W
	Eg2HtPD7wYjVlZ4DdzG9z4qe0Th6XXVgttIGmZ38tBC9ot0glGMI4XDyAolFlYw7PltTHk1E40t
	+HycyG5wIC/4aat7dXCUD4mNIzBSQ0HRUmCda/kZrJFD6I8aR8BwxivGie2glGaCE6UkZgtHFWA
	D8W0I2gSc00T1+qiJhgK1DJX7b4kSyvCkWXEuwovPJHZvditbcteiK4Fn2Ni8Lu0iEgbY1jBe/v
	5rs01H7aVEklTVgUECHor7klHrc5y8arjAryTA2GOVNnzmuE8qvrZxOP5Cjwp9nNS62pZYY9PTW
	bMjhQqlsCv4LRLfKsXUwUc2p/vQXdK6wj9PGeGNbK3VK98ED9mvapNVZBM5vCg/KQIQzum74nj8
	Pk3JL/xyhM6yeO3XS19xObMYe+NKNOoX2v3vWb+1d2KUv80pPgj7vl77IcP/2ZJ6VOjZjRIGbP8
	K72FO1SG6wzAGH1MibIKuvfXjR47D6Qpo5KEqyBmb8qjlAGfUP7qRHMddTFuBYBM8P+yE9Kgvib
	5
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr173854105e9.28.1796594042752;
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm372300585e9.2.2026.12.06.13.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Thomas Walsh <thwalsh@redhat.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bernhard Thaler <bernhard.thaler@wvnet.at>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag on refragmented packets
Date: Sun,  6 Dec 2026 22:53:54 +0100
Message-ID: <20261206215355.93487-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206193504.256703-1-thwalsh@redhat.com>
References: <20261004212429.3648-1-parri.andrea@gmail.com> <20261004212429.3648-3-parri.andrea@gmail.com> <20261206193504.256703-1-thwalsh@redhat.com>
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

On Sun, Dec 06, 2026 at 02:35:04PM -0500, Thomas Walsh wrote:
> Prior to this potential commit, when bridge-nf-call-iptables=1 and
> bridge-nf-filter-vlan-tagged=1 are set, the first returning fragment
> was untagged, while subsequent fragments contained an 802.1Q tag.

[...]

> Tested-by: Thomas Walsh <thwalsh@redhat.com>

Thanks for testing, and for the report.  That is the pattern my
reproducer shows on an untagged port.

Pablo, Florian: the series still applies cleanly to nf/main, where my
test still fails without it and passes with it.  Is there anything you
would like changed?  If a resend helps, I can post a v3 with Thomas's tag.

Thanks,
  Andrea
