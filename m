Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032250;
	b=GhcdAfYg+ibqL8FTUL4Nr74aQIfReBQ8Ai07IVVXnlzmQcHxgHHb/OSOIq1fYdff8dW8
	 TI+GZWtCNEiWdTOwTxI8DqmlMSGZgvNPOeaMkmJOz+KCU4bP8X1sBLiIhQpq7ilVeHtt9
	 X/z5SEzcLZ62YXXXv7uaijE3gibbzu1yCUKFiGk47UEb+4Jg1zLfNF7r1ZeEsGF2uw/b1
	 czZj6D+YrZN5mJpuH8LaBvV2fWez+Jd5FGQs8b9T7Q5dmHb3zFLx5UHmujlceIv/P6efT
	 7OqFwSSzkW4O7F76LRTSe891EPC8IizcjXz/CmoDKBxNJF4SJ1NcuXZ6E/DsHpggi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
	b=bnLkUAOmsH3EVDNL9PNA8hiPZ/KJ8mVUaJA/WmmSWRYxnNVYoBi5s1oA/HXgfbpi7TaR
	 BWrsIUo/gAEFz10jdCNRacopEJ2q74qCwQ0MUTjN5K9EcB/xOIHfcsNHYgyl4NocFS9Ig
	 buRbhIsad30DAp/qwGm3WQYLxQw7N7pxUSOR/knNYlK0YIsbTs0z6V9H81K3H+nFGSssT
	 VwivUxRzAS9K3m+wYdthfOAO+jvvaQUlZhq1RMjmSwyIGVEU+pZbTTejncIdoiGRoOHUG
	 ASp2xTGejRu9I2yLTebPCBZokMmt8aP5jj8nhonVGfV3Gnuoh0N0IGN5Weaiqhj1pRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkYcq1y9;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632A3606A6AB
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632A3606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkYcq1y9
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so107830675e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032249; x=1796637049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
        b=pkYcq1y9GHRe/MrMEGzZzga3KpMn/uEcGpx05nkqAIkehukWk+uC0ys8hAAcJE5fRh
         BchgRiOfN3eCm4FdHzlYxHXFvJrBLxpbOazQuavY6ycwpOQKeXQLfTbi2EzJOqECWnXw
         fWhFis8w513F01y8giAbSFZCobtm4o3uk0BL4F6G9+ahoE7YoplUHL364CjJ0c78CzsC
         yu9mzFofow3KV39CSfOPcjWpSCJNhM72MvEHlDltJR6t75VUOP+kWNm0V3HQY0hUxLFJ
         TEoaSByddQKaC+/BKEPDCVYsLqyfiwqKP/76t7dCMmEFdh7Shh849aVfn9pTvxS4ufNy
         babg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032249; x=1796637049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmOusNq18odZn0kZwpkQGx5AGJw94BJ71Egxa9Xx4xA=;
        b=ORr3i33i/KLxysKbNoXxglf4kQlOYTvwmd+EgjJDiGRrVsPWhoeXzAt1yaJiw4K+mM
         7q4YVhC6QRnhOCwsQhlwSzZtvck+/FekxgTllXzKuOW0Bbbryw1UZ202X2Oe1W2enM/F
         IUY6FqHBiE6dFLhRKPpuRgKWh4E8FemMUrX0Vq07/r02SPh9+dxDfperItLSE8j91PxR
         CGWGkALcujCGu9OojjngLO5IqMJkWFp/5AtVKilWuZwSHPaQMD3eY7R3iyLeZuiEVkyw
         pVd91NzsSe3ZsFRBUJhtJLC//GlitQ6GK3OezEzmHl8QuZmbuvaPeWn5It2FrRpYrb+6
         0UGQ==
X-Forwarded-Encrypted: i=1; AL+hErGdSjT9N7FeFcQG9R6bxb/93N5ceDdA0dvZv09K53wabzPTwaYe7Lstb4VhvEqNy0uFQSjvE6X2Vq8a@vger.kernel.org
X-Gm-Message-State: APuU4Z/PNN8CdsdN2V00pFjsTwZJ6eQTqG/XZ85CHCrjZdFNYFCXGYf1
	VMElDmlN/xuXv6TagKbssJ92ML8ghm680DY6K3ZLucYi067N4sgXb5o/
