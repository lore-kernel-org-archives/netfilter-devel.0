Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807144;
	b=qTyrXcXfCkIj4zTZBqtgWvk1kvL328WHANUpthRUiHYX33xLPyfPRXkevg1szHh/iuEB
	 SlSkAAzZ2K5m0U6/3Xem4Q/E8oHuNmBx3s2wgzLytqfQ/5Vj6EN9nn7UIRxpeWmiFQ8sp
	 I1kemawbm+WunbYPQEPkG7zWKwOD45lFqbct1XjKMPhAwG85JUidORrjOTBejMXxFqyDh
	 IM0+DUKndhcO9lx2FisFq8ote5oG1fkCOI7ZCf3oAEk/8PhNzd3wJgJ6rIZYnmcGMP9XE
	 c+hhF7SRUQn+ZHYLQbazi3mUsZvnm2hHLuSYeoaMpYDo4qghuw6krd80FnNTMYCV3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4E/MD+F43Zw8hz1OnJFWnOj4gxzFh4b2ARu7HqZ/Ozc=;
	b=s0Z181/vsnYXEwRwo/EKO4iowX9XXIQRSpgOIveaYsI/uRlmDZo1fvSjREIPy6VpheMp
	 Xb1Yv3rv0Nu2G1pn0D1qaV8lFitmEf9/nFLsyycEfFBPX6hvbSvnzOXma1iG9mkOEfx6L
	 ZkiBRdgWBtzlL8/HDFSaRjr5VTrIWMoDT9LFnFwqaMzfoB0haZZhvD8obhOj9jX3EDw6O
	 rRPVf/FQ2y6Vqwg6xLa4XalhXrInomLqHBmiFlkjqZe4fqUdbfctSq9huD3QD2AX49Zu5
	 SjlXEyEjHJ4eD342bsOOe3Y0ixe0AqiIpAJjcPb1X+F28s0PJJwRncqtEtodEQK3RGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTFah1S0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BB3606A31D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 09:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTFah1S0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso4066575e9.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 01:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807142; x=1797411942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4E/MD+F43Zw8hz1OnJFWnOj4gxzFh4b2ARu7HqZ/Ozc=;
        b=DTFah1S0ZVadSnSVl1R6giZ2sEUCmsl0fa2mv3nsEX58764rCILnctNL7qGvYF6nrT
         PMIwWrk4+3cfZRsORcA+qrrJofYFkEhBeM+mRSZEA1J/jNdYRvSGSo5kN95MeIgv2xOv
         qzsiGDNLOE4HihYVnYoRRFmvPCSSw/KG0UA/eEd8IiFg8usL30GcghNrBFimTlgdivs2
         MlAlJY6LuFdPYN4WxRN7rR92cqI9t20HxjGOIJxGjO4DJbmYTe5Bk9RhTm9770aaFca1
         77trXiZs0Xxg1b0d0PGUOgG+dhDcr+QXfTZFx8UoS35Zv55kYCFlzL0uUo9oUKZfof2N
         Eajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807142; x=1797411942;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4E/MD+F43Zw8hz1OnJFWnOj4gxzFh4b2ARu7HqZ/Ozc=;
        b=0Qo/fPWbM3ihMtcAoNFQQpaDnWdCH/vreMRpRMG+EWz8JYLikUplEE/l04L/bkr1Uj
         qzd2HL34MBtolA/ZRgQpwxBYBt0CM/Yl+22Dl7mybpsah6En0uhG12hjHyxTqP6Uotbb
         KtzEq7wA3VtX9M8RoYLiij5Q+J0U9h6rdq3kOWVYCVOqK51gPo4sx8cmVbKAtiDXLnR8
         czZLC9Ddgq+1sY6OUEvRdEccDOacbjXg4VydLwYHThQ0YjXWsO2TSl8L4M8JdM+sbX+Y
         OhHEtQZ3EarfUa6uTiqLXQdXe6ACgbqzJh9HqV+PygJbvYrP+YcLG8NjATS9KpuhY5xe
         rN1g==
