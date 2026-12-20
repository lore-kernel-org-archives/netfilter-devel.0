Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797765599;
	b=iHY7rHFECMsmulmiaSXv0Tsmz5anHkG0iH6HuSpISl3sPYYo32b1EUFWppGEs2Oy5Lzh
	 6kuJurTugpp3rScctbmBVW578ensoRT6NZRO2b2Jk/pKkOxye3P+9ZdOkKiZn3rZtb6xJ
	 V+2uii4JTmXRvK59eWDR2Ztb5Yj7wX68IO7RMNXDTbSCrDvmFJ1WiyiC5I9GetM9r9zBB
	 h43MOXMd9ssRAgSC6qOc8g+Y8Ri972mDSr5V9W+9d9XPihQpVz48hBGtjYZ6G3FdcNRlg
	 R7tTeL2g81AiaOslwpYvTNkI2GHLh+iBcjuQlFalAqaTrZpOvDz2cmPzO4k+BXYnOzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
	b=aZws3fvOj8RnfCf2Sji6jQ8fn4P5i0Dl/saa7cWjPYj+fPdI4maZbGs1nHLt2pdLKeX4
	 /+vrEEQ+SEGcV+sa2+rWw+QBOUrkoEvxhJvS/xUyU/19kXL3lwZHlWcCc8/E1gl9irAAb
	 4Y3244OZyKlq96ZoPPY6gZ1G2Ew4L61pKp86+AAA8S2lQYgHmEQt9RvHYrdijdKIvS6+E
	 OXpaNvgRhDEpgvBNlPXasySD/PiplX2dhMVmGaxiV5V1eey2iJtd6jiYbeE5D0WynpMwV
	 WCGz37npbmqNyBKGwmB9O7dRzKGABzq1R020uhCBu9Q7eyyXRLyPds8p8UcjjllqijA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8q62QIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FE5606A31A
	for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 11:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8q62QIK
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681e5bf3614so431772d50.2
        for <netfilter-devel@vger.kernel.org>; Sun, 20 Dec 2026 03:19:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797765598; cv=none;
        d=google.com; s=arc-20260327;
        b=ibdT6P6dtKfdDHoJaOAM6FhXINydcj+q3M20JU8htA2MIwYTe1R8Moa673Bhu1GVkI
         aHObJFX6FvEk8SSiZLG03cE7WwsVfkrhIl9QdFSIC8/oyUx2habMdrprC+QGrN3QHXRg
         gwagQNw3vf8zLgzsk8jKOg+qRjHcRDc9JQJVgn54efbQLCHqGYH0vNmdWDkB5ji7FO1M
         6Bs6yutgOenGwFB1os9/E+vQl3e6k6OMY8o5ccguEW7ET1JedhCZqUyTMw3bjoYO8ele
         PAyO/ojBWtvlIu8a54lZ/Xa7aWtBNzd/eBtdco0mydu4hgTnAJ9d4x6Xg8iNt7i5l1iT
         QJIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        fh=7JglttkVMLOgi4txMB+T2HZIeS55Z3ssWzCsPlTPgoo=;
        b=k/TEqpFfXzq5gFkW5WPJ19klG71nXwpevE9jRkweoLpxtxt8jS44JjSbMb1mTu5+d/
         F8aIT98cP3yvWyvqk1qzc+8RhQsd9LLgbZKaltJx8nPEXsd4T1JHiCYPJcH3PPOvYCCn
         FH/jox4X15GP6MxDsl918pZmRpUSiihANlRZRbuP/unW+Sx5/EfjCb89zf4xIH1gJEQl
         rrr34V3IJOaDigVAPg06vxKBuO6vr6NeqeOfJppL958YJNYthXVHZmZewsnLEdwRYJYO
         3ThPvcQCu6/Eki++yhXco/uQCOVg2a6P75CL2C1ffSJHic2esfAdduAgS9Xoix9WDcVG
         IenQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765598; x=1798370398; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=V8q62QIKVMLblGlLfTbuzcYzBdmWq9yxy3YjzD3U/tI4sEKaq4Ri/eNs0EOglTZa19
         OEZLuUgIIaEzPFy64oMlKlSlxcxzwDHmtZ28HI8ZEvTQ07Ta5YYeI+NlkZ2zcRw4vwX1
         uUxi5UqI+X6C7WtRfnVco2YW2BYLDTNL1JEwSEmh5i1JoktA0P0jaOxOfaJyqBI6jYeF
         4KO9kEH2ZboDTc7txTduUswkIJtGNVxTwhemFmOhjVhA6K1wcKA+DSSP+oWhFUV7qBDg
         QkaUEqJufZuS6O7zHD9lAI/bWYUDFPYNh9lqsP86EGU27F2/jtYCBuqGKfauvYR+BhGO
         cBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765598; x=1798370398;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=c0P2TD+YDZBDyIp0yaHZJLiYm0tENfW6AGvjPLEawmEwE+wkDdesYde3zhCu/tbR3L
         QAGvpVXRScn7/6r9WPANUaY9oXzonNK498tvhCXKBWKhqQl3/hR/Re3SD8d1c9o8NMjh
         mpuRRdiaAa8DOLieMAZdo4JlWC9TlPvFX3oTcg1upuOQL2E5AViTFhN7bQt5QDHVu8vM
         3IXnDN61RRFUI8xc4xQV3OXLKMZzgrJCcNla8/xOOvDrbUe4SHnn2vXBB75h9s/u3wsg
         GqyRP97JPVn4e4nDbasXydJOenIgMiRZnfStUvZsqRCzMNPOUHT8sY9m8UlANTUJgY7K
         1Ggw==
