Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308852;
	b=B6RQO8feTB6JLxUZiOWnXB6FjmpOdYG3WjwLDYhKA6mE53yR8YbiiGYrXNj6m+vL6ugP
	 n2ZHZJZns8bCSqtBPyXJeAZz7RtDLeP8RkFIvjMXgXvCTd+J4r/abG/ActiZCiINVb7Z8
	 TIIekvwxB5WhjWggTbQyZKuXK+vQ6YWqSQr02jLRX9it3Bxd3mL38yDa2acgdylBAOvgJ
	 +EIuI151bSPY0AdKMX83zYPNYf8PcCYTXXpOWrM5W7YSSZBzJotDa6bpZOkREoprcg76x
	 ZgBCwQjqWxTPEqVrmonmcoZHAMjkHPe0bE6JQWsewDGQXZ7qgJYTVdIcP0uA8nhTHdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
	b=DMIEaGh3NEUylU+M+pVoZkm2Y9dnvsUwuU9qQboJ2pbPWdtOljC7Xp7yN+fjDSaE6RAW
	 GYuTafAPp6hm1Eag+rwAurOEn+AxVljky1RChNOd3AQtQMi0DYfWVKiRk9DRele+Szfzv
	 o6UibHDP8Kt3wl9sJNwjwdsTVgLuV37Qkd6zkNooIsMON5x0YKRGiecv4Ot6sOyhmKNwF
	 dkL9XevBUdexrywmaUlF4rhXtEjS+602SGAqc6826Lpjn0+tZto/xEHtiXJER74bE+Qsu
	 iNduDK44oxAME81bRQyZtE0pPd3qf9lv6u8+uX/MSsYiy7A2C6OWftzEhQ9LnonhEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oK/u/1YD";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C231606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C231606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK/u/1YD
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so131916f8f.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
        b=oK/u/1YDWgvQG4wXRIsCcJoLsF5TJ5iax8RPE7HEs5ra0Yjykf64ss4CQBGFOdI5hP
         CijMw+wGRkqlbHceN/MecWmxdVnQ05+BJMJyEF+e7x26UQke+jOhS8efDwf6l76bsIFd
         3Sz58cYPrRgFu+a04si5Qwx9aHyjAF5FebBHxxQoJNlACu4y+5pVemRtlkYnZSKOQE6u
         nRiIfLowM+/RAaBhK67LJcQvEPbeItwureYy3CZry/KgTyix4mTOsBUbU7uANRQWU6SV
         /M/CXsO6vCS9aVSPUhOOXMGMyQkgyZni9ZFPDOP5eFjG8Za/0kVij7OOC4RbrafPkv+c
         Tbmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
        b=ztE8n4xUphVlCQqkyLQoo90ibmBz3i4YcphKm3ZtfZwxUY5v+6qtubFyGiwVDILqnu
         WP9yqZnajziC7lyNAtm/cDaFu9ZvOxdmxJsDtCqojq9ivYMT7+AFTrWd+uT+5ZwUi2+c
         k2oV/I4PVnL+qrl3wa+W48sseL9Z4Gai54Q3KPlixLIhPSBtx5ySpnbtj7I7LSHVes+g
         Ru0WVoWR8Hq1n4iyTsm5fb6spZR5+s222LRu7SMcHSH1AsY4Ke51RZxSDJnr3LMPUZHx
         OWwwiuvWVMi7Ij7DO2ETRi/WOkfD+I2pZG8WNjMnTAYoVxrvOMVXPeM4MOWdD7mkox8C
         +PFA==
X-Gm-Message-State: AB4q+uFJ0+iFYggVBe2Byj19+L3jDXs4BXfdNt2BXUVY0+xIoZPSrfQ0
	uh94VQKm4yZWs4VtZB6MYn31MBo9nCbGs5DXOcvFUbdCXG66Dwvo8xaA
X-Gm-Gg: AZFdTZeFwnI5OmZ2ieeynQGjiuM36/eXtAYDh+UC9hom40LW+kU9aAsUAnVVfoJvDUU
	qhwU9TG6BPUYEqoXla9o8CeNacmqtL+6QuklFKo7APjrf2CA68e6uti+K/pb+m3nYr33t0ETCuf
	R0+xNRNaPKNep43w7Mw1PKpy2IgLul/+FpXoyu5K1eGRdAxzUnEhxl7lhXq+ooV5x9KOlacYyqr
	gZzgrUdrEZl3nUdzAlOKA3feIdkVTysSjMP91BSTDx6GZsfuW8pEePtYXs7IZtZa1H35VS2reop
	NhrnhhC+eaimxaUXw8pmJYl3ztu/1mN51RL49ztMC/Hfxgt2lnJt6h8k3NKCu2Pq1HijQyEGO9F
	bb91d806TpBNEovZQZMI1ru05ejAEnCGFrL0NVSuDInjp6WomxHFAuSowYhMd7BCW/gGCEvtHyY
	Y6X7JJTj4Q92wRCJW4GMYQdRg5prMxbZrXTefbpx7r6W+KwJ3dCEPdpHVeJZdUzyyGmRqVH1t0P
	hXGyPrqRJA1LHX5OJywbkuTq4we89QZBDzIbreIiup1xPY4/gr/cA2D007IdNzPydCEmCaUKEvY
	I7XgDWyM8kyKHYXS2SL2EHTmFm7NDqVoIbLAqxU6pxcJzMdJweZcwAFYGSFOybLkOvF5S16LEgZ
	Ihpa9cUeUNrJKR4GlrjEZ59Ua
