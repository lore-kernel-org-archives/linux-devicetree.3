Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405166;
	b=rre2TFTvzmN9DMHSkYWJTKPU1IqFDbb8V5i3rxoWMlUuaotPaf+ggH7fWlOZgvTSasx6
	 mjrKzfXokGCNh6gCyIKcFiRX0G/3niLzYc9DsikpBwhcL4sha/CdNGOALKYrGcI3Lie1i
	 nk4KUL3WhJx6bjgM1WWt9BBXMj+iulkMy1QBfpS+8oMgluHU2gBQhHkLHwhlTvFZspsCZ
	 Uu9z7dduZ++EB3dvVodeE/Y4Qwcc8Zmjte9tDHJl6394Lt+QNUMVX+imYnj7ojcVnXvhH
	 CdXC2oPbMc8LeVAbFK8kwFeNpZeYXVYgqVIIoxoFEZ0aztLDqeKcraQK9MsPlNSD9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
	b=X5rrw4BJYqdx9gil14V4hs8AYxJydk1CMQRiHhq06PIV/k9XaAJBhYEAqdMMe2nOQ9K7
	 z1n+tHKtuxqHCYqQvOVjJjj9zKfXnl7I9cOLriG2ZcpdJTIdj60VmwRR+Fx1xA417LT7r
	 ngMEJU8u8AHxLLImWqJdky2M7yMOUcHBIFXY4ZosvrHtc/7Ze9MgGdociwiVwKU5jXney
	 hsnBqcQBIgAkBVVqCN/YOC49JOhP5JWH0lsUJ20L/l6UxUN7jKtgvYxZv/VMCRbhH5mKM
	 92K9Gq6SGojkQT+jSw8SO/pYbMym8DM/8rV85SmdXz8TPyetlIl2/FSmkgnyPkhzIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hd6mNFN7;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EA7606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hd6mNFN7
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1595253c88.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405165; x=1798009965; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=Hd6mNFN7TRwCijMsNSjo70UIUPo5kh/wj0RqvkIjNNulSGBBu/cv77+RpuEmELvuWv
         r8C4hSAgDHHzqmoh6+Rq2B047XDmprRsklX87kY5JfpEdI9+DSoC5uplRXhhxBJgJ/53
         Yph4qxYNa7Tu6VfCa8cpju23CGWvbwyIMjRAsfFwneGV6rfFErfjSBwNuZOO2aAwVJFZ
         ZZp/TmiPdz3BWM1AkJw60Y3VbIwJEaazF4Hc7cFCkRSPPc9XbGe4zD18Bk/XIg4Vq3yx
         7FX3Efq8nrKrXMVgh8odOC2sBgvlb/IWcvyKNQ0BAHJr7DLD4/cLaEqtWv7JcyrAS1dd
         bEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405165; x=1798009965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=W0FEi6tVb7rsWIYu1o7KLXScszxXvSuVUTxJBwLo2kVnkY5gFHt8GpNW7mGDd2XF7R
         QLqYQCS9gqPvdRw6Z5DlLx5JAOmuRihZXQntMSENfHzmYOy9drXKffJFqojlaQdVQAcj
         oesjyPZ45O7VfXzf9ISOaA8JUxSw4K646dxGnoiIiaRw7VvxssMJu7BYgHJF0VWN3auT
         nOlBtKuenAcS6Re3eW0i/aozPuGP8fwKO2qT7hEsp9pUElQgab90wP7C9Xaw2ED070dC
         jL1CSUPQrq+WotJ6jMClO/zuIJjgEOttMwzqkE5TASu5O7b0Qyj1i1oQPA9fk40iHBBJ
         Rbaw==
X-Gm-Message-State: AB4q+uHdJ6TfyUQ+dWpNkoEREc41wrZ0O0vuHuFki+952OsuBxPWPFbp
	hPeRp9XXfPHnelWMvSxGAPKljXxbGjEu5RSWy3q9P8gON1ivIVIeLjwC
