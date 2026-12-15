Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797376681;
	b=EzuwomWlcXSfnkQyMFEHTxvnPDcdrYUjqLRnKhJUkLodtssLZYFz2mRyahKaaXeOfXi6
	 QMTVk8sYApgQAiJEi1dVLP9HxhKPAbAqA4D6PBz0gPfYtFFCJRjh4LquW6Fct5Awdc8Wv
	 aeDuwPiRa0UNQ0s1NJCmLKzaiQMhM8DqYwpvSHIVpydMBGk/zNHu6H590jSOwT4Mra5C6
	 oFQl7Slhu72e4aYaMPnD1NucLwEu4pHJ05ElJNshcY40YYbVz7LyXcowopdKjo9Yp5v9i
	 ub+MXqMRThL5uQvoORh7F1Uvm9IMq5wVXSpWzOGTihyVv1PSPfrWnVtpYn5n26xDIyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376681;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=r++WiTahzBA98zRt0pzaQqe/w3aNtdmrFmoX15+uMAw=;
	b=ke7a11bYQNbj7V6EZTQMXzd8CPyjE6F5QDA5lMH/FuZLevoj2dA8HSQeQt+mNtScvIBH
	 EyoO2Bd5OY0lZxIucmErWd5AZLO7ey1XftfZArfJyMJi+43hz2OHAnJgj2KwpSFv3TAX1
	 NuwEbG05xH4JO/Xzq3Tj3yjjeWezitmuHwIR6jupb/vfzmMhiBnKji2YLLgOXCvABTweV
	 BWyezOoMwWjdIDeCP6T149sq2sxiWPODuzCHHe2Qww2/nChgMejhvh9E2iTOvMQCt6uc5
	 qnMnjlisbo3FlmafU1s1Yk9DqMS6bFnAzv5DINBs8nF8KB8gXesKi3ms91L82PP7jxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc1VyQaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7B2606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc1VyQaB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797376681;
	b=bp9LDqPHzUzFTsqO8ly+u49vPDNuwvmg4B1vgotUnRhGv/L5xQR6GNDKc7vxZaXgHFuj
	 Y5WOZOmGeaiRpjzwLy4eJEznY59f5dcNvzYMdA0Fyqv8wsMDPIxkN7m/chPwnNQ5Uasow
	 8ZmWfjMSXOZIzu2KNdf46BOXEZcWjpAIuW+ekkHaolBAdOq7Tu9FXF91SY/3fCReuE0lW
	 NhE1hngMoklF7r83uKEq9wzkxtxsmUw9HACuxWHUYRh7T7Er0E9UMvZOzDP5lXQuIYvmO
	 bCgYD09dsa6tXXkLUH/O7EdySxD03/SH9WdrXlpS5n7GPlL5IKOpj+QBRC3wmdq8dSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797376681;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=r++WiTahzBA98zRt0pzaQqe/w3aNtdmrFmoX15+uMAw=;
	b=Iq1Z5mHN9gtwNtNmapaxNNadC6Tkm/FjcCa9/K1O6j2U3HSvmtHhdIsGxI6vP5QmaheI
	 cQUTraQ/xzHyUR7BrUXYw6vZzEjk/qhSFQSCGsb+SvjGlV7HeHPQy3c7ozNoCRAEIE/l1
	 VVfv1gg3n+80//+u0zbcznyVa3xqKJ6a0ET/laFTMzlZhCFcc32JZANErgir1pBewSmqm
	 OGWXECfRWl29qllvvVAJ0T4MZf2f5V+LBv+YjVke1MtmdahQDjwslOg35IniLkOygAvwp
	 dKhCcG3nJ8heEDv6V1r/Gey4ZpLJNcxmZyNrDH+R0MxE7N29CjVI8RvJ6x58FWfHIBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 830641F00936;
	Tue, 15 Dec 2026 23:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376681;
	bh=r++WiTahzBA98zRt0pzaQqe/w3aNtdmrFmoX15+uMAw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oc1VyQaB0xYvAkidGsGwkjRRFNVpY3W6JZ4GC/VMp7vJVOYP9cwJHbmDpqXsTdJOy
	 VGEFTW8FtszlJP3pGUzLuh3qwYzQvUVXhrcn0vwTdAeRaTfdTJFIPPhOyHOnc+p1/U
	 GKpt6byOKIoRD5aqaddqvrrluzftIn4bsI12zn2MIMXM8Lvac32ePIM83Bn39wbT6e
	 UR5Cizd6mlpxrhnM1v5IQcbqo6eSR0VqKsHFpOna/g2VYTBkcsUqXD9WrZ/4d0le3b
	 KRIIaI7IebWHdFi3EdLj3dASipeJOidCrCV/eMCGlF5Y7GnPoTk4T+XEHk6h1cs0rC
	 m4VOfG7TqDC9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12273543BA;
	Tue, 15 Dec 2026 23:18:00 +0000 (UTC)
