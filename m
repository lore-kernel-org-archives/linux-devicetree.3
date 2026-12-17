Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510827;
	b=nJlxaNVnAhMfR2vs2OK6czmeZqbaUUbV5fuCHpb3lO0SMclwgg0X+ZavJzluGmtnIwVY
	 whkudS0iXQhmyImEkfaYYu32p8/VRaqwpp7KEdCOR1rxNGNfQidpmRk5BBwIaSTE4q+V3
	 EC37Lm3JKdXkuUK1VkKAaq5QMhN+UdjoJ0g39CEcJO8PkonZoQ57i1/R7ZV4wWkqbou1J
	 UjoZUTLqNOwN67RsX+V8eQX/21jCNz0kmxI9md5KExTzPFrTMuBEzCCv3SFc7kiDXHA1X
	 iXs9NVl0t6hjAnm6VI+T4YPEwXpoNwfgfkorrGaN3eRy5KY+rjtNhLEZ/x54gluh3nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510827;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O4y1Raq2ClXUwVbDKRwv1lwErwX0haNheg4zzohFkTA=;
	b=oEZ1RHg98nt+BWFiGK+zDscf79A6IJ0PCxbza81TLOcjY4d63jAaELkCWwVgw/b2gncb
	 ZwVgeAw18dLm/P/x6cEDK7yi90+Uxx70r5ny+iiNow95KCf736KXaRNLK9NpJT7Db9nKW
	 9vZ+NEA5NlHSr9jJyA3XmvVjPTdYJg8Hy5A7fJHoU5AKLrfKy8gp1zgHJPUsis9LuvDp1
	 +JNbks/bb6zmVfx/qmpN8TNEJ+QNEcxmkW+7vgazUHSE/EXOJL7Of2WomxVmLx0B72hND
	 srwaciudWgXL6rlOUpOWz0CzaNXX5mG6Gh3J3P3z5WDEFPaUycdO9D3Ww1imDGQ93Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=mHew6QEi;
	arc=none smtp.remote-ip=91.218.175.54
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92F7606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92F7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=mHew6QEi
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vCN2W35p4wmO+ul7P6QXsq8u0PXsnX4YsOzc1PSAWug=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510824; v=1; x=1798115624;
 b=mHew6QEidLMTFm/LpCHkYFt3cLAwoGvliFdtBtmgnkbmyzxFXfaYpeFH/yVMd+9bp3E6iXrn
 uyTnlbxRcoIMrFyf3+vQP4Z9RpVH73FOAhzLj9TntSAIG7UMYFw2aJGLB29fWEg35UyblwkFKM4
 STjyhzGXCvvkbS3Vt+W/W06UlKRv8CmaMg8MsQLMgU6nnYovpn4Z24eifFLJqgCCb7y2E9ujRWG
 z3rwumV4scxWQcV6zWv50gE6ngEMP/E4pkkcgWvZ2/2SEUxDlvyY7KFTFjSZfefyyJOAsamkp34
 ICCpQr5LIEdotTMBpfMBwKlx/80lw0TIKUUxAwpMKK1lw==
X-Envelope-To: devicetree@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id c1ba010690d5fad4;
	Thu, 17 Dec 2026 12:33:43 +0000
X-Mizu-Trace-ID: c1ba010690d5fad4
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
Subject: [PATCH 0/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K (soul)
Date: Thu, 17 Dec 2026 14:33:12 +0200
Message-ID: <20261217123324.454337-1-david@daika.dev>
X-Mailer: git-send-email 2.56.1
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

Notes on testing and limitations:
- Bindings and the compiled DTB were validated cleanly with
  dt_binding_check, dt-validate (full kernel schema), and checkpatch.pl
  --strict.
- Hardware configuration (eMMC, memory layout, PWM regulators/LED, and
  GPIOD_6 / GPIOD_10 Wi-Fi/BT power and reset lines) was derived from the
  vendor DTB and verified on real Xiaomi TV Stick 4K hardware running a
  downstream 6.18 Amlogic kernel that carries out-of-tree S4 USB nodes.
- Because S4 USB/xHCI nodes are not yet present in upstream
  meson-s4.dtsi, this mainline DTB has not been boot-tested end-to-end on
  mainline yet (the stick boots external Linux installations over USB
  OTG). For reference, once upstream S4 USB support lands, the Corigine
  xHCI controller node will also need "usb2-lpm-disable" to prevent
  MT7663U bulk endpoint timeouts during firmware download.

Tooling disclosure (per Documentation/process/generated-content.rst):
An AI coding assistant was used during vendor DTB analysis, hardware
bring-up debugging (including USB LPM diagnosis via usbmon), and drafting
the initial DTS and commit text. All changes were reviewed and verified
by the submitter.

David Lishchyshen (2):
  dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
  arm64: dts: amlogic: add Xiaomi TV Stick 4K

 .../devicetree/bindings/arm/amlogic.yaml      |   1 +
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 192 ++++++++++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

-- 
2.56.1

