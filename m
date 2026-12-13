Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161113;
	b=d1naUKxZKxmNPff20Jpmf/tq77w0XWjN+5HhAs2rxpwkqF1S8sp3eAoCJqB3DXJrhe8J
	 Cblm/wJ/HAGFMgPnOMcxjT2U7eL0dKcN+UpWQ1HsWLjZqmr9mOZyh9L8Z0KgKBFykPQKA
	 dirBRDUpi6O1q98c6FkRdFgfr0N8pelHUKnXWiEQJNHMCHTGq0ksA33w5lkLnYry6kQMK
	 KJEuecKqRdbN4JZBhatXADd60IzoOjoO2VaFtDJHHPk/t2LK70vN9FbeJMXSG9iAvbbzu
	 7/fNvR6SyaGIgp/lsWxnYvzaOY294jz3iZNmcv0b6YQUtv/f4XBKNeULnt7PzJkOxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161113;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BxRgZWhwHsxiDo6fL2qQK6YO25bSXa0cq+1/gpXK8NA=;
	b=K5wf46Bt2NQ4CKnh9JfOugI7uH20rDj0iyadfAWUVEBP9VD6JxxqDvQgN5KRNLZAzuUV
	 rQ+GL58nb1b+4y92IuIGgPxQbz1igP8yxNcAX0iQtGHEP7BqR+x/NTfrx37QjaxM6nvOw
	 CDqOPMUbrM/LqEfyPniLrE1r4xhu/016yMbPKmPQCvySVetoZVrSwR67iPPdsKZ6rR3Sp
	 M8K2i0huwzVPnWXM3se/x0mysp/0xtS8QINgBE08qVmCNluh3LGp2AZMWQnBAcjWmy7KX
	 agm0Hez7EDYj6BEniT4asXmpKwxa/s6a1TheDiE4d1bGnXRPK8rGWMA5OuYmlaGRttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0185D606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0185D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1563707f8f.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161111; x=1797765911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxRgZWhwHsxiDo6fL2qQK6YO25bSXa0cq+1/gpXK8NA=;
        b=vtu4UchCDjKhmqenyMMnBJXtlNHkboZd54PgqaNsw8CDsHdu7mDxyEnTC69QSfDGDA
         hnno9pH8nWflivk3nvg3zuiUZe1qtODB3DptxS3xR5qqqc9ib00vwrImdNKZX96Zoek1
         ffr1nor6AzOGgGIb5LdWFCyKEvSy8qkzU2W+2+BBtqiUDofZreodGCdo3VJ4sqyXnm6G
         0zy7kB0KXQi+elVRxfCkplsQNdzCyzvRy3BwFi3GRuDpR2xWDWeIHljrYBsuEbZsOeyE
         QTMEvo7DgIjkKxPVWs45fanExd5WjY1w5VQvIxS51LSSBM2Am7H0NEu2imVifJa12PMX
         pUsg==
X-Forwarded-Encrypted: i=1; AL+hErHvOjw/GcyQnJlZDAtYC8cpfSPaZ4foVVzvtCKYblbq91L4T5ZJHKCMbF/ZgIdDLN27U5lL2Bu2Sjlz@vger.kernel.org
X-Gm-Message-State: AB4q+uFPL+OKrsBAkSjo2SxoTPS3MuTNimtyJJEUdACFj6IfAtYbpkNF
	O2KlsPdFzn3f4kwAy5Bvv82etS0hJx+51R1DvvjnMO4m4NeuKy3k7QVu
