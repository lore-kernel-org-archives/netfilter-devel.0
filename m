Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797772129;
	b=KJerr3A89sHbtSHGCO89i5lrAbxwOIK+tNVMW/pDnxSjfesQDhGY1GiSPY7/9stXpGk4
	 Qg2QyAR6ubdeu+1BSWzzFE4TDK+CFvMvhbcvFI+HgDkA4Cn/v4Isvd8iZdsPi9Sptu+Dq
	 wzXmMgJmRR00kOfPguTvbEohYNffZUMRovJ5O7LvUzZ7AFFEz0qrMYSsosW+PERxHuQyZ
	 qJPvtFGsAmLc1cfy2FH8kXaUgK71pq4BrjDedee3gA/4YHOJI5aIFSbNayHvNBOLVQW4n
	 MJ2JB51/7raAIqDKqWBXHkPE8LKn829oaxjKV3dmfyiJjRmiu7jHYBVPdH2mBtV9aaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
	b=EmML2lWQBCaKRJZOsDOWn8wfmiWuUZGJwS232QmY+J3KXaWES0055ZEtQz8H3FOz4iIl
	 BTeZ+PHJFLIqS0UOwjU8UMmhm6OCYT7RBY+qZecB29X/xV9etrVq43ljC7wqUGrnOwqlB
	 1mbfBKV1uVik9CzYxhTWrJZbVuHrc+bXwVLPFnnKEcZkcFPn1MMN/pUeu79WD64iPodXe
	 cYcVWN+Aqr8iu2GTZ5KOACNbtFlJmE7JIYo17uEEyAhJFMqIQOTi6p39TFl2Z+dHisgVU
	 BNs0GFsnOtDgQJeaGLhpqMAqvLWNG66SlhugMasTld2pOyos/63JK0BRwhw6nWoZaYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXAROV2k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955E0606A325
	for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 13:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXAROV2k
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681dc3c31ddso695390d50.0
        for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 05:08:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797772128; cv=none;
        d=google.com; s=arc-20260327;
        b=ncL6qAlmtE4xnKYGUIfwnHR/TxugiKTNkZAYnAypQbENkyaUHGcoIQv+7fA782juuT
         sInJ8A3BXIZguqkaMrE96VPh5g7zEwFuPzg7FReGefzmXuuB9pzci4Fow4MdvjtgCFqf
         GdvtV1t/9twGN7sIzNbcgRP+ssh22+qG47QkqG5Da1XU7eWiK0uopOktMwy7HofnU8u2
         XOISKyDXlU+cdZSvzMJ/IE1uIFst2uhk4OcQzIPnQihdVPXsyqf1fNId0fXZ9q2kfgJj
         Z+2FoK+SfbAKn2Azo2IXXMZIztzYkF6sbhSlJcTR443UWICYfdVyQqJxaZhF1u/Jv0sE
         dvvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
        fh=e1JzJR32Q08b5adNWk1v3M5N/wQ/1h+z22YjaQbpnm4=;
        b=a01tT35A+SO1IJKULt6avhls/lCENepPUkKO0JIVDtv7Li79015U+oZYMOTN5cnZO0
         JX7ilhW/PfR3GOdEBu4+4Uxz0yDrSu4c5QJnQ8wrlHuvwx/xM/6iPjSizpC7gz22aE9C
         UkwdBJW+skL1zWiCpJKyfMOryiCk6BzQGwfMp7DXAcLhTVfOceNjp3uvMIQAObc8uOOu
         ahMA2+C7uxr+Xb9Nnse7+WwLUk1sIXHkn/F6Nyp0GlchgwiuJ8fDICVVsXFjVBk1TtB4
         6gQHX+7AkObmANjSAtQHYC0/TTyL2dmAC4JkPOVawxLG5FosaSjQhmfpYo/nBN40VPzk
         lOzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797772128; x=1798376928; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
        b=oXAROV2kVF8La5zs0hSkJFyrupDoZ5iLgPMAuu6n9IPLnEv6Qy35rRkjUAGdG4KEJf
         I87OYD69npw61ElSYB9r0SGlXqvZJ+xcZeQqQzpRvURZJVOd6lHpPE5yX+7mhNSwsJSF
         XO5yMgezR3lTKOjM5+yoT3YteHHXvgE5addtzotij7+nOVHD0VRdc0jfv8OZE17kF78W
         s64jcz72UctFfDv+Wgm87VhvJFmSJdd1sJBB7Q+hx7eQAyaEHlF33GzQNiazBCXqqwuW
         SseEmtOfRRjJv9OIElH9b95ByWRD1cjONbZGMGUDIaNHDzMrTqxJm0CwrEQj89jbU3i7
         Yicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772128; x=1798376928;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+c247GzGwDR2jScr9AGFgXyiXDaYvRHiGPp4HW1j8gg=;
        b=l3xm1CVse03npaBNPBUc/7tO6XBikWFL+TY2Hl/Xt7OWIety/N7sGxY/NOC6yJhOoZ
         H4/ZGlaSc/Wh9HENAeEZDtkmadPG+6Imr4kxNbjbWWcFncdteobrFOWmViz3dxDyETV7
         D/wvNKmZwmDmS69v2dkESOIRvuqI+t2gMpJwQjHLIuH3AtIOQgYELw2CmVlsDrMwFPwm
         SM1NpceVKAfxtvl0/tYW27vlfY1AFhV/8fEPTyWt7OjOA4IBrVhTIZ6ysWPqIJY0fMjA
         5QxP/8CgxN8wKcwipsgixEQ5l/HRY1rKBDtPep58RkHZRJ3IbOlAMJBpyLUBbCaQI2e3
         /+Xg==
