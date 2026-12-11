Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994549;
	b=o5Us/C/qatxjXWrGhoJNPBSGAfxqJyaNT7YPZAqeE63G/LL2LxWEv8Fqkk+SvTOZTNzI
	 NjHtqwlkcJrmTh3dX/dznP1yQpTWYft0eBAuZq0x1mu+m60rmBD2iSh6nmXs+dYPJMmbC
	 jaMTQsnaP4N36MKS59bMzR4avQmv3O7GEdm/s+ki0cbg8YKK1VLAXpxAISozyBXEoGH8V
	 Vt8M77HlskMpjdSank60JpHI/MTrXbAUN24zu74FBBVYdAES/yBcwfSy/3q9Q7CZRHqpX
	 jZFe5Qp8dEggf1nSYhtvPB1o48kWFTNtvnDXnLwrm8rKMRVxBBHfqxNLUK7vSRyeVyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994549;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VbkHvxxevg//4WuKwL0/9wbtpDig8OGfnG5aXFsUQ1A=;
	b=MnDwEy2xOZGPwP63CzLoqpahEkTUV2BLk0jukQ4L4GKgtIXZpJabVd2C7RujdabjHB/A
	 GMeC8Jw+3opVRv6oUwj4GeNlAHO1isDdiwx4/lcbChK5cZwVOxFWrPwAWg/hKfdxtvWaX
	 rg6HyTHd6SgSHbnkcJL+ESuEhq7ZO9wxFZ8HlgGxM7I+3AzxGLLJ3159Bbs0rMPJ22j+V
	 DOjlQ0qkZSysgAxo8fY+6XFA53eRoHQVhRct8JPJIZl9eMuHmsuo0+kWntvPNrzOcWqT0
	 JFZyDRN38ZkDj5ReSLZwUgX7DCgD3HxuQYKB/RFYcDI+JzPOCxCLivIMXHkPL908i4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuzVXTJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19856606A331
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuzVXTJW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994548;
	b=NY67zD6sWq9EllnSZ6kpgUAHLYcFs13lYtxY8eWIxTGw3WtiUJIdKZwD4K9v4lyMTSpb
	 Bv6FO9AarTjZZ/75HNbpVdg/PZO7RENumLAEVQ6ZqZUf1cjNDYN1Dx+Ie7KZZidCmQmfm
	 aHJDZa8XYURk+UHkO9p/JanfOCWvXRTtZHJ2O7MaWMoglmieIpnF6i9eW6V6rrB8k/X/7
	 WPdfCuOYk3xmVZ7QqQ92efx5WJVX2eSL0MjxmlAB88NzWQoQkhTst2PzQ+/kA8n272SBB
	 oxg/T+Jknjp+j3iwSU3RxCKT2WM/ouLbxBlyR2fR83uOtpkNT50oaswr/oEqTQerEAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994548;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VbkHvxxevg//4WuKwL0/9wbtpDig8OGfnG5aXFsUQ1A=;
	b=v7fx+sf6nrQxJcnP41ZJM8kJncWEmaqIwEkwtYD24vNLMpsCTxsI1rSYPzNaTRpjFBaG
	 AviNjawRUZtIJwXvuXSwdOMfARtuU2Tg9IFB4ftGJcy2WMq5FKjP+RBn/sNcF5S8XRjuY
	 Nz5eCv2FOMWQMb+u5Y3MfMjWwc/9PoTKdsql8UbXyyuJzE+DSA+EuFrzpx60mf+3SWgl4
	 r/GpAeNaEQllfJJ9dChmDujosmtEUnkI5hapAeU6iKAzLqvs8I4gzYfsco9VqTbgcFHwO
	 UDWckdA87vt/egrGkVbco8SJZyyybob8BuFUV31Jha4N7+IEJ2aWqKjinD2brqygYtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6542C1F0092B;
	Fri, 11 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994548;
	bh=VbkHvxxevg//4WuKwL0/9wbtpDig8OGfnG5aXFsUQ1A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZuzVXTJWgBVJRYArfPIrSoixdl6NonxVGT0D+IX+wuu56tlGsRTixJ2hzl20pzYTI
	 AaCxJ203E/rjcVHcUorAVJm5DwAFEe7nSCx1TPrznPZUbPFDbh5AkE3qz/s20rWO9l
	 yPRGMAze2GGFzHy6fjbyCUwWf5Vn47w3TxfBqnT1aw8YB/X/dH1wYt/IaIho+XXTCB
	 cWpIRWTsZ2WEl9M33ZItIii5HF2h7lCfCXFdbIhVr62D212LF5fjjZlAHAeWgHQBHF
	 +vA5r2/s17QKvxVsM28452whDJ+f9YBby44kmqfPnVPM3y/eu3EBBGGmpfbW70IEZS
	 jvDl8WJYiPebw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D729152802;
	Fri, 11 Dec 2026 13:09:07 +0000 (UTC)
