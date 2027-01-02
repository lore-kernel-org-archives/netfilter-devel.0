Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855046;
	b=4Iyo6bWRGXW7ju1lDrhyB0SxFiCcMy+foUe6AwDAsfRstz5NWFMglZ1t2rCJ+EtxLVXO
	 +d9lp53QVO45fMGD6DLkohjShhkVpcI3c58ff7hZD4TotU5/qt+nrdMKmTBrvGehcK99t
	 P/+YaHTsC5cJYcq9ExQGEbsAUCoWN7R7KyI5a/WCLMpQg7SAGkX7lMmcbWG6ACA7L30e0
	 QgxfmmnBwqCIKCjMAxMRXKW/VYK3CUF5P8T4IVW6+iB7X/GJqbaAxUCBsAunJ37nYk9d5
	 Za5a6VIVdbL9Zd7sueGgJTSQCP1HkTElZCMizGjiTsjv0Y1tYSzDnqCqDZBKcWf6x1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855046;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=4M4kdXLfilbhU48UNnIrVHxqyfgXYUuEqm4cM2HHmB0=;
	b=Pb7/o8EwUgeo8m8lN5+F3uPhx5S4wu8GabP53mIyJc5Zc3Uo3Gg9Ii29X+H5msBNiFj1
	 0PnEF3i2FaDWunmmcyxvRRs1lt/yZiiTsH/CGQWVLuc2Fbk9UhwwPu1NNnzbuLUEaTd0P
	 Vc0ZC/iPl1/uclanmERTYT5h/+BXxhPwmBU/XDoLxi7w5+a1cbT75R69Ue89FR8fMAZO9
	 Y0dWWkFzGEb912/WubZ9CH8i8hfHgkHg1ldag+z0u0q827HLZtMa333IssdDbiH6IagRL
	 6RbY14JU2072CtYwC7tw2UfyyUtR7GhBlJTi5umcQOAfPYA6y7QJ1NBk+sGcuC95W/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="f/F5DYfK";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86581606A684;
	Sat,  2 Jan 2027 01:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86581606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f/F5DYfK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=4M
	4kdXLfilbhU48UNnIrVHxqyfgXYUuEqm4cM2HHmB0=; b=f/F5DYfKdD4BindAbZ
	Ep2qx8FCjAJrJC4K30XEQvHcBpQw9+j0Tjge+6EEu6SzVPW4YuA3nUommrNIxJEj
	RhmIPi78mNvsXgfBY+oD2aLNi12GkZidAs2j07Cxgbvig36Hpg04zQVXtt1vG/Ky
	TdFMxf869Lp/HFGRS5bvO5NDI=
Received: from kylin-pc.tail4fe88c.ts.net (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXcJ9SWThru_AEPQ--.36819S6;
	Sat, 02 Jan 2027 09:56:37 +0800 (CST)
From: luoqing <l1138897701@163.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 5/5] selftests: netfilter: add nft_socket and xt_socket tests
Date: Sat,  2 Jan 2027 09:56:34 +0800
Message-Id: <20270102015634.119841-5-l1138897701@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270102015634.119841-1-l1138897701@163.com>
References: <20270102015634.119841-1-l1138897701@163.com>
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
X-CM-TRANSID:QCgvCgBXcJ9SWThru_AEPQ--.36819S6
X-Coremail-Antispam: 1Uf129KBjvAXoW3Cw15KryDGw4DCr1xtryUGFg_yoW8JF47Co
	W7JrsxJ34rGr17C34rWF1xtr4fW3WDt3W3AF45WFZ0gF1IkrW0grykua1rJ34IyrW8t348
	ZryfC392gay0grn3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUc4lkUUUUU
X-CM-SenderInfo: jorrjmiyzxliqr6rljoofrz/xtbC3hVUmGs4WVVqfQAA3P

From: Qing Luo <luoqing@kylinos.cn>

Add socket_match.sh and its helper to cover nft_socket/xt_socket IPv4/IPv6
UDP and TCP transparent listener lookups and nft_socket LOCAL_OUT mark
matching. Update the netfilter selftest config fragment.
---
 .../testing/selftests/net/netfilter/Makefile  |   2 +
 tools/testing/selftests/net/netfilter/config  |   7 +
 .../selftests/net/netfilter/socket_match.c    | 176 ++++++++++++++++
 .../selftests/net/netfilter/socket_match.sh   | 189 ++++++++++++++++++
 4 files changed, 374 insertions(+)
 create mode 100644 tools/testing/selftests/net/netfilter/socket_match.c
 create mode 100755 tools/testing/selftests/net/netfilter/socket_match.sh

