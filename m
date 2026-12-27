Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355749;
	b=JMPGP5ycConHODTT7SAlAahJKtao2E/fbVmZWqrwHPG27Mcw0r0RCC4WWZ1mbf5W66YA
	 g3WvvYC3iI/YfnqENjrTAtv3B3q0Gn4QSo1DtMzO3SEPt5RtjkbgIus2P1Ka3YreQEjr/
	 kOVLfthWKfCnEBPSL8wRujK82kh1gD+SAQdlt2Ko2C6uBa0aCPGnilCOqr4nf3cNdPSYu
	 psBj3RY/sOsa9uvvowqkYtqybxiFQk300XhUF7Nqv7dP5xmqK8d4X76w1lR757vpVE+ch
	 vpTRz0MIsy37MQY9lOLnvcbqLhQamXJcIfqMgn15vTr1FZars+gWY90nHZmGmX/xM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WpQ0mCI74vkDbg4e6srI3VylkPhc5ggztI2CDHVoDmo=;
	b=P0vQykRha4KClspZND/+EUxB6+k37g1e+4FD3zVfD0xmPCzuj82tEQvSRBKqYWXTD6GZ
	 iYonGqzItXPKBakE88XRZpH1gCQFt+njPGRCZdcJLZMCaFrFlhLCkVXEn5mdIOhTTBMft
	 nYhijzL2X/y+x0rlGbW3TyF3EheL1iTdWF+wuV8F3wcqd6iSGrzabTf2sF8Bw5FzmmLF/
	 rCU7MYE08292HiqzgTteftBkceSb7huVjZd9Gnl2HehKZ06rdLcXXtsK/wwLOMq4EdSnv
	 pcKKZTXeF4DugYdFtaWFV7NzBjw0kD0F8uxMkubtSgwBr1yGhB9GzAduIN9/BzSjBlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHrwlvya;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0307606A320
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0307606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHrwlvya
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so41125515e9.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 23:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355747; x=1798960547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WpQ0mCI74vkDbg4e6srI3VylkPhc5ggztI2CDHVoDmo=;
        b=GHrwlvyaVo9Q4Bzgd5OSzZf54Oat2IlxOG1EBtD3SU9OkvHs/YiI7muKAfQ0w8ORHs
         hIrnz6mlEcI73omv5E3r+gorsIficdMTBBKJsJuEEyDTSYDTChfZVJ3j6GbajnW+71md
         fi5QsTwQ3vhavAX2XAyw2nLqrZuHHuBXCjdLotaBrnAc3YrU07Ju3ycnJ8fhOy5ewsjh
         GH9g1nwQCFeXjTdFbzQPqTzXyN5118jrtn/KVCPCA8EcgSuqO41kQediRwaXQkksKMt8
         E0xKMdMJzKF5hmq+Bw4ZYuWQ8YJKZUi+MQDR/T72KwYVFLuALVT1c+ywGta+6GNjKjZB
         lV5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355747; x=1798960547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WpQ0mCI74vkDbg4e6srI3VylkPhc5ggztI2CDHVoDmo=;
        b=w5Trk/dV5CA700TXpvgvzH1jG2MOGBu2H/Gsvqla8xlxljQfLgRA69QuHP15OV55O5
         uGDYHVskw1vdr28gCVxo6x/eXMZau7Qb16xQlFPtpFg+zJCUkU/3xeVCOgVPgSEU8NSS
         VYYJcypUZXol1VfCs1EVqTvl6KtvluRtoXqFyB7Sz21izxflOZrkgx0SfS7EjA/PdQxO
         MI40e+ji9JDUFryLqVWipyOpvZ8C2ipMcIzErpy1kMZZiVhUSRF2kNX9ROgV5DpJ5g5W
         q08RlwhsiRLTspkZemvWJg6jtlNCCBTnlDv+Qp6mnEhLXrIdiMjjtaysCr6s+JhUEzbf
         fOng==
X-Gm-Message-State: AB4q+uEmn3tcHbMZKBj2e2DSE3nKVIRJjSYjVgMz1oSjp26PVd7fr5vI
	yHvyajdBBi/seIMtDOZSzmyAM+2vPvHaxEGkKRqj0GUEBXlS/V7H6rFm
