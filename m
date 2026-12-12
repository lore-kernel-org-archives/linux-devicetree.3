Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071459;
	b=mo+tt7NZYdGOXscXzKouiJFCmYN5vcH3yJYT9rg7CHjNJ6W2WyFjcDeh5uahjHIXICW1
	 4GumswxUSJQvcUTgRwZxZPWAg4SPMlkdgaoKBT93v1CXMNvqTUTJ7wOnmo95iIKqmfhVc
	 VPPNbejAIqfi8ua8RPn21XuUVHJbdADDUZp+UeKtcNu3Ts89W/dv7lZIlAMCJUPh/BY+i
	 NAaIfTMAx56IozIy2DJiZv65jV5RfgAAbNK4kiRV4Pbbq2L1phOWHXxvY0K6vYhY0PiTX
	 RqPvyExa1cE9Gq9B3xZ23jSyFKg+OSoxfnvkq6TUG8VuUd4BMSyraRLc7bqv1BvOIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071459;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E4ampjZpf0dgjznGu/xo/UlgzhLMrl7fJ7HfOn6RjkA=;
	b=coBr3flo92leuOkkm85hnQxsgIpgvAjRPDHR3iM8tJSUeiEfGr+sVgsXibocyMaG1XZB
	 8ArR8UTJ8kVIADxMoeyAAxKoab1Azrg/17frVyruJnqgAq7j8iFBHcHyu7RT9hoqvNuuC
	 2/rYi22t7TP3/sMeUI77M3RGBFF/gaYnMWSggaBkhub5Be2u+pUIimysilv+Tvk338yhu
	 5TGn224NqpbEBMlUMlGB969GiPoz073yaiVyPpmKkbbwNP7WOb7EAJtaCcu4IZgxBUVEq
	 gcI7/v6tcYQl+tULvA2cxWC8IILAsml0M2t+rSbM5nMFu0Xsb9Vi7Lj0i+0N1Kpwadw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39647606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39647606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so11194185e9.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:30:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071457; x=1797676257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E4ampjZpf0dgjznGu/xo/UlgzhLMrl7fJ7HfOn6RjkA=;
        b=gezf63YLDABNcnuEtaa8HCWVnMrOOfjcj+QoX+cwlZtHZyTwWqoaCMEFhARDyjSZdT
         geM29aMJNL0kLkdN93KUXaTJB+VKyUKcO4NPZP8HWuqRDLgIIh2GpWLLtZB5rpL+T81y
         Uju0kTqZ5PtCXiVghKXjns3hDxTE+7ezTuI63RWfX6zQ8jIW/i5/FAg4be8UeIPlkgBT
         Rswat1ck+eY9AiLI/RTseL6iOceeF0hOoNEQuSWNWCUdHHFMFOMqOtu3b9H+Lbp1MJTY
         j1mpj+Oo6s4W4shhSP1La/ZO9i8uK+UlKMKVxQkYSEZHF6+XevatJBfMYCjwKVrG/rsI
         U7jQ==
X-Forwarded-Encrypted: i=1; AL+hErEH9/XFCSlZ7XWLCKLznYEthgweNLxyqpa+/DRjKfmBXXlqw3NXKZ1lG7eb4ccxfj7Tmo4m1oGyrG3g@vger.kernel.org
X-Gm-Message-State: APuU4Z8CbMyJnDcfkoOYayi7gtV3Y1bl+sxTEHGxaCKRCihreRrRGTIt
	xNGriMZOsTVSZTTs0i0mRXFu/pPL8c1PWe0r4tkI+0xmKG/z8mM6iMys
X-Gm-Gg: AZFdTZearI8ZQw/Er/v+IDu2c9HleB5HAcfZIc17OX837x5+T8fFhV8KLJ4Ih8dLVp6
	hK7T/wp49Ic/Pz6U9IKmZ6J4vUTTVONCL5jgCb0uEvXrYDjE7zFFD62oS29dbIYAbnI7Z5YQcjE
	hlq+gBbixfGxPQUe7f5mVVS4FVJ8u53N5PN6c1ji20qxGn46qT+K9SHSva4ATKl9no1w28CX+8m
	8BZMO0X4Jtdbuh9D+vuvtKsrLJ7aVPQbXWZRleHkBUYiOrGOGoiAEn3lZDq/kdGmkDAdIVaGoIQ
	wf9zWld1n+ataAFcnF16iWc8/1BFm0TABo2ak0VQ+vo2Tcg7GrqlDxGRR/cY+G889KAbjFxHGww
	r2wg7eZ5HRFRaHUgydy1nD4OozhT/h+9rofNv3oyXNeOt2HxW+Rny5sFRSlo7zYe8ozokCod3tc
	QObk+Pq8JbRB/aBaZfuySQ+4BsyxPBmoBJ1N4LfoTzdZFav9hax5eeHm9z/W0wbCEaavfhcM0qa
	cuA6NuBQWMS53uQQUIiyKHSiSUuM/YxZs2Xmk7UCmnfrpQRz/pNr2tLx4HWgcMaIrbwQ/Gfs0vl
	3Dvdpuwj3NlTEHCIj4cLGhTEBQPtFgG8Z/KNwmpV2l+k7OPfe0B5Bn3tFYeoYq0TyCxiBanrcZb
	298PY+/BFzr5T9cD9YwS04jl3FP4yQcOfu6LCddO2eRS0hg==
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr23235575e9.33.1797071457309;
        Sat, 12 Dec 2026 02:30:57 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:56 -0800 (PST)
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
Subject: [PATCH v2 0/9] Add USB support for the Amlogic T7
Date: Sat, 12 Dec 2026 10:30:46 +0000
Message-ID: <20261212103055.170862-1-tanure@linux.com>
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

The series is based on next-20261208. Patches 1 and 2 build on the S4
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

Tested on the Khadas VIM4: on next-20261130 without clk_ignore_unused,
also after unbinding and binding the host controller; on next-20261127
after warm reboots; and on v7.4-rc4 after a cold boot:
 - USB 3.0 socket: SuperSpeed, 99-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

Changes since v1:
 - patch 3: clocks before interrupts, and power-domains right after
   interrupts, in properties, required and the example (Rob, Sashiko)
 - patch 5: the controller node properties follow the same order
 - Reviewed-by from Rob on patches 1, 3 and 7
 - rebased on next-20261208

v1: https://lore.kernel.org/all/20261129092810.146043-1-tanure@linux.com/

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


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.56.1