X-Forwarded-Encrypted: i=1; AL+hErH10aeNEVGXKHA61Lh433SKjj7MMqoRNNJElzl4D9o7dYuN8X6zwO2JgLyFMu/ZpeLJnkC4KR1JouqX5gAXSwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q1CQdYdOimHqxZ74ggRyXrrYDSXjKFkY/nknj/JLMK8DIT0G1
	YRcUiP5my3Bt7bcQRaU4TPtAB1IKLu5rATz28/tBpzjsootY6/vzqbNW1DL530E1
X-Gm-Gg: AZFdTZfsFFs0MEaF7EuPISpF4j/dkG6/srnUcV/LhYlhm2zGiF6o/uaLQtBEyfNetPE
	ioAX9xT9KSog12zCnPQ2OxXcBu8be9r8E//1pfBhKY/SvggWW0Om+cZwdglglUZoKWHTO282iqc
	SUViupfssRHjiav1LeV7qQshA98QWOOwe68DscTMoSyUF1SqHEI3jDmWGd1ZzOMUScFEZsVd6XF
	W/5haTekL2RI+siYfg60/IIZM8WdSvccetF8DjiallJLI4LcFeWQvUSmvuwm5mk6LEXyh+0pxc4
	pznsWFkScSbWDAuZvWHHr/Zj9B4g9JZ4dYleYwERVo26XscQxWiuzHvoDCJhSqzGt+u5/u3eOmt
	iXo+plSE3YqHTtlY1mnNNB0H9hbjjBy1ItrBgDCxCerv4Uxysh+b7SZxZP04qDaKaEgG11NXiNW
	3iYm2/1FjjJrJTy4EQgHqaGWNbkItNuEOLVyaUHC7S49R4nh/5eLlyWh4KrQ4G3wCTsBK1pySmS
	ZLzL4ed9QOkknpz1207cmQTPH+IEn/6GbUnJRFve5t1ldQ3+ziMHwC8u0HSSkVYpkpr8J9JjJkM
	3Az1dl2V07DFEU5iZzjaSQXV409arY5cLRi0x28Fq8vsajIunr1NElTkVigNU+V4H2k21it+MJw
	C
X-Received: by 2002:a05:600c:4f0c:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bc0ed14ab0mr46694235e9.11.1796807141878;
        Wed, 09 Dec 2026 01:05:41 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm16442295e9.13.2026.12.09.01.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:41 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Jozsef Kadlecsik <kadlec@netfilter.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [BUG] netfilter: ipset: re-adding an expired IP to bitmap:ip,mac keeps the old MAC address
Date: Wed,  9 Dec 2026 10:05:28 +0100
Message-ID: <20261209090532.9681-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In a bitmap:ip,mac set with timeouts, re-adding an IP address with a
new MAC address after its entry expired, but before the garbage
collector removed it, reports success and keeps the old MAC address.
Two separate issues with entries that still wait for their MAC address,
found while testing, follow at the end.

Reproducer, on 7.4-rc6 (292ac9b693fa0) with ipset 7.19:

  ipset create s bitmap:ip,mac range 10.0.0.0/24 timeout 600
  ipset add s 10.0.0.1,02:00:00:00:00:01 timeout 1
  sleep 2
  ipset test s 10.0.0.1,02:00:00:00:00:01   # fails: entry expired
  ipset add s 10.0.0.1,02:00:00:00:00:02    # succeeds
  ipset list s
  # 10.0.0.1,02:00:00:00:00:01 timeout 599
  ipset test s 10.0.0.1,02:00:00:00:00:01   # succeeds
  ipset test s 10.0.0.1,02:00:00:00:00:02   # fails

Observed: the add succeeds but brings back the expired entry with MAC
:01 and a new timeout, and 10.0.0.1 with MAC :02 is not in the set.
With "ipset -exist add" instead, :02 is stored.

Expected: the add should either fail, if the :01 entry were still in
the set, or store :02, as it does with -exist.  The first test shows
that the entry expired, and ipset(8) treats expired entries as no
longer in the set ("not in the set (maybe already expired)", for
"del"), so the add should store 10.0.0.1,02:00:00:00:00:02.

