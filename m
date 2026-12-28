Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462547;
	b=0VvrZNVHBP0QXr9FBV7LcOAbCG+8U0+kjOfiJfAiLfX5YN+yVs2n01uFwI+7EJDG55uG
	 P2JySwgThUZ6e9Xhu70fYSn9BnJs8E8EgZafhEjLByFyQpLmDhkr8ZC4Tmaoy1bJID/88
	 VEFOiMuJZsFUiQMyRXt7lU5SbTh6D6B3J42amwgsjDs5NgFbiU21Whe/oGJXEK8ikm6CI
	 W9xSPd2KIoylPTo0w0xGxZGHMI50C8OdI22GcvK9mgFrF5IBnGgIGla/5F3+jFXEYjyYv
	 Isn/2MgRIsN/qrf8tsnkphtI3ANTsshlDTcwpPEPuw7YbwGz+B70KYcMCqzpwI4hNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
	b=4a26lIiSsC/KYq6QM4tgwaE2whzP3FX0iihvBx8Xcy8V5KHGO9MdeTZZtXbFQbnzKceR
	 vFYst8V4KVkcwHKytsK8LDi2MdivgZpp82GXIZzzEkBuNOPhRSfKDtxGLZ3yjWoU/jwN0
	 FFBHFtYFsRTYaeIcyheojMRUIM04749WxA80JNCZylNt6BWBXEfglq27gMhI0zDMQHwIe
	 W/hnye1ierfVlTJdz/bHv+esXShFedRVQRwH8IijTcEz/WrYTfFQhfr6itEzh+oEeQsPg
	 bnEJq4/QFWv1wlfpZzobgLSqfUyvt/NDHJ3/itIeVTiKpMT+BzFKtcxuNxL0T+Rmk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3199E60A3806
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3199E60A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso51496585e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462545; x=1799067345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=bzonPYhhx/VUMfDE1r1kzeoFoiRq590RBGZzfC/1BwO2s53aUQl8SV3Noc1oaepgUw
         c457LYgBuNSe/pE2Z2s0EtgvruhWzm6u7G5+ph3y4B1LfpE5q29o4ek9hJw9vjJodCOS
         FteEgYgtyR5V+bDTIHWTpUo+S/4F01S25NqaB9nsDv5uC73mLAh3v4zbAJOgqkFwQMMV
         SI9AGbXWGTlfp6KG2mfB1/0la2DDovrqt5hGDlvqPvapvRSafum234kqi+lpm5zV2d2u
         2wBzFUwnmoyCupSlJi8B7dJfDEcwYByzeUazfuO+TmCVNUfH5fAKYuMgNwx7Bc0AciDH
         CM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462545; x=1799067345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=tcAJJLsY6FRS8+qD+6wVBsIv46VcZ4J2STqVFwioqL4zWGw3HSXewV/b7ULyR54EsF
         Fd+twYPYWD8KuMkHCgY4qDZswshir99GkgtgCdwqY+jYi/varo5Ld1rTATbX0x12tTO1
         VXpEnE2ysZL6bFgZBJNshHNRPrrjbsSZMKSDau4aweM0lHsBbFaavuQU58L7HZq3TVsZ
         WgTN4G0yU9px0wW2dV9m5FYUHtlKeKkiCAfMe378I991fRIcZI1OY5bO6JfhSEO6C7GP
         Tomg8Ya6QsE1mJdURfNTPpNzX8tyWMKgJHLbPCV/LmN3YYWuA9EhVVLz+PUgGzo5sGKt
         ua5g==
X-Forwarded-Encrypted: i=1; AL+hErFfLuhEuUF5WDHz0DBrjMzwSAI0v9rvuHgRJk7EgXwKtWNThIajCs97FHIIkL7Penm7hxlXfQbAducZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGCSUl3axZxRxzE9A/OURWzRecDxYOqy9fGW4+F8MphQNb/L0kS
	gKiCEvwMuDuM6DLR9TxwLZ6vPC8GwqhLSxWVGF27rGERCVtJ2kF4LMCMbf7DK9BxOTM=
X-Gm-Gg: AZFdTZfEOUSjAjY++Hcy1hXMYNTSe8EkWPTARhIRuFQWS7VQAe/OzKz7OpHfi5+3RPa
	w60yOL2KPrmktWvyNsi9f246t/kP9qqRJTUPq4yWuSIpczneJVCNOUy530UcITUB2JzwO4IrErg
	7RpWeh3wE8BDQTsMxIIyftk4cxIG9El738UVnB3kGon5spu2j5UeeKQWL26uTTaJxTOiW5ZIrcK
	n5IyFMXTr8BvOlXai5uCotTOzkLU5YhAo5u76yGSx+kqlX4WrV0Abxmlz2tDoH+xsrudGWkFPFB
	4gY5RZSfzb2sUnxLptp5G/bHih/xuyGP37eRzluFaPNZSa0r+EPaghcpF2pBqUAWuCVqPv/i7uO
	v24NMtlmwhQla9BIDe9DnfWqHKphzxnpZjuOqxv8JhXGSX1viQbBXdiSiWTYmmZ29huxDq24g1z
	v+/oHvuz0pFNyzN2wDpx/ihq+n9YtIpx4q2lVhcVuGjv5he3JmLzgK1UzdwTtcyT2aSy5pKC9Ot
	actUEWhADCYdrLs6Hkc6pQFd+SDvzAffe+toLe+6z+kc9rqro0+PUzr3P6tXkA8flmKoo2jripj
	+R57S6qiA8RMHx7JVTox0uDwP/DBp82PNDiUAysz7l5ZAv9UFtMz3NS99ktBKIty2N2I8omUJ3V
	SZN1j/v2bbV21mknmMxQ+lxL6L17C5pOl3nTtvWSFC9uHwv+xz50FPJHQB1qK+Ewaj8JI1V9fFO
	G1BC3zowx9KTAoyHhQtIbTmApHHQ/dDfdaHAfsrMUKa8gePaGQWEZp+rY=
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr313527495e9.19.1798462545527;
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 7/7] arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10
Date: Mon, 28 Dec 2026 13:53:58 +0100
Message-ID: <20261228125528.482525-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

The PMP8074 S3 regulator supplies the CPU cores on HK01 and HK10.
Include the PMP8074 description in the common HK10 device tree so
that both HK10-C1 and HK10-C2 can reference S3. HK01 already includes
the PMIC description.

Connect the APSS CPRv4 controller to S3 and enable it on both board
families to allow CPU frequency scaling.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Extend the HK10 PMIC patch to connect PMP8074 S3 and enable
  APSS CPRv4 on HK01 and both HK10 variants.
- Move this patch after the SoC changes (previously patch 6).

Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v4 https://lore.kernel.org/r/20261224164554.970498-7-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts  | 6 ++++++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
index 2a3b497f9598..9e4581627550 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
@@ -28,6 +28,12 @@ memory@40000000 {
 	vreg_dummy: regulator-dummy { };
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_i2c2 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..0c768c6e935f 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
@@ -22,6 +23,12 @@ memory@40000000 {
 	};
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_spi1 {
 	status = "okay";
 
-- 
2.98.0

