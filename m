Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678413;
	b=mGpRHOjyJ5JYLQ2PK2bK0qYIDFS42PEnHwAScSRilKA4uD7cFBE5gPS0SgxZFoefD/WR
	 WMpxBVZ7ZExshf1/ORIAFT04kOze/dfygm+cJwY6LwPNEcwtayTX0Zq4Kdy/tvwiynR3n
	 J5GgPozqOd0O7jMHxRwWtUh+2gbZvUbpjj+BItrTvpnsJmZypu31Yu85b/1UCm3yhqNpD
	 uzNf/r7qLjELeEeSDrGym2yL8HiMbDcM+t9Wqh7PoSltXCxYrDNr+uTH3cpZZIDvwDm85
	 74QsowX7064DL46KYVL1ehWtqwKcQCZ/eVXr5gC9ZhX8YJXMLpFkGEU+5xWXI/Cllqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678413;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vL9eGOJSVIc+QoFneV1eR9umHHPzgKtWj7pL8ieDWQQ=;
	b=bAbtUDUvRJXZXX3vlAO5l4GtdbJz83GEmwjbX8FW2QjDxaGbmm2xQB/wy9n6T874mwHS
	 O+ZC5aFNZywOJOy/YK4QP+zjGnOReGiu4YQTPIixHaUlGABWDxR6s4YhY46722pZkpx1o
	 vjM+3187wXi6b3GnCxxN6c/EQ+DAXYN2DSLRWnYLcojvB8W9+nRgl2pccdF5s0UZ5WtTg
	 nz+hjUV4CSYotFHp+NOck4fMHCt/2uKxcNNEdYPHG3pQ2YULcVmqB91OLOzCZ1m8tnCRq
	 iIuYxqc+loid8+hFH8MNVx46OBnS0wsGJzjzIMRe70fD52bNH98x8UinUsnJKG29CUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ya.ru;
	spf=pass smtp.mailfrom=ya.ru;
	dkim=pass header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=aUvUg24l;
	arc=none smtp.remote-ip=51.250.60.165
Received: from forward105d.mail.yandex.net (forward105d.mail.yandex.net [51.250.60.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED877606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED877606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ya.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ya.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=aUvUg24l
Received: from mail-nwsmtp-smtp-production-main-74 (mail-nwsmtp-smtp-production-main-74.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id 0A765100030;
	Thu, 31 Dec 2026 03:53:21 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-74 with ESMTPSA id HrbOEmFWNuQ0-r48xmZtt;
	Thu, 31 Dec 2026 03:53:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1798678400; bh=vL9eGOJSVIc+QoFneV1eR9umHHPzgKtWj7pL8ieDWQQ=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=aUvUg24laPHG9SOhL9d0QmfmtYoOVwvbOpWp8Ysi9B7qzbRrWvoeTDyiZKRAhqO7e
	 GG35W96/rPgqZsCDGXKnPFMxuBwfDNi14EQjdjIJdrbWfIA61tlBhGlCxJQsdDRPij
	 jAOUhrLmCKJdD4AlhTKJyprD92wNmtMyGYRDC2nY=
Authentication-Results: mail-nwsmtp-smtp-production-main-74; dkim=pass header.i=@ya.ru
From: Artem Plotnikov <gmnie@ya.ru>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Kaison Deng <dkx@t-chip.com.cn>,
	Igor Velkov <iav@iav.lv>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Artem Plotnikov <gmnie@ya.ru>
Subject: [PATCH] arm64: dts: rockchip: Enable the NPU on ROC-RK3588-RT
Date: Thu, 31 Dec 2026 03:53:16 +0300
Message-ID: <20261231005316.934-1-gmnie@ya.ru>
X-Mailer: git-send-email 2.55.0.windows.5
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

Add the RK8602 NPU buck regulator on i2c1 (reg 0x42), wire it to the
NPU power domain, and enable all three NPU cores and their IOMMUs on
the Firefly ROC-RK3588-RT.

Tested on Firefly ROC-RK3588-RT v1.0 with the rocket driver and Mesa
Teflon (MobileNet V1).

Suggested-by: Igor Velkov <iav@iav.lv>
Signed-off-by: Artem Plotnikov <gmnie@ya.ru>
---
 .../arm64/boot/dts/rockchip/rk3588-roc-rt.dts | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts b/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
index 02d532c..f2e637d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-roc-rt.dts
@@ -422,6 +422,28 @@
 	};
 };
 
+&i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c1m2_xfer>;
+	status = "okay";
+
+	vdd_npu_s0: regulator@42 {
+		compatible = "rockchip,rk8602";
+		reg = <0x42>;
+		fcs,suspend-voltage-selector = <1>;
+		regulator-name = "vdd_npu_s0";
+		regulator-boot-on;
+		regulator-min-microvolt = <550000>;
+		regulator-max-microvolt = <950000>;
+		regulator-ramp-delay = <2300>;
+		vin-supply = <&vcc5v0_sys>;
+
+		regulator-state-mem {
+			regulator-off-in-suspend;
+		};
+	};
+};
+
 &i2c3 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c3m0_xfer>;
@@ -572,6 +594,10 @@
 	domain-supply = <&vdd_gpu_s0>;
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	audio {
 		hp_detect: headphone-detect {
@@ -667,6 +693,36 @@
 	status = "okay";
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
2.53.0

