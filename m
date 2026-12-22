Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942839;
	b=k19r019QShjydOpLVLBKxe6Nx+CdyKCylp57Gd+fclnjPAh2w8+QtiJ217pymQeJGQRf
	 VPv2Xtuu7N+icRLqNxrtcjfMxcfnftEwYzx8YyhO5AICxi/P1a17XSxXuQUZ5tsr5sZnt
	 tW2WKJMGwTa8HcS46TPmjqxwOEiscvJJ3iCJrRvr6eL4PxE2quxGm5THr528BQyLWsAkI
	 098hHRXtS8UFQTfKCe0lSxr+H9zvOGm3E4YE1POJCAtODuaY4CL+t1inUMPtxDZHpxyYA
	 +nTYcV4crh9lUQFFnZIvZtJKndk3BnYJxg9kWUDyEaLwRh57MUIA5K/MLszkSzqLnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=MdA0ylIEGd6nFJUz+oMFzkkfj+g4U9yy3dvzJhZJC4ey19zQ+xqnYGzMLUF/RriT9rcM
	 e7buE/fcCu8kjL5gOc8P+vhuzYXTwvRDaOBPcW78GU78sIwE7IqQPRF4MeLWejB6yM+9r
	 hn43N/hk4Uk8AEp/W2vipWqoJDOayuhyhLro/kcuviGkD4j96qfRrcQib2J2cjdnmKkVk
	 BMlLeeF9iJ70sM4aeoVI8nBWiaJDU0SYsHvjRqkykOivsY/b/wcrC16HyZOB4Pf9/qdqD
	 SZsQNq0lkI3tfEIWHqkRmyhK+2LxXiUJcUUWLuMu27GqnDEHh82MAqJqFcw4Fmyp5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OnT6xXq4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9DC60A3808
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9DC60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OnT6xXq4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso4859015e9.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=OnT6xXq4RjO1Ln0oWXuCeU8+Di9DmDgSzSR2nor7mdiqJuF63XxrG+CEKI6O0OMCP7
         DShABYCg7W74jtbC3A+dnIP3YuJsvYxi/anzmbj3tMn1RgI+9kOusvum82RnwBb7dgYB
         TJo/TP3v/FXiTXS3OSui9OG+WUHFyABzpGorBxKYCTV7xivUtXdVh7TBIsZ5HHnCh5O4
         xWussvRASKnrHvlat6EeSP+7Flbr8Qiilli5SgiQC/85mVYirfBR2pHyWiAxf9Lyrj0J
         B6/77j0KYTK1XmJFMjhFam+B2SqeEdY5xJkM0PE0G9v2BlAZ8xEGjk1f2mrRmz1Ni4LN
         NAWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=IbUgA3a6yzwSBNMl9jPbyB8RYee/VOQ53EnhKvPLOfnh0ZTTNkIhG3TXS0+sQ/eVQ1
         fJA6F4i0it4mXfj2lrL85ZdDzokHkeD8kcpIJhd9mlqcAkPSVFuNdlDIgKBc7Ax8bsHe
         4C8/fcqtbQwMZaRq9W45Bx3eP4gt8Nb9NJ3F7MpVdfXj4Sc6XyZ44CPri1BsXANMVLNP
         V1F1jDLYmq1Zpd9pu5Ygo5Tv8zBuEJjEqnh9u5AvdEx1ZQF3zl6TQGi2fVP3TjCsMLSj
         zstiix3MzN8xx2ek6LnLIsY6oHDZXTlWs97WGPrWL41V3dXL1gmG0DQ8T71QpbuKr0Eo
         xQ7A==
X-Forwarded-Encrypted: i=1; AL+hErE/AzWgMnJOXJaGIf8okHTq+BG1z1OzmU0BAfIusgwJ1DPjLWHTXAFMNU/UyB7ke9sQjpNYoMR7WSJo@vger.kernel.org
X-Gm-Message-State: AB4q+uGcJJg0gtUd7cNOKhTWBCXZmyrwMw17fewkKKfVtCYiwlatuAHH
	e8ZhhQK8tLga+as/2025XJegiLvN+Fc9bONFFZeZEmkZgLHpWB4jJ3eTHIiN8QbK
X-Gm-Gg: AZFdTZdVNokeZZkjbpF5UQsyNXlf3zI8934ZrRLqhTWbKgABZkrJFOVp3rGjGZ14PDe
	mfQZv4Ae1AAgwGKfgBFQ9Mrl7U6qfKeT9cWlHLy0Bb5/MThna5YnQ8F57vfW/4o0Jct1cCA77aS
	nu0CG0YOhYTtldinhPMgKPyzFIsKFIUe5wmiLdpD/9ne0HZiOf3E7ymyJZEbQ5KCnySiex0mQjH
	5+1+mrYdamLx5rK7nEIweL0bkgxq/ZJLmdVXi1FOJiDjOwqs0Oi53lJEo5A1auzkfRuxWnIXZOI
	lT5dwQ80bHFawomiUxBQs6l3TvzBP5okOhFI9JlYT5PhzmECugc0LANx32yRDamVnp2037tiSZd
	p10W2gqvArY6qTcN7KZBadG0cqJzOCXqe5Bi23OJnVi4QD73b+28VxP6nv1uqSNHDni6xd6O7Xb
	OCY0w1phlIDZ8pXW8ITn6Ca6j1sM7Lol5D3xeYA+qa9WNTqgsk+3HkNcKmODRwSUYWywjlB7Fxf
	5NxRx9DZntXWJxhJR6SHwNEzL/LvT5KdOutHjWKYi1elBkgvo1MJMXqtHrP63e//ZeGJ5jYjXBL
	pw/s2X029arldm9aE1Fnu21wGF3/6eZCaSE/aPSLAQWQZ9QVxEVQP1gi0X2+zaqBJQgSFUL2cwr
	Bkez88qJHbNrONDhIpYj2
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr30428095e9.30.1797942837207;
        Tue, 22 Dec 2026 04:33:57 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Tue, 22 Dec 2026 13:33:52 +0100
Message-Id: <20261222123354.89289-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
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

Enable the NPU and its IOMMU on ROCK 3B and wire vdd_npu as the NPU
power domain's domain-supply, so genpd brings the rail up and down with
the domain (the domain is marked need_regulator). The PVTPLL compute
clock is brought up later by the device tree's assigned-clocks.

vdd_npu's minimum is raised from 500 mV to 825 mV, the NPU's operating
floor: the bootloader can leave the rail at the 500 mV default, and
PD_NPU must be able to power the domain up from that state.  No
regulator-boot-on is needed: the RK809 supports state readback, and the
domain powers the rail via domain-supply when it powers up.
regulator-enable-ramp-delay is an enable time in microseconds, unlike
regulator-ramp-delay which is a slew rate in uV/us, so set it to 500 us
(the RK809 enable ramp time) instead of copying the 6001 uV/us slew
rate, which would add ~6 ms of synchronous latency on every PD_NPU
power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..bb3ca4cb6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -384,9 +384,10 @@ regulator-state-mem {
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +621,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +726,15 @@ &pwm8 {
 	status = "okay";
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
 &saradc {
 	vref-supply = <&vcca_1v8>;
 	status = "okay";
-- 
2.39.5

