Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756531;
	b=orbpVWfox6hdxGNpgMlji5GklgQ5dqESwV0NKv4s0RQJhdOFM9LMJnn2L7/tSozA5L6C
	 g6Z2YfGS/ce3yujpSA0AnpgVWKhYLHq3tqpklRViH7ocn39VgM1OPMvHL1kpTZFo/TtqN
	 CDU+OkgeQ7YQr1E7cL6CUNQPma8uLiq+2ieNDO3baMfI0tu4VxU+N+i+hOoIFwQWhKLJQ
	 y1E+hcuTHbOYUCpF55sUIcUS/keSwmLplfgGOWUniX11sWQUcu4M75jXf/kpZqYf7gCta
	 2dT5+mkXejeV+16XiMC+JNqBkHgbSN4LSMStuGUlyh1HE6FWwB63AZ1sYvjAG4GJEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756531;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=JunvDGajVQY8CNl0iSNpS1in6M+Od2Tie22Ieu8AzGQ=;
	b=3upz+TliLgAzQZ79HDk7ABn0aZJoGVlyg0l3PeXT2PXqo/Ek3VEemsEFTA4jE7oGj5VB
	 5iIoV/zoC925H+5/I4iMT4X4WWYE/dNg4QEnZXQzzlSz/k1sttbquBE5g+OwAEkEYpVg6
	 Mfp3wJ9j1xP8UbXo3vW3WNEWPwP0/qMupGEUCBUdP2Soke64PuEQK6YPvZqcZwpYGHHuC
	 JjsMeHQgfhH3SenJ0vLStt16IjJ8eDgpPUiB0TabTMSpsOE8J/AynMltkpFYGnsujiQVV
	 j4XStJcEDaWcHtFTpIa7w0WVn9t4rlKx+lHjoxSDwrSvDLBtjyToA1wNmH4zqvXkt4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JB6O6te2;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363E160A2618
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 19:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363E160A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JB6O6te2
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so53615b3a.2
        for <netfilter-devel@vger.kernel.org>; Tue, 08 Dec 2026 11:02:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756530; x=1797361330;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JunvDGajVQY8CNl0iSNpS1in6M+Od2Tie22Ieu8AzGQ=;
        b=FTGMmH5MYfH1bOBC8PXoo8rbfqwmJN40971ve77qf0YSPhJr4TM9BWB3pOwBqQnU5U
         kiftpVTa/ITx8Sr2Q8MSYPirOJdjZwzTCoaN//iIsYZkjU8PHe+rrjX7ZrM8KfU+BwQy
         i8KF90EMNGX1wFV5kCF7KS+bLC4+cLLV3kCeFeZyjp6T03ZBG9JzJcJKzQ8oyyOJMkxz
         /i5KT0KNURpTozw/KTeNdEdmeh5JZI+BDKd8Ms8UenqCrFWXs2oQS5s4oWw54jzVWTL3
         PzqlZw9tXv8G4pgKJs63xXw1fcG3TfmkO1hoWVObiWLD2LeaxlECV/5UdaI5Qplq+VzR
         Ahrw==
X-Forwarded-Encrypted: i=1; AL+hErGWt5rZwOCJp5PiZWDQINUV3g3JFvSpj5kkbLMI+ZkOnw8Wqo5WB0vaqIU+dWqGZNaVZ7lUbCn3Jb2FqT3a02k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Cn+y+IBCGS7jhb82Pv0C4QXBlar74wifz8g+QMVSxxTDl1uh
	4Lmzvru+G9yWiq1aQo3SO0KTYxZcIQRsgCnGdr/oqIqpy/8sLNKbTzfjLFAIFvLGulnuTa7W7Bg
	0vIbJmYdJCRwOqy6ecwgn0YlWaKc4nDdUCzA2qg+xzX0u500WvcEEAOU1NKZoVgJjNMLEJM1SJ6
	+KZnkisHziKsifUDJxlMAQ+FCWaYlxyj8QqT0RIjGP3Dy71UxufJpjO7LF1Dnm27IUOVXH7ZJ4S
	C5uhoTEET1RrqWVJetUeIMhR/0I
X-Gm-Gg: AZFdTZfdzOW2MkKiRa5O6m30gjeUBRxw0JJ0MvkiTn+ngnc8PyvGWvlVQ/8W5sDQJUA
	rDXXola4wFKoSdsG4SvMdD1OC0vBduiJUkNfZslv/wqj9CrmnVKNOfgt337W6xGJoLjKQFHOl2x
	4DYCJLXnBfFLR4wj8JGrUU0jJjHn7rrMnPtfyNLz/+1vRzw2HG1Qvk/52mIJ5Jd848KCDFDq9Sk
	jATXrSRT8SibbfztqazRHDYn0padGsJDKiTkErMlfM4ezQVQ83UdTyOOY00s6czPqhS6mC+O1P2
	U5QMbKy3pXSi/IZy+Ibs5KxQQsgB5/U9lcBxgk//5L08GDc4+l3Bmy/7zMjSqqj0Wqwbh62g1Hn
	gaYUUI7LioGupSzs0KCP6/KZ1IVM9ojhhYkZM//eY1Kx/iWCDP2o6Ik8klJWwiXlhGcsDwVM8+e
	a0/3Tt4t5UsQNB9MzfMwGDTpleSDDAbCI1NUehPufp
