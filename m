Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944493;
	b=XElXCHDY9XK/cb6cR0+x1hmeoD9mzHHS01h7eD3TGxq+SiCLlUntOAe8uj7q3OwCO7t8
	 8Y+GOPUITaGD8OTgj5e8B3CYsSjZ+cMcqzCG6SqCqdnQO1FFApV7DJAYfJ9bk68/8wyij
	 0CQqA5PawD1XS0KCZUhYwTNdjCzNgmHcGIFp66JwDhKBifk3QT+y2pzlAJeHw90Fe2I4A
	 2514nYe7E53EIdt4A1AKQO3587Ui+cLTsHTlgCIF0k1UNTOJC9jBCZdkHeCNk8kUMfr03
	 fE4pPR4m79boV5+5FG6sSdzmcbmZwF8lUDaFZkWwAS+YINlLI7hU2Ukru+X6PeKfOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944493;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o7A7X3OTs4jQXGSbB0zMa8yXuETXPlaJVK/U0i0clS8=;
	b=bYO0/r58a8qJGTPar5ITYAeH7mFHwCK+b4R5Uhs6hPbkC8zBvs0SQjexciPQkt58WdO4
	 y+1g2fGUdqSwjllXGxJtt8GNwZtfD+bxCBn1QKq7m4VNRnCF/FeKk2cWq6b/kMzlfAlof
	 aLgip7sXQCv2qIaAquBr0eCjQkOkhO74fD8i5D20ixYG4z5OR5AI9F4VwE4KnMDb2DJXc
	 qb3R/vUiX6pG8q8gIcEPVUEnkDy/U1BMeJUDmdnSsa3BAHBqJavUwTCpiG9AW74QlUwjt
	 p+L6tHGgbQOwI2dIStIIIwBqBPyvnR9xDpTQAocE4KtRTOfk5VKIQP1Q9gWf4FfGigw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45754606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 09:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45754606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5142619f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 01:28:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944492; x=1796549292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7A7X3OTs4jQXGSbB0zMa8yXuETXPlaJVK/U0i0clS8=;
        b=17A3/87CrhTpfUYAO3uiRAH9zFNGhWzdJ3PU9s8ir7kb2zlA0AvW60WY9alzMk6EEv
         cSjeRdYL/Ngj15MA67OpmQ8HNktASJKMMumCUMyyx0afPURWnKQ4tXVgHs848i9+nCD9
         VDg9zI63ROzdigYVR5fzw44UrypE4ovbSB/xzaqNiWIzbtxM2M0kU28AVnGhEe5I1OEy
         MFHTN0qWY3LcsD2r5a+9Fhd4w2+Dybnmyhl6s7qA0n/+yOk5JYUj07cGDUV9YtvO4tXF
         vGLOUttXmeFrwDNQckYvzc81JEhEC9VipPzZs+l8dSAIx+XyA/E15PsUaktcwyAC0ie1
         LoWg==
X-Forwarded-Encrypted: i=1; AL+hErFe+SRW5/zvG0nGuw2AyMXUFdNMeSYOnJ28l0qdaY9BxVce3GE8Cb1CRXbMck9MBkBZghjTlbu+ZJtN@vger.kernel.org
X-Gm-Message-State: APuU4Z+yVlGz3Ug+RytPW2rWCKR0hVHvEhCqzPV2uGoCC9QFxhA0ERj4
	BqfSwcak1mGeg/GzkAWAo+FNlnU2WkZkS8rByIy+T8UrXf8EnRycxjWsOKsf7MG7
