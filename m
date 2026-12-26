Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798260933;
	b=juEaZ8iPpsz1VAw2pHxaLtwPcAYn/EvZD1gc0t3Is6PE5z9DANHeT6k8Xq4U8VomfOSA
	 mdFNZrVnoF2x5NPOhb3ggNd00t+qWcOQjeJ8Drd2KddQ9+AZBfa/MmavxWVRubo11edhF
	 p9ILZXcy54/KASwr+tTVt0Zn6KBjcSRFE8zKF8q2zBEw3O4aT6nr+pTs1rybhaDzICT7f
	 adiiLyQm4Yj4yPBUYplJ/LtuwlJPz6i85ryS61cXfcAhYLJQdw2bx2y5H6s3Lw+bhQw4s
	 rBKXlVmTqyH4tMrnNImSpz4YB+lnxHmpbGqQnTi/AbSsGMIgPT+wd7v4tHmQ98CJ3sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Lyfcn4111sbxg7yed01H40cXBz4+mYfflTtqc0DW9c=;
	b=c+99hJN6nmPKrq06/vTSCCMiab5wDTqC0fnZGKfPYQ1KnAuzXBbKT8YRuhccJrM+KGup
	 zGlsO8aDXUnsAy1X3BxfMGfjyNdHCgnaTmPkGwrf3xorus3gyBlU9iRT77qpS2VV9mneF
	 6AzgaVCwF988Z0UlFrk29L/eV8klsWcDerJAiybC8X1+OZUkp0XQGtS1o2m2jwmwZKZJJ
	 YC4V6KzVCi+nMk+Xi6giyNHtyWiM1h/u3vQ+Q/h+3PB+VNr1qFl4+8ooNG8yubY78X+Oy
	 iWyab/YZc7M6gCPs86YZMYWi7eoGM2s82tf5PUPjHisxuV54BL41IS2syxj4UCsYyuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSL016qU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9430E606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSL016qU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260933;
	b=w1yuqWAOp/tLpZ0Zgpba7Pz2OkxEtetCCVMlJSrl6nB9q84OUJUmTvsYknu7cL2Kqx7/
	 ftWt0QXnuKDQFbLwn9c04GzekYgM3waz1PAPml2GZ1cOy9j2cBd7znKFszo9dYz84PHba
	 w/9qfX1zgHIAAG4kJN3loPvjxJt0ImdPuk7z6WIq1q7dLJohrHyNGysUeysojgiuhGVKq
	 zO0qiU0SGg+0KyFKLd/0QZkumyTQcjZlFK7Uhn14n+OhPLZLlWS8S2YXfzw62g6Hwnpms
	 i8GGFPumVAosdDOkPQ21lDXceYCpTRBULJNmhjoEgUFCyGsekh43DMzcicRPrHPmfJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Lyfcn4111sbxg7yed01H40cXBz4+mYfflTtqc0DW9c=;
	b=0R6BM0D6YTRRQzLHLibLSlARFF0fbk5oZ7ItsFqI5QrogCtTfkHg3RgjA2sQeaEGMjog
	 3ru+tLPHF+rZp0wAhATabwL72/g9edFU+ulK7OzNPRiAwq2RBC6L7+PviFDgKZLKG4A5u
	 Tnj4tdsF+j8Sepwo2rABdM80b9iv7s8aycM3FBuyUx6jVgubBIuwSvjGq72s57e8zgICX
	 jmRX/iH1y0OWTQwEtLeSGy2HdEjn7UKB6uO1vh3GyH/H8y0FbiwjR677tVTtai/fSEnUc
	 gU854Fo10sijOm5euZhY3svQkgdbKB4srbBLea4b3YkBGHDFkeg8yWzPiewtsKAKjSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE08B1F000DD;
	Sat, 26 Dec 2026 04:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260933;
	bh=8Lyfcn4111sbxg7yed01H40cXBz4+mYfflTtqc0DW9c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lSL016qUUpywdKqkzWVQholxxEj8sP5q0WdQjPhg5lY9EGQzQkxw0Yl8wLULxeJXM
	 CuaEHsfQXrvr5c3RAABQIHl1qJiofWutvGlYxvRxPKF8kBT8RluhIMEedlsvGNxYhh
	 CIedYyG+fxynWE1VhKPBUOjGw+Ca0VIuFCE9zezamzuItyN2uH0Wahku0b8eo1RnwO
	 diHVWRcOGicfaHsqcedRmWESWgf5SqVcw7Xe97htHdFjm5GQAdfHogCriBWM3/UoHm
	 r+mgBopftLfUoa/9AOQoki14E1IUiAtgXtVwBhEWanhyj1IUkF3gr4a+RLkZsLD8ua
	 3bEgNDoHhoevg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56EF157AC5;
	Sat, 26 Dec 2026 04:55:32 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:55:28 +0800
Subject: [PATCH v3 1/5] arm64: dts: rockchip: Mark RK806 as
 system-power-controller on Cool Pi CM5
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
Message-Id: <20261226-b4-coolpi-genbook-dts-v3-1-b3988bb49215@vip.qq.com>
References: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
In-Reply-To: <20261226-b4-coolpi-genbook-dts-v3-0-b3988bb49215@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260929; l=1155;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=CE0rWX1+2HW6wcurWLwW1/Fma0Qk9wZVFAV9HsCpa/4=;
 b=pFPu6KtITmGsgN7FgRSBWESdOKMO7CrZc6ojEKqzO5uNgmohBhLj0Es2ekyh/1UcppD5dONOi
 FPTlcslFqTRDvv9ODrzgs7+7V5A649w80j/gR/LGvopTnigXeTi7Gvi
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the missing system-power-controller property to the RK806 PMIC
node on the Cool Pi CM5 SoM.

Without this property, drivers/mfd/rk8xx-core.c does not register the
rk808_power_off handler (RK806_SYS_CFG3 DEV_OFF), causing software
poweroff on Cool Pi CM5 boards to fall back to PSCI and reboot instead
of powering off.

Fixes: 791c154c3982 ("arm64: dts: rockchip: Add support for rk3588 based board Cool Pi CM5 EVB")
Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 48aeb222c..1791de390 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -352,6 +352,7 @@ pmic@0 {
 		pinctrl-0 = <&pmic_pins>, <&rk806_dvs1_null>,
 			    <&rk806_dvs2_null>, <&rk806_dvs3_null>;
 		spi-max-frequency = <1000000>;
+		system-power-controller;
 		vcc1-supply = <&vcc5v0_sys>;
 		vcc2-supply = <&vcc5v0_sys>;
 		vcc3-supply = <&vcc5v0_sys>;

-- 
Git-157)


