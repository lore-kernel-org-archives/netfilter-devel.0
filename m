Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621871;
	b=zsci2LHFMXgNtnhM7ej2EgUmRBd08+HPafUa3TO+/zPulcbStlTDxr66wxVcrHrDi8o7
	 XoTn9nezzRV0Rb1gFk4sTOrCU5OqVR84xd7kGnZ9GPw7T9Zb+sbF2jASN4YoQCMVjLW6T
	 RX/PZnMOngx8KzJZqlz3pLTVo9UHFFF8nNAahyZz3VhMTvLH9RuirSiLC0ksgzS3uixEh
	 RJm0h9S3f5SECMov18QuV/X5bNZbWCeDbA15wy7OBJz1iCmoaGBgbVCMnLpLs6zg9dw8l
	 D5Xoxpbb3XEdwyBc8Cmmk3pLP7teIlozTaUKqKVSYoK/y8xZItwRYkqKn2f1EpQCgnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621871;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Keen-Lyrical:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Envelope:
	 X-CM-Analysis:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=R0m9I6cKSUTTE2Xhw47VpZwdELrZGa5XxH+hVt/G4I4=;
	b=F/iJiweYr+OFhIkNr+6OlydWtaBQ8yvAxBlLMBIU3zpuyMssMMZw7OLsnXkTATbrFMo8
	 70rfjuDxfDkgnqs3Vd9JnXFEnkh3Qd6TczXNuhxVdYFiXuot7PI6H6aXq3xK/LLNC70ij
	 fa6UNeVhXcadyr+GsetmZGjA9pAVARg6YzuwNqiJkvcRch57oLXBzzdpNq+DBiJfqzYKo
	 /8cUwFFcKfsTPAsLfwT9Owyvp0AI3qIdGLvS2nKXLg07c9DACizlUI+OpaK7iXV9kYqLM
	 dK+AG1mxdJV4BJIKOeztWo4tqBbimcww3q+H5+hbPHgeUJRZA2uXD4ICa4hUv/pA9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=oWGZGAwb;
	arc=none smtp.remote-ip=23.83.223.102
