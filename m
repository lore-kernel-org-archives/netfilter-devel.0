Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510583;
	b=i/oXbVPR2tw3b8Ybb9jhNOdQUmsNnzV1GinFP04XvqvZgLvTBwI+vemNHH35a5coDcyH
	 zdxwnMHH6q7SdvjZ6ivEtkkxUrbSUhNGBbSm27hYzL70zE4KipS9jUM/lKhUrJTlEhzAJ
	 vNcTkS5xUrBfoEFaPgbgfYpM3ezSOF7lYVKAGNzBfYNQX2IylRtoGb2P7Zhyl/5He/2T2
	 U5PV9XdU/GQsaqgCMblqDlIT451XRG3Yh5YFrssIcC5YGaNUS5PgAKtH14qeDez85J0yq
	 6+uZ6Xe6MGtCdqgje1Ow1UUMQs6Re1w/urv3hlCIqXGfEoPBgEZuFKdrPd40SRkzwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F1aTMubI8MN74x2kI/Gss2ItWwmmmfXdragMCxFFvn8=;
	b=vaZrYLPC69nb1PBaamX9qqEVTmCiz0h5R9wwg5X99wOVog97a4W6aq5hruaQlzCxlhLy
	 G39p7EdBwCgXfh9fqrE0rjPM8Pkij7LShL3BLmnnh2mOtDpP3+yAf6jAE+BpmqhOUZRGj
	 B4VGQl9dmDSMbVaDzFotfIfDhQJHaxEEqfTMHb8/nBcwNL0RVBhIcKFz75IDGM8HyeZ4p
	 A+Xh2Tr1YRo6m+Tt2GXaN3m3DUF/YL5XfNDrGD1OZmgmPWTTUPuieO25PY0lQS7Nx0YBL
	 I7l/wAI5FRz5Zm7jNF1gZOsdK5RwKF4LkFheVEmIZnVbnpTnNVO38yo+ZkvOSWj659A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPqolxBY;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB828606A33D
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 12:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB828606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPqolxBY
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so345999a91.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 04:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510582; x=1798115382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F1aTMubI8MN74x2kI/Gss2ItWwmmmfXdragMCxFFvn8=;
        b=DPqolxBYMpBDpOL/3Wq9Rdxkgl875qH9MYkW+5EFgnDmJ6vWxEELUxPFXwftsk43Bj
         1iOzf38k6OyfZso9TEiiFS348Ln3ykv6N3cd1wy0lFx2s2Ue3TM2WdTblE0yryvTDDWv
         fx4vEHPjYoAc95E6/2ARH46sXZAKX1Cc+kWFJfaTz35RvMnwQP5yyH+cIpIaAuX+n1n6
         ddUPXRuwONCpEE0cG6K0gnQMA1fVBODpDbz9mP2AoKTM/Gz2EEk1l4SdOFclW5BiU0ed
         SXe23+ISZushWuxZBjLuTwKioJQwEymnP6an0sMFTD5Yu0OsyA3xHiD8LkMv0zThXwK6
         XYOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510582; x=1798115382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F1aTMubI8MN74x2kI/Gss2ItWwmmmfXdragMCxFFvn8=;
        b=ffWNAoOGvN1578tDlSIZ6/Ct3QdKYmAi7S+qUPSw07dqcqzAdudU+8UJJUhdoX+4+R
         ollQdNZOXeRTHiZK2ayfI7B/5rr8oF0i2spbl+161TTHXC+xmb3jWsxIEPoIlg5tk6KP
         /5cCSFjQ9AbthBP7Tj7H9Y4IJsy36CpFUiMfoPSSvWJEG9+XlneOZkNnPPb9m5YD3HNw
         Wq9vRXcunDGgTTZDYh8+HaKPu57XIlBDqxBJ1hxzpZWOtsHb6eWE1DyR/TRHDm7ctB57
         eB6GIncS1vZN6hPXStFbVW5+4BXft3Fdi7UXboRaWQVIyVMMhggG2+7CyYjpoOb2V8fc
         yz0g==
X-Gm-Message-State: AB4q+uF1IUT+BNW6S0EKNJZtXaO3y000YymgUmGx0nLZC5tn1bhoAuBu
	jkIcTkg44iA/mRnJfaUc/Vr7T9GBaRAN/4T/bNB0d2MQEdxjQh6MVKjs0a/rk6SUN0bj/A==
