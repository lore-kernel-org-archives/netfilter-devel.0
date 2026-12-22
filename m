Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931273;
	b=SrenHmZBN4s8YkM/rclKULx4orgm+GtyY7pfstjceedG30K4QFb2nJjgVZicPz2nINGL
	 BUrAIl6xJwaQq3SQHHaajw6XTplpOua77b2EtNGJu3KLitDhZDQA6013ak6gGhQsCinbu
	 Sl1EGjxkesCuBNF5Ca8xZGi661Io9sddTTde+shC7atwk4kR+VOrcHCKXBmnLu5EDqA6h
	 8z4AQZjhzfK5q5MFdjofRgXs8H5uqOnt0ir23i+MPSAgN0gmuR9xjHa+f6sBruvEJ1Ltc
	 om1t3NGc1ckZjGeaEsPyr0rih51OkdQ5jitoppL8av4oRVv5taxTSd5RCTSoxEpEfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931273;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9p0SA2wKcectNGHVdTWSF6vgFTqK4VhiMkQvIsxTEg=;
	b=UJxDVC8z5gB/LZbg6mE1Le6kYHUAM0q8ibaUrAI3sDK/EduYzQQJ1WNWV3nnuZe9kXs4
	 PcexmNr5JQtDS+LkONBQg3ZenBwzsP3utbFnOeRCTsh0WApqtOwFcNolXCN05ZJ326UKf
	 if+vlsiDadpdch8yVuoMqfFl9C/7fWwTryHj0fbKOoRHHApHWoQxQ3MDKrQ9EuZPBObbw
	 HvymNJGXBJVzBH5MS/I27cHMzkYBlhdqcE10H76nCLIuxNZQIrP7mlz/10/K8FK+Jb5/2
	 CIvp7cw4Rsv8pnKAF9PloB5d3TPZlk+BGfu+NQNOm7oLEgF1X/nlhsZ8YZ9faxQcksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=dqTwkNxS;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58B18606A682;
	Tue, 22 Dec 2026 09:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B18606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=dqTwkNxS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=dqTwkNxSFuZotoOMRtwT7OKUWa1WL7/HRNDdypV04frycdyz7nOQwmuRVGaZIkmNh+PP0KKIucxGd
	 DUu4lv0477Au/tdH8YGcUtvHLo5WYJRnjFbAqFS6Tx7bchdo0bl9+2fvUHShSWGPt0S3rDO5XFbm/O
	 2bwrkA7saBPOJNfY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b2a4100b86-825ca;
	Tue, 22 Dec 2026 17:21:05 +0800 (CST)
X-RM-TRANSID:2ee26b2a4100b86-825ca
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2a40f3ae4-af07c;
	Tue, 22 Dec 2026 17:21:04 +0800 (CST)
X-RM-TRANSID:2ee26b2a40f3ae4-af07c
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
Subject: [PATCH RFC net-next 2/5] docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
Date: Tue, 22 Dec 2026 17:20:47 +0800
Message-ID: <20261222092050.523576-3-lvjunyu@cmss.chinamobile.com>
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

Describe how the checksum rewriting helpers treat a field that is
neither the CHECKSUM_PARTIAL offload target nor a GSO tunnel seed,
and the nocheck zero-field convention the helpers handle on their
own under CHECKSUM_PARTIAL, including what callers still have to
take care of.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Cc: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 .../networking/checksum-offloads.rst          | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/networking/checksum-offloads.rst b/Documentation/networking/checksum-offloads.rst
index d4ded890011b..96e5580d3c2c 100644
--- a/Documentation/networking/checksum-offloads.rst
+++ b/Documentation/networking/checksum-offloads.rst
@@ -116,6 +116,27 @@ This does mean that the 'middle' header will get summed multiple times, but
 there doesn't seem to be a way to avoid that without incurring bigger costs
 (e.g. in SKB bloat).
 
+LCO and checksum rewriting helpers
+----------------------------------
+
+When a header rewrite changes fields that are covered by a checksum field,
+inet_proto_csum_replace4(), inet_proto_csum_replace16() and
+inet_proto_csum_replace_by_diff() update that field.  Under
+CHECKSUM_PARTIAL they keep updating the seed at the offload target
+(csum_start + csum_offset) and the seed of a SKB_GSO_UDP_TUNNEL_CSUM
+outer UDP header as before.  When the updated field is neither, it holds a
+complete checksum (the LCO state of a locally generated encapsulated
+packet, a fraglist GRO aggregation, or a transport header embedded in an
+ICMP error) and is updated in place with the complete-checksum formula.
+A zero field outside the offload target stays zero: under
+CHECKSUM_PARTIAL it means the checksum is disabled (a nocheck tunnel,
+e.g. GENEVE by default).
+
+This only holds under CHECKSUM_PARTIAL.  For the other ip_summed values
+the helpers still rewrite a zero field, so callers rewriting a UDP field
+keep their own zero check, and they must not turn a zero result into
+CSUM_MANGLED_0 when the field was zero before the update.
+
 
 RCO: Remote Checksum Offload
 ============================
-- 
2.43.0



