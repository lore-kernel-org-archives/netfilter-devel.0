Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479500;
	b=WJaNLHiOgebft+nG4mbD+COQ5t7SQmIV05SbXN0dowX84NfWFds0/iBS7OzN3guByiMT
	 hlTuGYYavRWgPg7W+uOvXewibnJFlUy3dKIZMkdpRUWnRNTctj1wJEB8XMO6W0SAA8KS9
	 FZutIjUZKiKezxL6OyeW2hG4th6wiiudfmE85q6QztbJzSfmcZsxL3htuHhGH2uEJoza3
	 w4x+qo0uSnP9C+ePWSqm4d2Lr89I5sD3BO4JIgei4eIBnHRbhupoECbWo7LmPV8P0A0dh
	 TIUWWcf+bRcEsQnTPYFa11UW4y8eC/8P6CDVhzBwBdWIntSNF5SU81pNjiT2Ho9z79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MUxnb6xABeQqkDpRhHgA9f76mdS4PviZTblJWmkUjwk=;
	b=HjRK24R9hnZP971LvuLGJyGXY4KO26AaHczHRan+K7rEQHZhumq2b1uR0aDRhyUiS79c
	 ki8LXCPHQ1WFhSRAhsreQVwx8CghqeYOAmeiEF/MgzLcoi8gdRQgxi2ePSviIMnwayplr
	 ISImDmswLj5ehCFmZgarOrS8RjZou+ig7U1fL4UeyzROMyO8f1WAhh72XcnK6pB1SXmo6
	 Z2QIwOEUsf3hzRAbzYI1RRZrOfcVNAQwhqDzoEuk5ImVduuYfE5UHDu2gZnluTFwtIJTN
	 l0k9Yzr369J+CNEZseJNEPMaHOgdUVDEusbu9IluKIEQ7bgoMrDu/Sz75Z73doOXyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P549PqlU;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53524606A68B
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 17:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53524606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P549PqlU
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so6140562a12.1
        for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 09:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479498; x=1799084298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUxnb6xABeQqkDpRhHgA9f76mdS4PviZTblJWmkUjwk=;
        b=P549PqlUsK2kfPc1zFYDLL9FC/gmHsnXOsuV9xoVBnXwAaO3oe2ZD7Y5gmIomDHGcT
         wOZWcqzKIEPQi8S2mMIU4bYtB8VDo1LCsY7qqQ/f4ipBT/1IZUxO+mh4bjKaqnoYrPzc
         hzEPrcqWIx1jvwOnkQxRqBMn99K+dcnNFeTrvRG3PdQNrmHeMFZJnNKEVlrPuOhDT1II
         YOxaGWxn4C92HtP1gaTru1YxcgLzi3uC1MTZvjO9SQ50THtZP+5VuNfzvzlwddvn8O/k
         lVTJhLMKuZA1AjadcJ0zPP2QE5oiheXb82CMTVwX9JmO7MwW//a0njPsHYSc7QhxH/Yc
         tfuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479498; x=1799084298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MUxnb6xABeQqkDpRhHgA9f76mdS4PviZTblJWmkUjwk=;
        b=Q5xipWsUNGYEWD2sRR7xXjzV/hONNnowqrtrcH3K0dzz59YTitterMJh6ZVUBLv3OS
         qH1PG+Cru5rJi1/Wug7n2Un3ozrxGpozNKlYwfyFddsXHyZZVOOMRlINusNZVHw2/W/V
         KderyV0oZigrgpk4WecLpWSU4PYlVj9phLadG50gDJIcIMXztbaEnPfMs2IC5jpkdwaS
         zuL0w3yoTgKx+eS3lpErOfAcJIWLC9tqUCghtnKD8UBd3rrYO6G3l/G0kOBCpHRWBU1P
         uWyi9eSJ+kyZME3TInVGXGIQWP9/8vh6S/3cDh9Nbpq7uYKcxNyEIEPfLyZKDIu+5NWi
         wYJQ==
X-Gm-Message-State: AB4q+uHLRsULHrqyMt0pMO3QNAK/SiIOOVn3L/Y2xQbL5anMj3unEJlK
	DugEiWo5Q8TCint8Z49rG2qYJUgXywYXaaJ2dZwGio9jIkoS3B3OnOe/KkatA9Tq3Kcf3sUKu3P
	mTuXDB/oW
