Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640161;
	b=M/Nra+m+fSdO1/YWWcyrJAJI7C3okVX7tHPLuPHka3cHaoce2lYB/mwq7zm0/oRK15Qt
	 iEWcK4CZc9n53jB341lj2aLuQuxuehDMT8qne/jFIYjBfA/1ik2Pv8IrxPU1mlOG5JEHn
	 5OA7t9Znb7Hs35oyi+hzI8UxQVZkydJ1LfvuM/VnZkXe4j85H9amnPhQQx26R1lJ9bLDP
	 lcylfyyMhXQnubQi/RvvvhjvWCdSTL+Nv68H8YRTDWRpMjr84qUy9kFnGGJFj+84Y2xd6
	 MnkFVhnJBM/htMAoLduBHJZiyXyO0nn4I6TmvFLnO/eogAt2eNtcE3EN9z6P81AmW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640161;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=tEYbXIxvzoObeSpMFn2qNjcm28a4x8edquutUTNzxQs=;
	b=2W19CoOcOjICsihexzU4yvXGSyFsirYK7YksfmZj7zn2o3Hw1mEXFa+Am/MK/Wfe1llf
	 l8GbVHuZ7qTyglEHQCjXxH6Vmjb3w1Z9sukaZ8EcENZpKQuWG/eRywXkPWZLUQ985/Omk
	 R842XEzjADlOXLQDMn9DIKR/Gn5MaD3O8mcxayzOYtgTzI6X+SAKlgv/xr3MmSzyrDNrc
	 0UxHxZVw2eYrdRS3np1ZpyRd7tXDEfCnUjC7gYOIf1Tv/ZBts/oTszVtNf3Cql8ZI+znI
	 O7ZXWB2qxmoQKLi+8BQVcWM37PD02+3JN7uR4yEQa2dmytLbt9cuXsVNK3CBHS990/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=WXDlsrek;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F0B32606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=WXDlsrek
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798640159;
	bh=tEYbXIxvzoObeSpMFn2qNjcm28a4x8edquutUTNzxQs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WXDlsrek8oEgfucR598AQfmAV3YwAeQa1d6AC7UpZNqyUyN8gZgJUR2/vX8KYuZdR
	 4yjKp5gg/156y6X8XrmV+F7XRNM3WuqetVojedwMI5GXMuNVEMffGRd4OfcmQM9t1x
	 PVTUyeTyo/snVc4d9Y/L1PpOOq4hyUZ2epo35nUD4BPeCSrRuFrIUpjpP403TM6JOI
	 eKXCNiWDA1mBnrNPcrn5JWtG5A7RNKonyCuVYKEugNm7XV2lHy33Ee0VWNvAgKfr1h
	 aGbX9hzx2Qlwoupev4sHOMPbF7Zh+qMzxZW1FsNiHvb1AC6mZI5nmtwWjI3L0Fnrct
	 BiHoWm4siAdGg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 15894602A0;
	Wed, 30 Dec 2026 15:15:59 +0100 (CET)
Date: Wed, 30 Dec 2026 15:15:56 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nft 6/8] mnl: fix netlink debug dump length in monitor
Message-ID: <azUSHEWTUZ4UwxqD@chamomile>
References: <20261230123223.19004-1-fw@strlen.de>
 <20261230123223.19004-7-fw@strlen.de>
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
In-Reply-To: <20261230123223.19004-7-fw@strlen.de>

On Wed, Dec 30, 2026 at 01:32:21PM +0100, Florian Westphal wrote:
> mnl_nlmsg_fprintf() iterates with mnl_nlmsg_ok()/mnl_nlmsg_next() and
> uses the datalen argument to decide whether another message follows in
> a multipart dump.  Passing sizeof(buf) instead of the actual received
> length makes it inspect the uninitialized bytes after ret as a
> potential next netlink header.  In practice those bytes usually fail
> mnl_nlmsg_ok() after the 4-byte nlmsg_len check and no payload is
> dumped, but it still reads uninitialized stack memory and could dump
> garbage if they happen to form a plausible header.
> 
> Use ret, the return value from recv(), as done in the non-monitor
> dump paths.
> 
> Fixes: 8069b60a ("monitor: add debug messages")
         ^^^^^^^^

too short commit? Maybe not for a small repo like this. 

> Signed-off-by: Florian Westphal <fw@strlen.de>
> ---
>  src/mnl.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/src/mnl.c b/src/mnl.c
> index 66644b0ad6bd..db89dd0b9320 100644
> --- a/src/mnl.c
> +++ b/src/mnl.c
> @@ -2577,7 +2577,7 @@ int mnl_nft_event_listener(struct mnl_socket *nf_sock, unsigned int debug_mask,
>  		}
>  
>  		if (debug_mask & NFT_DEBUG_MNL) {
> -			mnl_nlmsg_fprintf(octx->output_fp, buf, sizeof(buf),
> +			mnl_nlmsg_fprintf(octx->output_fp, buf, ret,
>  					  sizeof(struct nfgenmsg));
>  		}
>  		ret = mnl_cb_run(buf, ret, 0, 0, cb, cb_data);
> -- 
> 2.56.1
> 
> 
