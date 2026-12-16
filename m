Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414828;
	b=gZp0MXuYkpfn+erz/kQ+r2JZBLFDR8AnKAYBAlQlBGjpGbBnpUagBbVPIkHt6fZ3TdJZ
	 SC5Pq/RKaUFPkTG9tH4xU4jU1qswhtAtFg+n8M3ewlbhArur0IL0vg0qc3DLDJ0mb7juU
	 IVoN4DmiE4nRJKhvif/eR6KAEWb04kKiaq0GV4y/uXj2IMdbKbJwXACmRPG9ikG9ADuMj
	 yReGpAhtSpPxO6zcU5FmRlgaI+KwnY4+HjkpU7mWCW7sa5zBklYC5fdZS3R1aqjra4Pi0
	 y4lrjZDXtR54lqVo0Nwe7cklq4nJg8eUB80usavch9x3Mxl+xGhyJC462ShNtsQt2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
	b=Xu4otKSU63Zs4gMZf+6GaAs7/GLS3WH5EpamPiyPof2UZpLLaPyIwape4NR1CM5EF4MC
	 r+KqMBLYjF69zRo8uNRfkt6aX1GNPYyI6liJAUVDy37ezuv69//+wg9v6EMMh7es+8+BH
	 lGjtiZYX0h0ySUf+Lu7Og9yUN/v8qSQKrGkgcMUX3x1z1XctbR1Y5+Qk854tHljoNfthu
	 lAWSFh6wBu1BATe25waCVA/ludeVUlpWKoLT/0usm5p+mlhucgh4H5Rin30VKhknVRiD5
	 KNPk0lpRaR+DdDlUAaAcOhdCRymJSPySwvnV9hSFsFYaufQlsrvOO3Ur56NuVDBTULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ccgQ/3zi";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0089606A683
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0089606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccgQ/3zi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so16156045e9.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414826; x=1798019626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=ccgQ/3ziiy+CiAVlzylshAMVdoTZg/WajA+knopwseen+3Be0Zz0+0m9kyO92bJqHq
         gKDyymyfXAP5cYqocMAAT4ZxmOG2idstnd1SeULWBo1ZjgkAS7Pe5ewVvCgStrvKwSqz
         haMSXGUbL06pt+QWMWhA82yPKSaT2NLO4mk1DUqeiUhBM9OABPhbrdazoIYPbckN/E21
         ih0+Re0twaxquAlDqygij79yUBRWHojKpKgC8FpsJS8X/3U338FvE2t5ZRD3zi1I56Ki
         Qbn1MLI+Rq6mhAUN6kTWsp4MHBq+jGcHi3DRVMx6ell6W9vZkJSIl2zq/FlqwZ1Zs15N
         RZQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414826; x=1798019626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUBtOc4V+KlY6oryoAA4SRB4u7N/rpnb+2azAILqlzU=;
        b=JUzVjzwesNwZEF8FkXW7cDFF/L4Gw/3phQWwNAzjClq0NOaBGDRl9vYN8SJUyRCD5C
         iApB1CmoMbDph68cs3qcO4d4P3nf0SPVUoOdVY3X46du58K9uFTQRVX1AG0g1kISlgVF
         3ZlgM3PH5qKIAo2LhsZss0wGgTUfoOITYSx1lMcDv0Ale4zTthtn2Is3xZ8wIhQFn+ya
         nqPmk1jJ2N+16zN/sFmxoAsgKnWeHc2EqqpxQbJvuJRZQTft1M6mk6SnTbvIUsKcmfuc
         Tc68CgO7HoSFdrvMoPdrRRP2ImAw7gXMoIHX8Mt/4St+S+ubsLLVej12WNIRBgZqk27B
         ByVQ==
