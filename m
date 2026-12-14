Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284969;
	b=3quq0ZAkmrIHPfwadBlQifYrBwNBVbmSXvKE9tXtYzdWfCPjZh86XxmRPd4fwBvbsAl8
	 uuVYHcVegFNkLDklKSm873dgNR2flQ9JaDBenoX2IHwHPuDx8bnWLsfwmftVh9yUjdlxj
	 96SLbRdYIrISJ/uRiSwX7covs1VpZY9TVxMeVNK9bdg0gn6X9VKhCwp8uXfMb10yejVXS
	 KgPcFFE07Va47I+m9GZaV5d5mfU8qxHjtQ3iRHvJ69svk5SLWJlhoLyub0BStforQih/b
	 adpefYL6Yi71rlkMOS5DvRP0dVtU1frefSE/k8V+aCILSE1bfh7l584miJqmnQ8FKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
	b=2xoQMGhJ3fvXbWLL6ZNMcoO21tww5iupjujzf0U+Z5NUdMBj4k2Zhsqki5a625A1V5wo
	 A1zYtNM2eA84aWcGmxi35vCavN5p7LSh8hu2KLjFYL+ckifpaRm58RRFhno6BTxCTilTy
	 GOfa9Sn0tgzBBB3L+5VgKlr4obt2sFtAJbZDogTJDyvC/3MCs2k9pqrBtdkiM1m5QgYj5
	 xniPSO7EHUEnJD+YczK8W1Fc2h/Zh5z2JBAP7nU3uvkmoXql0Y5RXOFDwfTnIOYGrUp2r
	 16QY4woKIQHu6cs+rNxwANgeEmpSwDapcDZhhkV5RJAhK3G+h2mn79nw6/s7VItxcTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMizRalf;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829E5606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMizRalf
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559e9bf774so14016666b.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284967; x=1797889767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
        b=bMizRalfGxRUeTAtT2qjGR4WNv3WvHAa8i/eFImflYfHvrbEjFMaE5rDToxKNXP/vk
         NXx0xlxe+QZm8bK+9lMLoER9FANv1vUjzitQDBHLkV57o162F5UNoZRePsF9jW7oDX2V
         x1ClA6v4Z2bzY9xdP2CWr0tYtaolMpJO1x/7omU8PcmVjXDXr2A4SioCLBK5ivwbMkxv
         strniOvV+1IvMtw3ejtmcCXXbXE+ilqRsgO1QUqF6Xozx3BRHdwopwTuOOfezfAXJvGe
         TNTHsDHT7vOk9V6rEATOLL397rGrxXCWg6KLQG+cilRtbvL9/3xLNYv2bw0b8No5Zs6n
         JzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284967; x=1797889767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
        b=NS1XRMee8788BTing68FJyubH60y6vRLUTxoz+3NQlof29GrMo8bEzNExdxV1CtHXc
         boFR6QaC9V0uO2LouU38rrkgavnQvd0PHyja/COD0t5Q/7lSFFTRhbEhYwQN2UUNpnP6
         P6+GR39gSQfiSVr+8G5+tQhLn2+inf8YF5iKHTcNbFyfD0vkrGGOUqUT7VEa6YFEKNwA
         PSoXHmULFioRi/85y7nos7R8hGRXqHJw7hvr3/ix1ngaF9ajyAf3T4+1sE+HYn5LKuHv
         WmtcbRbaKrJbE7x4OBixsmXCyM4Id9bhULS70aP/GVdDSY9x448J8Mo/J82a4g6Sb6aP
         pInA==
X-Gm-Message-State: APuU4Z95V4iJQLKzeA+Pl9ivhob5jsmxy8oKQ36cCX+IdCHayZ3XUnAp
	1c+DfK7IJF6/7hFm3adSew4qMJ5zySi1Ugq48nwihTh6MpFqUCJA5SZR
