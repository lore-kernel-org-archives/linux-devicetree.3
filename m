Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375642;
	b=vn1DG2TqFlKIXaWat1x+9hHwzHsg2wOTilLl3zxV96AWj9p9XgbEcQ8k6sssSdzqFGQ+
	 VyG66yowxCUE6oThuQ52GAgmYA78GZJ/U7p3oUmH/mS+9mmaJnBGb2QlGx0v8drtbabih
	 ZxLMI087jSxt/jiV3E1O+tdxCwDkQpK0HjAWqmihk4NLflYkjARK3miG9h7mT5T5TC5Cn
	 gNUWUaAiYNfFYXIzuiVHC+WJ+NHJrsSZYm1TcjPx5hDFQtT8/mqvhOcAaouxiwcdbER+u
	 o1BzVoYByfpIVTqQuxlYZxkx63qXwDvH/Ios1H3Dr0tYUASfUqVW+R47G7zaMaUOQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375642;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B7rpA7njQKURl44FQQwpfathblfyZgfxFzYH4IMuW3Q=;
	b=yYs+YIrNvrotFxvyp7+nN9P52+qFoFRqc1yAGtsP/xv1oiojaFvs8YaTk6e7XfVYAC8F
	 zjUahuOnFPnFBA1OVmljL509uAAg4adDUfVXx6uw4/U2rUVnNruyD8ZQ4dJcAuE6w7o4I
	 6AQwMehLf+e+BUa/7SrPUyQ8SdgiOpUrSE5RkKghp8QdksnKRRvi2RImE2TOPvpzQJsFX
	 2rOnunZLC5ZwsCOJLEarEjrZpvAlhFwZSWaFLYyxN0ldHl4C1fQTMKvIcdC8w4OhNtu6h
	 STCBzfGeT1Zh/rW7fuaP6o1eZNVW3RtxtZvba/6OZbwW4gMh2WXhJbVIwIBKWgpj0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702B3606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11481175e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375641; x=1797980441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7rpA7njQKURl44FQQwpfathblfyZgfxFzYH4IMuW3Q=;
        b=OB4V27QBUeb0ymGz1jRS3paldB5s+qu3NLp0U4bOgPocLhMxk1PLG9SFx94lxwNGCA
         shSoLOjtcHzU300uG3PbFLH/boxy9wZvCSRAwvH+AUkVmZFTdoCZba+/8kXv8bD/bRkR
         SsoWPB6W6vH69OEz7CEvSmAx5y+EjYjzADL47eX0TOxO42ecMD7WaJj61gsVWpyZypPW
         FyOXg4Ozxw49K8Jnjmo+eeHsimVatGT03Z+cUUJN4DQ4xq9bWBcUzFs/e9ZHk/WuBDZ/
         va/nSknDuzKvk9nQjl7MeNaFowiNoZsFehdlj7j5TQm/p7s+9XELqViASm/nNv0beWWz
         Q/LQ==
X-Forwarded-Encrypted: i=1; AL+hErFMLPUXIzzD0J+IFIztoMYxmNUv/q8BOq3vNg2oSLM8i5l3BIlEFOt33Lo66zEW0UGmwwlerljoyuGq@vger.kernel.org
X-Gm-Message-State: AB4q+uErB+nlG7rYLdLTTTmYSY93JGBFTOPjcIFuuF29BjCJiUQpgYl3
	x/E0WIeD65wP2BaIOhU/IX3M/rbMRqakb2R2AjkZDlUyRq9XXoyB0ksJ
X-Gm-Gg: AZFdTZd0MLi6JqUHnu4URRGzQMb0PtYLlFuclLC1FT7b0qxcCe+Pawa4Pn8sp7VdCOL
	dK/24SP3rAelD7zAHjueZouOVeU+ezmMO6KQMEPTl6ezxlLmaYJ1Bc1TTR84LRz/WOlT//ymo1X
	gX2GlZFKKBg76BCDc1XdlnGzsUqnrAw/U0DeIfueSNerPThvLeC15gdN5w2pIhohykuKJerH/a9
	QBTIYXHc9Bkc5j86irYHe+414vSUcfbfL+5lcR8u1YTgWZM7YtNYrigDY4LxvBREqngx6TQcrcC
	GQahK4HJs78NfgyDdTmKKFfjhVWDLx+2woEQv7l8UcxknA6wSQtPvmjf526AMR1OeJ/8I/Q8QDZ
	SsppPlMiyTExGhR1Y4JKGhWxAb0XleVux7Mvt0kGJ8s0D2q33/NQ3exbW3eqveRdrTjjKOQybdV
	RoBQnLdHxLunLHm9xlIXDZTDci4QG9ZoGWtEd5zVq2jZixkS8zT9qPd9zTqknTBefviJ34JMjVF
	k/Hxi7O0vEtj80L86+nQFu48cF/WCsFDgKUuP2CpoyUfNuDJtRsjLJj8dFV/X93qqnKnp645Qq0
	gl0FiiwjuqHLiuni3BTWs3uiqNH0VAc3ssbF4UsRId+VAz3LoBW37T1XrD5Z0GdfJPsLhclls+n
	HXzDeQtG555E8Aix1ukhY16I8
