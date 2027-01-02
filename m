Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884013;
	b=fcYg1RGWgFt+RfJM18nVXmRl3lRMTNg+hRxqkCs/Eb4XvBYY8Ovu4+F5hrGPqOsheIFE
	 1uBnqIVtnd5w2Av1ZoxxS1Wyt3CGUMtLCSUZrD/A1sQXcLCTRB3u4970/3intMBC6M+p4
	 cjtiZhomNl8mMSEhV03Cxkvvrzzmx5TdnieIk7ttXhfGlydXYLlUHV+JItiDgQIfrl1H6
	 y9drqs7fzkIVdeihBGoesMFRuP8acWqdgaI19hfAUvN4SMiXUJzlkAIkxNBjHm5SWyTQp
	 ozw5yr1zTa4I+s5QbH9xNCqoLn/QY/rACnQhrA7dBod5/f+icmP0y0W2Du4qLbw6ZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID;
	bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
	b=xwfaLsCklUGAXVGMESDbB9n5Q0NX6PyDU/0pzc9FsJyBkw3PE+zqsq/sF2LSNPFlX+wD
	 zSVmlpcvScp7EEOiE74ip6FVoF/NSm0E3fhgR4U1RVVZQusLD1nOc+GtFceHBaL8gbiuR
	 24IqRXMLbvew7MA7JW8GmCqTvZaDgIfp6ZN7y+U2YvZxRuIR56wlkOtuPO0wouwSzSkDx
	 Ycll3yDJqNkPchKSjMfiorro2xHZhEN57zj2ZE+UJ9dX4lFRQ/sfQIHgzuZ08Xu2qvyZf
	 jGwAUODys5+12Z6jB8BE7zuHw+qSOTdE5ziuQuJacpxRHSnzo9kfnQpIzSB7rtVXtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VDcYKM;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45B5606A68C
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45B5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2VDcYKM
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso10787135e9.1
        for <netfilter-devel@vger.kernel.org>; Sat, 02 Jan 2027 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884010; x=1799488810; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=Z2VDcYKMwSK8f67bqbtN1ZaH7xULtSLMRaWKPs30qz/vlfcL5pB+CREZxxUEph21uH
         c1GXTwtmF06l9D0kyC3AlbcCSqgJEYg8HngxOHHTE3ilr47PWNsqg/tGlmmOKD35X4s8
         iCGP/Z6DWKXojKSC0Yqwvje54TYWQdqWFym/yAqBMCaGJDLdUjgfXQ64mUxF+OSVPhad
         mfmm+fGItsXidroRkFigLSUN+IjdwLgUm19T9+iTUcHcZ6ibDe2IJPWkx0VjjXRkBs9y
         0I4h1D/t7PRqAu0YG8gkFfKro5LuWYdSAnhppkDKYLh3xAky10zN1Kod7n1nTTpuL9jM
         hK1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884010; x=1799488810;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmBjOi2OdfD8XVGP2KTZOZsK0o/I8qCqftxmLtR0SB8=;
        b=Y6DZJk56n/M0cRtIyD5mIzCan4VFTXtkjCcT4a5Nm8o4h3b8I9kcAsl5TBb05ILAP/
         Ve4gB+HV0eZghpmDl+Qi3m2+82z9Cp3PKBBRvlgZpFkdkjQxJuerTbHkMPCh/WBHGUNE
         yIC3rUunv1FqrR3QIq8O5Mc7cHEqRf0Iz0h9w8PL+07fDYtY4ViMa4q/P2JiTg5k17rx
         JhcJa6BygmLmKUqaYT0O6QGaLuANrKwnFToAxMRZcVblFJn4AIpwe7UUGMqw/WWLh92x
         Q7r+X3d5JfbM/XkdC8hA1NyBGwsFGI1Uvos1+6/uRHwz7lkUe+crvUfzpNsR1A9AtTn+
         A3MA==
X-Gm-Message-State: AB4q+uGP0pCdxU6b55qmfypIqJ4XLZp1EZFwBHgWIQ8/4api7hHiBDIq
	iQIEVHQq76FKr/T0iwl9Q6iEP4d/uDDduC0jhv+36KS/UI5E2+4eWMtlw+Tm7mM4eIvVciNt
