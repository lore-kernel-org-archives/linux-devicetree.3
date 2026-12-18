Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581172;
	b=azu+wQuqmPdc9Uns/Qto6xbk/gnmFyYERgK0QsPRPPxiOkEbF6rZtTAeP/bVTV8Spjy3
	 4AiYLlP5zb6tDFSYDqwvsBxHtOY7vX+2cK+ljq5UFvK8OnYcl1m1j6N+RYLL5qfVfkr8f
	 qzUTrC6dJ4dblBIJU8oxLY+kNzq9ZAFWXwelnSzJvMVybhNFPbpiD4pJdB0u+8zhyp2z0
	 EeJIyap9typkyJXG4CrUt5BabIOpxzeHeZhCVTAdTBWkVOt1LyfWVezTW1hfV8Ipqp4H/
	 Dcd49oL1bkIOr7DkOJHoSPDJvWSm9XWp+Yyc5uvG7aarfszH28o17Y/BBVHLQRMjr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581172;
	h=DMARC-Filter:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/6s89k3/Og5181zfoZ0WWdhBARn8HCAPzp+axFmMNnE=;
	b=WbEyZ+z/ynmekQsPdEyFhDggpvO6exe7sXQHcR5QG3XnklYynoFEOREZGqgQ+zc9eURK
	 mOikyCCYBXk6uL/iOVuW8gSZeSwn47NPgZdungo001S/cWTRAGJfXGFJjpSZY8uthLBEI
	 ferOKsrOhMeSO0eHxzegcQ2sMdr3R/R08tWfMZF7+uxMatNICaYpUnwjIN1VpSmtvfpXC
	 8GpVV31/5ZNsJ/kihj9pfVngRZLEE33yDuxmUMhr+AQus8zl6maV7pYK7WV989AJHRxNI
	 bxLGpBFinsA8+SF0X+8SbZHBnHK1raZVeZ/w5k58AKu34Vu8NUJcXXHPFz57chXz+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB02D606A683
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB02D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.18.11.241) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 00:05:57 -0800
From: Ao Xu <ao.xu@amlogic.com>
Subject: [PATCH 0/5] drm/meson: Add RDMA channel support
Date: Fri, 18 Dec 2026 08:05:51 +0000
Message-ID: <20261218-meson-rdma-v1-0-012a28c1b3fd@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAF/pJGsC/x2MQQqAIBAAvyJ7TmiVIvpKdDBdaw9qKEQg/j3pO
 AMzFQplpgKrqJDp4cIpdsBBgL1MPEmy6wxqVDMqXGSgkqLMLhjpu9BoSU8HQg/uTJ7ff7btrX2
 tCXKhXAAAAA==
X-Change-ID: 20261218-meson-rdma-f12131ce35b1
To: Neil Armstrong <neil.armstrong@linaro.org>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: <dri-devel@lists.freedesktop.org>, <linux-amlogic@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, Ao Xu
	<ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581156; l=1482;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=pB0iKC48pPIDWuevnewzTBJxODyAIevXk5kCir5nXiI=;
 b=x2xw0L2P8vpmODR3tsOOjCWOEVmJNCj1J2l57sCyhbVgVKFtfQjJLtR8MikUBe0JfnezqQ9bG
 TgfYlLx/iQ3CUZ4G3MAqZDBNw7qj5knmfO2nFvW8flfD0ZFmLbIlzUw
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Hi all,

This series adds RDMA (Register DMA) channel management support for the
Amlogic Meson VPU driver, along with the necessary device tree bindings
and DTS updates.

The Amlogic VPU embeds a Register DMA engine that can replay register
writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
interrupt (SPI 3). The current binding restricts the VPU node to a single
interrupt, and the driver has no infrastructure to manage RDMA channels.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
Ao Xu (5):
      dt-bindings: display: meson-vpu: allow RDMA interrupt
      drm/meson: Add RDMA channel management
      drm/meson: Add RDMA register buffer management
      drm/meson: Add RDMA channel hardware configuration
      arm64: dts: amlogic: add RDMA interrupt to VPU nodes

 .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
 drivers/gpu/drm/meson/meson_drv.h                  |   2 +
 drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
 drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
 6 files changed, 652 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-meson-rdma-f12131ce35b1

Best regards,
-- 
Ao Xu <ao.xu@amlogic.com>

