Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267254;
	b=JT0/vOAmo2KpYTFMyUgO397CH7DlULcBOgTxUfK+eEqN2yMwq/BxDCDF+vjYlKdZ86/Y
	 SJPsRWZiRFRfbGPaPfGpG5bk/zWUAlrWNIUvdrHK1mEr66qEhh2LW78HC7aCgm4TC+Kjm
	 /IiBRD58LMPvXl6QEKLWvgOMVyfq0FfG0o+aJmSTmtqNwCKJMk76+1lZhu7RNt/ClZmbj
	 yRAKW5xkHeStY4p6/gEUHGEYmI3iTpEa8RnL1DKyR7ab2CmT/rFy8PTQsdyhDe7PH9VI/
	 XzvcjMMGqOfoCpFzaMC0q0h4hgOoY1I5F1kHYKr97I+JXTftyeQc1TaYwZlS+RyJSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267254;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qLvjUcx/o3K3HxXvuFaKnkumlrAJ8j8IdGdGF5oVI9Y=;
	b=4cQkqYS2hJdQGzBwj8HpewL54IOaXto3OdpfCM3NHVR798uKnOCFsZq8EyWgBl1Jgrfk
	 swmYTDrclOc2lNBGugSq6X2cYhjGEdv1Xd0UagcCPUtBSA1tJbhEGT97iWssDEoXqv1cA
	 q4657/hpfR0hO9rcZEoM2JvniDCPhR9McvURXjLX6wc0/W/4U/VPXV6zx9tGnGJsifSr8
	 BhGM300vS4RlyfoKiFVHbwNDAm4LsV+r1kdcbZOSca9BCXvD3o8borpXqBZesBuh5MHXg
	 IyTU9eD9k9UvHWi8Zgc7/RezffvReR8bSWmVnbvN1K89b7628Sj1woKSx1oqtFOUIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCBPcO+W;
	arc=none smtp.remote-ip=95.215.58.65
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27564606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27564606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xCBPcO+W
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RratADHA7AlWPdH0dvsvA0HZedcJu/OLouOw+1qNVKg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267252; v=1; x=1797872052;
 b=xCBPcO+WJvmXLJbTxqT9GRx/Z+Wy/mSPjEB6xiZzLV9EI+x3ajnX8K48sIUWZf13r4kLFnFW
 5ilx0JAQ/z13tCNBtKCfoG9+TS4psVfipYzwLy5gj2Zmwf1mDWfCrbpqnko7VNIy+ubRSggxxkg
 eepe4DhtROcZfaxvCsQBnqFY=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 170830bce145d655;
	Mon, 14 Dec 2026 16:54:12 +0000
X-Mizu-Trace-ID: 170830bce145d655
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v3 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
Date: Tue, 15 Dec 2026 00:52:55 +0800
Message-ID: <20261214165301.24998-5-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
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

From: Stanimir Varbanov <svarbanov@suse.de>

The RP1 ADC on the Raspberry Pi 5 takes its reference from the VREF_3V3
rail of the PMIC. The PMIC is controlled by the VideoCore firmware, so
describe that rail as a fixed regulator, and enable the ADC.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 .../arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cd..aafd95e1f385 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -16,6 +16,18 @@ / {
 	aliases {
 		ethernet0 = &rp1_eth;
 	};
+
+	/*
+	 * The PMIC is controlled by the VideoCore firmware, so the RP1 ADC
+	 * reference rail is described as a fixed regulator.
+	 */
+	vref_3v3: regulator-vref-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "VREF_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &pcie2 {
@@ -41,6 +53,11 @@ dev@0,0 {
 	};
 };
 
+&rp1_adc {
+	vref-supply = <&vref_3v3>;
+	status = "okay";
+};
+
 &rp1_eth {
 	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
 			  <&rp1_clocks RP1_CLK_ETH>;
-- 
2.56.0

