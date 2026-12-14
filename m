Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797230537;
	b=iXtvEnYkmhK+8pEBgUc4cqCwphr6vOO3lkCVIG00nUqiPJs8rymuzG6MNKoudpHnsph0
	 PIt2Q9+7rzYNyb6v1hB+0nVTs1Hns3a4nkoXhQu6lHCpC06eautSPcePHQeM28Z90D8N/
	 igexoOppcGsy9IwCE6Rq0fNcZLwnxspptDNLE0yXA3+zXHJvecySm+pGPxdvcrZC0kd3s
	 ++fbf46rObm6p7hh6fRYBPigQ59YMxOX4IC5C/KtaQIDzzuP1tjOl3BOZgM/vOu3gJkk8
	 K07imXjK9t5b4BFhJ+u/372va4yj1+HvO6sKFh48y2GWdYD6Oxmgt0ov66Ogqm5XrLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230537;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tA4X1o0GK6Nj33E9QeMqPdY1QIBfTP8Ez0OuHUlonAE=;
	b=Kl5XrQs9doqZ4E+ChVAqkbvHUS5WwHAEOkKtLK3C5pyDjuo1YWjjHP6MAfTx0aFk1FJP
	 YGzEuEtIPVgAAhJNiw2UUAWEbj0Jfhz6CbQIJaUgkVashx08pTo0P9VIHCRss16XjDpb5
	 TCRgR7IvUoLZScsY+RNnJiYVfaC4uABZfmTOE7a0jU6Minrq63+W1+7ear9WrNFMMIpPT
	 rLxrRos4ez3fKfu5dw0vizeMUjKB2U5CvLTd1D4qWrJ2UruzIGvJzPoVpf2Jc42duK2cT
	 T/Swmp334e94ObW7wazJvxpsOvVWhPIteDBYtl3l2wvGASnLEegcF4JH8ZuHiJv2MRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghZwWmAd;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C033A606A31D;
	Mon, 14 Dec 2026 06:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghZwWmAd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230537;
	b=MWNexrQ7CHCseDIos7MB70pNDQHXkjAvSBriUGXYgZwDjChovUu2nCTy2M7EcX3yzK2z
	 SqiPtWLzB1V3BEcVQrINonFc/THH02UYotKpKRvUjjrlFoa1nwcycK0LYi+piq/ttDB3n
	 totMVM+U1v/bPFNRves3kzWyJv8rLRlDiMAuS5VpF9PvP5HCnp4FL0j+c+xOgK2Gz3fGa
	 0mEcwi8eBQIcHz9LTiYmpErP2084S0wCCeuN7r8z0xS81PehGoH7mvswA+YSl20rh7lFG
	 n/VNzSJjZEGJW4cof7sLQWjHyWeycx7b7gUM6DIhd0K0/k99neu5sPNmlbFNwXgOJrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230537;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tA4X1o0GK6Nj33E9QeMqPdY1QIBfTP8Ez0OuHUlonAE=;
	b=O+/4IQI89ME0Ze+44x1/bmjQSy8jyvoxYHRYXbn9LqT1OxJwrk5S67RLHskzUep2zT3Q
	 1cBIHV1U1pecdCRxic9nXdY0AqWW7TyErxmgPNu5bCYtbecZMu3uvYnSbJ8lxxvH6aXPg
	 67H6hU81szkk4uHdfaFqMeLyoCUXjiqH6pTYR1PUbCOLRwJ/pNkGFpHhiWFvtvi2Dil7Q
	 pSMn8qSr4W7lUy4qvMoOoh+NHbSaPoJFhU8bmOm8QnichJeuC/63/RtpfKcucMj4m0Wih
	 1X5JEJ1liCPyANAIzuzEaIIe8TMpxhUjDHUn77bagyy/oz07EFtcQ/uzI3auVWaNycA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A16571F01563;
	Mon, 14 Dec 2026 06:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230537;
	bh=tA4X1o0GK6Nj33E9QeMqPdY1QIBfTP8Ez0OuHUlonAE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ghZwWmAdTy9S4C9qFsxApGuIjvbPSzu4qTSujfjrKkSvvq7NVXTfPksItFvDHT/Op
	 ueysGGQ/Eb9uFMXx+uKdej6bFcAIylD8Dhw00udZp2KMfJIRVMvh9uMZNL0lNa6OYI
	 5mvV1gQ4LudoZ6DflK2d1NCMVsyFhUUor646aq2KuHf1tt/w4FRAWXoioaHg4Gim/Z
	 p9uCcOSYHgJb2cEJbVCmYp8Vy4UPqSBilO6na64stu7/pUBq6OyGdoXcZ3IqN8+IrS
	 PzgwBhokOCkUVGx65Fwu+AnOb6jtzOf9revlzVR9By7vEZJ7IxAO4TpvKSQoJcRcTG
	 n96FOBDhhw3Gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00137539DD;
	Mon, 14 Dec 2026 06:42:15 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Date: Mon, 14 Dec 2026 07:42:14 +0100
Message-Id: <20261214-b4-montana-dts-v3-0-865f84ac41c8@proton.me>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3SQT3dz8vJLEvETdlJJiXfO0lBQLy6SURDMjAyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCPf1OhcgAAAA==
X-Change-ID: 20261210-b4-montana-dts-7fdd89bda620
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230534; l=2736;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=EU+8sY6oGlvXDHo1P3MSBW9NW1jG8FNdmkxijf6TM84=;
 b=k5unxtrRgGRQDO1Ixzj+S0gd+njKl9MjmUXCsqlYFGj0bSooi9v3kAxa/Vih6bXSPfQXUzdIw
 d6+806DjUijAbjeRo9YBpQ2G4WVEhJ4x5+e10CPAQ3syXWamhwl3Ucp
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

Thanks to Konrad Dybcio for the v1 review and Barnabás Czémán for the
v2 review.

Changes in v3:
- Link to v2: https://lore.kernel.org/r/20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me
- Add qcom,msm-id = <QCOM_ID_MSM8937 0x0>; (via dt-bindings/arm/qcom,ids.h)
  so the stock vendor bootloader and U-Boot can match the DTB without lk2nd.
- Change &usb dr_mode from "peripheral" to "otg" to match usb-role-switch,
  and add a blank line before status = "okay"; in &usb.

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
 .../boot/dts/qcom/msm8937-motorola-montana.dts     | 425 +++++++++++++++++++++
 3 files changed, 427 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261210-b4-montana-dts-7fdd89bda620

Best regards,
--  
Devon Openheim <devopenm@proton.me>


