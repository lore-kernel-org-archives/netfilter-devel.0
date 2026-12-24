Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152147;
	b=tiWH1v2Gi2W/duk0SG0ZGf3jqWVeccKiBF0Vvwfw6TrC8JDgM2EKuG0eCcAXtmf6YKGq
	 DX3i9OraIJKLhSxLp5eUh4ZG/RSsUxp8FVffhhENo+qzXyg3jLESV99y7bypcxGX+RCgi
	 MR4LOZmNM2+7v2rtK7aKyAClR3hrwFa0Z4JGIw4P5ANx0lpsXVcgbro2xywcSJveXt6cy
	 5aHkoZXjSi7lsLfjTlsi0z/zcnfgE5Taw40I8fl9NFrWuMFsdHpbCnS7xuiJGwJvPPy2l
	 i5eDMaHjAE3BHqGKId1325/NN4ymloCsdPyQuzcDJWs5WLgO5YFIZ4uCTjDvUp4hg2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152147;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=/ApmMn8pBw13Qhit7cjRI1JgJQ49ECabpmsZ6cBaFDA=;
	b=WEqjSq8DnG72tN5O9cIOkYsAoCBmEuM1SN48EGYG0DjyTUJy8SRk3FJRxc4FC8u1a7m0
	 JKHDLS7ZBKDwYnmEcLW0ofoy0eD1fLGh/MCwbwOaHcQKtEtgaOsO9Y4g+ngI/qTiHHx7C
	 rBLnNXg40SB/lXnuSCn9RWXE5U/iUtMX4BesN5P/89rmteFPZHxRflIAkPbSdECvFVp9k
	 YuPg55Mlz1bCi4VEaOnORAB4Q+HaapekNoVn3fdSb5pkpu7dSlPg8s18JHkiFZBX0iTH/
	 GMhbpHHgj6Glgog4GvILOnAncMPGBQPjE2mKWTJWLbXbgInFkkZ4PAMCwtBmoQxNVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=TYpzzvDP;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=P+oYskIR;
	arc=none smtp.remote-ip=54.240.27.223
Received: from a27-223.smtp-out.us-west-2.amazonses.com (a27-223.smtp-out.us-west-2.amazonses.com [54.240.27.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C47606A31A
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 22:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=TYpzzvDP;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=P+oYskIR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798152146;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=4hhqtk4o8pa0rVtYaud5+2i+pff7S7vJtOOiEXxQL/0=;
	b=TYpzzvDP4pleV8MO1PCXN5dQlcrHMOebzBPghgx1zk61SWsMyBMhMc8wVuMOLyp3
	XKdqzDwKuUAG7tIRt+A3LLwKUI9CRvVw3MFactWTy3FtmljOz62UpxGmowQqDVRIyKR
	9wMqXhchR/AmCYhlegpyIdVhB03kAbt7LkpCtVGM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798152146;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=4hhqtk4o8pa0rVtYaud5+2i+pff7S7vJtOOiEXxQL/0=;
	b=P+oYskIR79mQrCDuti7RhZ0psdab0uVBs8TX5McBcTOlyXLbOzhk7ts6X+PIq8Uy
	PDcOiHEd+kLA63ETGm+p/YlLdvLOKOiSJyXJvDW8MHRSfvbjnx+Mg/4MRCsH0zhbAOO
	QMcnjy9Suwa7x0zJMz6IAvwymi/8+DbSu/HM7Sqk=
Subject: Re: [PATCH nf,v2] netfilter: flowtable: force a cleanup before
 unbinding flow_block
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Pablo_Neira_Ayuso?= <pablo@netfilter.org>
Cc: =?UTF-8?Q?Florian_Westphal?= <fw@strlen.de>, 
	=?UTF-8?Q?netfilter-devel?= =?UTF-8?Q?=40vger=2Ekernel=2Eorg?= <netfilter-devel@vger.kernel.org>
Date: Thu, 24 Dec 2026 22:42:26 +0000
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261224170845.440649-1-pablo@netfilter.org>
References: <20261224170845.440649-1-pablo@netfilter.org> 
 <20261224224211.9118-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdk/gLP6VbYQ4+SYmYRe3FbbsSSA==
Thread-Topic: [PATCH nf,v2] netfilter: flowtable: force a cleanup before
 unbinding flow_block
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798152145
Message-ID: <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.27.223

Hi Pablo,

Thanks for this patch. I'm working on flowtable offload for the Airoha
AN7581, which needs this fix.

I tested v2 on nf 4fce10a18a46 in a generic arm64 QEMU VM, with and
without KASAN and lockdep. There is no offload hardware in it: a stub
driver binds through the indirect block API and counts the rules it
still holds at unbind. With up to 200 flows between two devices, every
rule is now destroyed before the unbind, and there was no splat. Without
the patch, none are. I haven't tested the ndo_setup_tc path or the
AN7581 itself.

I found two cases where one of the flowtable's devices is still unbound
before all of its rules are destroyed.

1) A flow whose add is still pending can be installed on the next device
   after the first one is flushed.

> In-flight FLOW_CLS_RESTORE commands losing race will be ignored because
> the flow_block has been already dismantled after the forced flush +
> flow_block unbind command.

This isn't the case while another device of the flowtable is still
bound. The add work waits for flow_block_lock during the first device's
flush, then installs the rule on the second device. The second flush
skips the flow because NF_FLOW_HW_DEAD is already set. Nothing sends a
FLOW_CLS_DESTROY for that rule afterwards, so hardware could keep
forwarding the flow after the table is deleted.

I hit this by making the stub take 500 ms per rule and deleting the
table while flows were being added: every flow left one rule behind.
Checking the bit in nf_flow_offload_tuple(), with the lock held, fixes
it:

	int ret = 0;

	down_read(&flowtable->flow_block_lock);
	if (cmd != FLOW_CLS_REPLACE ||
	    !test_bit(NF_FLOW_HW_DEAD, &flow->flags))
		ret = __nf_flow_offload_tuple(...);
	up_read(&flowtable->flow_block_lock);

2) A device that no flow uses keeps the rules of the other devices.

> +	if (dev &&
> +	    flow->tuplehash[0].tuple.iifidx != dev->ifindex &&
> +	    flow->tuplehash[1].tuple.iifidx != dev->ifindex)
> +		return;

Each rule goes to every block_cb, so a device also gets the rules of
flows that don't pass through it. With flows between r0 and r1, a third
device r2 kept all of its rules when I removed it from the flowtable.
Drivers that keep their rules per device would leak those entries.

Passing NULL as dev in both callers fixes it, but then removing one
device tears down every flow in the table. Would that be acceptable?

With both changes, no rule was left in any of my tests. I can send them
as patches if you prefer.

Holding flow_block_lock across the unbind also fixes a crash: without
your patch, the add work oopsed in nf_flow_offload_tuple() in two of
three runs of the pending add test. As far as I can tell, the indirect
unbind moves the block_cb to another list while the work walks it. It
may be worth a line in the changelog.

Disclaimer: An AI coding assistant found these cases, wrote and ran the
tests and helped with drafting this mail, but I reviewed all the output.

John
