Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796271840;
	b=obYtiiYV5zXsA96IBEsuKtIeBLnspF1G0nS5phBYMl+ajlZ+/WKB+BRuvQr3C0ex7DqQ
	 ATl+AnAp3Jz7N6PMO2j/RYTyG8KdA2FW4m9Mvemsq+bFinAgfDg27ceW3wyLKILg/6ehb
	 1ZVkuj4jzqpkn0nVWmofVtU4IJQwqHwUDqGE2CoL4gECkASve1zM6HGaaXCkQQQrAj/s7
	 7Lnn/CDdyzy3EphdYNS7OtLVYFKRjDZXzR8zdE8tXmloAO5EKL73bbtB1hIRY+VM/cOsj
	 3KH+XMw5s6Ip0vpztGGqLlPPkGy43UzBPBHlxsSL8iFGsB+zIdC3XCexEdkWxfMh53A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=dLB+PEbQbSZTrIf5+jq/jz+PvWqAkLbmB/a1Wen+cIs=;
	b=fvy1OelqyM9yCdC68kB9cC/W+VlWirUdX6avUT+q6sia2XoFzBXkTcVs3sOidtbYAIPN
	 dovTvjHav37/RayUAqB3Fig3hjKc+kFZF7xLkYA/l4YVplldAu7kkRC7yDXddBRRyPM+S
	 SfGO+khDB4oPcJ5Ug/PBmBmZy3SThkWncS858dMegwk24c1qwXqape9kJm9JNlrK67L1A
	 RVYQ3DghXSor2dPzaQ1ptwRdMp7JS/hZFZsuEyJIE1DSW6lYYKyW4MkYfsxnxxd2G+uPi
	 sz9fh94Up/3bG62ul4DtBad1ocqkvXOb0npsMioHtfmkyJrReRe2GiLNtZwlMheqxDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pk+p8Tkk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637D6606A32D
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 04:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pk+p8Tkk
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3984565c88.1
        for <netfilter-devel@vger.kernel.org>; Wed, 02 Dec 2026 20:24:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271839; cv=none;
        d=google.com; s=arc-20260327;
        b=YHF81SJ2lGWuIx8P/BTemjI2pJkId4K7Abklsz71NDGBHBvwGooCk7Mqi8qrYSn32g
         RoyunzwBuesIFfqG3Ku9ZRxvhMYC+7yvcIyTw+Dj+SknUjwN5r2koJdSKhUl/zLfsERS
         qyj+UR5COiW3qAMJv9ceDesVhFkFIU3NQa22x+uzhpk8kMOkBojmBuHsFSoUxqNmft8I
         yXF3sYelpalSHBMTeaW0HGoZGLYmpF1sCY/iU1xLrVCuwUlKqg/MBhol1i5s9p/HuEEv
         5wkVGeZJyAhuwgGDtjSoKNAesctcknazGLU0Y9pTV5E2jfEsCHIE5PdlJEKvptK6iDwN
         Qx4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dLB+PEbQbSZTrIf5+jq/jz+PvWqAkLbmB/a1Wen+cIs=;
        fh=94XZ0kbhVmGEa7CVQQn7x19t/0l9HgwgaJK+mk7Jllo=;
        b=Qvzhi8bM2Rf2R8wLBsC2N1c0aLt4wvffnqo+PF3h5RcRxvy8n0EV8dRpftB6iBV4u2
         DGJUIl09T3k3RK44qSSA5norQ1nhXwWrApx3hn2pVgtusJYCb93rUW2DdaD/Gg1OEcQy
         jwAKh1u6PMGe0dva7urdL5H6sV/n+KZLdCGmnp61LAAod/m+yXsZoQxFDNnFA41gRBSS
         v2VMrPtt2emlIMFljE59e44mJ3H6qVGR4cxZ3UYlBHVMHWFhhK/2wa1Km0LhfEiUfCwA
         VQSiiUoQ7vZ4x8fKdaJmJN9mbOYzSn0up/+/sC31Zyvoh1PIamEVjaIR8Rsf6d20tAkk
         kndQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271839; x=1796876639; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dLB+PEbQbSZTrIf5+jq/jz+PvWqAkLbmB/a1Wen+cIs=;
        b=pk+p8TkkjapmaVzJ6z/iDMtKPlOw5ZDWOBpSmYqaCMIRvKqqQAzKuCLFMezNPBv2JU
         PJ9fANFdmQedpfuoz+t98pq2uycjVFa7hXx0zUB/Ck24G2NKYpwbQdywGNP9HeY2OiqE
         gGhTVWLU6sJpe4QJPl85SDKYGW7onDTiD7V3v10HnMdpwnw/WFZrz5xNDEqjc8fSliAq
         cunNeI9PjWo7TVlwtkezgi5Cv0WHYp8MrJ2DpatSQUzbyHuMy+oMvSgqtTpLVLPZUSdz
         YZb2bCeEnuHYD1ceBW6jnXqVZxy5vvQa1ILhtpsC4rUQcwhQ/IUgp0riU1eWVdxAMR5I
         fdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271839; x=1796876639;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLB+PEbQbSZTrIf5+jq/jz+PvWqAkLbmB/a1Wen+cIs=;
        b=wex/+1Ml1RuEOCpQNnE8m/P6dKC/phVX4y5ZtVSR4VpyveXSE0FoRWSIgCenJuHiWM
         +seyirwUnSNJjRA6ox+7NgdmPhtkubbS7HTlf2xrZ3qmM7V+4aeuhln2LHlBtyvPKYzv
         Q2GYYjrSEm7qDDewHFEEqQi5j1ovFeKR0Bav7SyEA1RMhU+x7afUKFnU97+rSmFF5lTr
         yb9wftfQQ57eL3O7WFb69uSlN2IzhmadUwNQhy3dXtT91Cqhc0dxMzOge3qwDj4wtVyG
         LZIWHhhGTRAgrhoOlK/M5huki044ZN27Q0LOrIBo2sMpvQVpRI22998IHG4hL1zcaQvF
         Jldg==