X-Gm-Gg: AZFdTZdSX+qfn6WKFElJfYuLr5ktZbpIMj/hDPba4sIygX1B2KgcrsrAPu4DgztlM91
	eGJvqfKVJP3IXJsfxCs+Kij+o3zORDht9XPGxfSDCKFMbiCQ5RIvIGdFA2rmKr32ACXMljyJjGg
	5Tp87BbtmKQFpVTUGSyQ+DniTOUUt22c/ZxKj7pBKcrDRKXidRZfkYGsEDgyuHVbAoJ5WOhCr8D
	Hg/GyN1WO4tl/XwCvmKHlmq5pYE4q1UtkjjYSMNHcoNjdTN3rUobGvLYVj50LZiqtmo4adI4MFj
	MVSyHDnTZJmbmzhzna5c/t6TsXofDlj+opCpNpx84aMuEeV8v2ZopY+11lhMYlh+18/IRTR4Ter
	29kLsdFnyg9IQR7nNfszmNXrqlYe3mTBfUYziIHPBPl6X71lPx4LknZ84KLLe7EFye6XVVZDfS+
	ve+9yRQKBB9OUHbBaSwpWEcrIvuU0YzyIy/ZGMJNTQH0uDTrAWn0Z/hanK+hDSegKxI9XH8WMwx
	ERU6tSvwXR/lq8Md4Wpdv0XEXPR0xrmd0jI/wwidXsgcMg3WLsES4VREggnJ3842KgIsJ3A0Qnn
	Q9fPeNgzCiNnudt3grdHsWBMBjLk11tBWvmdrgbE6kkrmbWv2FdYqgGz/SWbAVfpm7r4uwbd+CU
	oONm4j+LcI/N1iqFABiH7UZxq
X-Received: by 2002:a05:6000:2990:20b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4abb400bb25mr44168695f8f.36.1795944491591;
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/9] Add USB support for the Amlogic T7
Date: Sun, 29 Nov 2026 09:28:01 +0000
Message-ID: <20261129092810.146043-1-tanure@linux.com>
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

The Amlogic T7 (A311D2) has the G12A USB 2 PHY, the G12A USB3 + PCIe
combo PHY, and two Corigine dual-role USB controllers. In the host role
each controller is a plain xHCI. This series adds the host role for both
controllers, both USB 2 PHYs and the USB 3 lane of the combo PHY, and
enables the three USB ports of the Khadas VIM4.

Patches by tree:
 - phy: 1, 2 (USB 2 PHY), 7, 8 (USB3 + PCIe combo PHY)
 - usb: 3, 4 (controller binding, xhci-plat)
 - amlogic: 5, 6, 9 (device tree)

The series is based on next-20261127. Patches 1 and 2 build on the S4
support in the phy tree ("phy: amlogic: meson-g12a-usb2: add S4
support"); the T7 PHY is close to the S4 one. Patch 6 only has context
from the VIM4 thermal changes in the amlogic tree.

Notes for review:
 - Each USB 2 port has a small block of control registers (power-on
   reset, host mode, PHY ready) at 0xfe03a000 + 0x20 * port. The vendor
   driver handles them in its PHY driver, and so does this series: they
   are the second register range of each USB 2 PHY node. The USB 3
   registers of the same block (0xfe03a080) are the second range of the
   combo PHY node. No range is shared between nodes.
 - The controllers can also be USB devices. Mainline has no driver for
   the Corigine device controller, so only the host role is supported.
   The binding already includes usb-drd.yaml and the board sets
   dr_mode = "host", so device mode can be added later without changing
   existing device trees.
 - The controllers report 64-bit addressing but use only the lower 32
   bits (patch 4, XHCI_NO_64BIT_SUPPORT, as on R-Car).
 - A warm reboot left the USB 2 PHY stuck; a reset pulse does not clear
   it, holding the reset does (patch 2). The combo PHY gets the same
   treatment (patch 8).
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested on the Khadas VIM4, on next-20261127 after warm reboots, and
with the same patches on v7.4-rc4 also after a cold boot:
 - USB 3.0 socket: SuperSpeed, 101-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

next-20261127 does not boot on the T7 as is: since 8954a462e433
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, because the T7 firmware answers
CLOCK_ATTRIBUTES with 20 bytes instead of 24, and the SD and eMMC
hosts then fail to probe. The tests above ran with that check reduced
to a warning. This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Lucas Tanure (9):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 8 files changed, 432 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.56.1