X-Received: by 2002:a17:90a:38a1:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b86f32dde1mr406260a91.37.1796756530410;
        Tue, 08 Dec 2026 11:02:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddce9asm2012740a91.7.2026.12.08.11.02.09
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:02:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so79308b3a.3
        for <netfilter-devel@vger.kernel.org>; Tue, 08 Dec 2026 11:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796756528; x=1797361328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JunvDGajVQY8CNl0iSNpS1in6M+Od2Tie22Ieu8AzGQ=;
        b=JB6O6te2hEgNxGkK4gfsXaKIdNmL4Kg+ogRUkcVfX2+ErAlnRx8EzGT7vsAFWusFuq
         w9JQxlQCFgqeRKtUsKGbP1SUdifhnoY4mA/zHdTzJa2ryL+F18smC4+J2koT4FiBESHR
         BqPGGVAPbZHu0fMQhxJMbJSosnvWqOHmDTjOw=
X-Forwarded-Encrypted: i=1; AL+hErG3SZuqVN9xPAy6oCSUVSGZzJElxklaw2syeKd8gDXZcNj16KtUhZgMq5pR0VCRYux145JGI+oI8f+cDFDa1VA=@vger.kernel.org
X-Received: by 2002:a05:6a00:464f:b0:8e2:a5ee:b3bf with SMTP id d2e1a72fcca58-8e4fe91b5f2mr536517b3a.16.1796756528499;
        Tue, 08 Dec 2026 11:02:08 -0800 (PST)
X-Received: by 2002:a05:6a00:464f:b0:8e2:a5ee:b3bf with SMTP id d2e1a72fcca58-8e4fe91b5f2mr536464b3a.16.1796756527912;
        Tue, 08 Dec 2026 11:02:07 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7b3688sm252337b3a.22.2026.12.08.11.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:02:07 -0800 (PST)
Message-ID: <2b91c026-1fdc-4ded-b2c2-eb2a6dc39956@broadcom.com>
Date: Tue, 8 Dec 2026 11:02:05 -0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH netfilter-next] netfilter: nf_conntrack_sip: tear down
 expectations on CANCEL
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, bcm-kernel-feedback-list@broadcom.com,
 anand.gore@broadcom.com, pablo@netfilter.org, kadlec@netfilter.org,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, linux-kernel@vger.kernel.org
References: <20261201205747.478614-1-florian.fainelli@broadcom.com>
 <179650511304.3148.816369446918339593@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179650511304.3148.816369446918339593@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 13:11, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new CANCEL entry in sip_handlers[]
>    (net/netfilter/nf_conntrack_sip.c:1519) routes every CANCEL request to…
> - [Medium] The commit message misstates RFC 3261 and suggests a bug the
>    code does not have.
> - [Low] Before the patch, no sip_handlers[] entry matched a "CANCEL "
>    request line, so process_sip_request() left the loop and returned…
> 
> --
> 
> netfilter: nf_conntrack_sip: tear down expectations on CANCEL
> 
> This patch adds a CANCEL entry to sip_handlers[] that sends CANCEL
> requests to process_bye_request(). The goal is to release the RTP/RTCP
> expectations created for an INVITE transaction that is being cancelled.
> 
>> RFC 3261 requires a CANCEL request to terminate the pending INVITE
>> transaction it targets the same way a BYE would for an established
>> dialog, including releasing any RTP/RTCP expectations created for it.
> 
> [Severity: Medium]
> Is this description of RFC 3261 accurate?

You are right, the commit message overstates what RFC 3261 section 9.2 
requires. A CANCEL only asks the UAS to stop a still-pending request. It 
does not terminate anything by itself, and it has no effect after a 
final response. The 487 that follows a successful CANCEL already reaches 
process_invite_response() and flushes the expectations when invite_cseq 
== cseq.

The case we are trying to cover is <CONCRETE CASE, e.g. the 487 is lost 
or never traverses the conntrack, so the INVITE's offer expectations 
stay around until their timeout>. I will state that explicitly in v2, 
drop the RFC claim, and mention that flush_expectations() drops all 
media expectations on the master conntrack, not only those of the 
cancelled INVITE. If I cannot justify a case the 487 path misses, I will 
drop the patch.

