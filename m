Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777214;
	b=Eu3db4z44khq1dnB4xHzyvQtBbZRiJxPZPVJ1CWWoDhfoE5g4wnpHTz15CJKRTmQO82R
	 MON/MoyQto+TqjF4VvRJcrN2oZzRstZ9UmkJpA3WPj6HPZg00oUzO6WvO85Kf+kd34pSK
	 iB1hj5aqedA2wBRjwFZGeeYk5nbFx+IijX8Y0C3FewOYJob7DE3vj2VETmgLk9ZLIWYbA
	 JLfQqz7nMtZeDQpIXr9hzpjGikVa7kA0D6nnoHzkiwno9VGz1fW/8QKle9/595oCpXB2A
	 ZkhVeoDEq0ODYosdQJlLGAvnnsNAz8mG7WZpQ5jYoNngnnfxguZk00wt24zu++SJXNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer;
	bh=UJS5fX6SZQx8ggdArshP8aRPuKBdVtuTunk2T+6YF8U=;
	b=VZWJtYujPtxXZfQssGeTNVcDAg5FdmMbyXidTGfUz9bzFlMbTJoIKN5aUUpey+URhW65
	 xk5jwRohascT1vV951J5QOOAort9r5McrvumTnInDIFMnDIMj/wSmpe5dwpz1dvJ0IHFv
	 QeA3yJHClLy1t0c4wE/1U6uxtWT68AstVqmdvHePbIa0doDq7+xp7UiK/c0aG71Vopf1Q
	 fqwPcO2WgWaVdSC12TLwLl4bfOz8OauozEVNzpXR5lgS+umHpZRQaQ6xAvPYSp+/gw7S2
	 bWIJDzzi5YvhAJmZcHg0I6zU5b7Ac9rLIYXW4pN8rvtbPXsXNXSMy265IOtX7qrxPxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cooperlees.com;
	spf=pass smtp.mailfrom=cooperlees.com;
	dkim=pass header.d=cooperlees-com.20260707.gappssmtp.com header.i=@cooperlees-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TTfhf+rG;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3340A606A31F
	for <netfilter-devel@vger.kernel.org>; Fri,  1 Jan 2027 04:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3340A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cooperlees.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cooperlees.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cooperlees-com.20260707.gappssmtp.com header.i=@cooperlees-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TTfhf+rG
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-721a72788bcso2814200eaf.1
        for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 20:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cooperlees-com.20260707.gappssmtp.com; s=20260707; t=1798777213; x=1799382013; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJS5fX6SZQx8ggdArshP8aRPuKBdVtuTunk2T+6YF8U=;
        b=TTfhf+rGx6r44OWAcaj5mTc5Xjq3FPU0JdUAmVnPHpchX9VErWOOQH+dIyvzP4BwFe
         cNxemVKs+cEdwXdvboO62TZUddB3ZwxXhqoYB/+kuwyU1GOeDZ67Fy079XpUUMabhXki
         JMHX/mjjvffAuDyI+CRS249Yfk1MPsAghgYvGjLNbeFI962AD0i+0VLP1N0k1CRetBvq
         xvpg10N/RlcopaLmayABF6buPKc+ct/UmbzAMTDeYkIkMGc1kspVVthpbVE3RQqk+6Ka
         QARaEh8jRBB1AyuaV5sQ0r+ojKrNl3jsmIFV8Qn/t3daVyJ/8gnPyO6qQ6Vb+4D7F9gC
         xmDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777213; x=1799382013;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJS5fX6SZQx8ggdArshP8aRPuKBdVtuTunk2T+6YF8U=;
        b=pu4kaAyVPWSf9Z1Vtl2c7CFJ0C1nEF4gUb114c0dX9NfOTtFqh/1NFhIOa4UxfE6NT
         RxxEa3bmeAxnjUVmwI+8A7pc/Ys4GYygtidIjCw3Gy2ckIpXVeQj19AYbEtZrT6ZR0fd
         4SD99VGD5VUd033UoOidH61aLH9J8se59hyrp6bXPFRvx7/yZSO4Z934Zpz4nUnh4dxl
         0+b9/wKQDiA13o49WYBK5Fjnm+3QNJFllogvNnNznILmuc191TsDPBFwZJGCV8Z/xFt4
         B3SEUL1Y69thNJBJr5EfqPmMd0bhUIz2xtwv6OR7bemTwVyTdvEqzS1FrkPRwcDn1vtk
         J1fw==
