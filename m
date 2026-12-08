Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756801;
	b=PHZQEnrVH5gXGtP/n2NYt9UmBV2A6IBn1dQgQtqF0WvrR6VSZC6wTEiyTuLZhib31khj
	 ns1OCHp0ggFj37RJ5Pwh0ywJoKMF6AXFyTQyj/+9ckLcopM2p0sWeBnHMaeEd7PAZywJ3
	 TsEGhB9VwFWRronRag/VvKfl12MnJtC+iOsiw7hec3ZddhiEJiG7HELg9Xdkfew4DBf8H
	 35UeUExr6yTcQ9SnM0dowyrEeR6zso433bwTPq7M3STPBFwYNH2IkZyTNioHKJKkP0J2k
	 oGV+teIVHqjZUWyuWf3MtNSin7131fPFJ5hoYwN5v5h6932fxv4F51fEFgFgp2kPANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756801;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=deggF6pm/HYArDc3Y9jex7ZG1vBfTs5v1G0ypdMsfkQ=;
	b=NFjvwOiv/uVtY0Oudq8zlqs6AmEQ0Y0rd6OrRhtNT8tF8YndvPa1V/KZ68QdfG2ETKP7
	 Yxrx2g91Ojs+XYFJpafDLV2ZQIFDXGqte+P+igVqzzSFZwZhIGTA0g/SVF6WEbsGfqMms
	 XRrcGl5IiGzTr4Tei/0pBdNSsiJMF+B1eHXTeGmWJiZzWX9vp3FRhdm5WMa8oQkKwZMDN
	 5Gwf4rDS2MiMO6fKxiUo+yPwAhnd0QghGwHBquHdhGNN8DzXTOG/DDu7HzyCJR3OqQs0/
	 FAU0LDYygvW6BrD7zaLI90dLZ0+SktFgVMANPrSQ9tfflt4qrfk/80lEmCYVwFN+TGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i;
	arc=none smtp.remote-ip=95.215.58.231
Received: from mta1.migadu.com (out-231.mta1.migadu.com [95.215.58.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C11606A68A
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C11606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kjd6gb4i
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756798; v=1; x=1797361598;
 b=Kjd6gb4iLusw59aHGmbN8S20qBkQ3QDZtbAJG/Y0q19+JqLHNHXrZsx35+z0DFa3HSgWy9wH
 JFuz+/I8RXO6No9CZbbJxwUPdpqkLyz2bIvEW934i6KCDgtvFajNMRW4G/5m56DQYHCXIU+uPGB
 NvZF2Fy8WQmG+/7+fx0gjm+I=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5b3e2e5d5134946;
	Tue, 08 Dec 2026 19:06:38 +0000
X-Mizu-Trace-ID: c5b3e2e5d5134946
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:37 +0800
Subject: [PATCH 3/4] riscv: dts: canaan: Supply the K230 IOMUX APB clock
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-3-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=749;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=YxXneqRiySvsV3nzO4ZeWiNuUNlt5Tvrc/yWU6JMBjc=;
 b=BT9xVLow4WxUnM6SbJ5Zhxjp8Aj/O6cz8TxQkR9E9WMWR7lTioOruxwSEVf6PCndHBK19uqw7
 FDKT3O1hU3jBM3SCdxhqM84l58JWNSF/c+lE7+/TSVHqpTDUiRU1u0y
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Connect the IOMUX to its APB gate so the pinctrl driver can keep
registers accessible after unused-clock cleanup.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a960b..1eb1e3936051 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -98,6 +98,7 @@ rst: reset-controller@91101000 {
 		pinctrl: pinctrl@91105000 {
 			compatible = "canaan,k230-pinctrl";
 			reg = <0x0 0x91105000 0x0 0x100>;
+			clocks = <&sysclk K230_SYSCTL_IOMUX_APB_GATE>;
 		};
 
 		sysclk: clock-controller@91102000 {

-- 
2.56.1

