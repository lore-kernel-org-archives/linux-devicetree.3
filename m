Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075258;
	b=AC+uoiEwdeGCa9U2paP49u+//BJShdMn38Ri0MFlSszEcRV5QtyAwa0R40nVTi8YdlLo
	 K8JdIl01e+8gu+7GltpsHFkRSb3wbLllRew8OW67I9Lhs574cX4IrSZYACsXkF/2xtxdO
	 hi1S7DaSYDJltGgJCB2xGUVtsABcz5BuUxE0zNM6GVGiFb6UXSBELWO9BRzKZocM+cHaj
	 FJfeo91YV++o+Rvk0k0f/bvV66546qtUtSb5FvIckzrMCuyrUHX1FxgpPNHrbdkgZj1jw
	 fNtxeDu33iqiYDeJVqYyjHzk7pSCCFUaQYI4bWLdAdU33c2utmW736aDJd0YU3kX48g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075258;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pX64j7vATPoNshvPLzydkGG2AIKH63C+Sf9b+PF0yP4=;
	b=Q0lnfZrd52htN2qVhEyHbADqbvI0srKkeVe8fFUO7AoldCLP+1tVcsytXkQMZfNv9Gx5
	 rrme+45owG9FrVRYQaTty0NGIAVCHRY7CNlBOPmM1gowVkvUo62AhA861L8O66mvzjeok
	 xA/w5XjDT49+zpUrWSx3Zf323oU+KtCFERslA6LO5S7AdbIVUEa4AZ3sehpyoWcSMq9lW
	 lmW1i5wtf4jQlMTd9GSvCC0q6lLL+Sb6qBZXXyXHgdo9xyqigOHVhb3kr6DOfWf2X6gdE
	 kWl7DT9+HXhdl7BWazqc7luSgHxBFZdX7ZGMd6LKPBu+bIUsmlFCNq5lBMxkKVKyxSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmvWuHZp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9428E606A31D;
	Sat, 12 Dec 2026 11:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmvWuHZp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797075258;
	b=qT7cmhw0v+TJRi59dtWiHVyLdj4J3Bbm8GoWidwLQF1r1nR3hdVNAqEaysVPufSLBjVh
	 fxrawDIzB6VEMaanaRUne/E/3Y2jNDEJN5SID11RO7T+U4If/+EV4J/CQcHUjQvK5gzBw
	 AR7AWPQpAs17ZgwUTMyE344lNGoJ1Q0muG+YyOji4piLn43ytf+8VXvS9RsMgyEhAQfEo
	 9m8sTjnQCKf6PxTLyycDKCqGW+4z7cp2P27EZqdj4XfNgmnx0eZ1NFsuzr1pnyF52yuHT
	 TB+0XVXhxy1HbtVYkIrAIB+QRSnLcXrvY6m9jHHiXTOiGO4bMfAPcyBV6WCpferK9Rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075258;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pX64j7vATPoNshvPLzydkGG2AIKH63C+Sf9b+PF0yP4=;
	b=SPJPuudGRvopNwa71DMxR59d7hQgVeEJ1htOlBENs7Ag8q5iTBWHZ2YzYh2wiSlawF//
	 5Csbh7hzVyWuJK9suGvaIbK71eofxFgrWL+lCKD/XSRGvz+K/ygcmRAJZb/Om6nM9V86/
	 7a4EUKMsldXDQLjGmG6I2GYKTG9A86KGQxXn7ah01YVNtYTFfvEqIVoUGvoJJ9IvQOWWu
	 0zdiaEdBJZDY4sM5WURu680MuZqWrghPKxIXDFvgylh2tsPDLpYfPjDcGP/RuItsz2pkL
	 +MPzh2nbRYPecoUidWZbdpQto6S1rExN5xb0ZY1QNeanBX1JtYiQ40M3Y54lVLlP9cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9411A1F01562;
	Sat, 12 Dec 2026 11:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075258;
	bh=pX64j7vATPoNshvPLzydkGG2AIKH63C+Sf9b+PF0yP4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NmvWuHZp3lp7dQOVS+SWD0/YpnA1Ym0hr9f2Y5/4ZwuhfFsMdCp5yL60BpcPEDJqt
	 CPpHzynJUT1g6tV6dFcgOa3WBeAvYV2jyBO5vBTlIZ1wJtu4U+D5ujEOluUwjgGPzw
	 N5dUxaquL8vhfEPHbFOm++6ezZhSur4A6d5Cx5gfwyPlC6a4xW2xPzcruPGEfLbFpr
	 KBXX7/6qnvUhvppSNqmEnDSvke3gDT6lSk/Uek7rCa2yAxk+d9MlLPZw18I3VINHpu
	 du/KcrqPdKKNxduXlsPxvqI5V+tKWP87A71tNfUitTOEyylanU+jSGC3JpSb9bg9Iw
	 7mjOi44KM3ksg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E616552E1F;
	Sat, 12 Dec 2026 11:34:16 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Date: Sat, 12 Dec 2026 12:34:15 +0100
