Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850976;
	b=fUDV0XcwlEN6SlAHjA24gbjBj0Tqu96x2sRBNLi186pM3SCW9RqrhkGybXNJfTCT0psJ
	 WDhSUeoyHoHBcdJNb7FjWA2IUGVVQJfwkdu/uXU+/PcPX4Z2LnPfNICD/v7HwqPhUwdwK
	 5tCfIHgQv9GnNhkDjIBMBu199ng/grLmHCEK3KMmMVhaTLNXx7mdJY1MQTqFsBxJMtSHA
	 i+P4erYDrdVXIS2BhIGTKuHAYzX7v7cp58Wzb/7ZKL1EJwGNGumAr/d4jvDOnifk3KeYi
	 AbFlx4jqdOl1CFmTGc2tCPesXNSUSElpLHv0EaDTyGxMsOlLEbJh8jGCYzTn0hTDzmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850976;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6uDAk+AweCxRlgdo/kXbleWTgUUEdxrnOsARfnUHlOI=;
	b=r7lrf4H2rV/6OrPic9Iwyj4zyh58XClI7pya2oq8qVZQGRqwxlCOlqsZw4RobRncEDT1
	 VWuER/MjxskaWiQePUWUE7HlDOOPxz+96KfpiisBBmrHwjctXYe+qiS3EHLRRzoL+KJ2a
	 mmC8M5QwRI2icys6nZNExGlhkB4umbPdb+GPDvODwEj00YzmjOiTdhuyDQwW2ofJEGGlF
	 YRKJEwqO6k8GRH48QPXqBLyCeZVyae+9BzfbXGbic9zFFxYP90W0cm0tV4Fs0jAA9Fajn
	 n2jNmO6gicmu0OnOKdOx3ujWr5wKMgROhWsRN8+ufdjxJviPIEIdPNJ/8SHONEh3Ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=r1ch.net;
	spf=pass smtp.mailfrom=r1ch.net;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952BF606A31F
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 00:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=r1ch.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=r1ch.net
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso418310266b.3
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 16:49:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798850975; x=1799455775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uDAk+AweCxRlgdo/kXbleWTgUUEdxrnOsARfnUHlOI=;
        b=2xyrgHWXtUuIW90A29bYi7oCFHGmHVcPE7cHBj214Lgo+np3cNaANFXB9k6uVfR0dA
         JNxmcZvGs7XIHKGc3nmrFva0mzzVSLFlqPqcxmsCr6qoMkT98grHGJhYax+UbRNgt8h8
         r6Y8UAlghN6XPeKuAfQ8PsmwaolLXD9v9bMoqJMkHGl1Fy3vXkaUXgwkwOkp1iIuInAj
         Ba3h4CuuSdEGiZkBY+1fvezOKylEDHBOaWi558B5kMV2gK6SnInN4l0pHR7EuAxk/447
         bhP4dQPWhLSziWi4KMg089U7q0cx0ZDYqoyC6vrN8UAaCOZEt8NuU5kZ1uujzwCPjxD6
         qE9g==
X-Gm-Message-State: AB4q+uF+9hWV2sP07YPedbFgzsZbShQTKz0lQRYmckiDS5ugy89+Z84d
	+wTyZYNrBN77TD4Y9PWaP/6BcT+U21yoVlYp4SzRAHepZv9FDemVqrU/w+nfKD1mKUeujSCPYNd
	wJ5DEBcQ=