X-Forwarded-Encrypted: i=1; AL+hErHbpDAKzAL1Mylc+U6ScvTG5Lf4lstcmTE8YYtdtqcSu6oElQO6QccHiecWAd2xE1BJGDhycmE729q8JmT6KyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOGdBBLPUCF3wa5Vc23yCBdND1M6ObM76ihCVhd7cVbt7C0eCP
	qFMimUkNUqQsOu/RTA3sL+Gd+lcAibGY2xosSsmO90/jf0cp5f86ReNql/a3JUFWzhDxnB7lHYJ
	IMcoM72ph6W1Kvqu4eWu7y5dtGlb+UMY=
X-Gm-Gg: AZFdTZfV1XZ1o9KCy+rfOk3ygzbLYVemhLKKQvrGTKzTXm4vK7c83PIF1tq9YwP4r3T
	gOUpqiMJnRkx+Fi0BLIogfd0TZl6LTITZX/YH+fVnhLzyUNo9hwLDdCyWumqRqmdwrU409eVfRv
	gbjeub0cLXWHVSyM7O54gjr7ynvIwcvnHiNpEmCDj28eBV3wbX2ImG/9a0NKen6pC1Lg05MkC53
	S+0kCx8mrFo3Bx9WA/DpPb4bNncYALHogq1K4SMbZQ6qU3g9naJ5afpcUKA+zKl8iCKpsYGG3Rl
	W2uVZ79TQCtwCRnFpApsidnTnrfi0M/FG8nhqwOJFk4gyx83oE1+8Wq2ccC0NesxoyjoanDgNdz
	tTtzynaxTS/lPwEmIunm26L3z/720Vra4+V3x468O0zbr2KPCcvM3BZ1/dnTe7bzEJLz0yYH7aC
	ScHVla4Gz3za5rJKeQzT8KkQFmQAluFonQF07msQ==
X-Received: by 2002:a05:690e:4851:b0:680:a30a:cab0 with SMTP id
 956f58d0204a3-681d2a390cfmr1198067d50.45.1797772127442; Sun, 20 Dec 2026
 05:08:47 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 14:08:46 +0100
From: David Fisk <lord.xidious@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:08:46 +0100
X-Gm-Features: Aa3M54rcQvAWmR_OvyooA4stRPdeLhc_fCc4h7RmMwD70L0V1fPTJgzPCFiM4ds
Message-ID: <CAJiLh+1Qu6emCOUKbgcgCBpTP=iTfQyjLh2mpaYqn2KmfA1_Ng@mail.gmail.com>
Subject: Re: [PATCH nf-next,v10 0/3] netfilter: flowtable: consolidate and
 cache neighbour for XMIT_NEIGH
To: pablo@netfilter.org
Cc: shffr@protonmail.com, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org, 
	netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000000b52fe066310716f"

--0000000000000b52fe066310716f
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

I tested v10 against v7.4-rc7, using John's own reproducer script from
the original report (three network namespaces, an IPv6 UDP echo, the
router's neighbour entry for the server removed right before the flow
is offloaded, then removed again to simulate neighbour GC on an idle
entry).