X-Gm-Gg: AZFdTZdkyf3yaYT3fY3OEhWqShmcmMITD+vDFCLOILZiJySlE8QIUjjfQR0+87WbkiQ
	RQt23ucF6EgMQKRzc3m2bllh6/TPUqDBvy2onpk5FRHABHWswdHnfBE0sWhwtCdZrY8k06EYZyu
	15ecb2TRRUqqty13dlx0G3qxvXiek80Yl74U4KBUVEM5LeRX6zkRA8HvhE7u1dcecSgR4c+Cc/N
	/OdwOdOgrS3f7LN/EukvGDCHMouKedBVE3WV2ICDcc0IJtipsLaiKF2I99eQvK3nB0BCdVt2zx4
	eOAJEPvQLa2FbHiglnRXYf3MXVWBNG+R1C94S+j5RpF0LIDe1flG0vI9+6ks4BkBKQzuIK4Hkmo
	DAEacbdygo7aqPH1cGOwFZmNcY6e/x1xHRQmpPYrJggkJJrIPnTTZp0l8kfhR634yTGnp24Ds1G
	bv+hsQidgn2H85MqYCUuLMb2M60VV+EbHMbXQAQEoir76A1I5gjtfh6UcFUdW90w+tT3K5QCjSE
	GR1nyTPeIXJwkE85llh7m1z0FgjR9R6F72Bo4x7DSjJyiHvKPnM1VJSdMEmnyI375wSJDD53qQS
	DxB7GnnL3tJFcJLRKS/sU8nPl8PYUxura8+L1Eh+vWVdEAhk77z8sl66FU4qwG7k4w==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:7fa4:6976 with SMTP id a92af1059eb24-1b8e1d60a40mr1435322c88.0.1797405165187;
        Tue, 15 Dec 2026 23:12:45 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm9304470c88.11.2026.12.15.23.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:44 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:36 +0800
Subject: [PATCH] riscv: dts: sophgo: cv18xx: fix swapped core and bus
 clocks on mmc nodes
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
Message-Id: <20261216-sophgo-dts-cv18xx-mmc-clocks-v1-1-61a82cafb181@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSwqEMAwA0KuErA1Mu3CcXmWYRU2jBj+VRqQg3
 l2Yd4B3oUlRMQxwYZFTTfOGAVwDyFPcRiFNGAD9y7fOu5Ys79OYKR1GfLquVlpXJl4yz0YSY+I
 0+P796bAB3IsMWv/993ffD+TZgSZuAAAA
X-Change-ID: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-riscv@lists.infradead.org, stable@vger.kernel.org, 
 Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

In drivers/mmc/host/sdhci-of-dwcmshc.c, the "core" clock is used as the
SDHCI card base clock (pltfm_host->clk) to compute clock dividers, while
the "bus" clock is the AXI/AHB bus interface clock (priv->bus_clk), as
already done in sg2042.dtsi and sg2044.dtsi.

The sdhci0, sdhci1, and emmc nodes in cv180x.dtsi and cv181x.dtsi had
their "core" and "bus" clocks swapped, passing the 300 MHz AXI4 bus
clock as "core" and the actual card clock (CLK_SD0/CLK_SD1/CLK_EMMC,
which defaults to 100 MHz) as "bus". As a result, sdhci_set_clock()
calculated dividers against 300 MHz instead of 100 MHz, causing the real
card clock to run at one third of the requested frequency (e.g. 8.33 MHz
instead of 25 MHz).

Swap the clocks on sdhci0, sdhci1, and emmc so that "core" refers to
the card clock and "bus" refers to the AXI4 bus clock.

Fixes: 886776ca23f2 ("riscv: dts: sophgo: use real clock for sdhci")
Fixes: 06133f48a871 ("riscv: dts: sophgo: Add sdio configuration for Huashan Pi")
Fixes: b5cf65cc0fd0 ("riscv: dts: sophgo: Add emmc support for Huashan Pi")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 8 ++++----
 arch/riscv/boot/dts/sophgo/cv181x.dtsi | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e..538bbacdf9a1 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -400,8 +400,8 @@ sdhci0: mmc@4310000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4310000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(20) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD0>,
-				 <&clk CLK_SD0>;
+			clocks = <&clk CLK_SD0>,
+				 <&clk CLK_AXI4_SD0>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
@@ -410,8 +410,8 @@ sdhci1: mmc@4320000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4320000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(22) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD1>,
-				 <&clk CLK_SD1>;
+			clocks = <&clk CLK_SD1>,
+				 <&clk CLK_AXI4_SD1>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
diff --git a/arch/riscv/boot/dts/sophgo/cv181x.dtsi b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
index bbdb30653e9a..f19e1fd08b19 100644
--- a/arch/riscv/boot/dts/sophgo/cv181x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
@@ -12,8 +12,8 @@ emmc: mmc@4300000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4300000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(18) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_EMMC>,
-				 <&clk CLK_EMMC>;
+			clocks = <&clk CLK_EMMC>,
+				 <&clk CLK_AXI4_EMMC>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

