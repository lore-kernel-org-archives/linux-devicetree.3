Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346788;
	b=ohCkJ0ylzM3hV8vn5gh9CBil4eMhTWL9yNOjxgy8DJqYZ4hj80Dh1sZ4AaUvsRPF1ahF
	 Q3FKXlC4r+SL0AuzqgYHnzIk4Ui8USwMIZL0lqH8IfMIk9fqJbwUmsN4gEyjKfvyok0kK
	 /LxeFfgw/mLM3RP7eKBUToBTv9ErZqpryp8ySJ0kp5hMmrNhcsE3AvP3sC8PM4nWvrVWb
	 vYsuyf6dQz6gQG2LtO3vV6swUtR5ftkKmUEltGPp2CvcdrFjjtalXO1H4Q49rXe4dxBux
	 MxlMvfsJ/43upN1LC/tyTOkC1SitP2Y6IMcHZ+JLfKlHWMDs/Q2iAvaL5cu5miX+srQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OA1/TAquogXyjrHg61bl+CkE2qaQ+vgizEo7yZE/TwE=;
	b=ZnAcjFlpWO/s991Yu19bYNu/JHtl4620GZ/at5HFvj59JMFwQahgCBac62VB00Z21ZJJ
	 Iiaehf6CTKluhyIr4dpFv/oykhClXotymcGIv3SbdjseaQwXqrMKaI/QdhkLsHbdm18H4
	 sql2y787rYg06/02g0Oc27CgNw0CjukO/qtKRLXopTgi8lsL5DP6UStZ443K10ICNn9HV
	 Je+mq9UfkuBSSg3Sp1CneQpcr4f74KQSGcMLaywYa3eU9kjKDbKzbM+kI2DA/J4csrXhs
	 Nh49XsdXfuQRjNHhYRGZmzLagdEBMholw7QmaaSwGcYc0mJVA+/JED319VPWlP1p2BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R1a6/W/i";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1A4606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1a6/W/i
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so611599f8f.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346786; x=1798951586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OA1/TAquogXyjrHg61bl+CkE2qaQ+vgizEo7yZE/TwE=;
        b=R1a6/W/iOWZe6qKX7qxxwMh9So1xtlCy3s/KuZ6/Erkn1/8zJMOZuOAK7wqgc93r/h
         iV/ZdNI1z9AGS81mHu6NDHdGdR+gyvBEnTHMKMzGTEukJQS84Dx0JRQ25vWNEqMe8juV
         KTfDaftnPiL6Ti6r9B5L8d+VfCHCcW5qSVIXR6iRN/rYN2rvlIKPTNW9DmoZffkUBai8
         qVPv6w9jl7FZkciYrkZZpAZWaPbN4eTVc1e1C6CcGW1S1m/WG5Rf1g298mty5ysasz95
         Io9r0MnAFfpw7CCypjgVPdHkiDFnYEbDjNBni86T1w5d7LHfZcn1eWrZI9EmMa6m+koG
         4oSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346786; x=1798951586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA1/TAquogXyjrHg61bl+CkE2qaQ+vgizEo7yZE/TwE=;
        b=mS33cl5Z1EZ7h21zG2iygxnY4jCJ8/hWQRyDUDYtKONS8XcpHvMA4oh1taw7yBdnxW
         LyplZexvljEwLlhy/RNSu5UjvZOdnlYewBl/L6yqhIkUWX3QUfEMBq9DKBPrMKBF4Cwr
         4u1IigA4KASKdPsiJE0XlEL5kHAwZ0Qzzzriz3TIcJHhSu1+DdpGGNbnpt2UWFSRyWKp
         dQ6gzee+Q1BxQG94YaIs5wDHlbN1sThp25BZHnHShVRtD05v58XP4LcnQqS3wjDtAMSd
         G+5QFUAS1z8CKxbMMAU88W1KO3pyMGhzsW3vvoOKT8Cwv4lSsVnLubGnGolFrE4c/Cyf
         GrIA==
X-Gm-Message-State: AB4q+uGQWEqlRTOPkkU90ataDe6RYf+YVPlXJyvO3/1VpWUR9tUEuTwv
	NWxtvtZyqbDIGpx8mvhrCx2U1pqmLSiDpu+Gvw0DhfriNrSkPPC9SIQ5