X-Gm-Gg: AZFdTZfW/KwoQYpy8g/pKSUIVe6GK5j8iYMoilZC+x51h3hj8hgP0hBdL8BUCFnAqLa
	hKudKEn4AMk0YwJ6k6B6XI1rl0hpV870ym8Vxb4wfqhVk/5fub3sJ7WHcbHzBJgHAI/zaY2sqb9
	EfufEFyPgtq2oBmx0rIQ+mYauI5WSQlV/5CdPYPogRzJoK5PGx/c1KbLU4xuIAuuTId0K7J8iFt
	zUulwLFHTq/p5MhI6qGCjVUmOisZHOSXYRv8pfhbst+rQH/W5DoKbD3PckU+On7opZ15y25vLS6
	SeKtI82AAUA536c3hfN+wBmd2hb9wKgTVEokalQqKj7Zq6UOVr1DWGYsbZx/m4Vt4rkQgSFe9Aq
	Mo0W6eHWnxjOkixTS1DUGpPC8V2Nzs9N2FUJD/QCTnNVkosRcMOaEsj/35SoMGsU2wxbuEVdrXe
	6RBcfULPXjkvCe/uT8ktV1EqOG74Fkhqo/uypenB57/qruinGkQGhyrcpum04OTB3AK9hovKVc1
	jUEKvY/FK/PClVNRqd8pN8X7OmILWR3bkjnX6YC51DfAicpp33HqzWaGHAvu04Wwe05amrpAzOc
	PD7sMYRE2YMfHt0eGhE5QjMKYS84ptAo4ol+e+gWTeUq99xiD55TkxCpNTqmSuiXxJUcJZFb+L3
	nGWiRkJXRem2uGvkrhRlURdc+LZMxVETxHkwBB3UU5qJM
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr207400475e9.13.1798355747208;
        Sat, 26 Dec 2026 23:15:47 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:46 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 0/7] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sun, 27 Dec 2026 08:15:37 +0100
Message-Id: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Changes in v10:
- Mailing list / recipients:
  - Fix bounced DRM list address to dri-devel@lists.freedesktop.org and
    add missing subsystem maintainers from get_maintainer.pl.
- arm64: dts: qcom: sm8250 (patch 6/7, per Dmitry Baryshkov's review):
  - Drop usb-role-switch from sm8250-xiaomi-elish-common.dtsi so the
    property is actually moved to sm8250.dtsi rather than duplicated.
- drm/panel (lg,sw43103):
  - Track panel enabled state alongside prepared under ctx->lock; guard
    ->enable() on prepared, serialize ->enable()/->disable() with the
    backlight path, and gate backlight writes on prepared && enabled.
  - Drop the regulator_bulk_disable() retry in ->unprepare() and return
    its error code directly to avoid unbalanced disable warnings and
    enable_count leaks.
  - Switch from devm_backlight_device_register() to explicit
    backlight_device_register()/backlight_device_unregister() and clear
    ctx->base.backlight before mipi_dsi_detach() (and on attach failure).
  - Fix the active-low reset GPIO comment in sw43103_add().
- Input (lg,sw42902):
  - Return IRQ_NONE on I2C read failure in sw42902_irq() so a stuck
    active-low level interrupt can be detected by the IRQ core.
  - Allow COMPILE_TEST in Kconfig (depends on GPIOLIB || COMPILE_TEST).
- Base board DTS:
  - Fix touchscreen I2C address from 0x48 to 0x28 and switch reg_ts_vcl /
    reg_ts_vdd enable GPIOs from PM8150 8/9 to TLMM 67/68 to match the
    actual board wiring.
  - Set vreg_l17a_3p0 regulator-min-microvolt to 2496000 (8 mV grid,
    supports 2.5 V UFS 3.0).
  - Add mdp_vsync TE pinctrl state on TLMM GPIO66 and attach it to
    panel@0.
  - Rename fixed regulators to regulator-s6c-0p88 and regulator-vph-pwr
    and keep root child nodes sorted alphabetically.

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

Link: https://lore.kernel.org/r/20261227044623.20952-1-rofikcoga@gmail.com

Abdur Rofik (7):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: sm8250: move usb-role-switch to usb_1_dwc3
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 859 ++++++++++++++++++
 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  |   1 -
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |   1 +
 drivers/gpu/drm/panel/Kconfig                 |  14 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 658 ++++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 14 files changed, 2067 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