> 
> Under section 9.2, a CANCEL only asks the UAS to stop a request that is
> still pending. It has no effect once a final response has been sent. When
> it does take effect, the UAS answers the INVITE with 487 Request
> Terminated.
> 
> That 487 (CSeq N INVITE) already goes through
> process_sip_response()->process_invite_response():
> 
> net/netfilter/nf_conntrack_sip.c:process_invite_response() {
>      ...
> 	if ((code >= 100 && code <= 199) ||
> 	    (code >= 200 && code <= 299))
> 		return process_sdp(skb, protoff, dataoff, dptr, datalen, cseq);
> 	else if (ct_sip_info->invite_cseq == cseq)
> 		flush_expectations(ct, true);
>      ...
> }
> 
> So the expectations for a cancelled INVITE already seem to be released
> without this patch.
> 
> The message also says the expectations "created for it" are released.
> However, flush_expectations() removes every media expectation on the
> master conntrack.
> 
> Is there a concrete case that the 487 path misses? Without one, and
> without a Fixes: tag, it is hard to tell what bug is being fixed.
> 
> The message also leaves out the one behaviour change: expectations are now
> flushed when the CANCEL arrives, even if the CANCEL ends up having no
> effect.
> 
>> diff --git a/net/netfilter/nf_conntrack_sip.c b/net/netfilter/nf_conntrack_sip.c
>> index b05dc8858d094..1e649bd2c0d8f 100644
>> --- a/net/netfilter/nf_conntrack_sip.c
>> +++ b/net/netfilter/nf_conntrack_sip.c
>> @@ -1516,6 +1516,7 @@ static const struct sip_handler sip_handlers[] = {
>>   	SIP_HANDLER("ACK", process_sdp, NULL),
>>   	SIP_HANDLER("PRACK", process_sdp, process_prack_response),
>>   	SIP_HANDLER("BYE", process_bye_request, NULL),
>> +	SIP_HANDLER("CANCEL", process_bye_request, NULL),
> 
> [Severity: Medium]
> Can this remove the media expectations of a call that is established or
> about to be? process_bye_request() ignores its cseq argument and always
> flushes:

Agreed. Reusing process_bye_request() is wrong here because it ignores 
cseq. A CANCEL crossing a 200 OK, or one targeting another dialog on a 
shared conntrack (forked INVITE, trunk), would remove expectations that 
are still needed. For v2 I will add a dedicated process_cancel_request() 
that only flushes when cseq == ct_sip_info->invite_cseq, matching the 
response paths.


> 
> net/netfilter/nf_conntrack_sip.c:process_bye_request() {
>      ...
> 	flush_expectations(ct, true);
> 	return NF_ACCEPT;
> }
> 
> flush_expectations() then unlinks every non-signalling expectation on the
> master conntrack. That includes RTP/RTCP/T.38 expectations that nf_nat_sip
> set up for SDP it rewrote.
> 
> Nothing checks that the CANCEL targets the INVITE this conntrack is
> tracking. RFC 3261 section 9.1 says the CANCEL's CSeq number equals the
> cancelled request's. process_invite_request() stores that number in
> ct_sip_info->invite_cseq.
> 
> Nothing checks that the INVITE is still pending, either.
> 
> The response paths are process_invite_response(),
> process_update_response() and process_prack_response(). Each of them
> flushes only when ct_sip_info->invite_cseq == cseq. The 487 sent after a
> successful CANCEL already passes that check.
> 
> So the new flush only changes behaviour when the CANCEL should have no
> effect:
> 
>    - A CANCEL that crosses a 200 OK. The 200 OK's SDP has already created
>      the answer expectations through
>      process_invite_response()->process_sdp(), and the CANCEL then removes
>      them.
> 
>    - A conntrack that carries several dialogs, such as a 5060<->5060
>      proxy/PBX trunk. A CANCEL for one transaction, for example the losing
>      branch of a forked INVITE, removes expectations that another dialog's
>      2xx SDP answer created afterwards.
> 
>    - A stale or retransmitted CANCEL, or one whose CSeq does not match
>      invite_cseq.
> 
> In those cases, RTP/RTCP that hasn't started yet is no longer RELATED or
> DNAT-translated to the ports in the SDP. The result is one-way audio or
> no audio.
> 
> Would comparing cseq against ct_sip_info->invite_cseq, as the response
> paths do, match the stated intent? Or could this rely on the existing 487
> path instead?
> 
> [Severity: Low]
> Before this patch, no sip_handlers[] entry matched a "CANCEL " request
> line, so process_sip_request() returned NF_ACCEPT without parsing CSeq.
> With this entry, CANCEL now goes through the CSeq checks:

Correct, a CANCEL with a missing or non-numeric CSeq is now dropped 
instead of passed through, the same as for the other handled methods. I 
will mention it in the v2 commit message.

pw-bot: cr
-- 
Florian