X-Forwarded-Encrypted: i=1; AL+hErGeMgJ/baz/kwfmUNHL/DKbfPMgE+M0ntGmsK/JZh3tzML3oHWnwBFP2OKoioSbnn88xNeGUfrjVSZNjKXm8vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5EMCvJVTQHSBWonh9MSzH1cREbMbyWbVn6At5zwpejxlYkMe9
	mr9+am0X02+ZJNIyF9g0qt9U8/klbDH9LERjd3sjdJbjjd9+BKT5ltc3hQR9cX3szYZQvV/IbXE
	hiuyTBVcTiFSiulTOTyus3YGTrbFK1M0=
X-Gm-Gg: AZFdTZc6xRd2Kay7zV9w7nroq+5Yls4Mody+UYOUUmje0mS1q4s7ICbV/E5bmXtL1ME
	t68LglXMogBt0jtNAau22H8QnkVRrLVcIQISNsekZylRrkZNWyAa1XZsiYHnJ6MZ7StZzq9/qdQ
	yuhhofbDOvBkyaw7FvBe2R8FatQcZdAW80YgNqypo2X8R5dVTmJnDJ+3N9RrgydxkAx/T+m35bT
	zxYKku7PUbfQ9Y0oxWQT4pQmJBs8ns6lEDvpxTB1TcaDWMtQhgaxKtCSsUsq7NrWHin5+OBZt9l
	z7Th/j6CnjegirYsRe6T4eB6IymYOQlIaqEW1MWabywm+0ep0Kk5D00+VeIfWEP6dkSaXeA8vD0
	OFnXoHj6c+pTPaFNiB7hePBFJ8Lzu12gY83TiwxAkWdkjsGTSAr4RoBPWHnCY8p5/tmszrT34gn
	1jkRq6L6+MOW08xZkLCMa3m3nQTqnVZD1gKmME4Fkovm+6dqBlZX2YCM0/jA==
X-Received: by 2002:a05:690e:128b:b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-681d9f94ed6mr1058684d50.94.1797765598471; Sun, 20 Dec 2026
 03:19:58 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:19:57 +0100
