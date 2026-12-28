Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459258;
	b=wpfYlRy+168pp81/3YPp2lcFz34TB+GZgLSLmES1AyszBjp3e4rQhO0Xov7IG6IqmFbR
	 nu/6EOQWY5j/L+zgt6wIW4p97RQ9Lixdtp6riz304G5C+tHUmVC3w6X0r6y0GqjSdD0cU
	 bgUZBsqya2YTmA/YOAoKzAZifOlk1z99QfomCALpfB0HvECKlWuhEHe1IWXiPoAQrm+o0
	 ObA5Qo3+gY3xkvGRRbAxkWdsk9jw8U0BfJKQkO+37ibWttSe22T4BHeE9M+vGHB4WJwcZ
	 OHV+6MQHHjxkh1PLUmviDqlwpzo12ecDJTcCy2wnhhvkZ5CIbCIUuRtbAOvINDXZlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459258;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=oWkdB/vNTsOARtwIyzhKkrxvARL6oPIv1BN//d4nKE0=;
	b=mtiGNlFPFwvz48PYIsm4bJBr2OotLnhFY0x8N32yWy+AUOV79ftk5G6gtKPhG/rSAZtX
	 i0GWX6g0iVNKD2FEF+kidvaHmJ+7eqH5Dp+TTh9kRpCH8W2dc7sGlTd/2FZyAwrABa75/
	 ADEkSUrVY5qgUQCsm8eeebpC2PvWvcwICtFMjoHxxhuws1/i6jpgQhYmRVTDNrEZda3P7
	 ZicRf/8BFIGkK+v58ku37yt77KWcLSLDgnLakF4TDGQMJlf+YJJc+KQWar3ymlaRJ3cuW
	 rM8YI4UV3lFWWNUzXyk4YgzfVEz7x81BhFN6Bk9dYS6vKgxipTj2WtLphGJ9IS0yzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=FqL9vAXh;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 395F1606A31F;
	Mon, 28 Dec 2026 12:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=FqL9vAXh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798459256;
	bh=oWkdB/vNTsOARtwIyzhKkrxvARL6oPIv1BN//d4nKE0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FqL9vAXhJxbjaOjE6MIJO+M7d7yXR/I6qG5DFaX2E54GCUgDI1SN5V7PFvG8DGzjp
	 pAC+tiMEr4WagA4IIo3BCqU6EO1OOx+1xzLAjXBjGlyzqX2LeicdP0FaL6J536vdnd
	 946B7psAxfIhphpmdoPkHp/twBETdCKTQTvroyJVeTlPYTP2PgqBfUSdoZvXhq1ASg
	 1n2wMkBcVgQwHV8TMb3C/35RgqvPQW3daW0jH2WsUYBObLZ7/tgV1/H3Akn2sgz0ij
	 /eq+BRpJi0/4FX8r7sNYaq6i8Zfg8x3SXpZHC7NKKPHYz7tZKXBQ17U25Z6PJo/FGN
	 NbKO3Dfzio0Wg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 2D136602A0;
	Mon, 28 Dec 2026 13:00:56 +0100 (CET)
Date: Mon, 28 Dec 2026 13:00:53 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, coreteam@netfilter.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH nf 1/2] netfilter: conntrack: tcp: tighten unassured RST
 bypass exceptions
Message-ID: <azJPdXcc0HZzUVRb@chamomile>
References: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn>
 <20261225104939.1986306-2-yangyx22@mails.tsinghua.edu.cn>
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
In-Reply-To: <20261225104939.1986306-2-yangyx22@mails.tsinghua.edu.cn>