X-Gm-Gg: AZFdTZeyp+q5nraTCT8Uh99/Lc8Uimmv+RKTlDem1mfNTFQk2NntBn39pmHxfIaDmKE
	TA5fQEPwzg472Sp4+lWL4Pa98aQSwqtIcHP3KZ3SCnJCcGXm+He4h/PkdkOII8gT2d1t3ywDS6q
	MdQmnyIE7pPE/weJEVLPZ5EHNycKHXBgVY0EpiRAiaoupKnriBNvRLqqz2QE455GMwS3+KNZILK
	3deUsuGgdYyKQpmM/De2sJ6jfA010is0IA22+1VtpGc7fLVm5ACakciycJn3JRirU/thFFtToLM
	4lTzf73Vvf2cuBE7+YFMxUdpqfTQlN1BhnwjvJtRFFG/jOr2rkCRX1yjSNCK8tXyzAuhfwyY/cG
	dUqiDxVChFf7F1pCNcfR9qp5jmR9SXmCa1VlyCdpCO3eOynklLsobZ/VRWjqLBB+UJ5Sz6U3zRe
	klhINoWvbmmjUR15kirgEFkd4boVo4wKnoDPvnkxs09GBuv6blZme4z6LoGz4aOwIBX/s3rp1fq
	w39OQ0logVPH89KGEgbXEwa9RrvuOqzCKwxJKrmA6RJkeCt2Of/Knxa17ekLkC3JibxPdeY1rtr
	rzxOywOLzER6WQzl1BcyXT1WhQ/fC7YH+Qoe7BJiq/i9UcT3crgkiE0VolOlyfZrX/42oJgIhuq
	5H9bJAuO00TJFohU=
X-Received: by 2002:a17:90b:254e:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3b96ffa5e3cmr1158752a91.42.1797510582028;
        Thu, 17 Dec 2026 04:29:42 -0800 (PST)
Received: from RAN-995X3D.lan ([2400:4050:9980:e00:6c1a:5093:e87e:2cdd])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm15800589a91.5.2026.12.17.04.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:29:41 -0800 (PST)
From: JohnsonRan <johnsonrano@gmail.com>
To: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	coreteam@netfilter.org,
	JohnsonRan <johnsonrano@gmail.com>
Subject: [PATCH nf] netfilter: flowtable: clear tunnel offload state when popping the header
Date: Thu, 17 Dec 2026 21:29:25 +0900
Message-ID: <20261217122925.5972-1-johnsonrano@gmail.com>
X-Mailer: git-send-email 2.53.0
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

GRO aggregates IPIP and IP6IP6 packets with a tunnel GSO type
(SKB_GSO_IPXIP4 or SKB_GSO_IPXIP6) and marks the skb as encapsulated.
nf_flow_ip_tunnel_pop() pulls the outer header but keeps that state, so
the forwarded skb still claims a tunnel header it no longer has.
Fraglist GRO (rx-gro-list) does not set the inner transport header
either, so qdisc_pkt_len_init() gets a negative offset from
skb_inner_transport_offset() and __dev_queue_xmit() drops the packet
with SKB_DROP_REASON_SKB_BAD_GSO, whatever the output device.

rx-gro-list is off by default, but OpenWrt turns it on. On an MT7981
router running OpenWrt with the tunnel offload backported, bulk
downloads over a MAP-E tunnel stalled once their flow was offloaded.

Call iptunnel_pull_offloads() before pulling the header, as the IPIP
and IP6IP6 receive paths do through iptunnel_pull_header(), and drop
the packet if it fails.

Tested in a KVM guest on this tree, with two looped virtio NICs as the
tunnel underlay (veth reuses the sender's skb and does not reproduce
it) and rx-gro-list on the router's uplink: a 32 MiB TCP download
through an IPIP and an IP6IP6 tunnel, decapsulated in the flowtable.
Without this patch the LAN device dropped more than 4400 packets of
each download, over several runs; with it, none, and no kernel warnings
with PROVE_LOCKING. The same fix, on a 6.18 backport, has been running
on the router. Hardware offload was not tested.

