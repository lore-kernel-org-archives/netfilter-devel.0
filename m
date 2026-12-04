Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424969;
	b=b1tCR/k6L7OqS1fJUF8JpENFX2tXbVqdwrHuBkO+26OYvkN0eYyV1Dy4WL7rO9G3a7X3
	 CFJqfPfgqxBz5FNhYm+CKvCjKeFGtm2ic2h7GyLniOwDf4Op4RWkLVEG4yTqWte49UwjB
	 w/FLWLeBlcdwFgPZk8dxQs5QuhgrbDR35Z3GeSDv5oW0FjFUDizaHuYgRf2gvA66W+Zq9
	 iJvVpZugPeLyC9Jc4IjnPIysfZnN8hoxx9AYsDAEHG5PwUjsCvFS2lxxVg55Ka7X6RJ5L
	 XYB5J8IYOyH9jj2rexiNupxhzS70uwUxw4EB+JzMUSWs5vO0Hn7B8i8G9xiQN4n4aIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=QPjCZM1rw1DjmE6/KVlp0vbXEPUlOdOFdbo0g/01q4m1t7BKSysa/7Ad72pqYGghfiXB
	 Ab8sa7yCOuGYvrWqzV8BwfdiCKYcwK1bgUoz6Cg90Zf8DAc3g4OmvfxPacNNcEWHefpBL
	 BhbWHzZAUYwW7v+bcffFZ0MZTHFhqFvmD7JtSoMTWgo1EnK3KabgGgezpLxnk86nWdbEC
	 bXMLv7+TdHuo9U2uUk4rBl/UOZ/zWp/a6K2bAwe4TrJOZbqj0GE9ayQk9KHo3c1nuMG/d
	 NCak32Dy3hRJL6EpnE0+C8ihmNp9x/oiYsusyxg5TJuIwvhTyNINP9eGJTRfvlTfr0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FFD606A32D
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 22:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796424967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=crHUWgUoz3iEUsVrr20YbwdAkqfhM05SRN5N9wh/LhJFlYkIlOoqbUvFcvoetqGDlVmsVi
	c+KUUxQHGM1tPvo8QXhuCSAyhlxS79xcP87EXBlN22LaJioWCQ9B1951QzWocDZVQo16jV
	tlnb6SF3wQzueo15bf46CyJn9tXOgqU=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-c4hvMtsBN9OwmiWsZ_Nw8A-1; Fri, 4 Dec 2026 22:56:06 +0000
X-MC-Unique: c4hvMtsBN9OwmiWsZ_Nw8A-1
X-Mimecast-MFC-AGG-ID: c4hvMtsBN9OwmiWsZ_Nw8A_1796424965
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so2813323eec.0
        for <netfilter-devel@vger.kernel.org>; Fri, 04 Dec 2026 14:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424965; cv=none;
        d=google.com; s=arc-20260327;
        b=KrCAm7YEEGa3y7hsvHTgKMX1jAEnhl64xVxWoW9LkLLzc/Pqn/nGzSRNfWdFuqjl7+
         7DAn7F/WaPMOgCqrE7V5MtOcZ24/ix3ddfmeGMpDalpkzrhWfazVH5WIrTaMGRxKOqiV
         Er4eslImZPBkm1RPPQ5sf3Fr20ELoVE4Pq35Thv+ZE+p13c8N+1L9eD7SPDLkqpKfac+
         JqLRUX6P7mHwOnxTEwHbgGoEDouhzdbCm67EUQK4YTYzLR3ZNuL/+JmfvIOtUG8M0sCU
         EHbqcaYytrn/I15TLowwMlZBx7gcELlPKSL7hJS38bKbVwFevdlmG/HngoQXBXId5p3v
         9BzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        fh=rVZCXWCSkqxvPWsWLEIYeLFnKDS692kca0eCJS1TvJU=;
        b=kV7r/xr4tymetwvdQFpfU2X8mHPGQTqNweXgC+GZ4QcW6klO7KNFprH+T0FTxLE9LN
         An/kGSiQDCfuBl/RMSSFU0jeYMJuTxNTC1C1l7qViF17+nsb1/RQplUJzqqd1V2rnliX
         GW1oIJsH3j190Lf8+0Le40ZQ2zAmZsml/XBdF8AF2QbXR3WSLPeStVRColStkMo0v35o
         Vg10VcXOYHTm9yb6YgCzY8Ro4toANvH5FSzqnCrxHN8uhb7Dr8a3ye/GSNOs56Ghy+s5
         kT7g/X6fL/svJMJ2HTJ8lvF2mdG3+vk0hMv8bS9C2/HnFV5BS2qCBZMpdbfYE94789A3
         G8EQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796424965; x=1797029765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=B4OaPL7zLIq0RtiwjbtzM6tQNLm52+GwsVqZQWEIkvzjwQWEinlzzcDQhvBQQw24u4
         NF8QinemSyeZLh+DKEEpzMTsovDNo2LLAcTLeM9gjRutVTn2aPdwMfurjKMD/eHl7Qon
         nE5cf5tTdXsM7a8n7sScUnRTPWscMxgbzxdJ+KwSOxSZNFUCUIQ+A1ui9SHFRxM5lJ6+
         ZzUeamqLN6BoUUwiW0iy4rlxtXXjSkOf78Cpf663IfL6/1XhbkWtOlAMfOpMeD935x2A
         lFxSsT0GIzI5q9v9MGUyFdn+spa/t1H8hCtDglvKSNlQSBilvLmPWtR6RTHfd/gXS5cB
         SdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424965; x=1797029765;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=Kv9gDiQfIrF2z51l1GYCGHlS4sgh7CtsVyfHQn6tLTUQwZOJdC2m4bdt4nxHbtWmzO
         dD1+vVjTQXpv10bM20i2vFnIMALEBpBwIZccr98v8asqZaHsf6X7n0YuW4i7o8b054SI
         l+I3c87QbXs9jnPBqApwhHaF1Z9GmVya8FCqgK3qcHOdmXD0jW56CTn+DySl4XU5Cq+N
         LZKe9OZRL9MdzSAhOxxqn/2gYY+8CF2h0q5/JQoEyiuk1NZe8fe8BhBmXoY7QsvszVK8
         BEsDwpsXLB1oyeC+aUEEqX8qY6GLtkP1TMuSICt3P4jU4QuDn4iD+Clkgmuflc956cRc
         HQ6g==