Without the series (b5964aac51e0 and later, nothing from this series
applied):

  entry: fd00:2::2 lladdr <mac> REACHABLE
  entry removed, flow offloaded
  2 s later:
  echoes: 6 ok, 12 lost
  destination MAC of echoes to the server:
       11 00:00:00:00:00:00
        6 <mac>

This is the exact black-hole from the report: most of the echoes go to
an all-zero MAC once the neighbour entry is gone.

With all three patches of v10 applied:

  entry: fd00:2::2 lladdr <mac> REACHABLE
  entry removed, flow offloaded
  2 s later: fd00:2::2 lladdr <mac> REACHABLE
  echoes: 18 ok, 0 lost
  destination MAC of echoes to the server:
       18 <mac>

All 18 echoes arrive with the correct MAC, and the neighbour entry is
back to REACHABLE two seconds after being deleted, which is the GC
path in patch 2/3 doing its job instead of the datapath using a stale
cached address.

To check the test was actually sensitive to the mechanism patch 2/3
adds, I tried a mutant that keeps the whole series but drops just the
probe trigger in nf_flow_dst_check_gc():

    if (state & NUD_STALE)
    	neigh_event_send(n, NULL);

Removing those two lines (while keeping everything else, including
the is_zero_ether_addr() validity check) gave 17 ok, 1 lost in the
same 18-second run, against 0 lost with the full series. My test
window is too short to force the entry all the way through GC to
show the full black-hole this way (that took the regular aging
interval in the original report), but the difference from 0 to 1
lost on the same seed shows the test does respond to that specific
code path, not just to whether any patch is present at all.

I did not build a GRE or WireGuard tunnel topology, so I have not
retested the non-Ethernet-device churn problem John reported against
v4 (the addr_len != ETH_ALEN case that patch 2/3 addresses with
is_zero_ether_addr()). I only confirmed that check is present in the
diff; I have not exercised it against a real tunnel device.

checkpatch.pl --strict on all three commits individually reports no
errors or warnings (two "unknown commit id" notices on patch 2/3 are
just checkpatch not having b5964aac51e0's full history in my shallow
clone, not a real defect).

The test setup was prepared with the help of Claude, an AI coding
assistant. I read the patches, built both kernels, and ran every test
myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--0000000000000b52fe066310716f
Content-Type: text/plain; charset="US-ASCII"; name="0006-reply-xmitneigh-tested-by.txt"
Content-Disposition: attachment; 
	filename="0006-reply-xmitneigh-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 504096894d3c21e0_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA2LgpTRU5EIFRPOiBwYWJsb0BuZXRmaWx0ZXIu
