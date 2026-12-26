Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296932;
	b=yKM8jQTSwo37OVZQEe8mfcKY0glQeSHHgmfbcrB+8lP6tMp2sikgHDK8q2hw0eMmqsIp
	 Gu8xbpIlE4n945zESpBdMkJ0caVQV/xPnN69HBTLm6w++AMoVsITWjpwDkSPaSm19dayk
	 JUkQK/duXSKf29D0KyP17G971vvzGG+8bSh9Axb4B0tu8OecGNY5Smfr+wU+D3NTmaK33
	 NA4Et8faoiF1sUDP9UETYZkelUv+u2I2Fv4Zq9ya3BEAWqlxkT7amVkrAAEymV3chqkTv
	 B+XeTVqkago8G1gCYgF9Cn5cwj0vU05C6zt6XcjCyKvrioJu8wojRpSnI8Rd+/BElCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296932;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/r57wSCkiBXjADGV88PvDBd3R9fL8hPXiIgl2XBTcjs=;
	b=jGT1+MA4eKUIvOVy+Ni/ljs2nuBa/fRMn5DolOYtKLNroB1hXj8/RXOji/ZidJOagA+0
	 QAwkp7tJ9W62O4GfCFO1q3Qv5xPOlG5xsQEJxWnfmY81DOyNU4v0OoL2WBcCjGjnyfsdH
	 nfu8faUaL+MkpVSnkZux067fqR8gNsJZuvHaw/W5MiuDgfrPa1JD+1HxuQt8YHtSInhlf
	 u23W51d+9yZSzmxe9BEWFWd7LxSY/3DzvSExVNI/8mOYt4WRjWh5R1Pc/+PS9rfM+xWE/
	 cplUbEWqkVRY9RdcIHGvWZ4wodDR3TwmKxgXHav8Zi19i5hKVq9CB70GyFmnkkDzBMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Re5rCr++;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BCD606A31A
	for <netfilter-devel@vger.kernel.org>; Sat, 26 Dec 2026 14:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Re5rCr++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798296929; x=1798556129;
	bh=/r57wSCkiBXjADGV88PvDBd3R9fL8hPXiIgl2XBTcjs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Re5rCr++xPFiHE0/TA60URAfkgoNiUeopxl80xWc4vxBfGARpmjqGcuBUQ6mSJ21V
	 u1iPODBg9DXNXZfcRx/LYnlYYCFQQUITM1HKTcu1yFDFn0VkwJPUR7HHcz56Hl6IOM
	 vJ/cHgoL9Uat/dM97yDiuxY+LdM3kdlANkxPZAhX/9unZAjaPxrZawPyGdvJSIOFH0
	 FmYDWF0vU7LYV2TGSlSa2Yl598z1F5hGSOAtgGYjDkBERqNEUACx5JImd+01Ym4FZw
	 opLq/I1CRmVnXyAziTkLl5rmIAOIiGcQAjUY5O1ClVin3PF6lctZeu50HhIFyuDvMm
	 KT9XtsNddTnYQ==
Date: Sat, 26 Dec 2026 14:55:25 +0000
To: "pablo@netfilter.org" <pablo@netfilter.org>
From: CLS Labs <cls-labs@protonmail.com>
Cc: "netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>
Subject: Re: [PING] [RFC] nftables: Irreversible ruleset lockdown until reboot
Message-ID: <ZITyCUX2TrZxcbZUPV53soYAt_cE6fqMUJNgdXRtBa8JYUT6t5UOx2s3UEB2dN9mXM_Ol2NP4jTwaUAsxaHCiY41HpWjg49wFE8kH9kRgS8=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: 04eca118665c2cbe6623ee23debd6c1ff090945c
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

Hi Pablo,

> I'm missing how this feature make it your box more secure.

The threat model is a privileged userspace compromise while
the kernel itself remains trusted.

For example, an attacker could exploit a vulnerability in a
service running as root or obtain root privileges through a
local privilege escalation vulnerability in userspace.

The primary motivation is to contain the impact of a
compromise within the affected host and reduce the risk of
sensitive data exfiltration and lateral movement.

Consider a hardened system with a strict default-deny
firewall policy, where both inbound and outbound connections
are restricted to explicitly authorized IP addresses,
protocols and ports.

Currently, an attacker who obtains sufficient privileges
can remove or modify the entire firewall ruleset without
exploiting any kernel vulnerability.

Even if an attacker obtains root privileges and gains access
to sensitive information stored locally, there is still
significant security value in restricting their ability to
transmit that information to unauthorized remote destinations.

Local data destruction may be recoverable through backups.
A confidentiality breach caused by data exfiltration is
generally irreversible.

Another relevant scenario is the compromise of a service
that legitimately requires CAP_NET_ADMIN for network
configuration but has no legitimate reason to modify the
firewall policy after initialization.

The proposed mechanism would allow an administrator to
configure the firewall during a trusted initialization
phase and subsequently revoke the ability to modify,
remove or deactivate the protected ruleset until the next
reboot, regardless of userspace privileges.

Linux already provides similar one-way restrictions through
kernel.modules_disabled, kernel.kexec_load_disabled and
the audit subsystem's immutable configuration mode
(auditctl -e 2).

I would particularly like to highlight FreeBSD's
securelevel mechanism.

Once securelevel 3 (network secure mode) is activated,
the kernel prevents modifications to the firewall rules,
even by the superuser. Furthermore, root cannot lower
the securelevel again during normal system operation.

This is precisely the security property I would like
to see implemented in Linux through nftables.

I strongly believe that having an equivalent, optional
and kernel-enforced mechanism in Linux would be an
extremely valuable addition to its security and
hardening capabilities.

The ability to configure a firewall and subsequently
revoke even root's authority to modify it until the
next reboot would be particularly valuable for
security-critical systems.

I understand that protecting the nftables ruleset alone
cannot guarantee complete network isolation against an
unrestricted privileged attacker. Other privileged
networking operations and already authorized communication
channels must also be considered.

This mechanism is intended to complement existing kernel
hardening measures as an additional layer of defense.

The specific security property I am proposing is the
integrity of the nftables configuration after trusted
initialization, without requiring a persistent trusted
userspace process.

I would appreciate your thoughts on whether this security
property would be useful within nf_tables, as well as any
technical concerns or limitations you foresee.

Finally, I apologize for any grammatical errors or unclear
wording. I do not speak English and am using translation
tools to participate in this discussion.

Regards,
Facundo
CLS Labs