diff --git a/tools/testing/selftests/net/netfilter/Makefile b/tools/testing/selftests/net/netfilter/Makefile
index 1bc7f7a75f1e..feeeb103050c 100644
--- a/tools/testing/selftests/net/netfilter/Makefile
+++ b/tools/testing/selftests/net/netfilter/Makefile
@@ -42,6 +42,7 @@ TEST_PROGS := \
 	nft_tproxy_udp.sh \
 	nft_zones_many.sh \
 	rpath.sh \
+	socket_match.sh \
 	vxlan_mtu_frag.sh \
 	xt_string.sh \
 # end of TEST_PROGS
@@ -55,6 +56,7 @@ TEST_GEN_FILES = \
 	conntrack_reverse_clash \
 	nf_queue \
 	sctp_collision \
+	socket_match \
 	udpclash \
 # end of TEST_GEN_FILES
 
diff --git a/tools/testing/selftests/net/netfilter/config b/tools/testing/selftests/net/netfilter/config
index 629b2b29ed1a..99093a474670 100644
--- a/tools/testing/selftests/net/netfilter/config
+++ b/tools/testing/selftests/net/netfilter/config
@@ -23,11 +23,13 @@ CONFIG_INET_SCTP_DIAG=m
 CONFIG_IP6_NF_FILTER=m
 CONFIG_IP6_NF_IPTABLES=m
 CONFIG_IP6_NF_IPTABLES_LEGACY=m
+CONFIG_IP6_NF_MANGLE=m
 CONFIG_IP6_NF_MATCH_RPFILTER=m
 CONFIG_IP6_NF_RAW=m
 CONFIG_IP_NF_FILTER=m
 CONFIG_IP_NF_IPTABLES=m
 CONFIG_IP_NF_IPTABLES_LEGACY=m
+CONFIG_IP_NF_MANGLE=m
 CONFIG_IP_NF_MATCH_RPFILTER=m
 CONFIG_IP_NF_NAT=m
 CONFIG_IP_NF_RAW=m
@@ -49,11 +51,15 @@ CONFIG_NETFILTER_NETLINK_QUEUE=m
 CONFIG_NETFILTER_SYNPROXY=m
 CONFIG_NETFILTER_XTABLES=m
 CONFIG_NETFILTER_XTABLES_LEGACY=y
+CONFIG_NETFILTER_XT_MARK=m
 CONFIG_NETFILTER_XT_MATCH_CONNTRACK=m
+CONFIG_NETFILTER_XT_MATCH_SOCKET=m
 CONFIG_NETFILTER_XT_MATCH_STATE=m
 CONFIG_NETFILTER_XT_MATCH_STRING=m
 CONFIG_NETFILTER_XT_NAT=m
+CONFIG_NETFILTER_XT_TARGET_MARK=m
 CONFIG_NETFILTER_XT_TARGET_REDIRECT=m
+CONFIG_NETFILTER_XT_TARGET_TPROXY=m
 CONFIG_NET_IPIP=m
 CONFIG_NET_L3_MASTER_DEV=y
 CONFIG_NET_NS=y
@@ -98,6 +104,7 @@ CONFIG_NFT_NUMGEN=m
 CONFIG_NFT_QUEUE=m
 CONFIG_NFT_QUOTA=m
 CONFIG_NFT_REDIR=m
+CONFIG_NFT_SOCKET=m
 CONFIG_NFT_SYNPROXY=m
 CONFIG_NFT_TPROXY=m
 CONFIG_TUN=m
