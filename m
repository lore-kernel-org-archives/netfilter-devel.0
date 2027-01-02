Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850979;
	b=kTBWQN41M81g+Kfv8PvQoCFapg5b02eUWlJPLCou3V6ZbNlvj9+SYtoW6VSqQg8WCtLZ
	 yBagzxpO9mm9XFQIhZ7YPN0YabEpJTBgBKBK1LETWSBRqgyKFVCawbV2PAvDwMtRrmYec
	 GNt0LOoK+8s8own/VtxcoxXmtOAyxKQY+FpsJPJzdjbCIMbksLz4JV7GMuzaBAyFvp477
	 98jfxDPF6AZ50k8qgi/ddfUCTmxW4vE+S5a6B88eTFpcB8vovXovtDtuhhqT4WnpHbwzG
	 +1UPVS2liTQezd5z5GohX+38MzJ732q3L8I+tXvJquHvMy8jpVlNt983EjnGsLAEG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850979;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOg5vcHIh4FLBdJ8544d510iXkhrwEy3VPmaRC9heTo=;
	b=C6d1epasfc5iQ6U52GUUsOH+9gTBJpRUDyULWFP1JzQ3f2+a+39RMfDW1+G7S52EagQd
	 livm/rjWIxnFCboBVer7QpToOxJ45xYCP68h4OY0fskyhRm/JomaG6py8BJJskw2zeOTK
	 AYz/0zeu3pUI1q3OOmu6bPz4YyEkG8NevdQeoGd56TmLHT3GgvLE76PI7m0MFDNJlf2Sh
	 99VIABicwiyT86yQtTaT8p4e/HaP0RHP0SvJW6dADL2Fuvrt222prGbcp/CzSZ6mY0J4D
	 L694FFbRNZLALb7A58WQLTCtemGtCZ79kx0GsuGIZKSGs63Z1TWp0D0D08Secl0vjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=r1ch.net;
	spf=pass smtp.mailfrom=r1ch.net;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFC2606A31F
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 00:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=r1ch.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=r1ch.net
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598f0c533fso1256231766b.0
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 16:49:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798850977; x=1799455777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOg5vcHIh4FLBdJ8544d510iXkhrwEy3VPmaRC9heTo=;
        b=KgngDW/WhoPoGkaK6oBsYsYcR4WVIMGnu0YwqyD4oH3tGZfs0tujL5nBaCNef5QFH4
         7cyNouGSgz6IKwQFdgCR1OIS+AjcVMHBtcba5oR6fw/hAW/2DrV0VfZfOjvogldEEW1G
         RclIm+GcwTHTO7JI3bELtZ1wsHikD9Xu1Z1CvfoF1eLNnt/cu7ZZbO0gxgDZmj84JuG9
         tWj2lUBl6ikuqZpv310ybfbET1VL0kTxJnczCmzM74JRELmL5yN5DHDsoM+4Ssgmmi0M
         y14FE8g2HQlERb/+46675WKosGstqP5Ni4TOeIuGw+0+gkudFCX7cYy5oGq6LnKoFV7x
         9xFA==
X-Gm-Message-State: AB4q+uGxklD/4rjgTb4H5GsnaTCAfhMYfYo1ShXwiTE5fWSa/jgYKppo
	2dVS7UWXBu8Srd78qjqb421J9QSZRhi9fNgvhUxUdsRSugDPYX4ekX4/7iVaOSy7hmmWgnLYfNu
	1TS7UIks=
X-Gm-Gg: AZFdTZeZGiL8clAJU8YpkKR6RQjQixndxn+rMbGbRGfulLgn3u7Z1WYMYue4wKItaEf
	YAew2cBILQgGhjEI5XYNrSWhZQuElKPG4dWv2RYQfh1qRCY4FFqvKfZI+if0xSquOKD3K+tj6gX
	W4TsUrmG2spkikIWGx/sIHb1FkN8Dm+KyX/EEEcgMZQu/5ie0alk5LGDBSxtAOl0EUvEG13rMvb
	LukTrYfEEF7/i1HOk1mMSKxV+EEzTTGmlVDHU9vxyiJDdPXCxwBCe2YJKtyRpbUP3KaqO2+zUDh
	lc6a3sJbfSRqpcZtQ+DrXVYqiM89C1W7eaCC5D5n+Lc3e3Q5tZK70eam2oz2Fn4Qgb8UU6tdYqA
	Ee03MgM2K8pTTgsQjTo7QtBz4GkncDFa04YuRbc51pnU5a93h3QbLXmEe5nyEtgkCuYps59IYsU
	agDQFlbMubJpVWTUUstBSf8rEXUPnEM/Z+rqy9Li2dxPAxZMsVhh6srEXJGekRQRxFFB9W5O47S
	GrfGrGMPGsG/5zBLum5u4qpu92oLuKkgVCL0sSMh84fg/HY3l+/iC6K8Vmkedn5w6Fx09MaV83r
	75eMu2NIw2Ly9yhSVEgkIs7rs3d9XfAlB4/RlUNZnRB3HW/WtFqdxQkGgEXtXOeZBqL5gklbsWs
	lSfE+Djp2Z6bsRO8=
