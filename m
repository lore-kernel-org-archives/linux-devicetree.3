Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046691;
	b=jYa13x3Yr0HQAMXCaD+p2gL2c4Ll3Bm9FdMpR1wx5X0fA1RspX2oLTA1YEo0YhEAI7/3
	 AOnf12lrODBTFKY3XKrssXg10Lax9F8BHA1HyMShnpfKnSaWKS1nBfNTBS9SUL0zOb7n6
	 0MtQLe0lpcHJADFf3f4M7Rk/5fDvFTZV4Wyuqxy1hHrW0f/wGyGUzrUFApmRp56Le6RJ9
	 AzP+tv8Pm7A1/ryfZzUfqWSPeOBGM7P01Isb7YYjwqdTc6Y8bIRIBUWJrE3drdhlejRcD
	 hu45sGdBrb5t5e17RjsIhG7gTbS8+JyAn7jzkuc/xmFEwRx4AMc4RnLn/Cwz6UWkzLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
	b=i/uptc8zfThtRnwMC7VV+FQyGjRG3UdHRWrZx4sa1AhYpmOn7rHZGKqtgR0Q01GGYbP1
	 kbyTG/OzSpFdAVUkzQRfG2v2CNcPca/8wCNPdnMnFEeR2UDginJsLL9Sy7j4xwU51VOgD
	 pfaGnsKjuaw+/wGzO8+vf3cU1d1zLticlgy4iaoE3B92E5QamNySdk8rydQYrAz5t5/XY
	 xyoda+CQiomJvXDXr+zC3Xlc4VkP9sRbTmM7L+/oJ2+A7L4OL1JAtlO/AAj7+x7uvvGDN
	 IfIzXM5kRHA5aM76+3buK3x/jqoMY5vRUkQgVAgc0ShvgudSI06b9Bj081r1OIONfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCrwrNUO;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAA7606A32F
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAA7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCrwrNUO
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so815948f8f.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046690; x=1797651490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
        b=nCrwrNUOaxT+ASauAij59Fh7QzRrrbv1wEsKW3/Ssq9GS/rJlAGkUOdR31Sgn1K+ie
         GkLvE7pMjF81uDUx+NEd/emTfOw+aQlVGM5GvUr9zgaIV5JF9DJP1VgdvX70riofiLZU
         RKLJ53wPGGs8iN/e0RAIgvceLcUPELrYC06lPN3ApOrZMme1ip9XbLIbm6JZR6H2Gp9e
         vYH+ZUw/vyYXZzYaTgfDXGRtbOZEMDYsfu2+vxvBAqG++ZjifZ9pD3WKTuSERl9KaSpl
         w9/b776QOdhHuHWY5fRN/AkFFKz+jGT16HFr4xsprabATgmlHdJGXp4rtZEpRzbNBjJT
         YQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046690; x=1797651490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UAidEsAtGq12xdThsnoTPWbWug3VU47zLcpNZeA3wU=;
        b=pXxRu3LAmARTPedmwk7yg/GbP41iurwxvDUrZw7SsQBYuFY+M5zzoSMmpmL5Ax3oCg
         26iiYclLpea1rjCfvJv9Dyb6aeHOT9MJsBSU2YKEwad1J77iq2r2dHdqyam8dhDVCz1m
         9DoRfqFuqhqqfnJdP/H2lUKBHDXZtdk443F1mGT6hdGTPt5Qt2LBagjan4hkB6mB7g2U
         SUfsxJ6CDT43qw7jLg3n2+q4BFQNiewDauddkDRN0jlDEyfb4ZV1mZgsWKFpHzIlr6cI
         yAQ6+tnRBYt8mnBq6Gl0vSYgun1Ouwe9Ygd5lhH5rXFufWPhchSXDI7wK3jtXE1/1iTb
         Y+tA==
X-Gm-Message-State: APuU4Z8VvXrATpX+U1a6OugyJI8l7Ee7T6YTC1awSgYCwYR1aPGmptO4
	lqYNUrgfLp1+HxiWVxtFbxbA/T5bz2DpqBvRI4F4+CBtWMTTDpvNeUb0
X-Gm-Gg: AZFdTZfjoSrwxd2qaGMi4wyAJ9/eoiletMw4mOjoGBLFOnCYahJqNWhhX5QhOx1wTjv
	eRVokv8J1Rk0Ni64kcgsAM8wbWNC1xI6h+0KOSiDHWe7y7lKFOZpcayrhTFhRu6FgSGpczPuTel
	XA2tsW6ju36Rlq8sKzNpNeAd/uspWdhuMqVz2RrqeCJXsgk0WcYANWEHW7E8oiFwUNJfSirBr4s
	tbwye7Q9mapLLuIRZsdLOags3tsK/+kwHHGMF3XL1QG1rkrIkSqoEStdJFQozVB4IPFQ9numsmI
	A1crGnrLEqtSo1aDKcXETbn0PdU/pNNWaklA1D2FWfLDiJ7gy1VN8iJO9u/4VTd8GBg/JLsOiml
	C83SL7U2gvxqTP39Fctq8xf+4M1pZDlKJKBHsIq79ELJFgryO/F/56sLnyqXEANfbiOPB7ZXiK+
	iMcCIuDxZbZlK9T6HjXj+0uwh3BHBu+baViVwjRDPlX8DWBjwYp5CY2miNs25X9ezw0V68G0rBc
	XZX5oZihCAgN/vc/DMBXlCH11keidj1TgO2BUbrXfEjMWoOZHT0YN5xQgbzNqpty8cP2J2hjq7y
	CvROG5Lk+iE07tLAD1J22Lg+Sa7nrLeOuCJnxdMf7fThf9MMMv+EAv+cot1e2CX4ThsG97anyed
	7EjwZqLad/3z8rP8VF9cOJLsLJg==
X-Received: by 2002:a05:600c:4e56:b0:4bc:3200:f773 with SMTP id 5b1f17b1804b1-4bc3200f8f3mr24529195e9.10.1797046689421;
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:09 -0800 (PST)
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
Subject: [PATCH v7 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Sat, 12 Dec 2026 04:38:01 +0100
Message-Id: <20261212033807.32422-1-rofikcoga@gmail.com>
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

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Panel and touchscreen bindings, drivers: no functional change.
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

Link: https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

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
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 829 ++++++++++++++++++
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 586 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 360 ++++++++
 12 files changed, 1957 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