b3JnCkNDOiBzaGZmckBwcm90b25tYWlsLmNvbSwgZndAc3RybGVuLmRlLCBwaGlsQG53bC5jYywg
Y29yZXRlYW1AbmV0ZmlsdGVyLm9yZywgbmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9yZywg
bmV0ZGV2QHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lvbnNAbGlzdHMubGludXguZGV2ClNVQkpF
Q1QgTElORSAoY29weSBleGFjdGx5KTogUmU6IFtQQVRDSCBuZi1uZXh0LHYxMCAwLzNdIG5ldGZp
bHRlcjogZmxvd3RhYmxlOiBjb25zb2xpZGF0ZSBhbmQgY2FjaGUgbmVpZ2hib3VyIGZvciBYTUlU
X05FSUdICj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT0KRVZFUllUSElORyBCRVRXRUVOIFRIRSBUV08gTElORVMgQkVMT1cgSVMg
VEhFIEVNQUlMIEJPRFkuCkNPUFkgQUxMIE9GIElULCBFWEFDVExZIEFTIElTLgpETyBOT1QgQ0hB
TkdFLCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0tLS0tLS0g
Qk9EWSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkhpIFBhYmxvLAoK
SSB0ZXN0ZWQgdjEwIGFnYWluc3QgdjcuNC1yYzcsIHVzaW5nIEpvaG4ncyBvd24gcmVwcm9kdWNl
ciBzY3JpcHQgZnJvbQp0aGUgb3JpZ2luYWwgcmVwb3J0ICh0aHJlZSBuZXR3b3JrIG5hbWVzcGFj
ZXMsIGFuIElQdjYgVURQIGVjaG8sIHRoZQpyb3V0ZXIncyBuZWlnaGJvdXIgZW50cnkgZm9yIHRo
ZSBzZXJ2ZXIgcmVtb3ZlZCByaWdodCBiZWZvcmUgdGhlIGZsb3cKaXMgb2ZmbG9hZGVkLCB0aGVu
IHJlbW92ZWQgYWdhaW4gdG8gc2ltdWxhdGUgbmVpZ2hib3VyIEdDIG9uIGFuIGlkbGUKZW50cnkp
LgoKV2l0aG91dCB0aGUgc2VyaWVzIChiNTk2NGFhYzUxZTAgYW5kIGxhdGVyLCBub3RoaW5nIGZy
b20gdGhpcyBzZXJpZXMKYXBwbGllZCk6CgogIGVudHJ5OiBmZDAwOjI6OjIgbGxhZGRyIDxtYWM+
IFJFQUNIQUJMRQogIGVudHJ5IHJlbW92ZWQsIGZsb3cgb2ZmbG9hZGVkCiAgMiBzIGxhdGVyOgog
IGVjaG9lczogNiBvaywgMTIgbG9zdAogIGRlc3RpbmF0aW9uIE1BQyBvZiBlY2hvZXMgdG8gdGhl
IHNlcnZlcjoKICAgICAgIDExIDAwOjAwOjAwOjAwOjAwOjAwCiAgICAgICAgNiA8bWFjPgoKVGhp
cyBpcyB0aGUgZXhhY3QgYmxhY2staG9sZSBmcm9tIHRoZSByZXBvcnQ6IG1vc3Qgb2YgdGhlIGVj
aG9lcyBnbyB0bwphbiBhbGwtemVybyBNQUMgb25jZSB0aGUgbmVpZ2hib3VyIGVudHJ5IGlzIGdv
bmUuCgpXaXRoIGFsbCB0aHJlZSBwYXRjaGVzIG9mIHYxMCBhcHBsaWVkOgoKICBlbnRyeTogZmQw
MDoyOjoyIGxsYWRkciA8bWFjPiBSRUFDSEFCTEUKICBlbnRyeSByZW1vdmVkLCBmbG93IG9mZmxv
YWRlZAogIDIgcyBsYXRlcjogZmQwMDoyOjoyIGxsYWRkciA8bWFjPiBSRUFDSEFCTEUKICBlY2hv
ZXM6IDE4IG9rLCAwIGxvc3QKICBkZXN0aW5hdGlvbiBNQUMgb2YgZWNob2VzIHRvIHRoZSBzZXJ2
ZXI6CiAgICAgICAxOCA8bWFjPgoKQWxsIDE4IGVjaG9lcyBhcnJpdmUgd2l0aCB0aGUgY29ycmVj
dCBNQUMsIGFuZCB0aGUgbmVpZ2hib3VyIGVudHJ5IGlzCmJhY2sgdG8gUkVBQ0hBQkxFIHR3byBz
ZWNvbmRzIGFmdGVyIGJlaW5nIGRlbGV0ZWQsIHdoaWNoIGlzIHRoZSBHQwpwYXRoIGluIHBhdGNo
IDIvMyBkb2luZyBpdHMgam9iIGluc3RlYWQgb2YgdGhlIGRhdGFwYXRoIHVzaW5nIGEgc3RhbGUK
Y2FjaGVkIGFkZHJlc3MuCgpUbyBjaGVjayB0aGUgdGVzdCB3YXMgYWN0dWFsbHkgc2Vuc2l0aXZl
IHRvIHRoZSBtZWNoYW5pc20gcGF0Y2ggMi8zCmFkZHMsIEkgdHJpZWQgYSBtdXRhbnQgdGhhdCBr
ZWVwcyB0aGUgd2hvbGUgc2VyaWVzIGJ1dCBkcm9wcyBqdXN0IHRoZQpwcm9iZSB0cmlnZ2VyIGlu
IG5mX2Zsb3dfZHN0X2NoZWNrX2djKCk6CgogICAgaWYgKHN0YXRlICYgTlVEX1NUQUxFKQogICAg
CW5laWdoX2V2ZW50X3NlbmQobiwgTlVMTCk7CgpSZW1vdmluZyB0aG9zZSB0d28gbGluZXMgKHdo
aWxlIGtlZXBpbmcgZXZlcnl0aGluZyBlbHNlLCBpbmNsdWRpbmcKdGhlIGlzX3plcm9fZXRoZXJf
YWRkcigpIHZhbGlkaXR5IGNoZWNrKSBnYXZlIDE3IG9rLCAxIGxvc3QgaW4gdGhlCnNhbWUgMTgt
c2Vjb25kIHJ1biwgYWdhaW5zdCAwIGxvc3Qgd2l0aCB0aGUgZnVsbCBzZXJpZXMuIE15IHRlc3QK
d2luZG93IGlzIHRvbyBzaG9ydCB0byBmb3JjZSB0aGUgZW50cnkgYWxsIHRoZSB3YXkgdGhyb3Vn
aCBHQyB0bwpzaG93IHRoZSBmdWxsIGJsYWNrLWhvbGUgdGhpcyB3YXkgKHRoYXQgdG9vayB0aGUg
cmVndWxhciBhZ2luZwppbnRlcnZhbCBpbiB0aGUgb3JpZ2luYWwgcmVwb3J0KSwgYnV0IHRoZSBk
aWZmZXJlbmNlIGZyb20gMCB0byAxCmxvc3Qgb24gdGhlIHNhbWUgc2VlZCBzaG93cyB0aGUgdGVz
dCBkb2VzIHJlc3BvbmQgdG8gdGhhdCBzcGVjaWZpYwpjb2RlIHBhdGgsIG5vdCBqdXN0IHRvIHdo
ZXRoZXIgYW55IHBhdGNoIGlzIHByZXNlbnQgYXQgYWxsLgoKSSBkaWQgbm90IGJ1aWxkIGEgR1JF
IG9yIFdpcmVHdWFyZCB0dW5uZWwgdG9wb2xvZ3ksIHNvIEkgaGF2ZSBub3QKcmV0ZXN0ZWQgdGhl
IG5vbi1FdGhlcm5ldC1kZXZpY2UgY2h1cm4gcHJvYmxlbSBKb2huIHJlcG9ydGVkIGFnYWluc3QK
djQgKHRoZSBhZGRyX2xlbiAhPSBFVEhfQUxFTiBjYXNlIHRoYXQgcGF0Y2ggMi8zIGFkZHJlc3Nl
cyB3aXRoCmlzX3plcm9fZXRoZXJfYWRkcigpKS4gSSBvbmx5IGNvbmZpcm1lZCB0aGF0IGNoZWNr
IGlzIHByZXNlbnQgaW4gdGhlCmRpZmY7IEkgaGF2ZSBub3QgZXhlcmNpc2VkIGl0IGFnYWluc3Qg
YSByZWFsIHR1bm5lbCBkZXZpY2UuCgpjaGVja3BhdGNoLnBsIC0tc3RyaWN0IG9uIGFsbCB0aHJl
ZSBjb21taXRzIGluZGl2aWR1YWxseSByZXBvcnRzIG5vCmVycm9ycyBvciB3YXJuaW5ncyAodHdv
ICJ1bmtub3duIGNvbW1pdCBpZCIgbm90aWNlcyBvbiBwYXRjaCAyLzMgYXJlCmp1c3QgY2hlY2tw
YXRjaCBub3QgaGF2aW5nIGI1OTY0YWFjNTFlMCdzIGZ1bGwgaGlzdG9yeSBpbiBteSBzaGFsbG93
CmNsb25lLCBub3QgYSByZWFsIGRlZmVjdCkuCgpUaGUgdGVzdCBzZXR1cCB3YXMgcHJlcGFyZWQg
d2l0aCB0aGUgaGVscCBvZiBDbGF1ZGUsIGFuIEFJIGNvZGluZwphc3Npc3RhbnQuIEkgcmVhZCB0
aGUgcGF0Y2hlcywgYnVpbHQgYm90aCBrZXJuZWxzLCBhbmQgcmFuIGV2ZXJ5IHRlc3QKbXlzZWxm
LgoKVGVzdGVkLWJ5OiBEYXZpZCBGaXNrIDxsb3JkLnhpZGlvdXNAZ21haWwuY29tPgotLS0tLS0t
LS0tLS0tLS0tLSBCT0RZIEVORCAoY29weSB0byBoZXJlKSAtLS0tLS0tLS0tLS0tLS0tLQo=
--0000000000000b52fe066310716f--