X-Gm-Gg: AZFdTZft5TndlB9QGq2KfDenzPD6w8/oGdOCtXpqZE2Xfg3YKgN6NsV/i8/as6ZfI9o
	S35FJXWekq+tiHlrUht1NubVhxjpFWb5C1cNlfjOnNVaJhwFB5D2xd0F1G3MLIVxHw9TpiaXWp7
	D6TQwNhIK52V2HDmLx53s5jVniTzU1FVmIbNsmjKbkEPztJW9/6cbIGjEUYquTtRdWBCNJt8hui
	AatHMGm+Iy5RNqJiAEAl1IekOp2MjRoRqZYGn4Z5sZCt7PGYbFWdzFxiA93Xz1GH1SC49Y+TGD/
	+6Sg7fAyiyjDNcmiFmiIQgFFZgePVHm1jETTQAhDoty/2RkJuSKLGS5/SoCLCQstDv+FPoz9LfX
	7q9+FD2zTf3bRLvS6GRQeNyv3vAEHSiOz3ijMyWu24mP2ejr8rQRDdUGB/kv/ez59G5CC1Nt34Z
	+2ufk3Th/fVhJ2P4BhD9EVkEWAHTWOUDCpLO2dLVgaYdUhBOrTXAqGDgD1UBMBI5SoPnuIapItz
	bv8A2xf5doPTTtsWy/ZIVcUIjnY4hCZvIyQm2lPynpXwoBylnYBp4wzSCsZvLQnDUl/hMYHWCKK
	nJQuwx+g9gH4ZFi2TYgPj16ONbW7n7vwULrTdgeNqrC9pRF1OVL5gYYOsx9thvGV5QUczPrnVcQ
	9aLr7hkaf9J+umLvgp1IVsnmH
X-Received: by 2002:a05:6000:2912:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4e4b73e0eacmr8002000f8f.24.1797161111340;
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:10 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Sun, 13 Dec 2026 11:24:59 +0000
Message-ID: <20261213112510.961141-1-tanure@linux.com>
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
 - clk: 9 (PCIe PLL rate table)
 - amlogic: 5, 6, 10 (device tree)

Without patch 9, the assigned-clock-rates of patch 10 fails when the
bootloader left the PCIe PLL running at another rate. The USB 3 port
works either way, because enabling the PLL already gives 100MHz.

The series is based on next-20261211. Patches 1 and 2 build on the S4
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
 - Patch 4 sets XHCI_RESET_ON_RESUME because the USB power domain can
   be switched off in system suspend. Suspend is not tested on the
   VIM4.
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested v3 on the Khadas VIM4 on next-20261211 (plus the pending VIM4
ethernet device tree patches):
 - USB 3.0 socket: SuperSpeed, 195-208 MB/s read (O_DIRECT) from a USB 3
   flash drive, plugged in while running
 - USB 2.0 socket (on-board hub): keyboard and mouse receiver
 - USB-C port, host role through a powered hub: card reader (45 MB/s
   read), flash drive, network adapter detected; devices plugged in
   while running
 - reads on both controllers at the same time
 - unbinding and binding both host controllers, and a warm reboot
 - no interrupts while idle without devices, no errors in the log

Tested on the Khadas VIM4 (v2): on next-20261130 without clk_ignore_unused,
also after unbinding and binding the host controller; on next-20261127
after warm reboots; and on v7.4-rc4 after a cold boot:
 - USB 3.0 socket: SuperSpeed, 99-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

Changes since v2:
 - patch 2: sleep instead of busy-waiting while the PHY is held in
   reset (Sashiko)
 - patch 4: add XHCI_RESET_ON_RESUME (Sashiko)
 - patch 5: the controller interrupts are level high, as on the other
   Amlogic SoCs and in the vendor S4 tree; same in the binding example
   of patch 3 (Sashiko)
 - new patch 9: rate table for the T7 PCIe PLL, so the 100MHz
   assigned-clock-rates of patch 10 no longer fails (Sashiko)
 - Reviewed-by from Neil on patches 2, 4, 5, 6, 8 and 10. Neil's tags on
   2, 4 and 5 and Rob's tag on 3 are kept with the small changes above
 - rebased on next-20261211
 - not changed: xhci-plat does not check dr_mode (Sashiko). Only the
   host role is supported, see the notes above

Changes since v1:
 - patch 3: clocks before interrupts, and power-domains right after
   interrupts, in properties, required and the example (Rob, Sashiko)
 - patch 5: the controller node properties follow the same order
 - Reviewed-by from Rob on patches 1, 3 and 7
 - rebased on next-20261208

v2: https://lore.kernel.org/all/20261212103055.170862-1-tanure@linux.com/
v1: https://lore.kernel.org/all/20261129092810.146043-1-tanure@linux.com/

Lucas Tanure (10):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  clk: meson: t7: add a rate table to the PCIe PLL
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/clk/meson/t7-pll.c                    |   7 ++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 9 files changed, 439 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