X-Gm-Gg: AZFdTZfrfOJ84SVaF2uh99xaPHsCrgmZIqt/hbHMBTeeyvpgjxk50pa5RDL296Vc1Mh
	wbn4nBIFRFnUDN9wYnVZYSr13YM2RKLk15cM6QLB1spmIuKP8fuHygo+G4ZyJSaMvAwo12cuyc+
	Lqtaz5gpXvkkPR7+mO18np7erP9LyxPll9LFdHGZJHZpS7pBEmAWiKMCf36yQNuTlFCbP6X0HtH
	ZjP2xiy6ccunxS4dw3K5IXFS9rSQgy5GOYhR4elf1BeUgXCDiqqxKUaq4149LXlcVkf5Lkh6Sjj
	hMqkoUwQ2c4vglrJ3voGxxK/Kgi2paAYTle8ABlqdqSljXjWz2Act9fkdp4ifOpqqmZ3YxEmWWj
	dYjglKcExfbFyYDxt9hrVIAfeepz889gr5aflUoQr6PXqcaj1ri/S39XjDH2UlNc/ZCSCza4Z3e
	9BsJ4tZ+UjLGvuQyru2bH03o1dSwZKCCYx9Opuhw8da2VpD9qiWYctSGuPtGIcqusdTX3Ha2Keu
	iofxFvEAJam1OCCtIcr5Q7L6TGVLExYN2+N8kOGtj5gNoUTjjC30+98ddk6/sAo6FhKo4ElenVt
	l6X//7pXe1jh7KxH6/wMzeil49LPOJELbTOucU4Ybax1/fpESxfCRNEvo+NAww48tlC628prXih
	/TccRiA/KNbY5oTUaiYE3e+pcLZfTqQfvEpgRSm4evplsstHIbhjjIW749VzRlVyda40e8pLicF
	OuGxcwpjtnlDk7NP7K7v6Ab+5KKQ4RFCsGhDYcJ5N0Bl+ds0wFIV/NmsQ1lmej9q20/mi0PydSk
	RPR0PRTjLu9wUM3RNmR1tS9BdeQa0vUKbnm7Dv1FUzLY5/9YEPgtDO+NSgsrvwjAzMUFwf+f3Qt
	sqLgo9YXZ/Hi5ZLCzQaI8o3Yv5IU/MoUxCNkFes59Tkj0ZTsdwshLuXZZmpv/Q==
X-Received: by 2002:a05:6402:42cc:b0:6d9:bd88:c806 with SMTP id 4fb4d7f45d1cf-6d9bd981ba4mr4497453a12.8.1798479497459;
        Mon, 28 Dec 2026 09:38:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm6492147a12.7.2026.12.28.09.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:38:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	bridge@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH nf v4 2/2] selftests: netfilter: nft_flowtable.sh: cover the untagged pvid of a bridge port
Date: Mon, 28 Dec 2026 18:38:11 +0100
Message-ID: <20261228173811.3078484-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228173811.3078484-1-julius@bairaktaris.de>
References: <20261228173811.3078484-1-julius@bairaktaris.de>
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

Route between ns1 and ns2 through a VLAN-filtering bridge that has VLAN
10 as the untagged PVID of the port to ns1. ns1 tags its frames, like a
switch that adds the tag towards the CPU, and gets the replies untagged.

The connection has to be offloaded with the address on br0.10, on br0 if
its PVID is 10, and on veth0.10, a VLAN device on the port that takes the
frames before the bridge. It must not be offloaded on br0.10.20, where
the replies carry VLAN 20 only, nor in VLAN 20 if the port sends it
untagged as well, with the address on br0.20 or on br0 with PVID 20: a
frame from ns1 that looks like these replies is in another VLAN.
check_counters() takes "slow" for these three.

