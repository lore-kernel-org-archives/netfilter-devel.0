Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635778;
	b=N6VvGArzoue5ikT0Iti9RF0nL+SyTjIRFYTv2XZoS6NO4GL4aLA/C65x6q1XHAkjSzGM
	 gk29GT5a/c7Qu1t4/p5a0vziRUenTpdYeAdn/fffYJE2Ifu2mv0JmdyT3b+TDruaUC+Wj
	 qd2HzOy+JalUf1ynUBJAEljySit/Oy0AOVA580JVQiOFGvKC9bsbEKx9y/5vMtSD0JbRI
	 0VDuF2+j7KSvrIblOBYwgHLBS1RCR82JaKundGHpqDweAnAR/vvNj25acfPiOZe7uTpL/
	 1BqeO6NTUrs0x3Jzdadb3pRfWqpSc4bSWZj5/qs4rMP1DxQSuGQy7FBeA2Sl+wLLaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635778;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=atGWZv/Mp/H+0N2/R8VYx3Eviptd7OJHNCxrgGSyUGw=;
	b=WAFMgerzncH5Pos4shQVE9nz7QwAVlKpJrtkzOL4cVPXG378VxwuML0Y6OXTJ6sBgC//
	 l3dT4/vFdjWDonzSbVEb5Jqp13ADQ10YlwP7lNG7oZqotQYn7dDbVPJ4pbRy45U+7gnqr
	 28zIQZezXvfvlHiA5p5v6dahWU9fLjP9MBbDnap6NDRkgbGwBcaMklpvHyXwKhEP78KJL
	 N9PlY10k4QT8toGzuqxx6SlGSbjneRKLblRMQbFViSyY2yGOzKm577BPBFriyV+QL0CI7
	 t1WYwKLWY4Bc+zOlEXvkKVHTKZl1cGWEzV1x6B6tncL6WIqW/LBzlpxvl4fD0o1DMKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=UYtc38H7;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 24EDE606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=UYtc38H7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798635769;
	bh=atGWZv/Mp/H+0N2/R8VYx3Eviptd7OJHNCxrgGSyUGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UYtc38H7nv8hXLZyGP/OWME0uzDKRNi1sc+bEUHYgTzHjP7dEUL39TEvx+5UwB9hx
	 p69XrfVZhG3YSAlsCxpMSIxUMaH2FhlcP3iggKxYLsW4Pi1xOlxXIoTUexfb4TZUwR
	 XGlxiX/TsCle/2QUXfyzlUdl36q+eYGcqSKWQb95qI5+Zs3msjP5ogFSp6yF7WslRF
	 K5ATI9B+AigAxHxoH736nF8S30oiH5AQ3V9DIR4cy5qgeiO6h9UwJ2wmMgcLVL5WRu
	 8soYrX959upW9tab0oanHK3OH7475DhvtBb5hZ7RqzXyPaawIEcClDqg/S5469LiQE
	 NWziFoEFWIYoQ==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 02C846007B;
	Wed, 30 Dec 2026 14:02:48 +0100 (CET)
Date: Wed, 30 Dec 2026 14:02:45 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nft 4/8] mnl: verify that received netlink messages came
 from the kernel
Message-ID: <azUA9U0oBD6Fg_Gi@chamomile>
References: <20261230123223.19004-1-fw@strlen.de>
 <20261230123223.19004-5-fw@strlen.de>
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
Content-Disposition: inline
In-Reply-To: <20261230123223.19004-5-fw@strlen.de>

On Wed, Dec 30, 2026 at 01:32:19PM +0100, Florian Westphal wrote:
> Netlink also allows userspace-to-userspace communication: a process
> with CAP_NET_ADMIN over the network namespace can deliver arbitrary
> messages to the netfilter socket, and nft parses them as if they came
> from the kernel.  The event listener in particular dispatches them
> without any sequence number correlation, and the request/reply paths
> only check the sequence number and port id stored in the message
> header, which a userspace sender can forge freely.

Can we agree to fix this from libmnl? _USERSOCK is the only legitimate
user-to-user bus in netlink.

diff --git a/src/socket.c b/src/socket.c
index 60ba2cdfcb89..8413ba50d5a0 100644
--- a/src/socket.c
+++ b/src/socket.c
@@ -69,6 +69,7 @@
 struct mnl_socket {
        int                     fd;
        struct sockaddr_nl      addr;
+       bool                    usersock;
 };
 
 /**
@@ -115,6 +116,9 @@ static struct mnl_socket *__mnl_socket_open(int bus, int flags)
                return NULL;
        }
 
+       if (bus == NETLINK_USERSOCK)
+               nl->usersock = true;
+
        return nl;
 }
 
@@ -283,6 +287,11 @@ EXPORT_SYMBOL ssize_t mnl_socket_recvfrom(const struct mnl_socket *nl,
                errno = EINVAL;
                return -1;
        }
+       if ((!nl->usersock && nladdr.nl_pid != 0) ||
+           (nl->usersock && nladdr.nl_pid == 0)) {
+               errno = EPROTO;
+               return -1;
+       }
        return ret;
 }