diff --git a/tools/testing/selftests/net/netfilter/socket_match.c b/tools/testing/selftests/net/netfilter/socket_match.c
new file mode 100644
index 000000000000..97932a6e78a5
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/socket_match.c
@@ -0,0 +1,176 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Small socket helper for nft_socket/xt_socket selftests.
+ *
+ * Supported modes:
+ *   udp-server <ip> <port> <transparent> <mark>
+ *   udp-client <bind-ip|-> <dst-ip> <port> <mark> <count>
+ *   tcp-server <ip> <port> <transparent> <mark>
+ *   tcp-client <bind-ip|-> <dst-ip> <port> <mark>
+ */
+#define _GNU_SOURCE
+#include <arpa/inet.h>
+#include <errno.h>
+#include <netinet/in.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/time.h>
+#include <unistd.h>
+
+static int is_v6(const char *s)
+{
+	return strchr(s, ':') != NULL;
+}
+
+static int fill_addr(const char *ip, int port, struct sockaddr_storage *ss,
+		     socklen_t *slen)
+{
+	memset(ss, 0, sizeof(*ss));
+	if (!is_v6(ip)) {
+		struct sockaddr_in *s = (struct sockaddr_in *)ss;
+
+		s->sin_family = AF_INET;
+		s->sin_port = htons(port);
+		if (inet_pton(AF_INET, ip, &s->sin_addr) != 1)
+			return -1;
+		*slen = sizeof(*s);
+	} else {
+		struct sockaddr_in6 *s = (struct sockaddr_in6 *)ss;
+
+		s->sin6_family = AF_INET6;
+		s->sin6_port = htons(port);
+		if (inet_pton(AF_INET6, ip, &s->sin6_addr) != 1)
+			return -1;
+		*slen = sizeof(*s);
+	}
+	return 0;
+}
+
+static int open_sock(const char *ip, int type, int transparent,
+		     unsigned int mark)
+{
+	int fd, one = 1;
+
+	fd = socket(is_v6(ip) ? AF_INET6 : AF_INET, type, 0);
+	if (fd < 0) {
+		perror("socket");
+		return -1;
+	}
+	if (mark &&
+	    setsockopt(fd, SOL_SOCKET, SO_MARK, &mark, sizeof(mark)) < 0)
+		perror("SO_MARK");
+	if (transparent) {
+		if (setsockopt(fd, SOL_IP, IP_TRANSPARENT, &one,
+			       sizeof(one)) < 0)
+			perror("IP_TRANSPARENT");
+		if (is_v6(ip))
+			setsockopt(fd, IPPROTO_IPV6, IPV6_TRANSPARENT, &one,
+				   sizeof(one));
+	}
+	setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one));
+	return fd;
+}
+
+static int bind_client(int fd, const char *ip)
+{
+	struct sockaddr_storage ss;
+	socklen_t slen;
+
+	if (!strcmp(ip, "-"))
+		return 0;
+	if (fill_addr(ip, 0, &ss, &slen))
+		return -1;
+	if (bind(fd, (struct sockaddr *)&ss, slen) < 0) {
+		perror("bind client");
+		return -1;
+	}
+	return 0;
+}
+
+int main(int argc, char **argv)
+{
+	struct sockaddr_storage ss;
+	socklen_t slen;
+
+	if (argc < 2)
+		return 2;
+
+	if (!strcmp(argv[1], "udp-server") && argc >= 6) {
+		int fd = open_sock(argv[2], SOCK_DGRAM, atoi(argv[4]),
+				   strtoul(argv[5], NULL, 0));
+		struct timeval tv = { .tv_sec = 5 };
+		char buf[256];
+
+		if (fd < 0 || fill_addr(argv[2], atoi(argv[3]), &ss, &slen))
+			return 1;
+		if (bind(fd, (struct sockaddr *)&ss, slen) < 0) {
+			perror("bind");
+			return 1;
+		}
+		setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
+		recvfrom(fd, buf, sizeof(buf), 0, NULL, NULL);
+		close(fd);
+		return 0;
+	}
+
+	if (!strcmp(argv[1], "udp-client") && argc >= 7) {
+		int fd = open_sock(argv[3], SOCK_DGRAM, 0,
+				   strtoul(argv[5], NULL, 0));
+		int count = atoi(argv[6]), i;
+
+		if (fd < 0 || fill_addr(argv[3], atoi(argv[4]), &ss, &slen) ||
+		    bind_client(fd, argv[2]))
+			return 1;
+		for (i = 0; i < count; i++) {
+			if (sendto(fd, "x", 1, 0,
+				   (struct sockaddr *)&ss, slen) < 0) {
+				perror("sendto");
+				return 1;
+			}
+		}
+		close(fd);
+		return 0;
+	}
+
+	if (!strcmp(argv[1], "tcp-server") && argc >= 6) {
+		int fd = open_sock(argv[2], SOCK_STREAM, atoi(argv[4]),
+				   strtoul(argv[5], NULL, 0));
+		int cfd;
+
+		if (fd < 0 || fill_addr(argv[2], atoi(argv[3]), &ss, &slen))
+			return 1;
+		if (bind(fd, (struct sockaddr *)&ss, slen) < 0) {
+			perror("bind");
+			return 1;
+		}
+		if (listen(fd, 16) < 0) {
+			perror("listen");
+			return 1;
+		}
+		cfd = accept(fd, NULL, NULL);
+		if (cfd >= 0)
+			close(cfd);
+		close(fd);
+		return 0;
+	}
+
+	if (!strcmp(argv[1], "tcp-client") && argc >= 6) {
+		int fd = open_sock(argv[3], SOCK_STREAM, 0,
+				   strtoul(argv[5], NULL, 0));
+
+		if (fd < 0 || fill_addr(argv[3], atoi(argv[4]), &ss, &slen) ||
+		    bind_client(fd, argv[2]))
+			return 1;
+		if (connect(fd, (struct sockaddr *)&ss, slen) < 0) {
+			perror("connect");
+			return 1;
+		}
+		close(fd);
+		return 0;
+	}
+
+	fprintf(stderr, "invalid arguments\n");
+	return 2;
+}
diff --git a/tools/testing/selftests/net/netfilter/socket_match.sh b/tools/testing/selftests/net/netfilter/socket_match.sh
new file mode 100755
index 000000000000..f329189be064
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/socket_match.sh
@@ -0,0 +1,189 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test nft_socket and xt_socket lookup paths.
+
+source lib.sh
+
+H=./socket_match
+ret=0
+srv_pid=
+
+cleanup()
+{
+	[ -n "$srv_pid" ] && wait "$srv_pid" 2>/dev/null
+	cleanup_all_ns
+}
+trap cleanup EXIT
+
+checktool "nft --version" "run test without nft tool"
+checktool "ss -h" "run test without ss"
+checktool "iptables --version" "run test without iptables"
+checktool "ip6tables --version" "run test without ip6tables"
+
+IPT=iptables
+IP6T=ip6tables
+if command -v iptables-legacy >/dev/null 2>&1; then
+	IPT=iptables-legacy
+	IP6T=ip6tables-legacy
+fi
+
+fail()
+{
+	echo "FAIL: $*"
+	ret=1
+}
+
+start_server()
+{
+	local ns="$1"; shift
+
+	ip netns exec "$ns" timeout 10 "$H" "$@" >/dev/null 2>&1 &
+	srv_pid=$!
+}
+
+wait_port()
+{
+	local ns="$1" port="$2" proto="$3" i
+
+	for i in $(seq 1 100); do
+		if ip netns exec "$ns" ss -ln"$proto" 2>/dev/null |
+		   grep -q ":$port "; then
+			return 0
+		fi
+		sleep 0.05
+	done
+	return 1
+}
+
+check_nft_counter()
+{
+	local ns="$1" table="$2" chain="$3"
+
+	sleep 0.2
+	if ip netns exec "$ns" nft list chain inet "$table" "$chain" 2>/dev/null |
+	   grep -Eq 'counter packets [1-9]'; then
+		echo "PASS: nft $table/$chain counter incremented"
+	else
+		echo "FAIL: nft $table/$chain counter did not increment"
+		ip netns exec "$ns" nft list chain inet "$table" "$chain" 2>&1 \
+			|| true
+		ret=1
+	fi
+}
+
+check_iptables_counter()
+{
+	local ns="$1" cmd="$2" table="$3" chain="$4"
+
+	sleep 0.2
+	if ip netns exec "$ns" "$cmd" -w 5 -t "$table" -L "$chain" -v -n \
+	   2>/dev/null | awk '/MARK/ && $1 + 0 > 0 { ok = 1 } END { exit !ok }'
+	then
+		echo "PASS: $cmd $table/$chain packet counter incremented"
+	else
+		echo "FAIL: $cmd $table/$chain packet counter did not increment"
+		ip netns exec "$ns" "$cmd" -w 5 -t "$table" -L "$chain" -v -n \
+			2>&1 || true
+		ret=1
+	fi
+}
+
+setup_ns ns_a ns_b || exit $?
+ip link add va netns "$ns_a" type veth peer name vb netns "$ns_b" || exit 1
+ip -n "$ns_a" link set va up
+ip -n "$ns_b" link set vb up
+ip -n "$ns_a" addr add 10.10.0.1/24 dev va
+ip -n "$ns_b" addr add 10.10.0.2/24 dev vb
+ip -n "$ns_a" addr add dead:10::1/64 dev va nodad
+ip -n "$ns_b" addr add dead:10::2/64 dev vb nodad
+
+# nft_socket UDP IPv4 transparent listener
+ip netns exec "$ns_b" nft -f /dev/stdin <<'EOF'
+table inet ns_t1 {
+	chain pre {
+		type filter hook prerouting priority filter; policy accept;
+		socket transparent 1 counter
+	}
+}
+EOF
+start_server "$ns_b" udp-server 10.10.0.2 18080 1 0
+wait_port "$ns_b" 18080 u || fail "udp v4 listener not ready"
+ip netns exec "$ns_a" "$H" udp-client - 10.10.0.2 18080 0 1 ||
+	fail "udp v4 client"
+wait "$srv_pid" 2>/dev/null || true
+srv_pid=
+check_nft_counter "$ns_b" ns_t1 pre
+
+# nft_socket UDP IPv6 transparent listener
+ip netns exec "$ns_b" nft -f /dev/stdin <<'EOF'
+table inet ns_t2 {
+	chain pre {
+		type filter hook prerouting priority filter; policy accept;
+		socket transparent 1 counter
+	}
+}
+EOF
+start_server "$ns_b" udp-server dead:10::2 18081 1 0
+wait_port "$ns_b" 18081 u || fail "udp v6 listener not ready"
+ip netns exec "$ns_a" "$H" udp-client - dead:10::2 18081 0 1 ||
+	fail "udp v6 client"
+wait "$srv_pid" 2>/dev/null || true
+srv_pid=
+check_nft_counter "$ns_b" ns_t2 pre
+
+# nft_socket mark on LOCAL_OUT (uses nft_sk(pkt))
+ip netns exec "$ns_a" nft -f /dev/stdin <<'EOF'
+table inet ns_t3 {
+	chain outchain {
+		type filter hook output priority filter; policy accept;
+		socket mark 0x1234 counter
+	}
+}
+EOF
+ip netns exec "$ns_a" "$H" udp-client - 10.10.0.2 18082 0x1234 1 ||
+	fail "mark client"
+check_nft_counter "$ns_a" ns_t3 outchain
+
+# xt_socket UDP IPv4 transparent listener
+ip netns exec "$ns_b" "$IPT" -w 5 -t mangle -A PREROUTING -p udp \
+	--dport 18083 -m socket --transparent -j MARK --set-mark 0x77 ||
+	fail "iptables rule"
+start_server "$ns_b" udp-server 10.10.0.2 18083 1 0
+wait_port "$ns_b" 18083 u || fail "xt udp v4 listener not ready"
+ip netns exec "$ns_a" "$H" udp-client - 10.10.0.2 18083 0 1 ||
+	fail "xt udp v4 client"
+wait "$srv_pid" 2>/dev/null || true
+srv_pid=
+check_iptables_counter "$ns_b" "$IPT" mangle PREROUTING
+
+# xt_socket UDP IPv6 transparent listener
+ip netns exec "$ns_b" "$IP6T" -w 5 -t mangle -A PREROUTING -p udp \
+	--dport 18084 -m socket --transparent -j MARK --set-mark 0x78 ||
+	fail "ip6tables rule"
+start_server "$ns_b" udp-server dead:10::2 18084 1 0
+wait_port "$ns_b" 18084 u || fail "xt udp v6 listener not ready"
+ip netns exec "$ns_a" "$H" udp-client - dead:10::2 18084 0 1 ||
+	fail "xt udp v6 client"
+wait "$srv_pid" 2>/dev/null || true
+srv_pid=
+check_iptables_counter "$ns_b" "$IP6T" mangle PREROUTING
+
+# nft_socket TCP IPv4 transparent listener
+ip netns exec "$ns_b" nft -f /dev/stdin <<'EOF'
+table inet ns_t6 {
+	chain pre {
+		type filter hook prerouting priority filter; policy accept;
+		socket transparent 1 counter
+	}
+}
+EOF
+start_server "$ns_b" tcp-server 10.10.0.2 18085 1 0
+wait_port "$ns_b" 18085 t || fail "tcp v4 listener not ready"
+ip netns exec "$ns_a" "$H" tcp-client - 10.10.0.2 18085 0 ||
+	fail "tcp v4 client"
+wait "$srv_pid" 2>/dev/null || true
+srv_pid=
+check_nft_counter "$ns_b" ns_t6 pre
+
+exit "$ret"
-- 
2.25.1