The cause was found, and this patch and its changelog were written,
with the help of an AI coding assistant (Claude Code, using Claude
Opus 5.5), working from drop reasons, packet counters and kprobes
taken on the router and in a VM, and from the kernel sources. The
reproducer below the cut was written with the same assistant.

Fixes: ab427db17885 ("netfilter: flowtable: Add IPIP rx sw acceleration")
Fixes: d98103575dcd ("netfilter: flowtable: Add IP6IP6 rx sw acceleration")
Signed-off-by: JohnsonRan <johnsonrano@gmail.com>
---
Reproducer (run in a virtme-ng guest started with --network loop,
as root, with the argument ipip or ip6ip6):

    #!/usr/bin/env python3
    # SPDX-License-Identifier: GPL-2.0-only
    """Reproducer: flowtable forwarding of IPIP / IP6IP6 tunnel traffic with
    fraglist GRO on the uplink. Run inside a throwaway VM started with
    `vng --network loop` (two virtio NICs wired together).

        ft-lan            ft-rtr                    ft-br
        client --veth-- lan0   wan0 ---virtio--- br0   server (lo)
                           tun0 ==================== tun0

    The router decapsulates the download in the flowtable fast path. With
    rx-gro-list on wan0, GRO builds fraglist aggregates of the tunnel packets;
    if the pop keeps their tunnel GSO state, lan0 drops them (SKB_BAD_GSO).
    Usage: tunnel_fraglist.py ipip|ip6ip6
    """
    import os
    import re
    import subprocess
    import sys
    import time

    LAN, RTR, BR = "ft-lan", "ft-rtr", "ft-br"
    TRACING = "/sys/kernel/tracing"
    PROBE = "ft_gro_list"


    def sh(cmd, check=True, timeout=120):
        r = subprocess.run(cmd, shell=True, text=True, capture_output=True, timeout=timeout)
        if check and r.returncode != 0:
            raise RuntimeError(f"failed ({r.returncode}): {cmd}\n{r.stdout}{r.stderr}")
        return r


    def ns(n, cmd, check=True):
        return sh(f"ip netns exec {n} {cmd}", check=check)


    def stat(n, dev, name):
        return int(ns(n, f"cat /sys/class/net/{dev}/statistics/{name}").stdout)


    def write(path, value, append=False):
        fd = os.open(path, os.O_WRONLY | (os.O_APPEND if append else os.O_TRUNC))
        try:
            os.write(fd, value.encode())
        finally:
            os.close(fd)


    def probe_hits():
        with open(f"{TRACING}/kprobe_profile") as f:
            for line in f:
                if line.split()[:1] == [PROBE]:
                    return int(line.split()[1])
        raise RuntimeError("probe missing")


    def topology(mode):
        nics = sorted(n for n in os.listdir("/sys/class/net")
                      if os.path.basename(os.path.realpath(f"/sys/class/net/{n}/device/driver")) == "virtio_net")
        assert len(nics) == 2, f"need the two looped virtio NICs, found {nics}"
        for n in (LAN, RTR, BR):
            sh(f"ip netns del {n}", check=False)
            sh(f"ip netns add {n}")
            ns(n, "ip link set lo up")
        sh(f"ip link add lan_c netns {LAN} type veth peer name lan0 netns {RTR}")
        for nic, n, name in ((nics[0], RTR, "wan0"), (nics[1], BR, "br0")):
            sh(f"ip link set {nic} down")
            sh(f"ip link set {nic} netns {n}")
            ns(n, f"ip link set {nic} name {name}")
            ns(n, f"ip link set {name} up")
        ns(LAN, "ip link set lan_c up")
        ns(RTR, "ip link set lan0 up")
        ns(RTR, "sysctl -qw net.ipv4.ip_forward=1 net.ipv6.conf.all.forwarding=1")
        ns(BR, "sysctl -qw net.ipv4.ip_forward=1 net.ipv6.conf.all.forwarding=1")
        if mode == "ipip":
            ns(RTR, "ip addr add 10.0.0.2/24 dev wan0")
            ns(BR, "ip addr add 10.0.0.1/24 dev br0")
            ns(RTR, "ip tunnel add tun0 mode ipip local 10.0.0.2 remote 10.0.0.1 dev wan0")
            ns(BR, "ip tunnel add tun0 mode ipip local 10.0.0.1 remote 10.0.0.2 dev br0")
            lan, client, server, plen, fam = "192.168.1.1", "192.168.1.100", "198.51.100.10", 24, ""
            lan_net = "192.168.1.0/24"
        else:
            ns(RTR, "ip -6 addr add 2001:db8:1::2/64 dev wan0 nodad")
            ns(BR, "ip -6 addr add 2001:db8:1::1/64 dev br0 nodad")
            ns(RTR, "ip -6 tunnel add tun0 mode ip6ip6 local 2001:db8:1::2 remote 2001:db8:1::1 "
                    "dev wan0 encaplimit none")
            ns(BR, "ip -6 tunnel add tun0 mode ip6ip6 local 2001:db8:1::1 remote 2001:db8:1::2 "
                   "dev br0 encaplimit none")
            lan, client, server, plen, fam = "2001:db8:100::1", "2001:db8:100::100", "2001:db8:200::10", 64, "-6"
            lan_net = "2001:db8:100::/64"
        nod = " nodad" if fam else ""
        ns(RTR, "ip link set tun0 up")
        ns(BR, "ip link set tun0 up")
        ns(RTR, f"ip {fam} addr add {lan}/{plen} dev lan0{nod}")
        ns(LAN, f"ip {fam} addr add {client}/{plen} dev lan_c{nod}")
        ns(LAN, f"ip {fam} route add default via {lan}")
        ns(BR, f"ip {fam} addr add {server}/{128 if fam else 32} dev lo")
        ns(RTR, f"ip {fam} route add {server} dev tun0")
        ns(BR, f"ip {fam} route add {lan_net} dev tun0")
        rules = """
    table inet ft {
        flowtable f { hook ingress priority filter; devices = { lan0, wan0, tun0 }; }
        chain forward {
            type filter hook forward priority filter; policy accept;
            meta l4proto tcp ct state established flow add @f
        }
    }
    """
        p = subprocess.run(["ip", "netns", "exec", RTR, "nft", "-f", "-"], input=rules, text=True,
                           capture_output=True)
        assert p.returncode == 0, p.stderr
        for _ in range(10):  # IPv6 link-local DAD must finish before ND works
            if ns(LAN, f"ping {fam} -c 1 -W 1 {server}", check=False).returncode == 0:
                break
            time.sleep(0.5)
        else:
            raise RuntimeError("no connectivity through the tunnel")
        return server


    SERVER_CODE = r"""
    import os, socket, sys
    s = socket.socket(socket.AF_INET6 if ':' in sys.argv[1] else socket.AF_INET)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind((sys.argv[1], 18081)); s.listen(1)
    c, _ = s.accept(); c.sendall(os.urandom(32 << 20)); c.close()
    """
    CLIENT_CODE = r"""
    import socket, sys
    s = socket.create_connection((sys.argv[1], 18081), timeout=10)
    n = 0
    try:
        while True:
            d = s.recv(1 << 20)
            if not d: break
            n += len(d)
    except socket.timeout:
        print(f'stalled after {n} bytes'); sys.exit(1)
    print(f'received {n} bytes')
    """


    def main(mode):
        server = topology(mode)
        if not os.path.exists(f"{TRACING}/kprobe_events"):
            sh(f"mount -t tracefs nodev {TRACING}")
        write(f"{TRACING}/kprobe_events", f"p:{PROBE} skb_gro_receive_list\n", append=True)
        write(f"{TRACING}/tracing_on", "0")
        write(f"{TRACING}/events/kprobes/{PROBE}/enable", "1")
        ns(RTR, "ethtool -K wan0 gro on rx-gro-list on")
        drop0, tun0, hits0 = stat(RTR, "lan0", "tx_dropped"), stat(RTR, "tun0", "rx_packets"), probe_hits()
        srv = subprocess.Popen(["ip", "netns", "exec", BR, "python3", "-c", SERVER_CODE, server])
        time.sleep(0.3)
        cli = subprocess.run(["ip", "netns", "exec", LAN, "python3", "-c", CLIENT_CODE, server],
                             text=True, capture_output=True, timeout=120)
        srv.wait(timeout=30)
        drops = stat(RTR, "lan0", "tx_dropped") - drop0
        tun = stat(RTR, "tun0", "rx_packets") - tun0
        hits = probe_hits() - hits0
        print(f"[{mode}] {cli.stdout.strip()} | gro_list merges={hits} | lan0 tx_dropped={drops} "
              f"| tun0 rx_packets={tun}")
        splats = [l for l in sh("dmesg").stdout.splitlines()
                  if re.search(r"\]\s+(WARNING|BUG):|Call Trace|cut here|possible circular", l)]
        print(f"[{mode}] kernel splats: {len(splats)}")
        for l in splats:
            print(f"[{mode}]   {l}")
        ok = cli.returncode == 0 and hits > 100 and tun < 50 and drops == 0 and not splats
        print(f"[{mode}] {'PASS' if ok else 'FAIL'}")
        return ok


    if __name__ == "__main__":
        sys.exit(0 if main(sys.argv[1]) else 1)

 net/netfilter/nf_flow_table_ip.c | 33 +++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748a..b5712f82374 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -365,12 +365,21 @@ static bool nf_flow_ip6_tunnel_proto(struct nf_flowtable_ctx *ctx,
 #endif /* IS_ENABLED(CONFIG_IPV6) */
 }
 