X-Forwarded-Encrypted: i=1; AL+hErEQAM0tHcYIKPyNHkdWVs14nF6hJNcSYd6cM6w/W8LC1IC7qFCqzmb/gfEslAlaiHPqlsviRnnwp/zGem2iA3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa7aYdG5F8kpC7xPJtaZdI8gqUQyZFJbYXWh0YvFAI1XWxOg6G
	zBDX4Xfvop+rE1RZTOe+6g23T+Ayz/IHmZ7PfbS2wKyE+x8LhDZAP7nT38i+ZjAlpO8=
X-Gm-Gg: AZFdTZcczCUAb3fJJTra/pFzSroq3clp3/KWGqzdYsntAY9SWyy+nLknOXPaeTZLW+O
	hSNQh+QmlC4kIt0w2Eo4IVtCc4NY4p27U2i8nqNzUWzxwdPSnUX60RXsaJYEOwuqGabtUskZ3Wd
	fegrNoTy12t44Fz5QcGDEp7Q/H+9gRvjsnCqzuSyGl3ixtsO/umxdUGpNJ9nPMtfC32hJUq2NKv
	d4Ag+PfCJ6fNkbvE8kp5la/zrwqjUn2YPfg/cArVNl/QVpXI3/V4JxS3NPMXkjdqC+JVEHpWO73
	YhujNA7UF6nmajPUmOgqfpJtPAt0l47ScPsTrb1sUPh8IuH+A+j7bB+1ernjXj2BAAZ45Uc5myt
	FPsUk7asKgo4VKL4EW0oozWDymizpNgINvla+bfAn1RumZbA0FHbTBGRew9W1KKlWsjtSkXx12G
	ojwN0ZxqwqYmfCRrjZFpdH/CZAlbFEe05AZkPUunmCEnEd35TT+87i5nAD8suYRbSH2IcZ3Jqa1
	yWavStz4eMSASnRNnNnZODz/2H6zJeglgU6sS/HcUBxocUL5QNC1pxIRaVbZrZguvSYqxJ0WrFj
	rxoYAyP9xmHXK7ATC5yHslJA87N2SOAviI9xQM9wuLjzUlUps2LLS082XUJmIlTeF5tBavVtKye
	amhtaIZeaqk1FWsSgJAOvjuZcvcaykPQEIEdOdTJlNN5drWDV91aj+Bhdyg==
X-Received: by 2002:a05:6820:c746:b0:732:7e75:95c8 with SMTP id 006d021491bc7-73ac7ca3946mr16175419eaf.72.1798777213039;
        Thu, 31 Dec 2026 20:20:13 -0800 (PST)
Received: from smtpclient.apple ([2600:1702:7310:20e1:8de9:22c6:6315:23b1])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm30496579eaf.5.2026.12.31.20.20.09
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:20:11 -0800 (PST)
From: Cooper Lees <me@cooperlees.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6
 translation
Message-Id: <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
Date: Thu, 31 Dec 2026 22:19:59 -0600
Cc: XavierHsinyuan@outlook.com,
 antonio@mandelbit.com,
 bgalvani@redhat.com,
 coreteam@netfilter.org,
 davem@davemloft.net,
 david@hardeman.nu,
 dsahern@kernel.org,
 dxld@darkboxed.org,
 edumazet@kernel.org,
 fw@strlen.de,
 horms@kernel.org,
 idosch@nvidia.com,
 ipv6@lists.monostack.org,
 jool-list@nic.mx,
 kuba@kernel.org,
 linux-kernel@vger.kernel.org,
 lorenzo@google.com,
 maze@google.com,
 netdev@vger.kernel.org,
 netfilter-devel@vger.kernel.org,
 pabeni@redhat.com,
 pablo@netfilter.org,
 phil@nwl.cc,
 toke@kernel.org,
 willemb@google.com,
 ydahhrk@gmail.com
