Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535577;
	b=2p5RXKXbXYzQ5wZbeQgtxcGgWs23DPDV7XwvtDvlKhAteZWQAEg4Pbpur4CsEd0hLzwH
	 5UD8/s6/70eP2RVpAjpFB7wiFZ/xI30AnCOaZrjQG90rtgWBQGC9MRnHGG9LtmiVG/1UF
	 80/Q5Iz/dv1teeW8aoGzhEwCwDYrMbLOOlgEW4AWETtN3+S1L1TtIh3jPXwOxD08ztV//
	 /BqZAJpD9g4gJr4LS6K1H6q3PeoC4W/nRH7IVuAofZ2hkYhSHq0Ei8VCETTVhKsJX2X/D
	 GMjeRXNrimZQoJnp22rMdU0njyYzh/jd27wm/TbZ/bu5polb9qsnqku3UBw/1gHY1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535577;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=obxGwEQBg9IvU+HTwFF/cdcVbT1rnkZmlHQtdWhGz70=;
	b=BMJ1XvrS950BxGKt83q5nETjeVH/y4Set3yg9Tg0MGlCCcaAXsyoyIGbxPlkoE+CPEs+
	 LnVL8VYALwxaBL20e77hh/pR3thxnVIEjov1Fpr9H6OQEVfJNhuwta2p3LIicGVHg/PuB
	 Na3ldTYOLX6frBzNZKaTbP6qCHh+01kIuKcRShEcAvcVtmU9B8bEdXy4ZXyGhzA3YWflt
	 TFm8ONATvEQjpSm9A9VE8pplys5vt9PqoZaq2Si6K+I3Z40FFx4jXhsx8aK2dZAV+1Ulc
	 hhLOfx4ls6RgSRlJBZny22BO2qHBtsfA7EEGLkmwnHxESt8MjUPZshcaRVj6uZPIY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=b7kTUeFA;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA493606A330;
	Tue, 29 Dec 2026 09:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA493606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=b7kTUeFA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=b7kTUeFA/Ghdy8CU4KT42Vz53Rch0Dc3ofuAySRPC0kls+xvJ0g7X+c1QgmomHP0svMUDxN0zVaxZ
	 IzsqDlDRu1X0cKX1iSvzgL7VW2SH0otg5ICs0p61VAU5XDP+tMt1aBMMluFX7DhyG+ZMNiGVih9ZD2
	 HmCnfJEHmGeE10fQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b33798c306-22ff5;
	Tue, 29 Dec 2026 17:12:47 +0800 (CST)
X-RM-TRANSID:2ee46b33798c306-22ff5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b33798bd5d-b8c4c;
	Tue, 29 Dec 2026 17:12:47 +0800 (CST)
X-RM-TRANSID:2ee26b33798bd5d-b8c4c
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next v2 2/5] docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
Date: Tue, 29 Dec 2026 17:12:39 +0800
Message-ID: <20261229091241.1523091-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228150529.678032-1-ralf@mandelbit.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-3-lvjunyu@cmss.chinamobile.com> <20261228150529.678032-1-ralf@mandelbit.com>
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

Hi Ralf,

Agreed on both points.  Sorry about the Suggested-by: tag, I misattributed
that and have dropped it in v3.

The LCO section is now a short note pointing to skb_csum_is_seed(), with
the seed rule and the caller contract on zero UDP checksums in its
kernel-doc (patch 1).  I kept it as a separate documentation patch rather
than merging it into patch 1 so the code change and the documentation
change stay individually reviewable, but I am happy to fold it in if you
prefer.

Thanks,
Lvjunyu