X-Gm-Gg: AZFdTZecBkgi6vjHUSG2fmxdaBqdSD/hU2ky0mIwA0E18QD55UDG0LoRUVz5T0NbPny
	FKk/TfqEkUyT9cw9GWD7J4KeoOb/cUZ0FPDlVq1t7++C7ZPo6IapNDsafpqaBsLkFMdiwAiOlsX
	Z3srC3PL2yfwBOUlN5wyfjM/RoEm8WtWY9Gz8Id0vW4wLGVMnEAd77i6DUrSjIHa1X2lsePxLkl
	91EXHHJx9BHcWEHBaqQMdBRbyHyL8R5Je6I/vv+0bZ8b01hpWkhn7UOePbU8HGhbL6msjzdRNtc
	rCr6mGUGrhykO8Mgj7J/aH+AsVySHFWBoi5JsocaFzyXuqeXA6zuyl1mCeTDOA1+t2zSE+kpzJk
	3lGn8e/WoY8iYCQ96I6TNAzoqShOpbGKnFSFvKbEMjWhwDamCWFdnQ+FPQ7JqN3Kke0Qsa8oMdV
	lEzw02CmAxp5jMMCvPGu6lATgFzgy3awod/ifGUbhPgJzCCuR/6/+AqBC1dx7Hv6NZQ8UY+AneN
	MfaeU/DLoetWVrUdhaRoA9IspqAgKITP/zagJCfjZcOaVyXgy+PzRCA7UjJhy9Nj8v6RCmrrdJY
	4tBXcTYuUcZm5+wyV1gnQuxEs2M6bZlI8EPt5y7tXhU8Hmy2bni02/e52hKtvgX2tPiG/TA1cXS
	heqyOeiOj35qc5gHIMgSVD7g/maPiPpLPrCYXHnz4YUF1DaydOkRqrXkzm7OBFiwJFFuOjPfM0B
	pyPx1QfSIO6wZ370jjqqYbW0bQoMsphJM/97rdtNUmZj0ISy/ARljQcboWVZvMVvgTfITcwZaPU
	w==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id 5b1f17b1804b1-4bb88922c81mr646594165e9.32.1796032248729;
        Mon, 30 Nov 2026 01:50:48 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm59591566f8f.34.2026.11.30.01.50.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:50:48 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 5/9] dt-bindings: net: wireless: add QCA6006 binding
Date: Mon, 30 Nov 2026 10:50:38 +0100
Message-ID: <20261130095042.41330-6-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
References: <20261130095042.41330-1-pepe.schlehofer@gmail.com>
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

Describe the QCA6006 (AR6006 hw1.1) USB wireless chip as a USB device
node, so a board can give it a MAC address and an ieee80211-freq-limit.
The Xiaomi AIoT AC2350 router needs both. Its QCA6006 has only a
2.4 GHz front end, and its board data carries the Atheros default MAC
address.

The compatible follows usb-device.yaml, with VID and PID in lower case
and leading zeroes suppressed. The common wireless properties come
from wireless-controller.yaml.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 .../bindings/net/wireless/qcom,qca6006.yaml   | 56 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
new file mode 100644
index 000000000..3f727c368
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
@@ -0,0 +1,56 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/qcom,qca6006.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Atheros QCA6006 USB wireless chip
+
+maintainers:
+  - Josef Schlehofer <pepe.schlehofer@gmail.com>
+
+description:
+  The QCA6006 (AR6006 hw1.1) is a wireless chip connected over USB. The
+  node describes the USB device on the port of its hub.
+
+allOf:
+  - $ref: /schemas/usb/usb-device.yaml#
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: usbcf3,9372  # QCA6006 (AR6006 hw1.1)
+
+  nvmem-cells:
+    maxItems: 1
+    description: Reference to an nvmem node for the MAC address
+
+  nvmem-cell-names:
+    items:
+      - const: mac-address
+
+required:
+  - compatible
+  - reg
+
+dependentRequired:
+  nvmem-cells: [nvmem-cell-names]
+  nvmem-cell-names: [nvmem-cells]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "usbcf3,9372";
+            reg = <1>;
+            ieee80211-freq-limit = <2400000 2483000>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index deb787820..7b9e18566 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4384,6 +4384,7 @@ ATHEROS ATH6KL WIRELESS DRIVER
 L:	linux-wireless@vger.kernel.org
 S:	Orphan
 W:	https://wireless.docs.kernel.org/en/latest/en/users/drivers/ath6kl.html
+F:	Documentation/devicetree/bindings/net/wireless/qcom,qca6006.yaml
 F:	drivers/net/wireless/ath/ath6kl/
 
 ATI_REMOTE2 DRIVER
-- 
2.54.0 (Apple Git-157)