X-Received: by 2002:a05:6000:420c:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4e923634116mr1203378f8f.11.1797308849677;
        Mon, 14 Dec 2026 20:27:29 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:28 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v8 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Tue, 15 Dec 2026 05:27:20 +0100
Message-Id: <20261215042726.73674-1-rofikcoga@gmail.com>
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

This series adds initial mainline device tree and driver support for the
Qualcomm SM8250-based LG V60 ThinQ 5G (timelm / LM-V600) smartphone.

Hardware features supported in this stage:
- Base board devicetree (sm8250-lg-timelm.dts)
- PM8150, PM8150B, PM8150L, and PM8009 PMICs and regulators
- UFS 3.0 storage and MicroSD card slot
- GPIO keys (Volume Down, Assistant) and PON keys (Power, Volume Up)
- Simple framebuffer (continuous splash handed off from bootloader)
- Adreno 650 GPU with GMU and zap shader
- LG SW43103 1080x2460 DSI command mode AMOLED panel with DSC
- LG SW42902 I2C touchscreen controller
- PM8150B USB Type-C controller in dual-role mode with USB-PD and
  orientation switch
- QCA6390 Bluetooth HCI controller on UART6

Changes in v8:
- drm/panel (lg,sw43103):
  - Return 0 from ->disable(). drm_panel_disable() only clears
    panel->enabled when the callback succeeds, so a single transient DSI
    error could leave the panel marked enabled and turn every later
    drm_panel_enable() into a no-op.
  - Populate the DSC configuration before publishing the panel with
    drm_panel_add(), so a host that resolves the bridge without going
    through mipi_dsi_attach() cannot run sw43103_program() with a NULL
    dsi->dsc.
- Input (lg,sw42902):
  - Do not keep the i2c transfer count in a variable named 'error'.
    Use 'ret' for the count, return -EIO explicitly on a short transfer,
    and end on an explicit return 0.
- Base board DTS:
  - Describe the display clocks and the MDSS power domain for the
    simple-framebuffer node. Without them clk_disable_unused() gates the
    bootloader-programmed display clocks and the splash freezes once the
    unused clock cleanup runs.

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Base board DTS, per Konrad Dybcio's review:
  - Type-C: use dual-role for both power and data, enable the PM8150B VBUS
    regulator, and switch the DWC3 controller to OTG with role switching so
    source mode is actually usable.
  - Touchscreen: move pinctrl-0 ahead of pinctrl-names, keep status last.
  - QCA6390 PMU: match the property order used by glymur-crd.dtsi.
  - Bluetooth and WLAN enable pinctrl states: drop output-low, the PMU
    driver drives those lines itself.

Changes in v6:
- Series structure & DTS:
  - Squash all board DTS additions (base board, panel, touchscreen,
    USB Type-C, Bluetooth) into a single commit per review feedback.
  - Reorder series so DT bindings and drivers precede the board DTS.
  - Sort root and &tlmm child nodes alphabetically in sm8250-lg-timelm.dts.
- Board binding (Documentation/devicetree/bindings/arm/qcom.yaml):
  - Collect Acked-by from Krzysztof Kozlowski.
- MAINTAINERS:
  - Drop the individual board entry for LG V60 ThinQ 5G (timelm).
  - Rename the touchscreen entry to LG SW42902 TOUCHSCREEN DRIVER and
    order entries alphabetically.
- Panel binding & driver (lg,sw43103):
  - Drop redundant literal block indicator '|' from description in
    lg,sw43103.yaml.
  - Clarify vendor as LG only: drop boe,sw43103 compatible and "LG / BOE"
    wording across binding, driver, and Kconfig.
- Touchscreen binding & driver (lg,sw42902):
  - Rename schema title, description, Kconfig text, input device name,
    and MODULE_DESCRIPTION from Silicon Works SW42902 to LG SW42902 for
    vendor consistency.
  - Drop redundant literal block indicator '|' from description in
    lg,sw42902.yaml.

Link: https://lore.kernel.org/r/20261212033807.32422-1-rofikcoga@gmail.com

Abdur Rofik (6):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 844 ++++++++++++++++++
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 596 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 12 files changed, 1988 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

