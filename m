Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585719;
	b=Qth/CphHrnYLLBU9CHQHWJJ3d6wKwOq2OOtfIhtr08+7ZEX0FqhwOqCLhe3zznOLbNfK
	 bJpx6nn+SCX/D7YCG1pvUNutc4PDQSSlGBOwNKAezm1PTqe9MbkbOpC5fScFQVtpf6qXP
	 fTiy/KRrd/c7DQVDO5aWGFOMAX2fcORHAZgjBYLaCz9oBRMXX0psX0AEyDh6PeEpp/Nqd
	 YOrwrYJRm6NJYBrNy00JZTyAJe6yRSlA0p3bMvUr8VsmkHK/C1u4jTNVWYOEkrMpeUZ5C
	 VGiDxGbvXy8qTc+toExAb6ZivFOSc358MUlvgUAaEPexvNEiVW8t1YgBTdTX+QIXsCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585719;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=RJ+gNJLpOK5rCoYGvK2bumoi1zPSl+hZ9ADn8x/kUms=;
	b=vq9y+Cer2PzxK2VDnf07d77PEFkxpkqNhNqXfT4e5qbF4A2BDCKQP3AP/zUlYfi5hE5O
	 3CGhgUctmG8p8Kj87OCF/hPOpB4quoH6Qw3uF9c/hD0JFG2vYxH/+kYiZsIk5Fha10CAW
	 xYVFaYf38wSKziBNfyPz4lhAfsbcgdX348mzSBtHKH6FLQh7qs5CJQFiB9weJunEnQFWR
	 FE8ZdUIXstGUiZX/cDuwwxz/4UA7j03nnm8CspOhWsyecjhh7lAct2SofVyBcj2e8Ldw4
	 mkfAFVAR7kJQNbzVwlRr+mH2pX34lrH4rAQgLFuxyGtWMMgOsmtcJUf7Z5YJPvTb/9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ih1KyuiA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120A5606A326
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120A5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ih1KyuiA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796585719;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RJ+gNJLpOK5rCoYGvK2bumoi1zPSl+hZ9ADn8x/kUms=;
	b=ih1KyuiAEuif1YjON59kp9lJPnTaQTx6YRurFC0pqp6rhFRncV1DxL7U3PKb6hIuZAMohQ
	tEvRLXvk8QFEa1P9jX3JjPnY6oLoKqkU8FLLewQcTAQZj+6BHMZQ1h3NdIwxjMTvQKrozL
	x70y2wjYBdXLpv+cqkZ045U13a7/hFE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-rL_GtSbwPMOjzjuBH9JIFw-1; Sun,
 6 Dec 2026 19:35:15 +0000
X-MC-Unique: rL_GtSbwPMOjzjuBH9JIFw-1
X-Mimecast-MFC-AGG-ID: rL_GtSbwPMOjzjuBH9JIFw_1796585713
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 37CB01954198;
	Sun,  6 Dec 2026 19:35:12 +0000 (UTC)
Received: from tokka.mynetworksettings.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 366DD1955F05;
	Sun,  6 Dec 2026 19:35:08 +0000 (UTC)
From: Thomas Walsh <thwalsh@redhat.com>
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@google.com,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	stable@vger.kernel.org
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag on refragmented packets
Date: Sun,  6 Dec 2026 14:35:04 -0500
Message-ID: <20261206193504.256703-1-thwalsh@redhat.com>
In-Reply-To: <20261004212429.3648-3-parri.andrea@gmail.com>
References: <20261004212429.3648-3-parri.andrea@gmail.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Hey all,

Apologies for the duplicate reply; I didn't realize my previous reply 
accidentally broke threading, so I am resending it properly attached to 
this thread.

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473 
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and 
bridge-nf-filter-vlan-tagged=1 are set, the first returning fragment 
was untagged, while subsequent fragments contained an 802.1Q tag.

Since the IPv4 fragments are forwarded through an untagged bridge port, 
they must be transmitted without an 802.1Q tag so the destination 
namespace can successfully reassemble the packet(s).

This proposed commit solves that issue and we observed no issues during 
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>