From: sppmaster via B4 Relay <devnull+sppmaster.proton.me@kernel.org>
Subject: [PATCH nft v2 0/2] cache: filter set element fetching to target
 sets
Date: Wed, 16 Dec 2026 01:17:24 +0200
Message-Id: <20261216-b4-setelem-cache-filter-v2-0-d63d6f9238ef@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr0L+2m9oRQFX3sOwgHYqNUBJW4mGc
 HcBD+ByJm/ezBTgLQJdk5k8JhusG9YgDwmpth4eYKvXTDKVFyGF4CbjgIgOPatatWBjuwjP51y
 LQmuNsgSt69HD2PduvtNgIlW/MryaJ1TcnBvW2hCd/+z/k9jhv1eT4JRVak5NVuaFhLiN3kU3H
 HtQtSzLF2XObwfVAAAA
X-Change-ID: 20261211-b4-setelem-cache-filter-57d18ddde99e
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
 Thomas Coward <thomas01155@gmail.com>, sppmaster <sppmaster@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797376679; l=2700;
 i=sppmaster@proton.me; s=20261211; h=from:subject:message-id;
 bh=1Q1yVnRSo/kr9tWcL+hHT7A+q7Rn80fRsGMuauFTVWI=;
 b=u8Qi+HQlijs/To5KxaXKUn5B52H1CG1YpbdATx0DbENcDWIyQ4EVZRaDgtENkOKEFtOdd5/Xq
 hhKQtADySNUCnBMH4TY+Ip433lUEY5zAuux93d3bsrUgW+/E9B58pbA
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
  nft-f/, and json/ tests pass (including the updated
  cache/0012_setelem_filter_0 test)
- tests/py: sets tests pass
- tests/json_echo: pass

[1] https://bugzilla.netfilter.org/show_bug.cgi?id=1735

---
Changes in v2:
- Also collect non-concat interval sets with initial elements from
  add/create set/map and table declarations in setelem_filter_add(), so
  mixed batches (such as `add set` with auto-merge or interval overlap
  checks combined with `add element` on another set) fetch the declared
  set when another command requests the element cache. Thanks to Thomas
  Coward for testing v1 on OpenWrt and reporting the mixed-batch
  regression.
- Extend tests/shell/testcases/cache/0012_setelem_filter_0 (and dumps)
  with mixed add-set + add-element cases covering both auto-merge and
  non-auto-merge interval overlap checks.
- Link to v1: https://patch.msgid.link/20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me

---
sppmaster (2):
      cache: filter set element fetching to target sets
      tests: shell: verify set element cache filtering

 include/cache.h                                    |   8 +
 src/cache.c                                        | 187 ++++++++++++++++++--
 tests/shell/testcases/cache/0012_setelem_filter_0  | 152 ++++++++++++++++
 .../cache/dumps/0012_setelem_filter_0.json-nft     | 195 +++++++++++++++++++++
 .../cache/dumps/0012_setelem_filter_0.nft          |  61 +++++++
 5 files changed, 590 insertions(+), 13 deletions(-)
---
base-commit: 1e1bb3449af0f256eb006d5de242bb1f64632d68
change-id: 20261211-b4-setelem-cache-filter-57d18ddde99e

Best regards,
--  
sppmaster <sppmaster@proton.me>


