Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182125;
	b=Q5uUEPGj7AXLWNWxSj6BnR9MS8X/4rNaHRCnEpp1EBnKD4x9BWaih4UeTaHKqp/LDqZZ
	 FqOjtvRuNpeAbO65hVjlsqIPW1UfAjzDlJcUFOuT+Jc1FnVkz+JT2bArkJVycKA9Ob4Ua
	 9/vzEI/6OcjZH22ZlMj+CepaZHMFvaph6o0Dm3RvVaMkob8nwglMjBROnua7EIZtdk7pY
	 czNIR0DwvamnQui84yJWsSFAk/9RB6Vyy5kBMyVgbyzmpYyC4nznwIiXLelfL6zlLPosV
	 EwKOKb4dSQ4BDcwaduMRDeyzzsYthiFM3BzZuVfSqkN86lhUioQy57JvkY4RIr5gH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182125;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DClja3SBxlpDGl/B6MMfnFO0+yYtRWuQmPdGhrUU7+M=;
	b=ofEJ10HiGqAYpe03ItRmWcRt3WbuhCk+WCj91q6qiHwI/jX/9j2me6hj+s5CmbK+3jd/
	 okqCRLYOz3mpUTpCP7DHXkv1JXYorkGocX3m9J1mNHkev8HP3Kih6lkV243KSNP7K7rm9
	 6PLXpVEx2enNsjGh4YdGw4j0XYjqG2caIn6+5Z2jfcxTyMQV8wYKpr0dPGV4txzE2/Ur/
	 vbFkeq2HXw+UN5/b1ZxXo9kFjg1EwqzvpuA2nAmcIAENU/2jdQIIAanSS7APqH5W1rNOM
	 l0hMW3RkUGTrsFOCB443iNqG2cgvoRNbmNXzcgY4aX1NA6Mf1mK64l21Rj+Z4nQwr8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lcJBBXDQ;
	arc=none smtp.remote-ip=95.215.58.173
Received: from mta1.migadu.com (out-173.mta1.migadu.com [95.215.58.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59778606A338
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59778606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lcJBBXDQ
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iWqW/vbVIWO/rQQWB4BBIWgU1Fwinu2OJspClMHG47c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797182121; v=1; x=1797786921;
 b=lcJBBXDQSlwIrvq7EJZ+V0nlIpvFwL6gempVd7SL5+07wCOzqD1IFmEcE6rRxoDv+pykVZAx
 c7nLXju0DJKJj+4zRl0CGQdec0/zK9cIWssERNV0JKKP4s8Qw8Huu0Tvz4oD/zUCHxnvKREcapo
 ZulaiXk3wWvi126uArYk/KZw=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a494c448cf8d2a70;
	Sun, 13 Dec 2026 17:15:18 +0000
X-Mizu-Trace-ID: a494c448cf8d2a70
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
Subject: [PATCH v2 0/4] Add Raspberry Pi RP1 ADC support
Date: Mon, 14 Dec 2026 01:14:33 +0800
Message-ID: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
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

This series adds a DT binding, a hwmon driver and the DT nodes for the
ADC in the RP1 I/O controller on the Raspberry Pi 5.

I have picked up v1 series from Stanimir with his agreement and kept
him as the author [1].

This series is based on hwmon-next, commit cae3ab0f40e8.

Changes in v2:
- dt-bindings:
  - Add #io-channel-cells. (Conor)
  - Describe the ADC interrupt (required) and its DMA request
    (optional).
  - Fix the typo in title.
- hwmon:
  - Explain in the commit message why this is not part of
    raspberrypi-hwmon. (Guenter)
  - Avoid 64-bit divisions, which do not link on 32-bit ARM. (Guenter)
  - Drop the mutex, the hwmon core serializes the callbacks. (Guenter)
  - Use devm_clk_get_enabled() and
    devm_regulator_get_enable_read_voltage(), drop .remove(), so the
    hwmon device goes away before its clock and supply. (Guenter)
  - Add Documentation/hwmon/rp1-adc.rst. (Guenter)
  - Report in*_input in millivolts, not raw ADC counts.
  - Enable the ADC before registering the hwmon device.
  - Use hwmon_ops.visible instead of .is_visible().
  - Drop the unused register definitions.
  - Drop the error message after devm_platform_ioremap_resource(),
    which prints its own.
  - Set up the ADC registers again on resume, in case RP1 lost power.
  - Sort the includes.
  - Kconfig: allow COMPILE_TEST, sort next to SENSORS_RASPBERRYPI_HWMON.
  - Add me to MODULE_AUTHOR.
- rp1 dts:
  - Sort the ADC node by address.
  - Add the ADC interrupt (52, from the Raspberry Pi downstream rp1.h).
- rpi-5 dts:
  - Move the vref regulator and the enablement to bcm2712-rpi-5-b.dts,
    as the -ovl-rp1 board variant is gone.
  - Use a generic node name for the regulator.
- Add a MAINTAINERS entry with Stanimir and me as maintainers, and
  add me to the binding maintainers.
- Link to v1:
  https://lore.kernel.org/all/20250925000416.2408457-1-svarbanov@suse.de/

[1]: https://lore.kernel.org/all/9df1cbb1-0fb2-4d4c-b243-d761173d7419@suse.de/

Stanimir Varbanov (4):
  dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
  hwmon: Add Raspberry Pi RP1 ADC driver
  arm64: dts: broadcom: rp1: Add ADC node
  arm64: dts: broadcom: rpi-5: Enable RP1 ADC

 .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  65 +++++
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/rp1-adc.rst               |  35 +++
 MAINTAINERS                                   |   9 +
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |  13 +
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   8 +
 drivers/hwmon/Kconfig                         |  11 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/rp1-adc.c                       | 243 ++++++++++++++++++
 9 files changed, 386 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
 create mode 100644 Documentation/hwmon/rp1-adc.rst
 create mode 100644 drivers/hwmon/rp1-adc.c


base-commit: cae3ab0f40e84120855ade87ac4d8aacaf95006e
-- 
2.56.0

