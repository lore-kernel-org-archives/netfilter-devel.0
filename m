Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535544;
	b=NiGVFZT8q83D69VZMWw87M/PwRexGLXZedP8AmJKksh0cVoDaebpYE+k72IMHbrazLFE
	 HzgbmVEW67tw4sv6Luk6K24sDLHiY3vPdYsSDjMe4GdVOuTBHFblPFIvINnEgsfN9Rfz2
	 TJg8TUjRuP7r99X+2A9tHtx/ZsohAjjhUYSz9wimiv2DCLXGVp2INKUWGXbPvZ08b7SL4
	 kopSpxjSUUrC/L/JG1+A9NVOqkIm1fCTjhZ5ouRmMe3xnLuVP6j/NTeCg9ywgyXBksqbY
	 K1qNe2PkulXdJ7DEUH1cRC7+H3g+PPhUBC7xVy/fGca6SHRrHkXGGfkQ9XYkvjccnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535544;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GPey7uMWXw/slBApbbw6QgCIoqDUuBQxoAmKI3UYFfY=;
	b=qDGHtyF/Rk8rdQ2RX32KF0KQoTtRcSBrO3V0rzuZuOa06wbvaxz/RB1584rKvzJAlMHo
	 MDB9W0acR9MG91dwT4TR3DF1kkF9c6su4jCudLUefZE/vc6sNjuqlvOHKOaoaJ0dWt+LD
	 YCnaCz8+Lq3TutJi7vRtnLeD0IJJEyBT0OJpabHiP5FOGQdmpVzxoRGRzH/N666anbCFV
	 Re7FTQlni4TAgxFD1C9UYaAwzjOE+s/ZJpgHhVFvQVHjDd1bb+6JWBx/6nN20HcvJa9nV
	 n5CjP49AAqambD/DpZYyaCB01/EDGbegId9HHaExD5J6Cgj0zydqEAFbHRkrktWQ/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="no/bvKKo";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8147606A68D;
	Tue, 29 Dec 2026 09:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8147606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=no/bvKKo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=no/bvKKo9TCpZibW5KTJIXE0diuZjNxx55csKnNbSHxb3J8JD3y9ro+IyNBIDgNKmgdaIKPZZvAxD
	 y/ZOxJZ8qHtj5ZIs8Zh+A5LL4gE5C4nnst50uEa1d9kDz+3ui8yi6mJj58uPWkMzUCKyCBoIFwzxHM
	 N1Q8Emo6cxaiD6j4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b33797525a-883c5;
	Tue, 29 Dec 2026 17:12:21 +0800 (CST)
X-RM-TRANSID:2ee96b33797525a-883c5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b3379560e3-a106a;
	Tue, 29 Dec 2026 17:12:21 +0800 (CST)
X-RM-TRANSID:2ee76b3379560e3-a106a
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com
Subject: [PATCH RFC net-next v3 2/5] docs: checksum-offloads: add a short note on LCO checksum rewriting helpers
Date: Tue, 29 Dec 2026 17:11:45 +0800
Message-ID: <20261229091148.1522972-3-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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

Point to skb_csum_is_seed() from the LCO section, where the helpers tell
a complete outer UDP checksum apart from a pseudo-header seed and update
it in place.  The seed rule and the caller contract on zero checksums
live in the kernel-doc of skb_csum_is_seed().

Cc: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 Documentation/networking/checksum-offloads.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/checksum-offloads.rst b/Documentation/networking/checksum-offloads.rst
index d4ded890011b..2411606abc70 100644
--- a/Documentation/networking/checksum-offloads.rst
+++ b/Documentation/networking/checksum-offloads.rst
@@ -116,6 +116,14 @@ This does mean that the 'middle' header will get summed multiple times, but
 there doesn't seem to be a way to avoid that without incurring bigger costs
 (e.g. in SKB bloat).
 
+LCO and checksum rewriting helpers
+----------------------------------
+
+For locally generated encapsulated packets carrying a complete outer
+UDP checksum (LCO), inet_proto_csum_replace*() uses skb_csum_is_seed()
+to tell that checksum apart from a pseudo-header seed and updates it in
+place.  See the kernel-doc of skb_csum_is_seed() for the seed rule and
+the caller contract on zero UDP checksums.
 
 RCO: Remote Checksum Offload
 ============================
-- 
2.43.0