X-Gm-Gg: AZFdTZcjOHKSYvfZLXhx+YVYR57HO072Er3WkrFK/cUuRslp+XdvAEL91XIsLIzlrzv
	rEKnrgmDInexkd2L2R7eaX8wnSbaF69dXPpPgy0h48/XmPthmlNLpsNQISCunDXguiFcW1GKMEQ
	aFnTi/Mnpn+qE9VovkudVttT0hpSnnsIVD/1Dbaa1idqX0S3ELvrxpFYYRN25HwrPDkB356DR/x
	6dIZzFHhUD+82LsbgfQha5j5C2siOBc5HPOj9KorcPK1OHG2dTbsfoMWBPneK7QO0/HNCf2GH7F
	WhQM33HYK5Bv3u2Lf37THl50BzH5yeoQkKJTkr8NMZKxGfb2NhYE9Y5tGbv2C3bPgxBJluaDdUC
	7n6hdUPcsSlyUOhqaDdiY4OEDUZdOp0SClkal+BCzlTNDS0UmMUOZOuiAd5KfN8YJYFYpSfEFNl
	tDUwLGj2rX9oEplhNyVXdUPate5cZoKFqEB8PErakyDlQkom2X8hqGMb1FTvjsOqFQXrATSESV5
	FKkVh6IJAZRcxfe0RoOkv3p/K/RuPVlbsi3xxaTKGWCou5YKPAcYRJF1ojBYsHSZM9bA4eZkQFG
	8Fcsiw4XU0rH1m+pYsZnE/2i8wDL69emu4EFEuHhsc/hjFvzhSDZY/TlbKXllXeX14InL4efOxk
	Aa0aPToFOhw3OZ4zse6y2p7qy+uS/xBF1cGkv0gsuZCMYPOFx5LuHO3B4fsQgPKYn2ZGtIeICto
	VvAvsV+hPDrx+3fW/JvbqBujViBoZCw1FUi0Zem3ax6KyDQbKku5gZV0k+FxnZZ4zKnN2JlodX5
	vQAJh8a/m4=
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr597661035e9.19.1798884009690;
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm738673645e9.0.2027.01.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:00:09 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf-next v12 2/3] netfilter: flowtable: tear down direct xmit flows when the fdb
 entry moves
In-Reply-To: <20261219112730.2589380-3-julius@bairaktaris.de>
References:
 <20261219112730.2589380-1-julius@bairaktaris.de> <20261219112730.2589380-3-julius@bairaktaris.de>
Date: Sat, 02 Jan 2027 10:00:06 -0000
Message-ID: <179888400620.1755449.10832139705729911704@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list

On Sat, Dec 19, 2026, Julius Bairaktaris wrote:
> A direct xmit flow that reaches a bridge port keeps sending to that port
> when the host moves to another port of the bridge, and packets from the
> other side keep the flow from timing out.

I ran into this on a WE826-T2 router (MT7620) and tested the series
there, with the software flowtable and with hardware offload.

The kernel is 52ea7895c537 (mainline, 7.5 merge window), not the nf-next
base you used. On top of it are out-of-tree MT7620 Ethernet, switch and
PPE drivers, a few debug prints in nf_flow_table, Pablo's v15 3/4 and
this series. I had to merge the context of v15 3/4 in
nf_flow_queue_xmit4() and nf_flow_queue_xmit6() by hand.

Setup: lan1 and lan2 in one bridge without VLANs, the router address on
the bridge, a flowtable on lan1, lan2 and the WAN port. A station sends
and receives a routed IPv4 UDP flow, 100 packets per second each way.
It leaves lan1, appears on lan2 with the same MAC and IP address, and
goes on with the same ports for 40 seconds. lan1 keeps its link.

Packets from the WAN side that the station gets on lan2 in these 40
seconds, out of about 4000 sent, the same in both runs of each case:

                        without         with
  hardware offload      0               4000
  software flowtable    0               4000
  no flowtable          4000            4001

"without" is the same tree without v15 3/4 and without this series.

With hardware offload the PPE entry towards the station points to lan1
before the move and to lan2 four seconds after the station is back. The
entry for lan1 is gone by then.

I cannot say how fast the flow is torn down. My setup needs 2.3 to 3.2
seconds to move the station, and the traffic was already back when it
sent its first UDP packet from lan2.

kmemleak found nothing. The log has two warnings, in
mtk_flow_offload_replace() and at kernel/softirq.c:453. I saw both on
this board before I applied the series.

Not tested: IPv6, TCP and NAT during the move, VLANs, two bridges, a
port that stops forwarding (patch 1 was applied, but nothing here
exercises it), and the selftest from patch 3.

The tests were scripted and run with the help of an AI assistant
(Claude); I reviewed the results.

Tested-by: Gleb Pesin <dormancygrace@gmail.com> # MT7620, software and PPE flowtable, IPv4 UDP