X-Received: by 2002:a17:907:940a:b0:c55:8c17:3781 with SMTP id a640c23a62f3a-c59ea5fbe80mr1904115766b.2.1798850977294;
        Fri, 01 Jan 2027 16:49:37 -0800 (PST)
Received: from DESKTOP-0G40N41.localdomain (81-204-149-92.fixed.kpn.net. [81.204.149.92])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm1235493766b.30.2027.01.01.16.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:49:36 -0800 (PST)
From: Richard Stanway <linux@r1ch.net>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	coreteam@netfilter.org,
	linus.luessing@c0d3.blue,
	Richard Stanway <linux@r1ch.net>
Subject: [PATCH nf 1/3] netfilter: conntrack: fix ct-state for ICMPv6 MRD Solicitations
Date: Sat,  2 Jan 2027 01:49:18 +0100
Message-ID: <20270102004920.441300-2-linux@r1ch.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102004920.441300-1-linux@r1ch.net>
References: <20270102004920.441300-1-linux@r1ch.net>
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

Commit 4a3540a8bf3c ("netfilter: conntrack: fix ct-state for ICMPv6
Multicast Router Discovery") intended to mark Multicast Router
Advertisements and Solicitations as UNTRACKED instead of INVALID.

This has no effect for Solicitations that follow RFC 4286: section 4.1
defines them as type, reserved and checksum, 4 bytes in total.
nf_conntrack_icmpv6_error() wants a full 8 byte struct icmp6hdr before it
looks at the type, so they still end up in the "short packet" branch:
they are INVALID, and the conntrack error counter is incremented.
Rulesets that drop INVALID packets discard them.

Accept a 4 byte header for this message type. All other types still need
the full header, so truncated neighbour discovery or MLD packets remain
INVALID. The checksum is verified as before.

Observed on a router in real use: a switch sends Solicitations every 150
seconds and the error counter increased by one for each of them. The
cause was found with the help of an AI assistant (Claude), which also
wrote this patch and its tests.

Reproduced on an unmodified kernel in a VM by sending such packets through
a veth pair. Tested with 689 combinations of ICMPv6 type, length, checksum
and path (input, output, routed, br_netfilter, nf_conntrack_bridge):
only Solicitations of 4 to 7 bytes change. The mrdisc tool does not
trigger this, it sends 8 byte Solicitations.

The conntrack, nat, flowtable, queue and br_netfilter selftests in
net/netfilter give the same results with and without this patch.

Fixes: 4a3540a8bf3c ("netfilter: conntrack: fix ct-state for ICMPv6 Multicast Router Discovery")
Signed-off-by: Richard Stanway <linux@r1ch.net>
---
 net/netfilter/nf_conntrack_proto_icmpv6.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_icmpv6.c b/net/netfilter/nf_conntrack_proto_icmpv6.c
index e4eebf139..a982393f0 100644
--- a/net/netfilter/nf_conntrack_proto_icmpv6.c
+++ b/net/netfilter/nf_conntrack_proto_icmpv6.c
@@ -193,8 +193,17 @@ int nf_conntrack_icmpv6_error(struct nf_conn *tmpl,
 
 	icmp6h = skb_header_pointer(skb, dataoff, sizeof(_ih), &_ih);
 	if (icmp6h == NULL) {
-		icmpv6_error_log(skb, state, "short packet");
-		return -NF_ACCEPT;
+		/* Multicast Router Solicitations (RFC 4286) end after the
+		 * checksum.
+		 */
+		icmp6h = skb_header_pointer(skb, dataoff,
+					    offsetof(struct icmp6hdr,
+						     icmp6_dataun),
+					    &_ih);
+		if (!icmp6h || icmp6h->icmp6_type != ICMPV6_MRDISC_SOL) {
+			icmpv6_error_log(skb, state, "short packet");
+			return -NF_ACCEPT;
+		}
 	}
 
 	if (state->hook == NF_INET_PRE_ROUTING &&
-- 
2.47.3