From: sppmaster via B4 Relay <devnull+sppmaster.proton.me@kernel.org>
Subject: [PATCH nft 0/2] cache: filter set element fetching to target sets
Date: Fri, 11 Dec 2026 15:08:58 +0200
Message-Id: <20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2QUTrFp/RTy02Re7UqNkoxRK/
 92oxxmYWciQFUanZqGMt5o+UgW3aSiMfbqCVSqT3/q9887xsGNDwYQ7hz6M4KhTQeb2IO4oIug
 6UK2fGVHn3/lMKRa6/KW9hhtC+T5pXT/sUvnZgAAAAA==
X-Change-ID: 20261211-b4-setelem-cache-filter-57d18ddde99e
To: netfilter-devel@vger.kernel.org
Cc: Phil Sutter <phil@nwl.cc>, Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, sppmaster <sppmaster@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994547; l=1973;
 i=sppmaster@proton.me; s=20261211; h=from:subject:message-id;
 bh=yyGxFOqaHQpVTMOFB9d8wHCz5T4n2uSxQDNoGp/2rp4=;
 b=uX46F3gHZNeDs1RaX3U698ax87kWi/M/Bmf1tMqY78tIOiPaIDd4ByyvwL0dD7JoPd4i6Sd4m
 D24YlejycnkAFDsngtMLyzFxPSn/BOvtUoeZi2QOjKcNCwOpfJOVg3o
X-Developer-Key: i=sppmaster@proton.me; a=ed25519;
 pk=XVJ1Y0g274AUzpivO9JvYwMyZIK+PqrOOJQMZguIdn0=
X-Endpoint-Received: by B4 Relay for sppmaster@proton.me/20261211 with
 auth_id=1838
X-Original-From: sppmaster <sppmaster@proton.me>
Reply-To: sppmaster@proton.me

This series addresses Netfilter Bugzilla #1735 [1], where set element
operations (and table declarations containing auto-merge interval sets)
cause libnftables to dump every non-concat interval set across all tables
in the kernel on each update.

In setups combining large blocklist interval sets (e.g. ~65k-240k elements
in a separate table) with frequent single-IP or batched element updates
(e.g. dnsmasq nftset or policy-based routing), every element insertion
dumped, parsed, and freed the entire blocklist table from netlink.

On an aarch64_cortex-a53 router with ~65k interval elements in an unrelated
table, a single `nft add element` into a ~270-element interval set drops
from 12,621 mmap / 116 recvmsg (448 ms syscall time) to 71 mmap / 10 recvmsg
(2.85 ms syscall time, ~157x faster), and a multi-set element batch drops
to 30 mmap / 12 recvmsg.

Tested against the upstream nftables test suites on Linux 7.2:
- tests/shell: all cache/, sets/, maps/, transactions/, listing/, nft-i/,
  nft-f/, json/, and optimizations/ tests pass (including the new
  cache/0012_setelem_filter_0 test)
- tests/py: all sets/maps/vmaps tests pass
- tests/json_echo: pass

[1] https://bugzilla.netfilter.org/show_bug.cgi?id=1735

---
sppmaster (2):
      cache: filter set element fetching to target sets
      tests: shell: verify set element cache filtering

 include/cache.h                                    |   8 ++
 src/cache.c                                        | 148 +++++++++++++++++++--
 tests/shell/testcases/cache/0012_setelem_filter_0  |  95 +++++++++++++
 .../cache/dumps/0012_setelem_filter_0.json-nft     | 135 +++++++++++++++++++
 .../cache/dumps/0012_setelem_filter_0.nft          |  42 ++++++
 5 files changed, 415 insertions(+), 13 deletions(-)
---
base-commit: 1e1bb3449af0f256eb006d5de242bb1f64632d68
change-id: 20261211-b4-setelem-cache-filter-57d18ddde99e

Best regards,
--  
sppmaster <sppmaster@proton.me>


