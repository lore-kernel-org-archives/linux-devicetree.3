Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129182;
	b=WV05ZPQQw/G6yh1csyXhXqTgVOGKT3V9MBFTZSX/M9T4Pl8ANryZUBCF80RKTAHP0Tuc
	 Fx2chJePhH5hXkKdv5io/bpqfPcB4G4XJVjNQ2+j3A+tONcAp+HKIfBqVdGfunkevhuBk
	 tIYx6CHJ89U8hrXn1GTem7XHxvzAGOqLnax3v3swvYza/hJ9IdGqbvbKTPIy+7UM3Cooh
	 MY96aHobsfJ98FTGm/WqtEo6B+PHcOWU55zx3XO7tk0bqXLxl1ZrsdxArt0Fv2ORTLZPd
	 ZWFlGQ2MOr846HJPVtcHO3PpqKlRXxcbADn133j1KPlaKN27bEcZmjA3UENB2WKC4OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129182;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CO3xksDEgtwHyGMqL4cQmxTgaHPbGV6t9oMo2bWcKzY=;
	b=37JAKCyWEqorRh81wqSUYhVO3oqvuJiVqgcFqRG4F63dM6el6qx5m5YpsnZyBsCCFS6Z
	 jCIxbTtt3Ucx20veOFXA3Yj9rauJD+pfRUG7eXYthEv+kaCC+Wxe0YLSu9Vs+OA3XMogu
	 cD9dhJpTysnJNJh920KxcuhXNU+prUSaCi6z9s6wp8pTtr2uINMj2i0rioBCym5AukEIi
	 2olIZKnJc2R18Wi7YYPLZo2vqc5zlYppAaCMpgegR+x/Ak+1aNQsXB9nb/x62lQen/U7X
	 /rE2aYmNEhwmaU93zomrq7hg0Y07ZPekljKW+CL8ubZnJ1038BeiXl5WnxGPTQnYc2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZODGVwcz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5574606A339
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZODGVwcz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129182;
	b=iUH11WHoykl+M1A7YhnKiY/4c5twgtQPOssUYibMrLA91aERvvai5nsnf61Wwu8qJvfT
	 k5pDBSHwn9xTSnx86cZ0WG3t7wjivWrC+MJnrD8v4d6ccQ2Bcd5jKLBxFuBqP9aIZ2em4
	 90CxneNnSzlT+muiEFIupmj3iGVAeGJJnHui3Jk8TEybMq9f7DGbO8zG/TWzMVaU37ArD
	 poGpZQtBkg0UVSe/7Zr+TSSVr8coKhG4xK14zKWPsv0d/h2+GZPBOvrbnsfSvtlVwNmue
	 v1G1EfoFYOGwjS4FL2y1J0orNlEayAQ/23CAoJYRZoIDBmbnWqFdDj1G1pm2xxFf5Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CO3xksDEgtwHyGMqL4cQmxTgaHPbGV6t9oMo2bWcKzY=;
	b=uDbZTbkFXqdZNRNHGiIH3jJoBsdluh0Pq3v+m6VBCN/DzsMAO3t5g5Fqa4go8+HqWiaV
	 ZMZDu5wRqvFjE4veWQju6AN5t/Fr4V/wOandOsXzmsaLW7/YjknfRpEBe9BiqMKKAdLOg
	 pEQzutBILO66zLdN/5rBpVhW3L5+ryPmA8+r/Qi7MsKnSyXVImbew5K9QWlhqSJxiXBWE
	 SXaVFObSHhdAiZRTd3yFaahuAPyEKVHmZQTY/ZQgW3z3PyzbgOYqMhiqM4z3sRNRyzlDF
	 mFKZZc8SYNwPFB2Dl/kePM1eyMgyE5p5bz2yGJskRVBxWMk1h9KBJY/rn1mSkyASDqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E52941F000E4;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129182;
	bh=CO3xksDEgtwHyGMqL4cQmxTgaHPbGV6t9oMo2bWcKzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZODGVwcze+lQreYag2uMa/GSk9o2UO2hqUzgLPulSTmm4BRpJKwP/EK79/j+kuzur
	 447yp4HkgxBxNQqF5QT9XuwdaRy9RmgKuAbzYZQwv3hVz3WgBYnQCKLrCgQUlysUyN
	 Q+5W2j9U+bhyD6kGbldYQcYcRTck1kEK0eLit3ybUAzP9qWk5xS3X+DJITa1gIvQxD
	 QAM9gxHBIzNPrqvqMOFrEmoBjkTlesU457vb8J9C/Mw6yw2jCVlLogQ/AMUcvOKbOy
	 7SpcWUhHn6D3DIK6V0G2iuPPVFl0H3W7MIK1wJaWmkQ/IH4SHkiWi8PYLP5zdZHh6t
	 ilHwGLOD49kdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 768B057615;
	Thu, 24 Dec 2026 16:19:41 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:42 +0800
Subject: [PATCH v2 5/5] arm64: dts: rockchip: Enable the NPU on Cool Pi CM5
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
Message-Id: <20261225-b4-coolpi-genbook-dts-v2-5-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Andy Yan <andyshrk@163.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129179; l=1775;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=+KOr3xyCiYnk5BliDOTPJCAfyBSjjP6XWmF/yoBLgRw=;
 b=auqYFnrlvPzMFU/xqm6ILIazYSRvkUy4/AEuZx1wOq4CL5sMTMXeGAM2qGgF45kR+/DMt9+2S
 NK3O8dAMJGWB0CfSHKhH8PfEIbRbhRFur81nUlkpF7WRV176Pr9YbYF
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
CM5 GenBook and CM5 EVB.  Leave regulator-always-on unchanged on
vdd_npu_s0 for now since dropping it has not been verified with a full
rebuilt DTB yet.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 .../arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
index 1791de390..3c7aaddb7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5.dtsi
@@ -284,6 +284,10 @@ &pd_gpu {
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hym8563 {
 		hym8563_int: hym8563-int {
@@ -304,6 +308,36 @@ yt8531_rst: yt8531-rst {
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