X-Gm-Gg: AZFdTZfDM7ZcCeVW3mb1YVjXhbFqGdIS+UBDRl43MW2RNG3O8Vjch4IQukY4C2yUyh2
	6hfZ7sQqZ8c728+ccBMdauX9PAWDM4ovvf1V19fjZR5/1Cr85RHsGI9CNspgLeo710WIVDTYAqh
	vMlji74WSw4YzpeXtdUJXmnWhSpcAQ8TXSbA8utBth8PmdDlz7SHWANw+IXqY5KPZllHLrSIgfN
	GvfvlK7F825ZCJGYpT6wYzZoDaB3o9a8y6682AbmqzmZvJDd5BgNv/NY2AKTy9SV61NZOjBGycI
	FKZL0KKdOugC2krQrV/fGOB429fRmc8Bn1wbenp+9epbu19lx+TQhpEzxL3/+R++3A9Ms6v+aZ3
	3DM9CEP+q1+TmBph8HvNTZMn/++0UhEfR1hZL+OoLj+R5tWXXI1UaSTT2UEJ7w04R5QDUKgoUAt
	mMuvlU/9PeEPThUAu5SIorOU0v6ftOq8Z8CskbPO2+sFfsJyVoE5Dl26hLgidK9DDuNDQqMzrKZ
	aEtjLYbSzthl+tNXk572pdYsKHv5ORnVe2qvxGLcfnYWZVB9GCCCxu6uOSV0oQpCjFtfk1R17kv
	iBaaFBFqB9pfVl9sHNCwxtxdUGeUgOSpCnIVQLUfdc6BRn8FQ1bxBw1h+cnTiJK/rcNqSqwZd08
	6xLRBrf3ekCZ2w743DxxJufnkk6W59apW5EY2kvG8ZoSG
X-Received: by 2002:a05:6000:2b93:b0:4f1:62d3:5d11 with SMTP id ffacd0b85a97d-4f162d37d20mr3036354f8f.50.1798346785663;
        Sat, 26 Dec 2026 20:46:25 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:25 -0800 (PST)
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
Subject: [PATCH v9 0/7] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sun, 27 Dec 2026 05:46:16 +0100
Message-Id: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Changes in v9:
- arm64: dts: qcom: sm8250 (new patch 6/7):
  - Move usb-role-switch into sm8250.dtsi (&usb_1_dwc3) per Konrad
    Dybcio's review, matching newer Qualcomm SoC dtsi files.
- Base board DTS (per Konrad Dybcio's v8 review and downstream audit):
  - Switch framebuffer to memory-region referencing cont_splash_mem,
    drop the unit address, and drop unused #address-cells/#size-cells/
    ranges from /chosen.
  - Reorder pinctrl-n ahead of pinctrl-names file-wide.
  - Keep a blank line before status and place status as the last
    property in every node file-wide.
  - Sort &tlmm pin state nodes by pin index (gpio20, gpio21, gpio39,
    gpio77, sdc2_*).
  - Drop &usb_1_dwc3 override (dr_mode = "otg" is the default and
    usb-role-switch is now inherited from sm8250.dtsi).
  - Fix gpio-reserved-ranges from <40 4>, <52 4> to <28 4>, <40 4> to
    match the board's TrustZone-locked GPIOs (downstream
    lge,access-denied-gpios = <1128..1131 1140..1143>, QUPv3 SE0 and
    SE14; the downstream DTS does not name the attached peripherals).
  - Drop bias-pull-up on wlan_en_state. The pinctrl state is applied
    before the PMU driver requests WLAN_EN as GPIOD_OUT_LOW, so the
    pull-up asserted the active-high enable before the QCA6390 supplies
    were on.
- drm/panel (lg,sw43103):
  - Serialize the panel lifecycle and the backlight DCS transfers with a
    mutex, so a sysfs brightness write cannot reach a powered-down or
    detaching DSI link, and sw43103_disable() cannot interleave with a
    brightness update.
  - Stop writing MIPI_DCS_WRITE_CONTROL_DISPLAY on every brightness
    change. The init sequence already programs the default color mode in
    that register, and the write cleared bit 7 of it.
  - Never fail ->unprepare() on a regulator error. drm_panel_unprepare()
    keeps panel->prepared set when the callback fails, which would turn
    every later prepare into a no-op; retry the disable once instead.
  - Request reset-gpios as GPIOD_OUT_HIGH. The line is GPIO_ACTIVE_LOW,
    so this holds the panel in reset until prepare() runs, matching what
    ->unprepare() enforces.
  - Add the missing GPIOLIB dependency to Kconfig.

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

Link: https://lore.kernel.org/r/20261215042726.73674-1-rofikcoga@gmail.com

Abdur Rofik (7):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: sm8250: add usb-role-switch to usb_1_dwc3
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 849 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |   1 +
 drivers/gpu/drm/panel/Kconfig                 |  14 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 636 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 13 files changed, 2035 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