X-Gm-Gg: AZFdTZfARvzKdy6uLUt0fL1tUb10v1CJ58/jtxsK64OFpaFl5WqkTyboNG6AB9MvN7A
	qXPzy9FyTVEgYqUkP4Mj7SvxIxP0t/l5e9rIV27MKTnvInkNMoWBIUbldknsUhcJNqmNNOa0+CA
	7FQv8EbQSfoaMpffRRAfs5ega3tUaPtSFuJuPlQwRt3r5sFNYvDwQzSHGYe0ABOae3sd2m2aKlu
	o27/u3ooa7h1Ctse5wX8wA0tUAiM5WIhreEIZz8XPtNX8kcXtxOwEyKLOdTpggNOMltMlSKJvtI
	pQkMznM1WYZnymxHicaBucrczIuwqZi2kcUAwbU9RIsojDe6BXoCGHvAV6ZOh7SjENYHQat2o4j
	CX2mBxohIVqna83T1k0eKquRRhAeY+uapa3PVkCgv/PChtj6zl/5BS2PepMgd14siCqSQhXVRRu
	ubLc/n/htogkSK0yre7WLyTt5Zgh0aXNJB/MvOtw2qT4XIZGGjqwT40TKWI+6vbCTj5c7wRVU/X
	2O3mylBQAbgT4/Toa5NMDBATciOWT8H9ngJzqxf0oN24MjRcFHSQkzpByn6JqVgGxxf+nT79zxe
	fir9G0Vc6Ok5p2jjgGR5ZJo9pTxjI6MH7FlUHQFwfiQ21mmBI3BF/063O8si+iFkxyTfd+RvD6q
	VcgUpyI/S1cf0fWM=
X-Received: by 2002:a17:907:948e:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c59ea940204mr2080615566b.39.1798850974864;
        Fri, 01 Jan 2027 16:49:34 -0800 (PST)
Received: from DESKTOP-0G40N41.localdomain (81-204-149-92.fixed.kpn.net. [81.204.149.92])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm1235493766b.30.2027.01.01.16.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:49:33 -0800 (PST)
From: Richard Stanway <linux@r1ch.net>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	linus.luessing@c0d3.blue,
	Richard Stanway <linux@r1ch.net>
Subject: [PATCH nf 0/3] netfilter: conntrack: fix ICMPv6 MRD messages marked INVALID
Date: Sat,  2 Jan 2027 01:49:17 +0100
Message-ID: <20270102004920.441300-1-linux@r1ch.net>
X-Mailer: git-send-email 2.47.3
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

Hello,
This is my first contribution so I hope I have done everything correctly.

RFC 4286 Multicast Router Solicitations and Terminations are 4 bytes long.
Conntrack asks for 8 bytes before it looks at the type and marks them
INVALID, so "ct state invalid drop" discards them.

Patch 1 fixes Solicitations, which commit 4a3540a8bf3c ("netfilter:
conntrack: fix ct-state for ICMPv6 Multicast Router Discovery") was
meant to cover.
Patch 2 does the same for Terminations, which that commit left out.
Patch 3 adds a selftest for both.

Patches 1 and 2 also apply to 6.12.y and 6.18.y and were tested there
(6.12.124, 6.18.71).

The problem was seen on a router in real use. The analysis, the patches
and the tests were made with an AI assistant (Claude).

Patches 1 and 2 were tested in VMs with KASAN, UBSAN and lockdep enabled.
This includes packets that arrive as CHECKSUM_COMPLETE (through GRE with
checksums), OVS and act_ct. OVS and act_ct forward these packets as
before; only the conntrack error counter changes. The net/netfilter
selftests related to conntrack, nat, flowtable, queue and br_netfilter
pass with and without the patches. The new selftest fails without them
and passes with them.

Richard Stanway (3):
  netfilter: conntrack: fix ct-state for ICMPv6 MRD Solicitations
  netfilter: conntrack: do not track ICMPv6 MRD Terminations
  selftests: netfilter: add test for ICMPv6 MRD conntrack state

 include/uapi/linux/icmpv6.h                   |   1 +
 net/netfilter/nf_conntrack_proto_icmpv6.c     |  18 ++-
 .../testing/selftests/net/netfilter/Makefile  |   1 +
 .../net/netfilter/conntrack_icmpv6_mrd.sh     | 126 ++++++++++++++++++
 4 files changed, 143 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/netfilter/conntrack_icmpv6_mrd.sh


base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.47.3