X-Forwarded-Encrypted: i=1; AL+hErHHRYpr+mbCVMvIqB0am9klP4ZJvl39Zt7WaMf3eUz5X4aMRJWDyCOD3gycUSxVxSkycs05awGOmF3l@vger.kernel.org
X-Gm-Message-State: AB4q+uEIWFFsI2H2UxTx3h3ii9FlDU16tDENhPhH1bI9ehbyt8IHpnwm
	UdG4QlqHWnsvldG0Ii6CrjjrzmxqeMtyw9iKAXoA/Cv/yU4Jon38LsxH
X-Gm-Gg: AZFdTZcyYWn6disqKBbWQOojrFKNFoRY/idoPxsRP5VrGKlnsiZPRNHcrbtbi8OgLMZ
	NEjsPIHtbT8Btm58mcP1eFe44dgnh1sntw7UwpjOyILcJfNb+PlewTLxd/+eL6LtBxDxZZY26Af
	1YkOG//KrjPOcvo1T0EJ0+6mGIpCNfHzkEx4sFxynjQvAYyMYUK3PW3DLPhGUrB2nk7ugZ6hTQm
	J5rn4+QBnnsEaWf6QkzDWTxjpeCkYiYwVZ/S4adCyp7eE5qoXSq8js8/YoOBBVcGFIBDYU6L40G
	YhmkXYDlGMPfeWdlUAGpfON6IBBMuhNJbSLaiT0rm+94hJQIsQ7x7sD9Mv1aycZHPsN0KEN11CZ
	K1DftrOwe9PkEpt73wiPJvnYBdBbMS1Ag5aurU7teiWTAEpCu0z3bvzeUGbBTZgTGLf3OvCeASI
	5S+gZmmuEL76R1t9CfSBl9dSWrlmcFtWv15HoiXKrc4f/fCCXUIyM1GNWbd5J3jzoKGMXZs/AWH
	ZNTLKYbrY9zOHL7MBJT2/UcH5s96orbcSMjzjEf4tY+Yekr7s63tc0S0uoWWYH12OIx5ToYe/Ob
	26AItKavHDpOKpCED5Lf+WgGDwSAT2vHq5hFdSzQQRMhk/2Aio0jU8AFidmhD0wCLj6+2YOyP3+
	1kBP+hK8FXkD4CGuTQv0p
X-Received: by 2002:a05:600c:4fc1:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd93a12160mr28717065e9.9.1797414825956;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Date: Wed, 16 Dec 2026 10:53:33 +0100
Message-Id: <20261216095343.2504526-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

vdd_npu is also marked regulator-boot-on and its minimum raised from
500 mV to 825 mV, the NPU's operating floor: the bootloader can
leave the rail at the 500 mV default, and PD_NPU must be able to power
the domain up from that state. regulator-enable-ramp-delay is an enable
time in microseconds, unlike regulator-ramp-delay which is a slew rate
in uV/us, so set it to 500 us (the RK809 enable ramp time) instead of
copying the 6001 uV/us slew rate, which would add ~6 ms of synchronous
latency on every PD_NPU power-on.

The RK3568 NPU has no dedicated SRAM rail, so no sram-supply is added.
Keep the new phandle overrides in alphabetical order.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
index b9f09087b..fa745facb 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
@@ -383,10 +383,12 @@ regulator-state-mem {
 
 			vdd_npu: DCDC_REG4 {
 				regulator-name = "vdd_npu";
+				regulator-boot-on;
 				regulator-initial-mode = <0x2>;
-				regulator-min-microvolt = <500000>;
+				regulator-min-microvolt = <825000>;
 				regulator-max-microvolt = <1350000>;
 				regulator-ramp-delay = <6001>;
+				regulator-enable-ramp-delay = <500>;
 
 				regulator-state-mem {
 					regulator-off-in-suspend;
@@ -620,6 +622,10 @@ &pcie3x2 {
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu>;
+};
+
 &pinctrl {
 	bluetooth {
 		bt_reg_on_h: bt-reg-on-h {
@@ -721,6 +727,15 @@ &pwm8 {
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