X-Forwarded-Encrypted: i=1; AL+hErFVCFT7+5q7/t5Cy2/AXGvoQ6RM3hTT53fCBuPfuffJfHgq8rHj0T27R1s1Eua7DXXtkXobdYHgehXdpLC11Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyTfYl2NsLzUt/dQOlXodJixqSBHgXEDLhl6DZA4jgv8krBQwO
	eiSzb18DyGhED2Cl9jmohBK0gQWrHbkHXVnSThhGtIPLyJTSaUIxkJeJWS+WrrrfdKsbOMHnQfU
	E1ISJy+vVU/O2ZxC7qa3xD0hvZn0PHLTcdL/4IUBus5KpD/9l0rjN13WPfuMHYCMCQ+EuLHF0oK
	rVDpA0IxGzs91QiDRqiKdLNWZ8CXkz09L8QWfBpVLRlDFy
X-Gm-Gg: AZFdTZdSOV2H/KH2Su1vozKgAtYPz0WbZ4UwbzKelyFljOFkqRIDMxDJlTwQL0xWmIL
	Ov6xt/4eFra59VKdDai3Hvfy3Qn7o2mfgGV8q3pz0F3s1ThDNTMbktB/zk7egNqGUGEApv5t8rw
	weQVfwXyzhd5lWVc83cI3Fbv1v3Hh2nR5pLCY/B3vfZYjn5aycYck9zK57+5FfnyIpDmNtEb4RK
	3JZrfQOiilGpI0SLqQ=
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id 5a478bee46e88-387521c81c3mr2956446eec.39.1796424964853;
        Fri, 04 Dec 2026 14:56:04 -0800 (PST)
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id
 5a478bee46e88-387521c81c3mr2956426eec.39.1796424964392; Fri, 04 Dec 2026
 14:56:04 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Walsh <thwalsh@redhat.com>
Date: Fri, 4 Dec 2026 17:55:52 -0500
X-Gm-Features: Aa3M54pdyc_2x0uSmKQVh_2jM5IbgbmJFmQxu-AkKLo7kZntcgljs0c9DhmBlQM
Message-ID: <CAD+aA83UT-jXQ+hS1VjrCd2-VLtfVt8iY8gQ2ZKewqmce2Nq+Q@mail.gmail.com>
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag
 on refragmented packets
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at, bridge@lists.linux.dev, coreteam@netfilter.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, fw@strlen.de, 
	horms@kernel.org, idosch@nvidia.com, Jakub Kicinski <kuba@kernel.org>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, pablo@netfilter.org, 
	phil@nwl.cc, razor@blackwall.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey all,

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and
net.bridge.bridge-nf-filter-vlan-tagged=1 are set, the first returning
fragment was untagged, while subsequent fragments contained an 802.1Q
tag.

Since the IPv4 fragments are forwarded through an untagged bridge port,
they must be transmitted without 802.1Q tags so the destination
namespace can successfully reassemble the packets.

This proposed commit solves that issue and we observed no issues during
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>