Re-adding without a MAC address, each time starting again from the
first three commands above:

  ipset add s 10.0.0.1 timeout 0            # succeeds
  ipset list s
  # 10.0.0.1,02:00:00:00:00:01 timeout 0

  ipset add s 10.0.0.1 timeout 30           # succeeds
  ipset list s                              # no member listed
  ipset test s 10.0.0.1,02:00:00:00:00:01   # fails
  ipset test s 10.0.0.1,02:00:00:00:00:03   # fails
  sleep 190
  ipset list s | grep Number
  # Number of entries: 0

Observed: with "timeout 0", the old MAC address :01 becomes permanent.
With "timeout 30", the entry is not listed, tests with a MAC address
fail, :01 included, and about three minutes later the garbage
collector removes it.

Expected: ipset(8) says that the kernel fills out a missing MAC address
the first time the entry is matched, and that the timer starts when
the IP and MAC address pair is complete.  Both adds should leave
10.0.0.1 without a MAC address, waiting for the first matching packet,
as they do in a set where 10.0.0.1 was never added: there the entry is
listed, both tests succeed, and the garbage collector keeps it.

The same happens when packets add the entry through the SET target,
with the host at 10.0.0.1 in a network namespace:

  ipset create s bitmap:ip,mac range 10.0.0.0/24 timeout 600
  iptables -A INPUT -i veth0 -j SET --add-set s src,src --timeout 2
  ip netns add ns1
  ip link add veth0 type veth peer name veth1 netns ns1
  ip addr add 10.0.0.254/24 dev veth0
  ip link set veth0 up
  ip -n ns1 link set veth1 address 02:00:00:00:00:01
  ip -n ns1 addr add 10.0.0.1/24 dev veth1
  ip -n ns1 link set veth1 up
  ip netns exec ns1 ping -c1 10.0.0.254
  sleep 3
  ip -n ns1 link set veth1 down
  ip -n ns1 link set veth1 address 02:00:00:00:00:02
  ip -n ns1 link set veth1 up
  ip netns exec ns1 ping -i 0.2 -w 8 10.0.0.254 >/dev/null &
  for i in 1 2; do sleep 3; ipset list s | tail -1; done
  # 10.0.0.1,02:00:00:00:00:01 timeout 1, both times

Observed: the packets from :02 keep renewing the expired :01 entry.

Expected: the SET target adds "the address(es)/port(s) of the packet
to the set" (iptables-extensions(8)), so after :01 expired the packets
from :02 should add 10.0.0.1,02:00:00:00:00:02.

The two separate issues, each in a new set.  First, re-adding an
entry that still waits for its MAC address:

  ipset create s bitmap:ip,mac range 10.0.0.0/24 timeout 600
  ipset add s 10.0.0.1 timeout 30
  ipset add s 10.0.0.1                      # succeeds
  ipset list s
  # 10.0.0.1 timeout 600

Observed: the second add succeeds without -exist and changes the
timeout from 30 to the set default.

Expected: ipset(8) says that -exist ignores the error when an already
added entry is added, and that the timeout of an added entry can be
changed by re-adding it with -exist.  Without -exist, the second add
should fail with "it's already added" and keep the timeout at 30.

Second, deleting an entry that still waits for its MAC address:

  ipset create s bitmap:ip,mac range 10.0.0.0/24 timeout 600
  ipset add s 10.0.0.1
  ipset list s | tail -1
  # 10.0.0.1 timeout 600
  ipset del s 10.0.0.1                      # fails: "it's not added"
  ipset list s | grep Number
  # Number of entries: 0

Observed: the del removes the entry but fails with "it's not added".

Expected: the entry was in the set, as the list after the add shows.
The del should succeed, as it does for an entry added with a MAC
address, or in a set without timeouts.

Tests ran on x86-64 in virtme-ng guests.  A minimal netlink client,
used instead of ipset to create, add, delete, test and list, gave the
same results in every case.

The bugs were found with the help of an LLM, which was also used to
write the tests and this report.

Thanks,
Andrea