X-Gm-Message-State: APuU4Z+c0YBwuugrKKqpuRk92ad1tUFCABIisbrmsMDLvPcPioq79B4/
	+/9FHDvctdcQ1KbdeIe03b+MTImYev6MfIJqDWkw2UO9AWc4t6Oe6GGmo3bzhCIZ9d9OkAmCByY
	I0In/kW7NGpjCutobIN0ki1fbJ78o24DpB7rt
X-Gm-Gg: AZFdTZfvpSDpNDD8w60+oj93fzZjYpV/iSD3v9/AVwEBtjW7TqUdJty5mJvLOEuv/tv
	5QvgvGKEb2G75/T9TJWHw0lmuZ/QvzvX8JvGD0Zjq8E36TU6VBHyeoYntXYWEg/vVK+Cl1HWmJb
	Y8SMGzOIvPV2+TV1YRgPaPrKcJcpAqlngMyusrozNiVCUhvIsO97jAz9QwvSAoD3VwZ0t4lcpc3
	4q1s3777tZelqv9hNMsot3ijCFemV/wObunLjJ6x9Bbu44evtUnHYaw/Rn6EALdBSGtWCwRS1SF
	UxnybPujEx9JVJiZTHCHBmru3AYE70R14i8FT+HLWlOOJtld/F1PICAIsNwKKXr+fx37d1kAgpC
	u740UoHciZc6MkZwJwSVH0M9L5FDYwNTq1oYDhyHXkDZs1Z4Eruw2nmIdiSeq+FSt/yqLFQ==
X-Received: by 2002:a05:7022:f509:b0:1b3:ad88:b9c5 with SMTP id
 a92af1059eb24-1b5568b7e07mr43755924c88.24.1796271839341; Wed, 02 Dec 2026
 20:23:59 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: juzi chen <juzijia2019@gmail.com>
Date: Thu, 3 Dec 2026 12:23:48 +0800
X-Gm-Features: Aa3M54oVyqr_CAL1_W6n8So0oSKIXt1O_3iEIDhGGVw_PoD1kupVi0xGLNDsdRA
Message-ID: <CAA_KJ=-nUYwe1cO_NwJ-CafdVnOhN6C3MwsSiGB2PiALrV288w@mail.gmail.com>
Subject: [BUG] nftables: ip6 dscp lookup against 1-byte interval set emits
 bogus 2-byte hton on little-endian
To: netfilter-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Environment:
- Confirmed on nftables v1.1.6 (OpenWrt 25.12.6, nftables-json 1.1.6-r2)
- Linux 6.12.112 on aarch64_cortex-a53 (little-endian)
- Status on nftables v1.1.7 and current git HEAD is unverified.

Minimal reproducer (dry-run):

  nft -c --debug=netlink -f - <<'EOF'
  table ip6 dscp_repro {
      set broken {
          type dscp
          flags interval
          elements = { 4 }
      }
      set control {
          type dscp
          elements = { 4 }
      }
      chain test {
          ip6 dscp @broken counter
          ip6 dscp @control counter
          ip6 dscp 4 counter
      }
  }
  EOF

Observed bytecode on aarch64 (nftables v1.1.6):

  # ip6 dscp @broken (interval set): extra hton(reg 1, 2, 2)
    [ payload load 2b @ network header + 0 => reg 1 ]
    [ bitwise reg 1 = ( reg 1 & 0x0000c00f ) ^ 0x00000000 ]
    [ byteorder reg 1 = ntoh(reg 1, 2, 2) ]
    [ bitwise reg 1 = ( reg 1 >> 0x00000006 ) ]
    [ byteorder reg 1 = hton(reg 1, 2, 2) ]
    [ lookup reg 1 set broken ]

  # ip6 dscp @control (non-interval set): no extra hton
    [ payload load 2b @ network header + 0 => reg 1 ]
    [ bitwise reg 1 = ( reg 1 & 0x0000c00f ) ^ 0x00000000 ]
    [ byteorder reg 1 = ntoh(reg 1, 2, 2) ]
    [ bitwise reg 1 = ( reg 1 >> 0x00000006 ) ]
    [ lookup reg 1 set control ]

  # ip6 dscp 4 (inline): direct masked comparison
    [ payload load 2b @ network header + 0 => reg 1 ]
    [ bitwise reg 1 = ( reg 1 & 0x0000c00f ) ^ 0x00000000 ]
    [ cmp eq reg 1 0x00000001 ]

Runtime symptom:
- IPv6 UDP packets with IPV6_TCLASS=0x10 (DSCP=4) do not match `ip6
dscp @broken` (0 packets), while `ip6 dscp 4` matches them immediately
and IPv4 `ip dscp` against the same interval set works.

Root cause:
- `IP6HDR_DSCP` (offset 4, len 6) crosses byte 0/1, producing a 12-bit
(2-byte) rshift selector while `dscp_type` / `set->klen` is 1 byte.
- For `NFT_SET_INTERVAL`, `byteorder_conversion(...,
BYTEORDER_BIG_ENDIAN)` checks the 2-byte selector width rather than
the 1-byte set key width, emitting `hton(reg 1, 2, 2)`.
- On little-endian CPUs, `[0x04, 0x00]` becomes `[0x00, 0x04]`, and
the 1-byte lookup reads byte 0 (`0x00`), failing to match non-zero
DSCP values (and potentially falsely matching `0` if present).