Received: from leopard.cherry.relay.mailchannels.net (leopard.cherry.relay.mailchannels.net [23.83.223.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE550606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE550606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=oWGZGAwb
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 9786B461FFD
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:03 +0000 (UTC)
Received: from fir6.relay.mail.hostinger.com (trex-green-3.trex.outbound.svc.cluster.local [100.105.8.176])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 2901E461AF3
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:58 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Keen-Lyrical: 018dd3f577b9483a_1798621863520_4238259069
X-MC-Loop-Signature: 1798621863520:3142555851
X-MC-Ingress-Time: 1798621863520
Received: from fir6.relay.mail.hostinger.com (fir6.relay.mail.hostinger.com
 [148.222.54.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.105.8.176 (trex/8.0.2);
	Wed, 30 Dec 2026 09:11:03 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibmV0ZmlsdGVyLWRldmVsQHZnZXIua2VybmVsLm9
	yZyIsInRlbmFudCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eU
	Bpb2FyeC5jb20ifQ==
X-Hostinger-Mail-Id: e9ccf3b1043011f2af62bc2411f4ddb2
Received: from smtp.hostinger.com (199.7.159.10)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id e9ccf3b1043011f2af62bc2411f4ddb2 for <netfilter-devel@vger.kernel.org>;
  Wed, 30 Dec 2026 09:10:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798621852;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R0m9I6cKSUTTE2Xhw47VpZwdELrZGa5XxH+hVt/G4I4=;
	b=oWGZGAwbpoqUQtOcFCbZnseGX5zRPOrKnWqot8keNA6OCtdwhDHwP7i26TuabLeZ9OlZ7x
	IQxEPn+5Dv9xkCOIvnlgjNj0cTRFfYlc96pot6O5UPhpnhS+B5qRUiMjBf4voqDilYjyHk
	jzSiknVj0iOMAIt/jLegSDPQtzyGOMcDyzTABgj/AISRCGQ+LLC8oDf9B5A90yqD/gVf75
	j5vKiE/4otgWi75i06yRsrga8hfyzi5pAVLZlnYNX/zOIftne3ESCtrZ1EwhkcEGbD99Mj
	cBCO7XXAftbtd99Co7UfLXu/A1OmnoojGdnZOvII0Zm5HZnFK/GEaN/T5+T0oQ==
X-AuthUser: security@ioarx.com
X-CM-Envelope: MS4xfN6dJjChlJZis/uZS8pmiBFZ7wUvcAz3ArfvXfbjX2tQk/6NFNioqN6zMAM5RdoczxAHOKZEQnX55BrIJQhGNCXloV7gRudR8iyVzfJGMNtLJ0yiAIYl fZAIE2xHhq7zulLT+UWyitMrbI6hgjGFZ3cSXjuJ3R4vdHS14V7cM0CPnN/828VvN4ww54rStNdggnySXBz7xHxgrihVxyBfoLeLoA1R/1PtxqpaLWfaogsC OgX3tRuvy3zIGiIK5yTqrPbohueQdVTIRNwI1nJsr9MqjgBKoBecLR956yFhSn1xHoRda3ZBcamc3yboCMPQt1lZcXGZkP5cyGzo2mEoByyIAPQhLKOUCW2t pdptERYaoyY3cOwGKc10k7Pvt8VtEGygPzUXsbLvkKQCM4ps2Ovhn9kZ0um732Kd1dht7EQ/6ZH3BbQLpNI/ID5TUMYV3yVJp8bBNJgaVw3hxH0WNkc=
X-CM-Analysis: v=2.4 cv=fOFr3oae c=1 sm=1 tr=0 ts=6b34ca9c a=phks/8s7zT2b4HuHhrqWZw==:117 a=phks/8s7zT2b4HuHhrqWZw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=YyWad-C4AAAA:8 a=ag1SF4gXAAAA:8 a=ZLGELXoPAAAA:8 a=KQMOgnA_BQxs__GXetsA:9 a=QEXdDO2ut3YA:10 a=zY0JdQc1-4EAyPf5TuXT:22 a=axF2gdSAH91XkHQ5xmYM:22 a=Yupwre4RP9_Eg_Bd0iYG:22 a=CFiPc5v16LZhaT-MVE1c:22
Received: from smtpclient.apple ([199.7.159.10])
	by smtp.hostinger.com with ESMTPSA
	id +EfeMZnKNGuUwjoAaPMtug
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 09:10:50 +0000
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: nf_tables: request to backport 1e3b9e1c77fe series to 6.18.y
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
In-Reply-To: <2026123031-spill-baggage-950a@gregkh>
Date: Wed, 30 Dec 2026 03:10:37 -0600
Cc: pablo@netfilter.org,
 fw@strlen.de,
 stable@vger.kernel.org,
 phil@nwl.cc,
 netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org,
 hadis.karimipour@ucalgary.ca,
 Ali Mohammadi Ruzbahani <ali@ruzbahani.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <6459AC40-F1FC-47C9-998E-CC9F51025B6F@ioarx.com>
References: <712EFB88-68B5-4B4C-B026-3DCA84C4B9E8@ioarx.com>
 <2026123031-spill-baggage-950a@gregkh>
To: Greg KH <gregkh@linuxfoundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Thanks for getting back to me.
We have no specific technical constraints preventing us from moving to =
7.3.y, and upgrading is certainly an option for us. Our motivation for =
requesting the backport was that the rbtree interval set issue appears =
to be a regression introduced within the 6.18.y series itself, starting =
with 6.18.14 (commit 36ed9b6e3961).
Given that 6.18.y remains an actively supported LTS branch, we thought =
it was worth bringing this to your attention, particularly because our =
tests demonstrated that packets could be accepted even when both the =
previous and updated rulesets explicitly prohibited them.
We wanted to share our findings and the results of our backport testing =
for the benefit of other users who may continue to rely on 6.18.y.
We would be happy to assist with any further testing if useful.

Kind regards,
Ali Mohammadi Ruzbahani
Chief Technology Officer
IOArx Inc. | Calgary, Canada
https://ioarx.com


> On Dec 30, 2026, at 3:04=E2=80=AFAM, Greg KH =
<gregkh@linuxfoundation.org> wrote:
>=20
> On Wed, Dec 30, 2026 at 01:44:12AM -0600, Ali Mohammadi Ruzbahani =
wrote:
>> Hi Pablo, Florian, and stable maintainers,
>>=20
>> Could you please consider backporting upstream commit 1e3b9e1c77fe =
("netfilter: nf_tables: call set ops .commit when building new ruleset =
blob") and its related commits to Linux 6.18.y?
>>=20
>> While testing frequent nftables ruleset updates at IOArx Inc., we =
independently reproduced the interval set regression previously reported =
by Adam Tulinius on July 28, 2026 (Message-ID =
<589d243b-3d88-4138-9786-1bbb4347e79d@app.fastmail.com>).
>> On unmodified Linux 6.18.71, newly installed rules can briefly =
observe an empty interval set during a ruleset update. In our tests, =
this resulted in packet verdicts inconsistent with both the previous and =
the updated rulesets.
>>=20
>> We tested the following five upstream commits together, in the order =
listed below.
>> - b343ededb3f9 ("netfilter: nf_tables: move set_update_list to =
nftables per-netns")
>> - 1e3b9e1c77fe ("netfilter: nf_tables: call set ops .commit when =
building new ruleset blob")
>> - 132a02beb46f ("netfilter: nf_tables: set on dead bit when =
performing early element removal")
>> - fc04229727d8 ("netfilter: nf_tables: remove leftover =
set_update_list")
>> - 86b6471e690c ("netfilter: nft_set_rbtree: skip transaction elements =
during GC")
>>=20
>> All five commits applied to 6.18.71 with line offsets only and =
compiled without warnings on x86_64 using GCC 15.2.0. We tested the =
original and patched kernels using the same kernel configuration in a =
QEMU/KVM guest with four vCPUs.
>> Across two runs of our address-only test on the original kernel, we =
observed 127 unexpected drops out of 40,000 allowed datagrams and 127 =
unexpected passes out of 40,000 datagrams that should have been dropped.
>>=20
>> With the five commits applied, we observed no incorrect verdicts =
across three comparable runs, covering 60,000 datagrams per case. The =
additional test variants also showed no incorrect verdicts on the =
patched kernel. We observed no incorrect verdicts in our tests on Linux =
7.4 either.
>>=20
>> We tested the commits as a series and did not evaluate them =
individually. We have not run KASAN, lockdep, or the netfilter =
selftests.
>>=20
>> A reproducer and detailed test results are available privately. We =
would be happy to test a backport prepared by the maintainers and =
provide a Tested-by tag following successful validation.
>>=20
>> Thank you for your time and consideration.
>=20
> Why not just use the 7.3.y kernel tree instead?  What is forcing you =
to
> stick with 6.18.y if you wish to handle this issue?
>=20
> thanks,
>=20
> greg k-h