From: No Thanks <lord.xidious@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:19:57 +0100
X-Gm-Features: Aa3M54ryifoLy5F4XXdGAl0f_epninnpDpzx4heo5SkTf_yx4J68sqnjLQItp3A
Message-ID: <CAJiLh+1RkVZA+AH_eEDYvW76Jpa4vMgr7wayFxQVg4XZttuOsg@mail.gmail.com>
Subject: Re: [BUG] ipvs: replies of a connection leave with the address of
 another virtual service after a conn_tab resize
To: ja@ssi.bg
Cc: zrgu@stu.xjtu.edu.cn, horms@kernel.org, pablo@netfilter.org, fw@strlen.de, 
	lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	netdev@vger.kernel.org, regressions@lists.linux.dev, xingfeng@stu.xjtu.edu.cn, 
	p-zhang@xjtu.edu.cn
Content-Type: multipart/mixed; boundary="000000000000e3220406630eeb12"

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="UTF-8"

Hi Julian,

You said the NAT-collision patch in your reply was not tested yet, so
I tested it.

Setup: v7.4-rc7 with your "[PATCH RFC nf v2] ipvs: fix connection
reuse with the resizable hash tables" applied first, then this patch
on top. Two network namespaces for client and real server, two NAT
virtual services (VIP1, VIP2) sharing one real server, rr scheduler,
ipvsadm/iptables NAT as in the bug report. I wrote a reproducer
following the scenario in your and Daniel's messages: a client opens
a connection to VIP1 from a given source port, the real server
closes, the client reconnects from the same source port to VIP2,
repeated continuously under load for 30 seconds, while watching with
tcpdump for a SYN-ACK whose source address does not match the VIP the
client actually connected to. I ran three variants of this: one that
forces conn_tab to resize on every check (conn_lfactor=0), one that
only lets it grow, and one that holds the table at a fixed size, to
see whether the bug needs a resize in either direction or happens
regardless.

Unpatched (v7.4-rc7, no ipvs fix): misrouted SYN-ACKs in all three
variants, 771 to 1223 wrong out of roughly 6000 to 7000 pairs per
30-second run, resize counts (checked independently with a kprobe on
conn_resize_work_handler) ranging from 21 to 169 depending on the
variant.

With v2 and this patch applied: zero misrouted SYN-ACKs in all three
variants, with resize counts in the same range as the unpatched runs
(21 to 169), so the fix is not just happening to avoid resizes.

To make sure the NAT-collision patch itself was doing the work, and
not just its v2 prerequisite, I reverted this patch alone, rebuilt
with v2 still applied, and reran the same three variants: the
misrouting came back in all three (923, 359 and 1016 wrong
respectively), confirming this patch is what is needed, not only v2.

It builds with W=1 and no warnings, and checkpatch.pl --strict reports
no errors or warnings.

The test setup and analysis were prepared with the help of Claude, an
AI coding assistant. I read the patch, built it, and ran every test
myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="US-ASCII"; name="0004-reply-ipvs-natcol-tested-by.txt"
Content-Disposition: attachment; 
	filename="0004-reply-ipvs-natcol-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: cf1fe6494c893a8_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA0IE9GIDQuClNFTkQgVE86IGphQHNzaS5iZwpD