Each case runs for IPv4 and IPv6. Without the previous patch, all but the
one on veth0.10 fail.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 449c518bd947d..2187aa95f6ed8 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -239,6 +239,7 @@ make_file()
 check_counters()
 {
 	local what=$1
+	local slow=$2
 	local ok=1
 
 	local orig repl
@@ -253,6 +254,19 @@ check_counters()
 	local max_orig=${fs%%/*}
 	local max_repl=$((max_orig))
 
+	# no flow: the forward hook sees the whole file in both directions.
+	if [ "$slow" = slow ]; then
+		if [ "$orig_cnt" -le "$max_orig" ] ||
+		   [ "$repl_cnt" -le "$max_repl" ]; then
+			echo "FAIL: $what: counters $orig_cnt/$repl_cnt," \
+			     "expected both above $max_orig" 1>&2
+			ret=1
+		else
+			echo "PASS: $what"
+		fi
+		return
+	fi
+
 	# flowtable fastpath should bypass normal routing one, i.e. the counters in forward hook
 	# should always be lower than the size of the transmitted file (max_orig).
 	if [ "$orig_cnt" -gt "$max_orig" ];then
@@ -847,10 +861,132 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Move the ns1 side to $1 and its gateway on nsr1 to $2, transfer a file over
+# IPv4 and IPv6 and check the counters, see check_counters() for $4.
+test_bridge_vlan_dev()
+{
+	local dev1=$1
+	local devr=$2
+	local what=$3
+	local slow=$4
+	local mac1 macr
+
+	mac1=$(ip netns exec "$ns1" cat /sys/class/net/eth0/address)
+	macr=$(ip netns exec "$nsr1" cat /sys/class/net/veth0/address)
+
+	ip -net "$nsr1" addr add 10.0.1.1/24 dev "$devr"
+	ip -net "$nsr1" addr add dead:1::1/64 dev "$devr" nodad
+	ip -net "$ns1" addr add 10.0.1.99/24 dev "$dev1"
+	ip -net "$ns1" addr add dead:1::99/64 dev "$dev1" nodad
+	ip -net "$ns1" route replace default via 10.0.1.1
+	ip -net "$ns1" route replace default via dead:1::1
+
+	# ns1 gets the untagged frames on eth0, not on $dev1: no ARP or ND.
+	ip -net "$nsr1" neigh replace 10.0.1.99 lladdr "$mac1" dev "$devr"
+	ip -net "$nsr1" neigh replace dead:1::99 lladdr "$mac1" dev "$devr"
+	ip -net "$ns1" neigh replace 10.0.1.1 lladdr "$macr" dev "$dev1"
+	ip -net "$ns1" neigh replace dead:1::1 lladdr "$macr" dev "$dev1"
+
+	ip netns exec "$nsr1" nft reset counters table inet filter > /dev/null
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "$what" "$slow"
+	else
+		echo "FAIL: $what" 1>&2
+		ret=1
+	fi
+
+	ip netns exec "$nsr1" nft reset counters table inet filter > /dev/null
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 $what" "$slow"
+	else
+		echo "FAIL: IPv6 $what" 1>&2
+		ret=1
+	fi
+
+	ip -net "$nsr1" addr flush dev "$devr" scope global
+	ip -net "$ns1" addr flush dev "$dev1" scope global
+}
+
+# veth0 is a port of a vlan filtering bridge that sends VLAN 10 untagged and has
+# it as pvid. ns1 tags its frames, like a switch that tags what it hands to the
+# cpu.
+test_bridge_vlan_pvid()
+{
+if ! bridge -V > /dev/null 2>&1 ||
+   ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2> /dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	return
+fi
+
+ip netns exec "$nsr1" sysctl net.ipv4.conf.default.forwarding=1 > /dev/null
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+ip -net "$nsr1" addr flush dev veth0 scope global
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+ip -net "$nsr1" link add link br0 name br0.10 type vlan id 10
+ip -net "$nsr1" link add link br0.10 name br0.10.20 type vlan id 20
+ip -net "$nsr1" link add link br0 name br0.20 type vlan id 20
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+bridge -n "$nsr1" vlan add vid 10 dev br0 self
+bridge -n "$nsr1" vlan add vid 20 dev br0 self
+
+ip -net "$ns1" addr flush dev eth0 scope global
+ip -net "$ns1" link add link eth0 name eth0.10 type vlan id 10
+ip -net "$ns1" link add link eth0.10 name eth0.10.20 type vlan id 20
+ip -net "$ns1" link add link eth0 name eth0.20 type vlan id 20
+ip -net "$ns2" route add default via dead:2::1
+
+for dev in br0.10 br0.10.20 br0.20; do
+	ip -net "$nsr1" link set up dev "$dev"
+	ip -net "$ns1" link set up dev "eth0${dev#br0}"
+done
+
+test_bridge_vlan_dev eth0.10 br0.10 "untagged bridge pvid"
+
+# ns1 gets the replies with VLAN 20 only. A frame like that from ns1 is not in
+# VLAN 10: no flow.
+test_bridge_vlan_dev eth0.10.20 br0.10.20 "vlan in untagged bridge pvid" slow
+
+# An untagged frame from veth0 is not in VLAN 20: no flow.
+bridge -n "$nsr1" vlan add vid 20 dev veth0 untagged
+test_bridge_vlan_dev eth0.20 br0.20 "untagged bridge vlan, other pvid" slow
+
+# The address on the bridge, which has the pvid of veth0.
+bridge -n "$nsr1" vlan add vid 10 dev br0 self pvid untagged
+test_bridge_vlan_dev eth0.10 br0 "bridge with the pvid of the port"
+
+# The bridge is in VLAN 20, an untagged frame from veth0 is not: no flow.
+bridge -n "$nsr1" vlan add vid 10 dev br0 self
+bridge -n "$nsr1" vlan add vid 20 dev br0 self pvid untagged
+test_bridge_vlan_dev eth0.20 br0 "bridge with another pvid than the port" slow
+
+# veth0.10 gets the frames of ns1 before the bridge does.
+ip -net "$nsr1" link add link veth0 name veth0.10 type vlan id 10
+ip -net "$nsr1" link set up dev veth0.10
+test_bridge_vlan_dev eth0.10 veth0.10 "vlan device on a bridge port"
+
+# restore test topology
+ip -net "$nsr1" link delete veth0.10
+ip -net "$nsr1" link delete br0
+ip -net "$ns1" link delete eth0.10
+ip -net "$ns1" link delete eth0.20
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+}
+
 test_ipip
 
 test_bridge
 
+test_bridge_vlan_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

