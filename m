Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246184;
	b=Plg98DbQVgB2rtB7wcX3WEaALh+qT/4Tb3Je+XIhIOaBy/ftrM49VmKceFvSg0vxw2C5
	 kAZA8TvRDIMJMY545wmWT92Fx+Sdfb9ubDMOHlbc7f6Wjy2dKf6s5hb8ySOeNjEBRXwxv
	 3tbxw+FnPB5n23EpkIY0Wq4m7tEdPveLyW8MjlPXhlHy8sTSSd2z5awODkwywuo3sqCFg
	 tteXp5KM8YdF92T4GK9Zm5bk4cB+aUOsxPm40ZKpV7Wo+a1aLcZPX4Op3HWFpEoj8aBjj
	 daONBg8rYZMiMumIQ0XsDPWyzBkUKAgg7q4OHHt/jCuXYSNwwF9cPJpcWWey9mCsB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246184;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vI3xHbz8ZK1jXu27wd5W2AwW1d6flPVSzCrSVhAIL4Q=;
	b=eB/XrxKGLV0n5o4LM8RNT+Ccnrm32LreAnaQL6JqVw4Av7/HWTthIPktNjZzt8n6qXuX
	 b54jGqZm+CyijCYBaAJlPqKZbNoUGF6ee9GboZ9n6Tbphpx8knZvGzX20/sj7RLBBWvA1
	 mUanvI8cOK6+ZYM/0pZsYgJrFmKUKvimLOtU+ZrfTnM7wwcrj+YlfwuwHGOForZZTVWxY
	 owuQYuoEzrNyGd6x/APdZCHacX7ulKmVvNat1pmtNwz4QtlZFanv3/M7OzLRHzOxSbJXO
	 EPUwivyAwXyI492jBDHD2TpPPnrSRFqUyY23SadY1WJPWzCDMa9bNFIGlJc1PZxyaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="K/Vh2KbR";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC616606A336;
	Mon, 14 Dec 2026 11:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC616606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=K/Vh2KbR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=K/Vh2KbREgD+VqbbZiazIFzQepn9HJ0rC8xZT3hLRwIwIES9D5BG5JKAX0OPcgD0F9CBBnfpBLTo0
	 1l3NeZoZGc4wvBWoZpsJL6vhmarz3GeEHHN3+Xsymk9TL6Dp3ns3fEMwMT/7st4N4rVpWFbFdI4ymG
	 r39p22OO+PHwUH8U=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1fcce3261-3983e;
	Mon, 14 Dec 2026 19:02:59 +0800 (CST)
X-RM-TRANSID:2ee26b1fcce3261-3983e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b1fccdc8a7-2bb2e;
	Mon, 14 Dec 2026 19:02:59 +0800 (CST)
X-RM-TRANSID:2ee16b1fccdc8a7-2bb2e
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: Re: [PATCH v4 2/2] netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath
Date: Mon, 14 Dec 2026 19:02:31 +0800
Message-ID: <20261214110231.103058-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179637739496.3146.18443289292305772379@kernel.org>
References: <179637739496.3146.18443289292305772379@kernel.org>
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

thanks for the review. All three findings are legitimate; here is
how they are addressed in v5.

[High] Tunnels with the outer UDP checksum disabled:

Confirmed. udp_set_csum() takes the nocheck branch for those
tunnels, leaving uh->check zero while ip_summed stays
CHECKSUM_PARTIAL and csum_start points at the inner transport
header, so the helpers admit the skb, the lco update writes a
nonzero wrong checksum and the CSUM_MANGLED_0 fallback never
fires. The classic path never rewrites a zero checksum (the
!!hdr->check gate in udp_manip_pkt()), so those packets pass
before offload and would be dropped after offload.

v5 skips the checksum update when lco is set and uh->check is 0,
mirroring that gate in all three helpers.

[Low] "in the NAT OUTPUT path" wording:

Accepted. __udp_manip_pkt() takes no hook argument and is used by
every NAT hook, the MASQUERADE case runs in POSTROUTING. v5 says
"the conntrack NAT path".

[Low] Duplicated LCO toggle:

Partially accepted. The three flowtable helpers now share a
nf_flow_skb_lco() helper in include/net/netfilter/nf_flow_table.h,
built on skb_checksum_start() as suggested, and patch 1/2 uses
skb_checksum_start() for the offload-target test as well.

I kept the fourth copy in __udp_manip_pkt() local on purpose:
folding the predicate and the flip into
inet_proto_csum_replace*() itself, or into a common netfilter
helper shared by nf_nat and the flowtable, changes the documented
CHECKSUM_PARTIAL seed contract for every in-tree user and should
be its own series. The same reasoning applies to act_nat, the OVS
actions and the BPF l4 csum helpers - I agree they hit the same
LCO state on UDP tunnel traffic, and I plan to follow up with
fixes for those separately.

v5 incoming.