QzogenJndUBzdHUueGp0dS5lZHUuY24sIGhvcm1zQGtlcm5lbC5vcmcsIHBhYmxvQG5ldGZpbHRl
ci5vcmcsIGZ3QHN0cmxlbi5kZSwgbHZzLWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZmlsdGVy
LWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZGV2QHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lv
bnNAbGlzdHMubGludXguZGV2LCB4aW5nZmVuZ0BzdHUueGp0dS5lZHUuY24sIHAtemhhbmdAeGp0
dS5lZHUuY24KU1VCSkVDVCBMSU5FIChjb3B5IGV4YWN0bHkpOiBSZTogW0JVR10gaXB2czogcmVw
bGllcyBvZiBhIGNvbm5lY3Rpb24gbGVhdmUgd2l0aCB0aGUgYWRkcmVzcyBvZiBhbm90aGVyIHZp
cnR1YWwgc2VydmljZSBhZnRlciBhIGNvbm5fdGFiIHJlc2l6ZQo9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CkVWRVJZVEhJTkcg
QkVUV0VFTiBUSEUgVFdPIExJTkVTIEJFTE9XIElTIFRIRSBFTUFJTCBCT0RZLgpDT1BZIEFMTCBP
RiBJVCwgRVhBQ1RMWSBBUyBJUy4KRE8gTk9UIENIQU5HRSwgU1VNTUFSSVpFLCBPUiBSRUZPUk1B
VCBBTlkgT0YgSVQuCi0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgU1RBUlQgKGNvcHkgZnJvbSBoZXJl
KSAtLS0tLS0tLS0tLS0tLS0tLQpIaSBKdWxpYW4sCgpZb3Ugc2FpZCB0aGUgTkFULWNvbGxpc2lv
biBwYXRjaCBpbiB5b3VyIHJlcGx5IHdhcyBub3QgdGVzdGVkIHlldCwgc28KSSB0ZXN0ZWQgaXQu
CgpTZXR1cDogdjcuNC1yYzcgd2l0aCB5b3VyICJbUEFUQ0ggUkZDIG5mIHYyXSBpcHZzOiBmaXgg
Y29ubmVjdGlvbgpyZXVzZSB3aXRoIHRoZSByZXNpemFibGUgaGFzaCB0YWJsZXMiIGFwcGxpZWQg
Zmlyc3QsIHRoZW4gdGhpcyBwYXRjaApvbiB0b3AuIFR3byBuZXR3b3JrIG5hbWVzcGFjZXMgZm9y
IGNsaWVudCBhbmQgcmVhbCBzZXJ2ZXIsIHR3byBOQVQKdmlydHVhbCBzZXJ2aWNlcyAoVklQMSwg
VklQMikgc2hhcmluZyBvbmUgcmVhbCBzZXJ2ZXIsIHJyIHNjaGVkdWxlciwKaXB2c2FkbS9pcHRh
YmxlcyBOQVQgYXMgaW4gdGhlIGJ1ZyByZXBvcnQuIEkgd3JvdGUgYSByZXByb2R1Y2VyCmZvbGxv
d2luZyB0aGUgc2NlbmFyaW8gaW4geW91ciBhbmQgRGFuaWVsJ3MgbWVzc2FnZXM6IGEgY2xpZW50
IG9wZW5zCmEgY29ubmVjdGlvbiB0byBWSVAxIGZyb20gYSBnaXZlbiBzb3VyY2UgcG9ydCwgdGhl
IHJlYWwgc2VydmVyCmNsb3NlcywgdGhlIGNsaWVudCByZWNvbm5lY3RzIGZyb20gdGhlIHNhbWUg
c291cmNlIHBvcnQgdG8gVklQMiwKcmVwZWF0ZWQgY29udGludW91c2x5IHVuZGVyIGxvYWQgZm9y
IDMwIHNlY29uZHMsIHdoaWxlIHdhdGNoaW5nIHdpdGgKdGNwZHVtcCBmb3IgYSBTWU4tQUNLIHdo
b3NlIHNvdXJjZSBhZGRyZXNzIGRvZXMgbm90IG1hdGNoIHRoZSBWSVAgdGhlCmNsaWVudCBhY3R1
YWxseSBjb25uZWN0ZWQgdG8uIEkgcmFuIHRocmVlIHZhcmlhbnRzIG9mIHRoaXM6IG9uZSB0aGF0
CmZvcmNlcyBjb25uX3RhYiB0byByZXNpemUgb24gZXZlcnkgY2hlY2sgKGNvbm5fbGZhY3Rvcj0w
KSwgb25lIHRoYXQKb25seSBsZXRzIGl0IGdyb3csIGFuZCBvbmUgdGhhdCBob2xkcyB0aGUgdGFi
bGUgYXQgYSBmaXhlZCBzaXplLCB0bwpzZWUgd2hldGhlciB0aGUgYnVnIG5lZWRzIGEgcmVzaXpl
IGluIGVpdGhlciBkaXJlY3Rpb24gb3IgaGFwcGVucwpyZWdhcmRsZXNzLgoKVW5wYXRjaGVkICh2
Ny40LXJjNywgbm8gaXB2cyBmaXgpOiBtaXNyb3V0ZWQgU1lOLUFDS3MgaW4gYWxsIHRocmVlCnZh
cmlhbnRzLCA3NzEgdG8gMTIyMyB3cm9uZyBvdXQgb2Ygcm91Z2hseSA2MDAwIHRvIDcwMDAgcGFp
cnMgcGVyCjMwLXNlY29uZCBydW4sIHJlc2l6ZSBjb3VudHMgKGNoZWNrZWQgaW5kZXBlbmRlbnRs
eSB3aXRoIGEga3Byb2JlIG9uCmNvbm5fcmVzaXplX3dvcmtfaGFuZGxlcikgcmFuZ2luZyBmcm9t
IDIxIHRvIDE2OSBkZXBlbmRpbmcgb24gdGhlCnZhcmlhbnQuCgpXaXRoIHYyIGFuZCB0aGlzIHBh
dGNoIGFwcGxpZWQ6IHplcm8gbWlzcm91dGVkIFNZTi1BQ0tzIGluIGFsbCB0aHJlZQp2YXJpYW50
cywgd2l0aCByZXNpemUgY291bnRzIGluIHRoZSBzYW1lIHJhbmdlIGFzIHRoZSB1bnBhdGNoZWQg
cnVucwooMjEgdG8gMTY5KSwgc28gdGhlIGZpeCBpcyBub3QganVzdCBoYXBwZW5pbmcgdG8gYXZv
aWQgcmVzaXplcy4KClRvIG1ha2Ugc3VyZSB0aGUgTkFULWNvbGxpc2lvbiBwYXRjaCBpdHNlbGYg
d2FzIGRvaW5nIHRoZSB3b3JrLCBhbmQKbm90IGp1c3QgaXRzIHYyIHByZXJlcXVpc2l0ZSwgSSBy
ZXZlcnRlZCB0aGlzIHBhdGNoIGFsb25lLCByZWJ1aWx0CndpdGggdjIgc3RpbGwgYXBwbGllZCwg
YW5kIHJlcmFuIHRoZSBzYW1lIHRocmVlIHZhcmlhbnRzOiB0aGUKbWlzcm91dGluZyBjYW1lIGJh
Y2sgaW4gYWxsIHRocmVlICg5MjMsIDM1OSBhbmQgMTAxNiB3cm9uZwpyZXNwZWN0aXZlbHkpLCBj
b25maXJtaW5nIHRoaXMgcGF0Y2ggaXMgd2hhdCBpcyBuZWVkZWQsIG5vdCBvbmx5IHYyLgoKSXQg
YnVpbGRzIHdpdGggVz0xIGFuZCBubyB3YXJuaW5ncywgYW5kIGNoZWNrcGF0Y2gucGwgLS1zdHJp
Y3QgcmVwb3J0cwpubyBlcnJvcnMgb3Igd2FybmluZ3MuCgpUaGUgdGVzdCBzZXR1cCBhbmQgYW5h
bHlzaXMgd2VyZSBwcmVwYXJlZCB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSwgYW4KQUkgY29kaW5n
IGFzc2lzdGFudC4gSSByZWFkIHRoZSBwYXRjaCwgYnVpbHQgaXQsIGFuZCByYW4gZXZlcnkgdGVz
dApteXNlbGYuCgpUZXN0ZWQtYnk6IERhdmlkIEZpc2sgPGxvcmQueGlkaW91c0BnbWFpbC5jb20+
Ci0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgRU5EIChjb3B5IHRvIGhlcmUpIC0tLS0tLS0tLS0tLS0t
LS0tCg==
--000000000000e3220406630eeb12--
