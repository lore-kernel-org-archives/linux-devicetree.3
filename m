Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844554;
	b=XTgLkVvqSB/fIwJX9eR6ZvkT2vgkomCNM8jliwTthsYqJ6gdQR+TJ5IMThbgrLZZ4lXu
	 Dw4P848GZb5OKbmVSiMVaHBG3gI6pi69pbo/S75/SHTzEwVRZAhm5+BonfFpSw6kSOxnY
	 +mzEnA4dFlHU6DTsOCb4wECd+RIaYDKiBfi0VA7Z50Bnc4pyEK7c7DI9HS6GAlITPECJa
	 Bo5XX45Vo+8JcrYNnPGo4C7Mf47gvMVzoFlDB8nV6xtvHQ1Va//QFCskpdDckpqf7bS/y
	 aE1vrKEJbLxUF3O+yjDIeLvy7ovCj3rBKkp6Dn3N8gw1ZHndzrfcqG5rHE2Y3BIBiDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
	b=uXYcclCRM4lhGiaAMfV+EgnG3rWdXJtXI0MFBCG8lVnGPlsE0zqE8NG/ZjDF2+FH+3zx
	 LxfqQNlCk7jHULU+q9GX+31bicwQiBhKcEqiyLNbiQ+tKbt493+HIeHKQCFgSGzkiELZR
	 dpr8cqYIorIpApIpOFS5O0Zcyhs1vu6e7eksiK9YHkWXup+yn8ll9c+KRVtVHvw9j3Vrt
	 WcLvpfw04tK1YoKIFEz1JnfRyKAAb2qsFHzpCbDjzQhQ6i7deAdJY03QHtjfqBRL1xZc7
	 sInjPT/UBY/fAcRjEoWfV6HHc0Sg3d8PRx2pd7o3wmrPGLDd6xrHFP3NhGRHFy6NeDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IArTLG2X;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D5E60A3827
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D5E60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IArTLG2X
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so729440f8f.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844553; x=1798449353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=IArTLG2XGmHRvXOGEHbjZxPvU2+k4TH/hf993dI6PDIrcXvy4IJFWCTGn3tHZJ04iK
         +wWKnIlL2IIky5JEgaHhOWMUIjiZwmP0US+EMp4Hp+MxaFDe1CxWvMMq1j/QX0W/PlZj
         Q2V4lrffApSdhkphpZ5htOK58NDWnJ99pzp9A4VAmIFoJFvOu2PtrcxCs9Jj4xm0if+5
         y9iDO/Ffu++xa/Etye8UTB85Z3ySruNdNuH0o9CByOf52WEYS5qFQy5vocsHHEuJ6AhF
         QyC+eWYklUYd3wQ7j+9AQ8Tu2n9i11WQttOJVNsINE0DmhbtqULv9AxMdK76EL034aob
         iUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844553; x=1798449353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ozZ4NlSJBisZL2z/sFsbl8E1bocVKj5D4dgRrM5nUvw=;
        b=A6syD+QajHzcLxy399tV3ZJ1pAAMGiHfFg5E6dL6fGR+6frltG1s1hPNmcUb2KeMHw
         sGwnMpF1kkYyrzK6HmH587ja49WUJmailUnOHJZ5wy3I1T4kuE3CVND+ibG8xvLdPf9K
         wQRBZ5eRVyBLKU3+uzyxp9G2i9x2ndhZDioeHHmdEvvd1jX83XEPEjVpZps1LeWJJjbL
         9zt982P0aVy3zFqvEhTHrWO6UxSjYntPZHOAifgrjqRYU+vFeE7+b2vnsL8YzTU94geP
         9hcKkUQOhcYPlUGfaGYqdzxe+pFS69RFWiyOQPxqz6/Rpg42lJyr5XmP1+s+GzLqevaW
         JsbA==
X-Forwarded-Encrypted: i=1; AL+hErHz5qNR2ZTfwbkmuTsOuCVzKzi6rhjDjTpNMGzhv+Y1yO9B1eEmEOldxNRhpwjR5bTvuzPPOqXHSVSI@vger.kernel.org
X-Gm-Message-State: AB4q+uG7pUHtDpuf5CCFBRwrJPKpwL4Gny6FhT9pAl4dunH8cBt9wTM7
	BhAKqK6ZJPSi48T6Kk5IRF2+mD/XldMTve7cHP/sfnXOKuFpkM9DKux3
X-Gm-Gg: AZFdTZdIgTgDaDW3GOnumSj/eM63E0cPcV3FaumrA9rc6tuux7cb7SAyisSXPC8rymh
	kXguVJQRx7wb4iXBvPx3FPDuOQI+Z7IcWuvpiPyeMkHnjpZThILkN4XDwNBNa2m0h56UrjJAAXF
	AE2O9JH8GoTQiRvcXHaXTMlfeuAb1t4SCc+JsDuIbChCLy96+qMiLY9sMkzyXfKFTHGRO5lZhfw
	0lzMQD3jjW/hbk55lpZ3h2Lje5i5D4JdRpoRrbHSK5WUXnBDpKw8AN4VRmHFe5qM4vyjuIugZPU
	OG/CZ6vtHBhgqHAcM8lgLVLFEk3Z/2YWJI7ptDyL3j6P0ut07w2TejEZMRJ4bS5XntycpLzohNh
	AKlpk/b48NN/Ee90RgLcnaKglaY5WW3Yq1gJhN/VmvePlzB+oKm9Iz3Nhg49GvFO5hnmr5aN3sf
	GpNJHbNlvoopDDgQI94jihF1ycAx+/2rKhLyV4DEeOGgpx1etyOr1WqLvLDj9jk6DEoQZQMHgzw
	MJUugF/L9guUc3flVwd09uG3NE3d3rLfYLDeCycnFblSj3shET2ndxAvIJk8Y7X8Rg68Ky82dXh
	xhnKt00I6v+5+XCP8zE5eoaNeZ+bLP0y50Jjy/q6A8LlWscdvFwrDi2iCtWOa6U6HPW7T5+cAS0
	u9iGW96yik2IOu8HuYs5G93E3G7l7LNn9g3pauA5hkQ==
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr15032258f8f.21.1797844552843;
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:52 -0800 (PST)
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
Subject: [PATCH v10 03/05] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Mon, 21 Dec 2026 10:15:47 +0100
Message-Id: <20261221091549.17221-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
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