Message-Id: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORvogky3VxEP7ZJphHXSVBFK3
 91Oj9/h/wuYJBWDqSuQ5K2mW2ygQwfz3ceboHIzkKOhp95hOOK6xeyjR86Gp4X5PAb2Azlo0TP
 Jop/f8HL9217hIXPeL1DrF/BIVEJyAAAA
X-Change-ID: 20261210-b4-montana-dts-7fdd89bda620
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797075255; l=2295;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=rrhvQMJGiNKK9MQDy1rTrGmbxr4KFhJOT5WhJTXc4dA=;
 b=ab2GhfliWp4Av3bY3F6RDtykuN1KtJLpTUDas6F64katK1zOfaPBRSHTMruucK36HsNaN9zdL
 g8fBM36lgIJDu5xkWtvUeR995PPspM4Laf7A7Jm1obQDSjOZ4IEXxLr
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds baseline Device Tree support for the Motorola
Moto G5S (montana), based on the Qualcomm MSM8937 SoC.

The first patch documents the motorola,montana compatible in
qcom.yaml. The second patch adds a minimal board devicetree
enabling the PM8937 regulators, eMMC and microSD storage, the
USB peripheral controller, WCNSS WLAN, NFC, the Synaptics
touchscreen, the Lite-On light/proximity sensor and the volume
keys.

Panel, audio and modem support depend on drivers that are not
mainline yet and are intentionally omitted for now.

Thanks to Konrad Dybcio for the v1 review.

Changes in v2:
- Link to v1: https://lore.kernel.org/r/20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me
- Replace reg on simple-framebuffer with memory-region = <&framebuffer_mem>,
  drop the @90001000 unit address, and drop the invalid stdout-path =
  "framebuffer0" (verified simpledrm binds to chosen:framebuffer on hardware).
- Rename vph-pwr-regulator to regulator-vph-pwr.
- Document gpio-reserved-ranges = <0 4> with a comment (FPC1020 fingerprint
  sensor SPI on BLSP1).
- Sort &tlmm subnodes by ascending pin index.
- Replace linux,extcon-usb-gpio with gpio-usb-b-connector and usb-role-switch
  OF graph endpoints. Testing on MSM8937 confirmed that dropping extcon
  altogether prevents USB enumeration (ci_hdrc_msm skips
  HS_PHY_SESS_VLD_CTRL_EN without vbus_extcon or role_switch), whereas
  gpio-usb-b-connector + usb-role-switch enumerates cleanly and recovers
  across USB unplug/replug on v7.4-rc6 with CONFIG_USB_CONN_GPIO=y and no
  extcon devices present (note that CONFIG_USB_CONN_GPIO is currently not
  enabled in arm64 defconfig).

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (2):
      dt-bindings: arm: qcom: Document Motorola Moto G5S (montana)
      arm64: dts: qcom: Add Motorola Moto G5S (montana)

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 .../boot/dts/qcom/msm8937-motorola-montana.dts     | 421 +++++++++++++++++++++
 3 files changed, 423 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261210-b4-montana-dts-7fdd89bda620

Best regards,
--  
Devon Openheim <devopenm@proton.me>


