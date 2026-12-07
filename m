Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614957;
	b=493oHFVPBvxhJNYo7l9nhMJYtw7thouVluQrR0PqLH44SJv6O4Nzbrn+tXthxF6PdTBF
	 crSed6VeiHbxtE/XWBvv5EI3L4B4MxWwVTJKKnST3KOx39GZEGxfLhloL90ma5ISIWfvW
	 Y+ZTSftQqrdwRwy1dG38aQpaesQZCbwouPshGVyVeBLpYow90G5AGQ4m8nHYa50Rx2ltg
	 2XKgvYzqUbJ36kYghzw1xvY2tutxFGhONQkVOi9Jg/gpvrvP9lBPuWH9D12QnORGvLALJ
	 WocNXmp1aW0RnNCtcQY76F99g0LiFyLG1aZMrVg6M855qc/boWBV2X9VaR9v2Y3H9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614957;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=P4x1D06fuwIyHv+ahZNR+KLCIgkjBPqDS4DBCvB4iLU=;
	b=Fty4ugEeekRg/jO2vtwl0ZChUnk0FX77kFPLDIxcdbGd9vY312Vwcj8nvP4b3IgsNTBk
	 smOI4IBwmp3g/Q/QnASt47OEszuKfzIS9R9Wx5JIaBHRhhcpB47p902mAFqOMWYAk968Z
	 CqE3QjMWnSQfZx0rWrbeR6wYamAVLtJDNJdcLIEqzmPeu9RGoEILauMtovNoRj6egND/X
	 iW+lyHJI0NUkpCnPSBift3dHTTbtg/hlTciCjWuv+BeFxfQCossYIf5J2YGBZYtxEbzOg
	 KJGRFPeWS93fzic8gc35OZgGc8E/l3+hTjo3cWo88SmUZFl1r04dxCGu+zk34DxvS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CVo5n64v;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B477606A31D;
	Mon,  7 Dec 2026 03:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CVo5n64v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796614956; x=1828150956;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=s7MjnS0mdVJZXsYEmEocuWD/cTF5ZKYbVKN+HTgDXGU=;
  b=CVo5n64vBBJkYE2xXYMuBidNYB9yXlBX22ekG6x2bUJjvEQHPeLZDZa/
   0zOxCKGtQA/CWZE9ZESGzaeMKhSA3dQWtSC42nX1t+cb10bRzk8Cj88Ii
   Fcfw2Af+CHeL2BAFPtqdnZpy+S+vDJcgPQIIeY8IgS7a7JD9gWof0wR9E
   dz09bvCsC9UN1t3fXK/D0W6fPtMpGiEK65dbsgVWvQOB8XNT3lm29WotM
   2GECq6oNV4dQM9IPmUXl8ipqp0dzQ/VxKgJFxbkuu5CagrGGWByuLqqbG
   edqcoTUV+bVgMPCfUTJ7FmTGa8bggRx3VqmOMpojq2KJnVl6bkkOVv+e4
   w==;
X-CSE-ConnectionGUID: Xw3KsRbIRUabGkicAXq5xA==
X-CSE-MsgGUID: lCMd2tIrRj2yLRYcOGnI+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="265470"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="265470"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 19:42:36 -0800
X-CSE-ConnectionGUID: JLGZLKPKQ+WM/ubab35ZwA==
X-CSE-MsgGUID: 7YYEahZFSvKg2uU1XR0b3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14886289"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 19:42:30 -0800
Date: Mon, 7 Dec 2026 11:42:27 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Henry Martin <bsdhenrymartin@gmail.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	Peter Oskolkov <posk@google.com>,
	Henry Martin <bsdhenrymartin@gmail.com>, stable@vger.kernel.org,
	yi1.lai@intel.com
Subject: Re: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment
 reassembly
Message-ID: <202612070942.3b3ac372-lkp@intel.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128144437.819730-1-bsdhenrymartin@gmail.com>


Hello,

kernel test robot noticed "kselftests-bpf.drivers/net.ping.py.ping.test_xdp_generic_cpumap_mb.fail" on:

commit: 888d6146993ddc2a4e9467907e55206e304168f4 ("[PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment reassembly")
url: https://github.com/intel-lab-lkp/linux/commits/Henry-Martin/netfilter-ipv6-fix-out-of-bounds-write-in-fragment-reassembly/20261128-224437
base: https://git.kernel.org/cgit/linux/kernel/git/davem/net.git 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
patch link: https://lore.kernel.org/all/20261128144437.819730-1-bsdhenrymartin@gmail.com/
patch subject: [PATCH net] netfilter: ipv6: fix out-of-bounds write in fragment reassembly

in testcase: kselftests-bpf
with following parameters:

	group: drivers/net


config: x86_64-rhel-9.4-bpf
compiler: gcc-14
test machine: 8 threads 1 sockets Intel(R) Core(TM) i7-7700 CPU @ 3.60GHz (Kaby Lake) with 32G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612070942.3b3ac372-lkp@intel.com


# selftests: drivers/net: ping.py
# # Interface: eth1, driver: netdevsim
# TAP version 13
# 1..8
# ok 1 ping.test_default_v4
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 172, in test_default_v6
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 2 ping.test_default_v6
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 183, in test_xdp_generic_sb
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 3 ping.test_xdp_generic_sb
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 195, in test_xdp_generic_mb
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 4 ping.test_xdp_generic_mb
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 208, in test_xdp_generic_cpumap_mb
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 5 ping.test_xdp_generic_cpumap_mb
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 220, in test_xdp_native_sb
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 6 ping.test_xdp_native_sb
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 232, in test_xdp_native_mb
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 7 ping.test_xdp_native_mb
# # Exception| Traceback (most recent call last):
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/ksft.py", line 420, in ksft_run
# # Exception|     func(*args)
# # Exception|     ~~~~^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 242, in test_xdp_offload
# # Exception|     _test_v6(cfg)
# # Exception|     ~~~~~~~~^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/drivers/net/./ping.py", line 29, in _test_v6
# # Exception|     cmd("ping -s 65000 -c 1 -W0.5 " + cfg.remote_addr_v["6"])
# # Exception|     ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 101, in __init__
# # Exception|     self.process(terminate=False, fail=fail, expect_fail=expect_fail,
# # Exception|     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
# # Exception|                  timeout=timeout)
# # Exception|                  ^^^^^^^^^^^^^^^^
# # Exception|   File "/usr/src/perf_selftests-x86_64-rhel-9.4-bpf-888d6146993ddc2a4e9467907e55206e304168f4/tools/testing/selftests/net/lib/py/utils.py", line 134, in process
# # Exception|     raise CmdExitFailure("Command failed", self)
# # Exception| net.lib.py.utils.CmdExitFailure: Command failed
# # Exception| CMD: ping -s 65000 -c 1 -W0.5 2001:db8::2
# # Exception|   EXIT: 1
# # Exception|   STDOUT: PING 2001:db8::2 (2001:db8::2) 65000 data bytes
# # Exception|           
# # Exception|           --- 2001:db8::2 ping statistics ---
# # Exception|           1 packets transmitted, 0 received, 100% packet loss, time 0ms
# # Exception| 
# not ok 8 ping.test_xdp_offload
# # Totals: pass:1 fail:7 xfail:0 xpass:0 skip:0 error:0
not ok 9 selftests: drivers/net: ping.py # exit=1


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261207/202612070942.3b3ac372-lkp@intel.com


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

