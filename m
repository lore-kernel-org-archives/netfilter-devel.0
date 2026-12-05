Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470326;
	b=Swj/+gtaiIfOFdUXSW5J9YEGRgImH1TRwHlAk298py7BhaHPk6xx6OGL/EZeE3bUx6yR
	 vjVnD5yDYlBfxvT7CjynTh1Hf1RASOpOehIpoFPcUCB/IZ6oGOEML4qLw7l1gqU3iN157
	 3f51K0XxAwBS7FGreMQkFMUhIaGE+Dz22OnA7st07m5c0OneZDafYBtm9ttcytkRwnjIT
	 ziDFAfhDoBrdyE5vQ77mrZKeZhkD8y6TGoqrs4KT0ktPiQ6bPO7biTu2MFmxb2eOQkX5K
	 Ara1f6d1YZiYPJfnJfejzFFBoKuz1FhZwQ+jU74RsSHVgty2N9ZbZChy1pvWx/56Atw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470326;
	h=Received:Received:X-Originating-IP:Date:X-CM-HeaderCharset:From:To:
	 Cc:Subject:X-Priority:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=BuNQt22To09t990f9fOBZif4OfLw2jS4OWiA+ZfKLaY=;
	b=Xv9dZAMDMsbdO4w1jSFYWHPqjejNZjaLYcWiZhCXoPH1ODm7gEdzqnd0kSFPPQAmV3AE
	 HjR1La6hboc7CVijPF/4jPk9gqtqkG5mwOHV2mu5XjRMKifAJpNLdt6CCiD797uxahR9U
	 nFbxSye2Ztj4kvwPFy603Be6uExb3rMzeGT3mV2DcZ5hkJRJxyxBmWA347AdX2OFJMamU
	 fetXZX1/njmF9iUqbSphRQ9BprKCWSpflcJWwkz5DHOjJM0b86OxtSX5FyZMuOt4UTvpJ
	 0jLVMijAcbDqas66eGrRlMLe5Fsxe0ntzMPupeA/CzOPJm4tWlEDDnLbwOjqiuK6ERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=mail.nwpu.edu.cn;
	spf=pass smtp.mailfrom=mail.nwpu.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9288B606A322;
	Sat,  5 Dec 2026 11:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=mail.nwpu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.nwpu.edu.cn
Received: from nwpu.edu.cn (unknown [10.68.187.103])
	by mtasvr (Coremail) with SMTP id _____wB3b2Il9hNrGtMLAA--.248S3;
	Sat, 05 Dec 2026 19:31:49 +0800 (CST)
Received: from dengzhouyan$mail.nwpu.edu.cn ( [10.68.187.103] ) by
 ajax-webmail-app (Coremail) ; Sat, 5 Dec 2026 19:31:48 +0800 (GMT+08:00)
Date: Sat, 5 Dec 2026 19:31:48 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: =?UTF-8?B?6YKT6Iif5b2m?= <dengzhouyan@mail.nwpu.edu.cn>
To: pablo@netfilter.org, fw@strlen.de, "Eric Dumazet" <edumazet@google.com>, 
	dsahern@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org
Subject: netfilter: nft_rt / xt_TCPMSS: forwarded MSS clamping bypasses
 ip_forward_use_pmtu=0
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.3-cmXT5 build
 20250122(df744233) Copyright (c) 2002-2026 www.mailtech.cn nwpu.edu.cn
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <1a7a9cfa.4388f.1a245f97ee9.Coremail.dengzhouyan@mail.nwpu.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:AQGowAAnjowk9hNr4gB7Ag--.3182W
X-CM-SenderInfo: pghqw65krx5t3q6ptxnooq41vxohv3gofq/1tbiAQMKAmsQ4+MBAQ
	AEs1
X-Coremail-Antispam: 1Uk129KBj93XoW7Kr45Ar1DtrWUKr1DGryxXrc_yoW8WFy7pF
	WkArn0yF9aqryqyw18Aa17Arn2kF48Jwn5Kr1Ik398ArW5Wa4UAF1aq3y09anYgrW8J3yx
	Zr1qyrnrWFZ8XagCm3ZEXasCq-sJn29KB7ZKAUJUUUUx529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ36c02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE-sDv73VFW2AGmfu7
	bjvjm3AaLaJ3UjIYCTnIWjp_UUUOk7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2IEx4
	CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUXVWUAwA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWln4kS14v26r126r1DM2AIxVAIcxkEcVAq07x20xvEncxIr2
	1l57IF6xkI12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv2
	0xvE14v26r126r1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7
	xvr2IYc2Ij64vIr41lFcxC0VAYjxAxZF0Ew4CEw7xC0wACY4xI67k04243AVC20s07MxkF
	7I0En4kS14v26r126r1DMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxAIcVC0I7IYx2IY67AKxV
	WUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UMVCEFcxC0VAYjxAxZFUvcSsGvfC2KfnxnUUI43ZEXa7IU8BMKtUUUUU==

