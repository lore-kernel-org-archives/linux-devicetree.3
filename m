Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904255;
	b=eyGycXbkOw77hNfXwQTqcKqPTTXqVZfptylyH+NnduMIQDQQQurEHF5MCKGMBJ0Cti8j
	 bHpY80t2CxbSXk42gx5GDxUt5Vgg4XbJe8dH/85Vjx8PZkuVgHo5IISi3T+QTwnt+MFAf
	 hAIQrIDCHSEY7EQR5cUYWGjTjOGYJObAotR+SN9Uq2n7sbiaUcLlN3UFq4nzekJ3cGJE5
	 AU40XKet9pLUftajpr7tNcnHdwcq/8+2fZIuR3rBjAf1iGP9jZeWRsVjApEOddY5/F8M1
	 alwhswGmMD3bdOoYpz8F7vSFYV0tm6zF4hpMUEz9OASNI1faO5RHVFan34oWgXPnCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904255;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CYlseyBwc3Pc58lG39SOeZH9nuYAnxN1x7qIa4uUXSU=;
	b=Rbf470ZPCmcZwQCppPEN9WnHRRO73MhNkxXWSgSli0C5kSf712obua4YXQxcq4618vjW
	 uiPYE4suYXJoIXtJRHx7MgORCQQtXDbFuWhV/ba7D/R0x/MIk2x0VHTqIeXQjvSu7t4yV
	 ubbo32SpyLhTd52mXugwO4m6NRfX+RmnMpqh6SSeL0vrR6s5nZ5xXVMU0NJK1kzaszBqN
	 cRQ3sypEYTjN1fXCALv3YQXR9lYSvV6ZTQ1qKaQVzKA6h2wEULrtbBoJpz/rmsLeLP82h
	 eLRwh5iBnDdYuCFeA3H7/+OMnY7yOe4WcnkBmMnD93bxn5NRr5uTcKfhUaY8tCpL8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=yG2zQwCC;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b="As/V6NS6";
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C25606A327
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=yG2zQwCC;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=As/V6NS6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-e1b5cab7be; t=1795904248;
 bh=CYlseyBwc3Pc58lG39SOeZH9nuYAnxN1x7qIa4uUXSU=;
 b=yG2zQwCCDqvq+vCrRoasMMRnb8SzoyxTn3Rj5sL9+g0G63orr9gQaA16MhJW+jr8fRWJdh2Ma
 6DA9RV0rXaVYIe4Pn+Z8OHMlEQurZjEl7HBDkgi4T7Mv9rQHxEYehugn7QVisyFqGheFZezEiOn
 O5QcpKPxqaOCyNbMXw5kywYPuWrn2W/H81Ezl/hI2kaCqpn//L6tF2Tkv2bZH4GJxnHg3N7nuPj
 DUl2GDhAjjNjdxzXUi07LXDyMxYOSLapg7dDN+6EHXoDMdNCY1HpNpgRfDepJd5aKCN59Dkfk6Y
 YtUaSPJGwysajFaRDmsMh2zoNJakwSxWpc+iacb7RA0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1795904248;
 bh=CYlseyBwc3Pc58lG39SOeZH9nuYAnxN1x7qIa4uUXSU=;
 b=As/V6NS6U2DJS0H3AZchEFmAiBaSGsDJewcOzOVE9FRduQ+EglCX9cYMVxgpWQEL2WD75LXym
 +3jdIXi9SYlTSILR3x0iLYBPmH/iH9iYSLKu+NYCME8pZc9CKisBpD2omjFo6TgjjDSvC6gdSZC
 TTLN2IlUWE+8nQZgfjlgm34=
CFBL-Feedback-ID: 6b0b52f3265b4cf8ece3f84e:54c662e6e1eb3ae6da9780bd26a85bc5
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52f3265b4cf8ece3f84e
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 3/3] ARM: dts: rockchip: Enable OTP controller for RK3506
Date: Sat, 28 Nov 2026 22:17:12 +0000
Message-ID: <20261128221713.47445-4-jonas@kwiboo.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128221713.47445-1-jonas@kwiboo.se>
References: <20261128221713.47445-1-jonas@kwiboo.se>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Enable the One Time Programmable Controller (OTPC) in RK3506 and add
an initial nvmem fixed layout.

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
---
 arch/arm/boot/dts/rockchip/rk3506.dtsi | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm/boot/dts/rockchip/rk3506.dtsi b/arch/arm/boot/dts/rockchip/rk3506.dtsi
index 6e4d735bd32f..9972a58b5fd3 100644
--- a/arch/arm/boot/dts/rockchip/rk3506.dtsi
+++ b/arch/arm/boot/dts/rockchip/rk3506.dtsi
@@ -500,6 +500,49 @@ saradc: adc@ff4e8000 {
 			status = "disabled";
 		};
 
+		otp: efuse@ff4f0000 {
+			compatible = "rockchip,rk3506-otp";
+			reg = <0xff4f0000 0x4000>;
+			clocks = <&cru CLK_USER_OTPC_NS>, <&cru PCLK_OTPC_NS>,
+				 <&cru CLK_SBPI_OTPC_NS>;
+			clock-names = "otp", "apb_pclk", "sbpi";
+			resets = <&cru SRST_USER_OTPC_NS>, <&cru SRST_P_OTPC_NS>,
+				 <&cru SRST_SBPI_OTPC_NS>;
+			reset-names = "otp", "apb", "sbpi";
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				cpu_code: cpu-code@2 {
+					reg = <0x02 0x2>;
+				};
+
+				otp_cpu_version: cpu-version@5 {
+					reg = <0x05 0x1>;
+					bits = <3 3>;
+				};
+
+				otp_id: id@a {
+					reg = <0x0a 0x10>;
+				};
+
+				cpu_leakage: cpu-leakage@1e {
+					reg = <0x1e 0x1>;
+				};
+
+				logic_leakage: logic-leakage@1f {
+					reg = <0x1f 0x1>;
+				};
+
+				tsadc_trim: tsadc-trim@20 {
+					reg = <0x20 0x2>;
+					bits = <0 10>;
+				};
+			};
+		};
+
 		gic: interrupt-controller@ff581000 {
 			compatible = "arm,gic-400";
 			reg = <0xff581000 0x1000>,
-- 
2.56.1

