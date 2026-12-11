Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995009;
	b=0nNsTzv1uFBPjQ+FWHg/o9kUaosfS65zJS+vUoVOg+kOfALpneFPMWxigi+VIUtQvlv0
	 IIANshC6Sn8WpZlx267OMPuuCFHKslpuRFHx72wEmrQ0JZOTx081hhgIbQzQ6sJ58GtF/
	 w/4eHmp392YgBjLpYrmczeooNJV+GiVBPXqpqGerzTOYc076O0G9dRYDbawD5DnzXGdJE
	 Lq8+KlTw7SEErPqiWunIyKOLq5FPDIRu8Q8agHrUO0kB5Cxx6wzao2GR3Yb3t8RZiuSXx
	 QOxGgLkMVkFSzXLzCgKr/koddACf9vCsr7BGajF/I9HQP4DkWGDaIFboFq9ckNXY5sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995009;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=43x+Zd702Bb7O+nckvhFdnPQa7Ea42s3D8h49/jqhO0=;
	b=3jrQ5fG8qAeuCbdJwjQsMcXMls+Dlj2Mo4a5rgZdswIJA9+X9Df+cxsPcHShtX3MdSqN
	 9npkB18izci/o4PPaqn35t0YCKUQgb1Zud7r9QN3F7ECruYgHsnsOydnnMM7W8Kowc48U
	 9ARlNw5Ld8hYr9fQkAMR8nuecMnr0OJVi5CfaF0drWwhP8FaStu4c3EzFZPumWXEKILyR
	 5GjCMf2PU/7vSdUtKylwTBO59dorSEz4bVxeh19P19EnY8O+rOpQmSSY9pxw/tkPoeF/d
	 rE4ITDybKAAwNrRlii89mqScWwEpJ7S5ScTyAfTRkyzrYsdnv/GTwm51Tja4rtyt6NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=L0seETVZ;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3E5606A31D
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=L0seETVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796995000; x=1797254200;
	bh=43x+Zd702Bb7O+nckvhFdnPQa7Ea42s3D8h49/jqhO0=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=L0seETVZtwjyGwOror5Q95hKkCIi1xNH/shgOwblVZOC8gy599rYASjqFjYKfBodQ
	 tEyGO1p45Io+5OAoXoGtpA4bRq5rCF8w1KTN8k0Vx0X/XAa17nrmz4FQlOLWwAeWxZ
	 ZA5EABatLq8MpEifQbofma1PnrI1yj0eYuH/CeoCHT2zTtI17VQeLtyD/gyBsilHkK
	 iz+0oC7NQESbq/9iylJ7qieIubfkOhrwII1cptbIEdauZS+0NGvi6Dt2unkFCQoY/P
	 9DF3YJd9UrjJ9Gle7EMfvnZjeRMXZW24mBeQakRznUVnY3sIECyTBoN+qq8Uk+VJT/
	 YezL38FpbaK+Q==
Date: Fri, 11 Dec 2026 13:16:35 +0000
To: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
From: CLS Labs <cls-labs@protonmail.com>
Subject: [RFC] nftables: Irreversible ruleset lockdown until reboot
Message-ID: <6AAtjtjRQQfT7abOHBd0W98W5tV0yNGDl-ExUxgt_gXHJp1JsxP4dxnGEiNK0dNYyOhlTjHZJyRTls7JnGIdyEdYBg3NKRRy30uyJfuu_GA=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: b5339d4ce78d732cc7b70b9783ade0ecf2fe4ae1
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,

I would like to propose an optional, irreversible lockdown mechanism for nf=
tables, inspired by kernel.modules_disabled.

The purpose is to allow an administrator to configure a firewall ruleset an=
d then permanently revoke the ability to modify or remove it until the next=
 reboot, even for processes running as UID 0 with CAP_NET_ADMIN or users wh=
o have obtained direct access to a fully privileged root session.

Motivation:

In hardened systems using strict inbound and outbound IP allowlists, a succ=
essful userspace privilege escalation or unauthorized access to the root ac=
count can compromise not only the host itself but also its network containm=
ent policy.

An immutable firewall policy could reduce the impact of such a compromise b=
y restricting unauthorized outbound communications, data exfiltration, and =
lateral movement, even after privilege escalation or direct compromise of t=
he root account.

Potential use cases include:

Embedded Linux and IoT devices with static firewall policies.

Hardened workstations and servers.

Malware containment environments.

Systems with strict network allowlisting requirements.

The proposed mechanism should:

Be optional and disabled by default.

Be enforced directly by the kernel.

Prevent modification, removal, or deactivation of the protected ruleset.

Apply regardless of userspace privileges, including fully privileged intera=
ctive root sessions.

Remain irreversible until reboot.

Allow read-only inspection of the ruleset.

Require no persistent userspace daemon.

This is intended as a defense-in-depth mechanism, not as protection against=
 arbitrary kernel compromise or communication through already authorized de=
stinations.

Existing mechanisms such as LSM policies and nftables table ownership provi=
de useful protections, but they do not directly provide the irreversible ru=
leset lockdown proposed here.

The exact interface, namespace semantics, and interaction with other privil=
eged networking operations are open for discussion.

Would such a mechanism be considered appropriate for Netfilter?

Regards,
Facundo
CLS Labs.
