Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544137;
	b=ShMsBWfOV0jBuh0AVB6sWciskpwUO49S3jJ17sltFit+GquC9tYhbbuulv2STgNgtYAU
	 xFo/c35ZB0k4ZyMqx82zYpXL0nQDjQRmIpHmV48Hm2qi/sxPdM8uP+hd3sY3AeUDT+ZnZ
	 bimOp2KaV2pzMoU7RwFUqIGZd6Oixy6toJ9PHOBDIFoAlocT78S0efmMkgWXDSBLxeCJL
	 58CzT9SZ8/m3DcPXv6z3qNOuzGP+vOK7Njk33vtKdTbckjbIWSXzi4/t9+4los29TjZrA
	 d+W/XeJZ/sNowuL5V0kfWbIm6dIA58SBpB8QMo9cSvh2k4jDnuVDqOYdL/vHYRV60PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544137;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=neaiVFaNL1KkZtQuHwvEhuAND9J/WDxrYyoqewfReYk=;
	b=MNEoh66AjWgcQZNUh2aPGVZ2yG1fJUlGt+9ANqpOwRglz7xPpUad1Pjwt9JXY6l9S9Li
	 fV7+OGO36xAFr/V1P4owN8sbNvg4Qap/MrM5O1vP1JK4YAfdZD+Uw/r04aJOfEtSC0+wO
	 9chMGytVOjqVSiwvVgRzFGvFoeHfnjOshz3U97NPPUitSXVMxJe8bZUECRCHf/VYCAbEt
	 7OYO4ZUckrzFd4ArPH2c9GTavUQ6AUHCOMlUM0HsNiKw+QkqGBBvYzvZ57297PVI56+j/
	 3NDrmr3I4anVtPCkt27PKxypaBj6O2itSD6IhguOBXK1H3JX/59J1b8Bkdwc0YD83Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WzLGzTRy;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3E4606A31F;
	Tue, 29 Dec 2026 11:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=WzLGzTRy
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jzB385dmbzkR;
	Tue, 29 Dec 2026 12:35:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798544132;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=neaiVFaNL1KkZtQuHwvEhuAND9J/WDxrYyoqewfReYk=;
	b=WzLGzTRycXwyTmffOJbIyw/R8RnHBgG4QFoGksfA9nRGjYMiYeXUqhrmHsrPaFeFNC2Uoh
	nTqJiHX5AZBcwfHJoHrvd62LwpGerEtzMjf8L5EGPLiQvyoj212YgVMwAhJYq9p4KhVdzS
	0lB7vdMHbNyZm7QT+sBf56QezLC9PMSQVp2Bt13yDmsBBARaxThBSIqbX80/S3Zl09upCl
	BZeVxPKpE8xx+SW7vwBYEps15VdFGsyxnIahRAhVhbEUkKYVr6oH+ps8XPwFofT1+/A4Ne
	sN0YRpnNa+/RitLPnnRsm1fCtB1tRJyCy2EeIhWoExAcuMLCFCPYxCM3DpMywA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	Florian Westphal <fw@strlen.de>
Subject: Re: [PATCH RFC net-next v3 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 12:35:21 +0100
Message-ID: <20261229113522.379117-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091148.1522972-4-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261229091148.1522972-4-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jzB385dmbzkR

On Tue, 29 Dec 2026 17:11:46 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> Several callers rewrite the UDP checksum under CHECKSUM_PARTIAL even
> when the checksum field is zero, and turn the zero into CSUM_MANGLED_0:
>
> 	if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
> 		inet_proto_csum_replace*(&uh->check, ...);
> 		if (!uh->check)
> 			uh->check = CSUM_MANGLED_0;
> 	}
>
> A zero UDP checksum means that the checksum is disabled
> (udp_set_csum() with nocheck).  When such a packet is CHECKSUM_PARTIAL,
> its offload target is the inner transport header and the outer field
> stays zero.  0xffff is a valid checksum value, not
> the "no checksum" marker, so the peer verifies a checksum that does not
> match and drops the packet.  With the previous patch the delta is
> written into the zero field.  Before it, the sites that pass
> pseudohdr = true applied the seed formula to the zero field and stored
> the folded result; only nf_flow_nat_port_udp(), which passes
> pseudohdr = false, skipped the update and left 0xffff.
>
> A valid UDP CHECKSUM_PARTIAL seed is never 0x0000.  udp_set_csum() and
> __skb_udp_tunnel_segment() store it as the complement of the folded
> pseudo-header sum, and a non-zero one's-complement sum never folds to
> 0xffff.  All the affected sites can therefore gate on uh->check alone,
> matching udp_manip_pkt() and __udpv4_gso_segment_csum().  This also
> avoids touching skb_shinfo on the common nocheck tunnel path.  The
> existing CSUM_MANGLED_0 conversion still runs only inside the block, so
> a disabled checksum is never mangled.
>
> Affected callers: openvswitch (update_ip_l4_checksum(),
> update_ipv6_checksum()), tc act_nat, ila_csum_adjust_transport(), the
> netfilter flowtable (nf_flow_nat_ip_udp(), nf_flow_nat_ipv6_udp(),
> nf_flow_nat_port_udp()) and nf_nat_mangle_udp_packet(), which skips
> nf_nat_csum_recalc() on a zero field.
>
> Cc: Aaron Conole <aconole@redhat.com>
> Cc: Eelco Chaudron <echaudro@redhat.com>
> Cc: Ilya Maximets <i.maximets@ovn.org>
> Cc: Pablo Neira Ayuso <pablo@netfilter.org>
> Cc: Florian Westphal <fw@strlen.de>
> Cc: netfilter-devel@vger.kernel.org
> Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
