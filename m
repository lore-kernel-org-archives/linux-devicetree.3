Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798260934;
	b=yWaf4GgQcgI8AY4vCXYferJFrvZWlCY6kSCuS0aQZgLYzDYrACebsSsCsHtDvGf8K5Yh
	 l9HSMqdIGCB3vdJ4cj9v15m8GwBcZAoQ0S7itEJNKXjLd6z9pLQFPKc7Gzu/wrPG0pnbw
	 nMLQHkENZPEkXkJZh3ZEMQmd2PKWXgkGA3aBm2l8JjGVSCLBIZRUoKfpV7jw29HIhKgfQ
	 kTAiqQLNXYJDJh29wNqVfrhd3twN8H7a81cZVDzvchdiK7XlquyWdRJ6jD6oMneskhx7j
	 eb/zbwfvfJDs+LDWbT/hUz9WEY1hQHDHQGlslc0ELVkAXEyradeaYw2aodqsfcCBCnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260934;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjkrvCodvBd0HmR1K0PBfuLYXAd8z/d1HNGIvYCoT8w=;
	b=Gol/LgtdA0FSuSt2+hhSAEVawXj2btIWXL/Ysj8EYGQATcWoM+11v+IfOx5F25gRPueF
	 BHHKxDWoOs6ZFNTsiN1AsWj1ilzrKyYQU/f2HOPn3H0ab8ZOr6JoZvXJFRZ1LUhsbItaU
	 yXZ1y9rqsiezrD2m3BLcWtDXrpymR4EZCnhiDPxxXj1hKSzqZQc08fekDcyHa21HXKe5+
	 isYkYvkXXCAlBuujjC4Q830iQ1a+1N5X00ZtNsY8JpQLMUWWFklJ9iXH+pZXf1bYON6fs
	 dppr6RW3e3FFrP0Uug4LUVjYHb7FeY1I1x7iwz8nZdWb8TlmrsoN/lx97BrIyhpa+7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdHcApvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1CA606A336
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdHcApvK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260934;
	b=G5/dPmNpHG4iW4swRK2VP1l2CiB2D7CX1ReUWAO8bC6n7lCj7aB0/gu0y544B3C0Ccu7
	 oE5wcSzPRZ0m2t5JVkxjl2/22z5XyhbtYDUPmLRhFQQ0QyW7T2+x2jblQq7Dv/yZq7TFv
	 PSuJ4a7kS/7SFuEnXzqJ0NlXjXuAWegQw/yUVa1uOI4ua7eTrIpePplLLYvtVfgCL+Ooy
	 grIxl12OBlwg7gmwYeAcd36KKthJSYHP9QJDjFcIkEb2Zg5+eWyW36m0165F1ttFzhfQE
	 kISqfedeQF1C0ZOvln06ByHy+be/2DSVJr2eiiwsnhhC2hY34V5u5IzQMLgjfwRn2lA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260934;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjkrvCodvBd0HmR1K0PBfuLYXAd8z/d1HNGIvYCoT8w=;
	b=nUeWx0DLQw/TjlR0Z2cMmt6nHQ4ZbXMg86bBLicrxKBF9JIfj/wu+bHW8mRI0E01s9l4
	 WPO5aKF+UTWiBhQIWRqV/3mKQcwvIDLRAJcDqZ6oVRWPTMp1coyzFDYxrqXPvOpuXFnfp
	 qCgD/TmfFeQKtOzv07nIl2IP50gZFr8w9xMbYJDO80fMBKDzVQD7Jcu6m3NJv6f9dWTf9
	 Ar5ASuPuYrmUci95UnG3DW+47+NgGXTBor5UV08VumZWNt10Db7OVs3cU25mdLI3iJXU2
	 /Y2794obW1k8ma/kH0lQO2zXDPZ6K215azvhRq5XPX8NN80Ql8NoxuYAYAyaU6xirtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB80E1F000DB;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260934;
	bh=AjkrvCodvBd0HmR1K0PBfuLYXAd8z/d1HNGIvYCoT8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YdHcApvKugkU42QddJRlAuV205xunFDJlhJSbQ6eW0ZM6W/xszaY7/xJgbK5esmcS
	 wLvlUsBV0FGI0fuT/WfwEYm8Qhmy+B109zzt8oXk8DRehYa2P/IB0wqyWstBUQdh+C
	 O4ydaJWzbmXK/X/m/SUHP5ONz4yjBZbCQpDYS5SQLQjCmP1XwkS91HFocyM//HJLg2
	 JsGGiMD9UxTWfAXbkFWBfJCXagLmEX4MzpymfpCDX6dY2cOYotbaETqDVducsb1LfB
	 sMiy82f+TgYTZZXeOPBL72Bod00tG33ZVLxk19jYq8+IxIoYcsexYxc6CaZS11tVw0
	 jCT5AXMchAupw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63AE257B46;
	Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:32 +0800
Subject: [PATCH v3 5/5] arm64: dts: rockchip: Enable the NPU on Cool Pi CM5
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
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-5-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=2041;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=z+afVgzzcHkIjPY185OJYQujmWp7riIufzgmTELpSkg=;
 b=rmhvlR4yBdkKHXSrbRTNwMt1Jutks74YtN7eITh8fDf1ZZh/RugbsoHRSsdntvhg0kRBMqlu6
 uiCHXv2O8X/D+btUaumMqZQhVPWRdDSk5ZPOFiEQOn5p11MJq3JE2z8
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Enable the three RK3588 RKNN NPU cores and their corresponding IOMMUs
on the Cool Pi CM5 SoM, and wire the existing vdd_npu_s0 regulator
(RK8602 at i2c2 0x42) as domain-supply on pd_npu and as both npu-supply
and sram-supply on rknn_core_0/1/2.

The vendor devicetree shows that the single RK8602 buck regulator on
i2c2 feeds both NPU logic and NPU SRAM on the CM5 SoM shared by Cool Pi
CM5 GenBook and CM5 EVB.  Drop regulator-always-on from vdd_npu_s0 to
match vdd_gpu_s0 so pd_npu can power-gate the NPU rail when idle.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 35 +++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 1791de390..fc9316cea 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -189,7 +189,6 @@ vdd_npu_s0: regulator@42 {
 		reg = <0x42>;
 		fcs,suspend-voltage-selector = <1>;
 		regulator-name = "vdd_npu_s0";
-		regulator-always-on;
 		regulator-boot-on;
 		regulator-min-microvolt = <550000>;
 		regulator-max-microvolt = <950000>;
@@ -284,6 +283,10 @@ &pd_gpu {
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hym8563 {
 		hym8563_int: hym8563-int {
@@ -304,6 +307,36 @@ yt8531_rst: yt8531-rst {
 	};
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_1 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_core_2 {
+	npu-supply = <&vdd_npu_s0>;
+	sram-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
+&rknn_mmu_1 {
+	status = "okay";
+};
+
+&rknn_mmu_2 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcc_1v8_s0>;
 	status = "okay";

-- 
Git-157)