X-Received: by 2002:a05:600c:628c:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd936c957dmr7782205e9.28.1797375640813;
        Tue, 15 Dec 2026 15:00:40 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:40 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 0/7] PCI: meson: add PCIe support for the Amlogic T7
Date: Tue, 15 Dec 2026 23:00:30 +0000
Message-ID: <20261215230037.460215-1-tanure@linux.com>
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

This adds the PCIe 2.0 x1 controller A of the Amlogic T7 and its PHY,
and enables the M.2 M-key slot of the Khadas VIM4.

The T7 PHY has the AXG registers but no separate analog PHY, so the
AXG PHY driver now treats the analog PHY as optional. The controller
is the AXG one, with one T7 difference: the memory controller drops
all DMA from PCIe devices by default. An NVMe drive enumerates, but
its first command times out, because the data it writes never
reaches memory. The secure firmware can open a window for PCIe DMA
over one region below 4 GiB. The driver opens it over a restricted
DMA pool from the device tree at probe and closes it on remove, so
all device DMA is bounced through that pool.

Patch 1 is needed for this: the firmware reaches the memory controller
through its APB clock, which no Linux driver claims. Once it is
switched off at the end of boot, the firmware call hangs the board.

Open questions:
 - The window is opened with raw SMC calls (0xb200e023 and
   0xb200e024), not through the meson_sm firmware driver. I am not
   sure which way is preferred.
 - Legacy INTx interrupts get lost, so the driver relies on MSI.

Patch 5 conflicts with Igor Velkov's "PCI: meson: Add system
suspend/resume support" v2 [1], which moves the PHY power-on and reset
from probe into the host .init callback and removes the err_phy label.
On top of that series the resolution is to keep both new includes and
return directly when opening the DMA window fails:

	if (device_get_match_data(dev)) {
		ret = meson_pcie_t7_open_dma_window(dev);
		if (ret)
			return ret;
	}

I can rebase on that series if it lands first.

Tested on the Khadas VIM4 with a Samsung SM951 NVMe SSD on the Khadas
M2X board, at Gen2 x1: the drive and its partitions show up at boot.
With Igor's v2 on top, system suspend with pm_test=platform also works:
genpd switches the T7 PCIE domain off, and after resume the link trains
again and the first 64 MiB of the drive read back with the same SHA-1.
The DMA window survives the domain power cycle, so no T7 resume step is
needed. Suspend prints "Timeout waiting for L2 entry! LTSSM: 0x14"
(the link stays in L1); I reported that on Igor's thread.

linux-next does not boot on the T7 as is: since 5b07c36129e7
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, and the SD and eMMC hosts then fail
to probe. The tests above ran with that check reduced to a warning.
This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Patches by tree: clk 1, phy 2-3, PCI 4-5, Amlogic 6-7.

[1] https://lore.kernel.org/r/20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv

Lucas Tanure (7):
  clk: meson: t7: keep the memory controller APB clock running
  dt-bindings: phy: amlogic,meson-axg-pcie: add T7
  phy: amlogic: phy-meson-axg-pcie: add T7 support
  dt-bindings: PCI: amlogic,axg-pcie: add T7
  PCI: meson: add T7 support
  arm64: dts: amlogic: t7: add the PCIe A controller
  arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot

 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++--
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 17 +++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 39 +++++++++++++++
 drivers/clk/meson/t7-peripherals.c            |  5 +-
 drivers/pci/controller/dwc/pci-meson.c        | 50 +++++++++++++++++++
 drivers/phy/amlogic/phy-meson-axg-pcie.c      |  5 +-
 7 files changed, 151 insertions(+), 5 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