SGksCgpMaW51eCByb3V0ZXJzIGRlZmF1bHQgdG8gbmV0LmlwdjQuaXBfZm9yd2FyZF91c2VfcG10
dT0wIHNvIGZvcmdlZCBJQ01QIFBNVFUgbWVzc2FnZXMgZG8gbm90IGFmZmVjdCBmb3J3YXJkZWQg
dHJhZmZpYy4gSG93ZXZlciwgZ2V0X3RjcG1zcygpIGluIG5ldC9uZXRmaWx0ZXIvbmZ0X3J0LmMg
YW5kIHh0X1RDUE1TUy5jIGNhbGwgZHN0X210dSgpIGRpcmVjdGx5IGluc3RlYWQgb2YgaXBfZHN0
X210dV9tYXliZV9mb3J3YXJkKGRzdCwgdHJ1ZSksIGV4cG9zaW5nIGZvcndhcmRlZCBUQ1AgZmxv
d3MgdG8gYW55IElDTVAtbGVhcm5lZCBmbmhlIFBNVFUuCgpPbmUgc3RhdGVsZXNzIElDTVBfRlJB
R19ORUVERUQgcGFja2V0IHNlbnQgdG8gYSByb3V0ZXIgKHF1b3RpbmcgYW4gSUNNUCBFY2hvIFJl
cGx5IHRvd2FyZCBkZXN0aW5hdGlvbiBEIHZpYSBpY21wX2VycigpLCB3aXRoIG5vIHNvY2tldCBt
YXRjaCBvciBJUCBzcG9vZmluZykgY2FjaGVzIHRoZSBmb3JnZWQgUE1UVSBmb3IgRCAoNjAwcyBk
ZWZhdWx0IG10dV9leHBpcmVzKS4gQmVjYXVzZSBnZXRfdGNwbXNzKCkgY2FsbHMgZHN0X210dSgp
IG9uIG91dGJvdW5kIFNZTnMgdG8gRCBhbmQgdmlhIHJldmVyc2UgbG9va3VwIHRvIEQgb24gaW5i
b3VuZCBTWU4vQUNLcywgdGhlIHJvdXRlciBzaWxlbnRseSBjbGFtcHMgYm90aCBkaXJlY3Rpb25z
IG9mIGFsbCBuZXcgZm9yd2FyZGVkIFRDUCBmbG93cyB0b3dhcmQgRC4KCldlIHZlcmlmaWVkIHRo
aXMgb24gYSBMaW51eCB2Ny4zLjYgTkFUIGdhdGV3YXkgKHVuY2hhbmdlZCBpbiB2Ny40LXJjNCkg
d2l0aCBkZWZhdWx0IHN5c2N0bHMgKGlwX2ZvcndhcmQ9MSwgaXBfZm9yd2FyZF91c2VfcG10dT0w
KSwgZGVmYXVsdCBJTlBVVCBBQ0NFUFQgcG9saWN5LCBhbmQgbmZ0YWJsZXMgV0FOIE1TUyBjbGFt
cGluZyAoInRjcCBmbGFncyBzeW4gdGNwIG9wdGlvbiBtYXhzZWcgc2l6ZSBzZXQgcnQgbXR1Iiwg
ZGVmYXVsdCBpbiBPcGVuV3J0IGZ3NCkuIE9uZSBzdGF0ZWxlc3MgSUNNUF9GUkFHX05FRURFRCB3
aXRoIE1UVSA4MDAgZHJvcHBlZCBmb3J3YXJkZWQgU1lOIE1TUyBmcm9tIDEzNzAgdG8gNzYwOyB3
aXRoIE1UVSA1MDAsIGJvdGggU1lOIGFuZCBTWU4vQUNLIE1TUyB3ZXJlIGNsYW1wZWQgdG8gNTEy
ICh+NTAwQiBwYXlsb2FkIHdpdGggdGltZXN0YW1wcyksIHdpdGggemVybyBJQ01QIGZyYW1lcyBz
ZW50IHRvIGNsaWVudHMgYW5kIG5vIHJvdXRlIGV4Y2VwdGlvbnMgY2FjaGVkIG9uIHRoZSBjbGll
bnRzLgoKRm9yIGZvcndhcmRlZCBwYWNrZXRzICh3aGlsZSBrZWVwaW5nIE5GX0lORVRfTE9DQUxf
T1VUIHVuY2hhbmdlZCksIGdldF90Y3Btc3MoKSBhbmQgeHRfVENQTVNTIHNob3VsZCB1c2UgaXBf
ZHN0X210dV9tYXliZV9mb3J3YXJkKGRzdCwgdHJ1ZSkgKGFuZCBpcDZfZHN0X210dV9tYXliZV9m
b3J3YXJkKGRzdCwgdHJ1ZSkgZm9yIElQdjYpLiBBIG1pbmltYWwgcmVwcm9kdWNlciBpcyBhdmFp
bGFibGUgcHJpdmF0ZWx5IG9uIHJlcXVlc3QsIGFuZCB3ZSBhcmUgaGFwcHkgdG8gc2VuZCBhIHBh
dGNoIGlmIHRoaXMgbG9va3MgcmlnaHQuCgpCZXN0IHJlZ2FyZHMsClpob3V5YW4gRGVuZw==