To: ralf@mandelbit.com
X-Mailer: Apple Mail (2.3901.300.60.1.1)

In reply to:
https://lore.kernel.org/netdev/cover.1796635693.git.ralf@mandelbit.com/

Hi Ralf,

Thanks for this work. I run stateful NAT64 on two home routers with =
Jool,
  built through DKMS for every kernel, and would very much like to =
replace it
  with something in-tree. An nf_tables object fits well: the rest of the
  router's NAT and firewall already lives there.

I tested v3 (applied to a16891a6c2f7, with the ipxlat branches of =
libnftnl
  and nftables) in VMs only, not yet on real routers.

nft_ipxlat.sh passes completely (23/23) on a kernel with KASAN and
  PROVE_LOCKING, with no reports in dmesg.

I then tested a PLAT whose public IPv4 address is dynamic, which the =
guide
  does not cover. The EAM maps an internal IPv6 address to an internal =
IPv4
  address, and ordinary IPv4 masquerade does the rest:

      table inet nat {
          chain postrouting {
              type nat hook postrouting priority srcnat; policy accept;
              ip6 daddr 64:ff9b::/96 snat ip6 to fd00:64::64
              ip saddr 10.0.0.0/8 oifname { "wan0", "wan1" } masquerade
          }
      }
      table inet nat64 {
          ipxlat home {
              pref64 64:ff9b::/96
              eam 10.64.64.64/32 : fd00:64::64/128
          }
          chain out {
              type filter hook postrouting priority srcnat + 10; policy =
accept;
              ip6 daddr 64:ff9b::/96 ipxlat name "home" drop
          }
          chain in {
              type filter hook prerouting priority dstnat + 10; policy =
accept;
              ip daddr 10.64.64.64 ipxlat name "home"
          }
      }

This worked for everything I tried, behind a drop-by-default stateful
  forward chain:

   - TCP, UDP and ping, with checksummed 20 MB transfers
   - connections from the router itself, which my Jool setup cannot do
   - traceroute, fragmented UDP and ICMP, and a smaller path MTU
   - zero-checksum UDP replies
   - new flows after the WAN address changed, and after moving to a =
second WAN
   - about 65k concurrent UDP flows to one server port, after which new =
flows
     were dropped, as expected with one internal address

  One thing that may deserve a line in the guide: with the pref64 route =
on the
  uplink device, as in the PLAT example, the route disappears when that =
link
  goes down, and NAT64 stays broken after failing over to another =
uplink. A
  route on a device that stays up avoids it.

Single-stream TCP over veth in a 4 vCPU VM, median of three 2 second =
runs in Gbit/s (non-debug kernel, conntrack active in all cases):

                                           offloads on   offloads off
      routed IPv6                   42.5             10.2
      NAT44 masquerade      53.1             10.4
      ipxlat (above)                27.2              6.4
      Jool 4.1.15                    31.9              6.3

These are rough numbers from a shared machine, but ipxlat is in the same
  range as Jool even with a NAT stage in each family.

Test scripts, raw logs and steps to reproduce are here:
- https://github.com/cooperlees/ipxlat-nat64-tests

I would like to help this get merged. Would any of these be useful, and =
is
  anyone already working on them?

   - JSON support, tests and man page text for the object in nftables
   - a selftest and guide example for the dynamic address setup above
   - retesting v4 when it is out

For the netfilter maintainers: is an nf_tables object that takes the =
packet
  and continues it in the other family an acceptable direction? That =
seems to
  be the main open question, and I am happy to test alternatives.

Later on, and not for this series, it would be nice if the common =
stateful
  case were closer to a single masquerade-like statement.

  The tests and this report were prepared with the help of an AI =
assistant
  (Claude Code).

  Thanks,
  Cooper=
