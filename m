Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969093;
	b=jDeiQbDrKG0OxO3To1hHWcMIZNkOW+xCYHqhtA3Dt8A07I65rj52htAeF5+QFhN9QqFM
	 aLWhsFusYsUG4egHvfMjLyYJHYyOCwFC7LYwCgqChm0srIrg/vp+50k5vEgzEVtLosrEX
	 D/dv2fbg1UFNEXNg+sqcN9RkaAaIChMk6S6TP+OssjWoHr739c8stQZH3hJtksn+an7BM
	 Zt40b0Xknw9/kxs87zolbsYV1T5AFRYB+w/FFHZt8FKAF7CHINSbTzIM0J5SaSWjpInpR
	 OSPAQobXWmhtdLw6UapI2slaMn1T4WhW7RQZ06H29oKaTcybk5KHroTOwvtzkD5ba1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969093;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JZTc0slONAf/6oM+PEBH+cSLeTsePmFmdJMu1aPu7O4=;
	b=ZEr8od9vZgc4v7uzZE39byPzGD41iSVontuawCVswx5NZyqwxx1E9y+ZI04+11AHxXEB
	 LPFXBa6VqXB5HpeJQQAiBR7TBmBmRsToUo8HEsCnskOlV3mjop8TpHxUB9+P6jZ10ZGBq
	 YDQkM40g5d0VSPYcuBOhO2MVLChZl9VO5FNT/vA03vWBEqBtI7SYlDCUpbIBXlvaufRkG
	 MpD3qiFuzMQ1GvmRZUN1NNd2btSyCx9yXj3TCgF68KKfzRyvEUllLt/ZFVUGAKhXicJKo
	 /uxfFWrVIswgVUx5xrv49ztdQBhEYX0JIkAcQhttqHsDQIFNGnBDaFe6FP6Wm5tC8vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=DVhL1Ns5;
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2A5606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=DVhL1Ns5
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dK86DzhBQaTuzoLswurm+Yp3B0iLqo/1Kq/Kce5IQSE=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969090; v=1; x=1798573890;
 b=DVhL1Ns5tH358pb3xu0ow5SyuPJF3ehHPL8FnC52WDFEGQglU6tRWk4jAwK+hf9F6t/xEdU1
 w3oy6hmQto09OOtt9FqvxAMHtfqcMXFowxzDuOmDapVL5ABNwhysPq7tVJNrSmY/W2+FjWsoaXl
 cC3mTNL1LOCiv82lWzs2DFi0zt0aVxndGMBEk7hYXMvhi4vmWbwB0SLm3m44OG847jV5Iqt14uP
 +LQQJhWle2eZJXmtLJAkUx4K8O5upt1F0QK/OpFy380LN/1ySLlKepTKHXObEj4sNXg7ZR+g9x5
 co3ODE9SwZ2c+72IYxHYtg4n3/DH5ki5WA0NQa1BZmh/Q==
X-Envelope-To: devicetree@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 6e010f2472170aac;
	Tue, 22 Dec 2026 19:51:30 +0000
X-Mizu-Trace-ID: 6e010f2472170aac
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 0/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K (soul)
Date: Tue, 22 Dec 2026 21:50:55 +0200
Message-ID: <20261222195107.440675-1-david@daika.dev>
X-Mailer: git-send-email 2.98.0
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

This series adds initial Device Tree binding and board support for the
Xiaomi TV Stick 4K (codename "soul", model MDZ-27-AA), based on the
Amlogic Meson S4 S905Y4 SoC.

Device specifications:
- Amlogic S905Y4 (Meson S4) quad-core Cortex-A35 SoC
- 2 GiB LPDDR4 RAM
- 8 GiB eMMC storage
- Onboard MediaTek MT7663U USB2 Wi-Fi 5 / Bluetooth 5.0 combo chip
- White PWM status LED (PWM_G)
- Micro-USB power/OTG port and HDMI output

Changes since v1:
- Patch 1:
  - Collected Acked-by from Conor Dooley.
- Patch 2 (addressing Sashiko AI review feedback):
  - Drop permanent gpio-hogs for MT7663U power (GPIOD_6) and BT reset
    (GPIOD_10) so they do not block proper power/reset management once
    upstream S4 USB support is added.
  - Fix vddcpu regulator supply property from vin-supply to pwm-supply.
  - Drop unused pwm-dutycycle-range from vddcpu (voltage-table mode is
    used).
  - Bind pwm_j_pins via pinctrl-0 on &pwm_ij.
  - Rename pwm-leds node to generic led-controller.

Notes on testing and limitations:
- Bindings and the compiled DTB were validated cleanly with
  dt_binding_check, dt-validate, and checkpatch.pl --strict.
- Hardware configuration (eMMC, memory layout, PWM regulators/LED) was
  derived from the vendor DTB and verified on real Xiaomi TV Stick 4K
  hardware running a downstream 6.18 Amlogic kernel carrying out-of-tree
  S4 USB nodes.
- Because S4 USB/xHCI nodes are not yet present in upstream
  meson-s4.dtsi, this mainline DTB has not been boot-tested end-to-end
  on mainline yet (the stick boots external Linux installations over USB
  OTG and has no exposed UART console header).

Tooling disclosure (per Documentation/process/generated-content.rst):
An AI coding assistant was used during vendor DTB analysis, hardware
bring-up debugging, and drafting the DTS and commit text. All changes
were reviewed and verified by the submitter.

David Lishchyshen (2):
  dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
  arm64: dts: amlogic: add Xiaomi TV Stick 4K

 .../devicetree/bindings/arm/amlogic.yaml      |   1 +
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 172 ++++++++++++++++++
 3 files changed, 174 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

-- 
2.98.0