-static void nf_flow_ip_tunnel_pop(struct nf_flowtable_ctx *ctx,
-				  struct sk_buff *skb)
+static int nf_flow_ip_tunnel_pop(struct nf_flowtable_ctx *ctx,
+				 struct sk_buff *skb)
 {
 	if (ctx->tun.inner_proto != IPPROTO_IPIP &&
 	    ctx->tun.inner_proto != IPPROTO_IPV6)
-		return;
+		return 0;
+
+	/* GRO marks a tunnel aggregate as encapsulated (SKB_GSO_IPXIP4 or
+	 * SKB_GSO_IPXIP6), and fraglist GRO leaves its inner transport
+	 * header unset. Drop the tunnel offload state as the IPIP and
+	 * IP6IP6 receive paths do, or the forwarded GSO packet is dropped
+	 * as SKB_BAD_GSO.
+	 */
+	if (iptunnel_pull_offloads(skb))
+		return -1;
 
 	skb_pull(skb, ctx->tun.hdr_size);
 	skb_reset_network_header(skb);
@@ -379,6 +388,8 @@ static void nf_flow_ip_tunnel_pop(struct nf_flowtable_ctx *ctx,
 		skb->protocol = htons(ETH_P_IP);
 	else
 		skb->protocol = htons(ETH_P_IPV6);
+
+	return 0;
 }
 
 static bool nf_flow_skb_encap_protocol(struct nf_flowtable_ctx *ctx,
@@ -428,9 +439,9 @@ static bool nf_flow_skb_encap_protocol(struct nf_flowtable_ctx *ctx,
 	return ret;
 }
 
-static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
-			      struct sk_buff *skb,
-			      struct flow_offload_tuple_rhash *tuplehash)
+static int nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
+			     struct sk_buff *skb,
+			     struct flow_offload_tuple_rhash *tuplehash)
 {
 	struct vlan_hdr *vlan_hdr;
 	int i;
@@ -457,7 +468,9 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 
 	if (skb->protocol == htons(ETH_P_IP) ||
 	    skb->protocol == htons(ETH_P_IPV6))
-		nf_flow_ip_tunnel_pop(ctx, skb);
+		return nf_flow_ip_tunnel_pop(ctx, skb);
+
+	return 0;
 }
 
 static struct flow_offload_tuple_rhash *
@@ -507,7 +520,8 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 
 	flow_offload_refresh(flow_table, flow, false);
 
-	nf_flow_encap_pop(ctx, skb, tuplehash);
+	if (nf_flow_encap_pop(ctx, skb, tuplehash) < 0)
+		return -1;
 	thoff -= ctx->offset;
 	skb_set_transport_header(skb, thoff);
 
@@ -1136,7 +1150,8 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 
 	flow_offload_refresh(flow_table, flow, false);
 
-	nf_flow_encap_pop(ctx, skb, tuplehash);
+	if (nf_flow_encap_pop(ctx, skb, tuplehash) < 0)
+		return -1;
 	skb_set_transport_header(skb, sizeof(*ip6h));
 
 	ip6h = ipv6_hdr(skb);
-- 
2.53.0

