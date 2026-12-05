Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483639;
	b=CZcoGvM1s/q5gwwmf1jAgkg8XOaO0kbu7f3Df3GgU0iSsJJwZc5uGxgQesXuHQ0roWVC
	 6/AYOENn1R/PX6mlzT9ehb5Q/c6qZZnxNIltREulgSZH5da2e9yFYknu1efhjiRUk+umf
	 pcMZTC6myXOescR03W3Bous8VE75GcG1mVdJDe73USVshoN+Nbks1fhV3z4YFijF6JEkA
	 FW1biO8jTebO1CcrZnUwHO//nFNIU7l6w53fJbHX5Di2QsKC1q2+k0sNfEbqtWKtBQv67
	 /1tYC24tJZJUxX+yQbsMBARQkYMbbCwOBcPaeuCHUgwRfQwjMkNeAGG6TNQEfFggSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483639;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RBeE9UMxKMC++e97dgSqLGgvMJOCcgaj4OKNm+W825E=;
	b=BPY5VvawFci8fXNIznkV3osCfjFja1N3pSaTY2n7lvSJbe8WIKxRT3SfzsFIwWGAnD6u
	 n7AzsuK/I3P/IK2DNuehN3BpX0YVxLHeKXVmEXr6G1PkbEGb7vKNP5/uJq8i0C0Yf++HU
	 mvcRBTXx3GSY0wx4i9IyocD5jrA8DqFIFHOiUOFBmLFJTQ+yP0xGnyAiAHHehYMZzMXMD
	 4ahJiVB8NtromGWogTUVIZtyH1Buwrq7kxOOTA8E1UQoHDfXYlUYMBV4cVGfS/Vidi44C
	 +Wtx0EFzKvk8oU12vgIu4/jiH4yGoY4hEgJPYcbCC7H2JPGNTAS688retofdEKje8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mieulab.com;
	spf=pass smtp.mailfrom=mieulab.com;
	dkim=pass header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=nhHcpM1V;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C3A606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C3A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mieulab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mieulab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=nhHcpM1V
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zxKqz8KOPjXKobxYzQXb9XRJKLcNk8nAn1pazlRChZs=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483636; v=1; x=1797088436;
 b=nhHcpM1Votmh+3wfRbE1mbhSlhCmD8KDnU2gxHVARB6ZHpL5k+UTLSpX5w0JzqwGcOSl6zbh
 CcD5sHXfjfGNnhfIcLb5zF5IupUJyzJ0PjdJbt1sCqGnngVFpbUPW3G7gtxDuFFggsXZH/Sv8Qb
 LuybieLSKJU62M1gTHMCT8WWvQ8b4oXaJfFlqnu26pJrhFkXj1oLesZYVFbO+Ggc4qJUmGGaQtc
 rR6yUlQ5ekn+mcgk5JZOlpTzhBAsvhyZvgC7+EgldNqgLtNoLe9A371YTIEi12FcxoUc/qU8lkG
 kUGmAGvESeShUa3PGHxSbg5yEJQdjNzdk8FLSsEEX7v5g==
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7f1d02e6f7eb86e0;
	Sat, 05 Dec 2026 15:13:56 +0000
X-Mizu-Trace-ID: 7f1d02e6f7eb86e0
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 1/3] dt-bindings: display: amlogic: describe GXLX2 HDMI TX and HHI
Date: Sun,  6 Dec 2026 00:13:15 +0900
Message-ID: <20261205151317.4017910-2-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205151317.4017910-1-zinan@mieulab.com>
References: <20261205151317.4017910-1-zinan@mieulab.com>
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

GXLX2 uses direct register access for its HDMI controller and TOP block.
Its HHI system controller supplies the HDMI TX PHY. Describe both
compatibles so a board can select the controller and reference its PHY.

Assisted-by: Codex:gpt-5.6-sol
Assisted-by: Codex:gpt-6
Signed-off-by: Zinan Zhou <zinan@mieulab.com>
---
 .../bindings/display/amlogic,meson-dw-hdmi.yaml    |    7 +++++--
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |    2 ++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
index 7ece4ea262bdbef7eaffee787e6a73b3177f7e64..3666a4bdd23ac71a1cb65a8b1ff5be5b1aff81b5 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
@@ -29,8 +29,10 @@ description: |
   The HDMI TOP block only supports HPD sensing.
   The Synopsys HDMI Controller interrupt is routed through the
   TOP Block interrupt.
-  Communication to the TOP Block and the Synopsys HDMI Controller is done
-  via a pair of dedicated addr+read/write registers.
+  Communication with the TOP Block and the Synopsys HDMI Controller uses a pair
+  of dedicated address/data registers on GXBB, GXL and GXM. GXLX2 and G12A
+  instead expose byte-addressed controller registers and a directly mapped TOP
+  window.
   The HDMI PHY is configured by registers in the HHI register block.
 
   Pixel data arrives in "4:4:4" format from the VENC block and the VPU HDMI mux
@@ -54,6 +56,7 @@ properties:
               - amlogic,meson-gxm-dw-hdmi # GXM (S912)
           - const: amlogic,meson-gx-dw-hdmi
       - enum:
+          - amlogic,meson-gxlx2-dw-hdmi # GXLX2 (S905L3)
           - amlogic,meson-g12a-dw-hdmi # G12A (S905X2, S905Y2, S905D2)
 
   reg:
diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f277e22a98ffedfe50a82034ce59c9e9b6be4783..f4dfd4897eb30c0f0d22ef3c72d7876029bf4d3a 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -16,6 +16,7 @@ properties:
           - amlogic,meson-hhi-sysctrl
           - amlogic,meson-g12a-hhi-sysctrl
           - amlogic,meson-gxl-hhi-sysctrl
+          - amlogic,meson-gxlx2-hhi-sysctrl
           - amlogic,meson-gxbb-hhi-sysctrl
           - amlogic,meson-gx-hhi-sysctrl
           - amlogic,meson-gx-ao-sysctrl
@@ -68,6 +69,7 @@ allOf:
             enum:
               - amlogic,meson-g12a-hhi-sysctrl
               - amlogic,meson-gxl-hhi-sysctrl
+              - amlogic,meson-gxlx2-hhi-sysctrl
               - amlogic,meson-gxbb-hhi-sysctrl
               - amlogic,meson-gx-hhi-sysctrl
               - amlogic,meson-axg-hhi-sysctrl