X-Gm-Gg: AZFdTZd5lKSrBdmJgxU8ei3GCI5sC505NMd8y77SPxhGoWBV38fvJ3WgAXOauPnyt7P
	s5EVlNxwScCh4RNBCLhM5wr5JyVuQwEcV1enUsVRwFVaz38GoL/wfi2L8ntvsPbnmlxgsWLKzfu
	qPbxWzxD9RODxxQwKOKpd5QjWzJ8gwI90mUhErYD9ihAtfOySuhxrFJjRVvlZmNyFxub4XEX5XW
	Ziw8JIFYS41Z7YoEQi0WE4coTSKllJjuTleS4WtdNeQ9BH+Dn7aBgCN6msTHaT645Sjm/4Q9bGO
	fGWmCzCLHn0wxgb3tSkMe/uIjlGycuuB6wEI7584bxKcfwhM8Xs0k6adeI2czC1tGBUfOl4EmPn
	QnqwQLnApwPf5BQMQoebAyAmqGzQu3z6+yJXxxfHj7r+AXb18EnpEb5Y7Nzjt2G7N26WNpxsP/p
	br6fGkw61934xuCFgPRJ5+8szMnEv+2hgrBwMP4oCL0rxt5YtqA8+677Q4EE1inNOlZl3IX6Gip
	w1Uox3ce6eGZKtFLtNq6+pZAtiThqG0WGZQpK1Y3cnPAKixkV0W/6Silf5yHFnunH5gEhgxLL+N
	OFTqIg4Yhdgj92VrxW+CgbYb6O+ikMHASiPwWobtTQSorwIha+WCbCwCzfEd
X-Received: by 2002:a17:907:72cc:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c55f399d38emr510029866b.27.1797284966663;
        Mon, 14 Dec 2026 13:49:26 -0800 (PST)
Received: from localhost (89-68-83-101.dynamic.play.pl. [89.68.83.101])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3ccbsm230992266b.32.2026.12.14.13.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:49:26 -0800 (PST)
From: Michal Gagos <michal.gagos.dev@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Steven Eckhoff <steven.eckhoff.opensource@gmail.com>
Cc: devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: dt-bindings: tempo,tscs454: Convert to dtschema
Date: Mon, 14 Dec 2026 22:49:25 +0100
Message-ID: <20261214214925.7876-1-michal.gagos.dev@gmail.com>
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

Convert tempo TSCS454 audio codec devicetree binding from .txt to .yaml

Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>
---
This is my second kernel patch, feedback is welcome.

 .../bindings/sound/tempo,tscs454.yaml         | 57 +++++++++++++++++++
 .../devicetree/bindings/sound/tscs454.txt     | 23 --------
 2 files changed, 57 insertions(+), 23 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/tscs454.txt

diff --git a/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
new file mode 100644
index 000000000000..a169e16bfd17
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/tempo,tscs454.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Tempo TSCS454 Audio CODEC
+
+maintainers:
+  - Michal Gagos <michal.gagos.dev@gmail.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: tempo,tscs454
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description:
+      Phandle of the clock that provides the codec sysclk. If not provided,
+      the bit clock is assumed.
+
+  clock-names:
+    enum:
+      - xtal
+      - mclk1
+      - mclk2
+
+  '#sound-dai-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - '#sound-dai-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      audio-codec@69 {
+        compatible = "tempo,tscs454";
+        reg = <0x69>;
+        clocks = <&audio_mclk>;
+        clock-names = "mclk1";
+        #sound-dai-cells = <1>;
+      };
+    };
diff --git a/Documentation/devicetree/bindings/sound/tscs454.txt b/Documentation/devicetree/bindings/sound/tscs454.txt
deleted file mode 100644
index 3ba3e2d2c206..000000000000
--- a/Documentation/devicetree/bindings/sound/tscs454.txt
+++ /dev/null
@@ -1,23 +0,0 @@
-TSCS454 Audio CODEC
-
-Required Properties:
-
-	- compatible :	"tempo,tscs454"
-
-	- reg : 	<0x69>
-
-	- clock-names:	Must one of  the following "xtal", "mclk1", "mclk2"
-
-	- clocks:	phandle of the clock that provides the codec sysclk
-
-	Note: If clock is not provided then bit clock is assumed
-
-Example:
-
-redwood: codec@69 {
-	#sound-dai-cells = <1>;
-	compatible = "tempo,tscs454";
-	reg = <0x69>;
-	clock-names = "mclk1";
-	clocks = <&audio_mclk>;
-};
-- 
2.56.1