On Fri, Dec 25, 2026 at 06:49:38PM +0800, Yuxiang Yang wrote:
> Commit bed6e04be8e6 ("netfilter: conntrack: tcp: do not force CLOSE on
> invalid-seq RST without direction check") added a last_dir != dir check
> to the TCP_SYN_SET arm of the invalid-SYN/ACK reset exception,
> preventing a same-direction SYN followed by an invalid-sequence RST from
> bypassing tcp_in_window().
> 
> However, three gaps remain in the two adjacent packet-correlated reset
> exceptions in nf_conntrack_tcp_packet():
> 
> 1. The !IPS_ASSURED_BIT && TCP_ACK_SET arm does not check
>    last_dir != dir, and neither arm of this ack_seq == last_end
>    exception verifies that th->ack is actually set.
> 2. The IPS_SEEN_REPLY_BIT && TCP_SYN_SET arm is meant for an ignored SYN
>    recorded in TCP_CONNTRACK_IGNORE, but in TCP_CONNTRACK_SYN_SENT and
>    TCP_CONNTRACK_SYN_SENT2 SYNs are accepted rather than ignored and
>    never update last_end.  An accepted SYN retransmission after an
>    ignored reply ACK (or a simultaneous-open SYN with last_end == 0)
>    therefore sets last_index = TCP_SYN_SET while leaving last_end stale,
>    allowing an opposite-direction RST+ACK matching that stale value to
>    skip tcp_in_window().
> 3. The SYN_SENT challenge-ACK reset exception checks
>    last_dir == IP_CT_DIR_REPLY and ntohl(th->seq) == last_ack, but does
>    not verify dir == IP_CT_DIR_ORIGINAL.

Wrong tree.

These conntrack patches can be considered for nf-next.

Everytime we see you hardening a corner case, we see possible
breakages going on, that's unacceptable.

> On unassured entries (such as SYN_SENT, SYN_SENT2, SYN_RECV, or
> unassured midstream entries), an unauthenticated RST can therefore skip
> tcp_in_window() and transition the entry directly to TCP_CONNTRACK_CLOSE
> while the peer remains half-open.
> 
> Factor last_dir != dir across both arms of the first exception, require
> th->ack when matching ntohl(th->ack_seq) == last_end, exclude
> TCP_CONNTRACK_SYN_SENT and TCP_CONNTRACK_SYN_SENT2 from the ignored-SYN
> arm, and require dir == IP_CT_DIR_ORIGINAL for the reply challenge-ACK
> reset exception (preserving bare ORIGINAL resets during connection
> reuse).  Closing states handled earlier via tcp_can_early_drop() keep
> their existing shortcut; resets excluded by these guards fall through to
> normal tcp_in_window() validation (tightened for SYN_SENT reply resets
> in the following patch).
> 
> Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
> Fixes: 73f306024c15 ("[NETFILTER]: Ignore ACKs ACKs on half open connections in TCP conntrack")
> Fixes: c410cb974f2b ("netfilter: conntrack: handle tcp challenge acks during connection reuse")
> Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
> ---
>  net/netfilter/nf_conntrack_proto_tcp.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
> index 0c61a16fc..86f184351 100644
> --- a/net/netfilter/nf_conntrack_proto_tcp.c
> +++ b/net/netfilter/nf_conntrack_proto_tcp.c
> @@ -1261,12 +1261,15 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
>  			 */
>  			new_state = old_state;
>  		}
> -		if (((test_bit(IPS_SEEN_REPLY_BIT, &ct->status)
> -			 && ct->proto.tcp.last_index == TCP_SYN_SET
> -			 && ct->proto.tcp.last_dir != dir)
> -			|| (!test_bit(IPS_ASSURED_BIT, &ct->status)
> -			    && ct->proto.tcp.last_index == TCP_ACK_SET))
> -		    && ntohl(th->ack_seq) == ct->proto.tcp.last_end) {
> +		if (th->ack &&
> +		    ct->proto.tcp.last_dir != dir &&
> +		    ((test_bit(IPS_SEEN_REPLY_BIT, &ct->status) &&
> +		      old_state != TCP_CONNTRACK_SYN_SENT &&
> +		      old_state != TCP_CONNTRACK_SYN_SENT2 &&
> +		      ct->proto.tcp.last_index == TCP_SYN_SET) ||
> +		     (!test_bit(IPS_ASSURED_BIT, &ct->status) &&
> +		      ct->proto.tcp.last_index == TCP_ACK_SET)) &&
> +		    ntohl(th->ack_seq) == ct->proto.tcp.last_end) {
>  			/* RST sent to invalid SYN or ACK we had let through
>  			 * at a) and c) above:
>  			 *
> @@ -1281,6 +1284,7 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
>  
>  		/* Reset in response to a challenge-ack we let through earlier */
>  		if (old_state == TCP_CONNTRACK_SYN_SENT &&
> +		    dir == IP_CT_DIR_ORIGINAL &&
>  		    ct->proto.tcp.last_index == TCP_ACK_SET &&
>  		    ct->proto.tcp.last_dir == IP_CT_DIR_REPLY &&
>  		    ntohl(th->seq) == ct->proto.tcp.last_ack)
> -- 
> 2.25.1
> 
