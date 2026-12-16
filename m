Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415493;
	b=GKy74ynv9WHGc5bImDJRJD/mPjTwVA+5mQAZUl8qJjkpWXkCbaDXYPoJkmGK/ofCU2al
	 GffaYMhyu47vOsn3a9DN36QA3xHjKNiaFWz8p5W/2yimE2crZm//35Y+r5kWdSCLnRE7p
	 TjoS6C5huXNpVzvlChS7RDEcN+HRcWx7PSyNQJTToNhv0lcIsbQMRcckChgFi5chiVKDP
	 i6IIjuuuPx74QqmAtofabtfUWkGhZ1AitSl/nLuu3hdV1QZq3XZ/HSHb6nasT8MCBISwA
	 FDNNZZ3ZAkVhozaMc0ATEEMwnZVPHUljuG5emDavoaQUEstl2nXapfX04780cJOfdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415493;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=CvjyaIiqldYKsPwCyYKZQBbnzua7awRLrH02YE+ZH/w=;
	b=T39IMDLec86OyRrdgIHMOWJCPA261dh37rBDQzJFP/7rBjo/QdtI5y4L2S88E5W+WRNL
	 qxiX0BKxocnlPrAFXwOIFcIxHgePgZ+zmsyV5Kn3XIwZUjd4YFrSSfSnpubiwEzfy4dHe
	 J2ChK04q0AzK3I8AWf0Mfre1yZlOYixg1HEa8aJDk7UIPfcKs5vkdkafWPm4taI1U03mB
	 106YOxboxHIetn7W3Q9VH4Yj0at4enaLq16/sadCLURiwsLTEFi4X06Wm2CDaz8mZ1KAs
	 6sLxVNG6zIVgv4HfSxnFN5zqhnnAb4AGUWJYFPepITOrYg9HaEcvxWgOuapL+IfKFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jlqUYwHD;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F3860A3830
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F3860A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jlqUYwHD
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5EA8AC0728E;
	Wed, 16 Dec 2026 10:05:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4739E60887;
	Wed, 16 Dec 2026 10:04:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9C05F103C1EDE;
	Wed, 16 Dec 2026 11:04:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415489; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=CvjyaIiqldYKsPwCyYKZQBbnzua7awRLrH02YE+ZH/w=;
	b=jlqUYwHD7I1Z8GNE5+3G6Lack5E2avuab58TpBdsfaQ2x6iBsMraKs8DJs23OycHqmeZi4
	aJaNw+bmER6tLda4H2lPhxRL/hNL96+yjvWLJbWYIGHc8xuh7BkycYP73vKiVyyshfCKOa
	GF4ZVWzufXEvnigt7cfQCVYzYk4xndLEsi09esAlsmiiW7SnsgofBZXR1pFTF2EUmUCGlu
	/IpUQzajlbmPaQhee00qNeV1lL8H+qjE4NP8H5n+bN7cYk8NlqV22VnY0wn3EhfcB2fSvc
	QE1IVBzIExEkYnZt9TjNDBHYBom5doYHNf3KWrY2a1Uzh4HENftA/LvccMdr9g==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: mailbox: add Marvell MHU
Date: Wed, 16 Dec 2026 11:04:34 +0100
Message-ID: <20261216100435.56135-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

From: George Cherian <gcherian@marvell.com>

Marvell Message Handling Unit is a mailbox controller present in
Marvell OcteonTx and OcteonTX2 SoC family.

Signed-off-by: George Cherian <gcherian@marvell.com>
Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---

v11: No change

v10: Add Krzysztof's R-b

v9:
- Put 'device_type' before reg/ranges

v8:
- Rework IP description message
- Only use "pci177d,a067" compatible string. The other ones did not add
  any value.
- Moved the DT example's reg/ranges property before #address-cells and
  #size-cells.

v7:
- Drop part of the description which was too implementation-specific
- Reference /schemas/pci/pci-device.yaml and set unevaluatedProperties: false
- Rename top-level node in example to pcie@0 and add device_type = "pci"
- Use "pci177d,a067" as the base compatible string

v6: Make OcteonTX2/CN10K fall back to OcteonTX

v5: Add a marvell,mhu base string, since the MHU units in the
    OcteonTX/TX2/CN10K are basically the same thing, or maybe even the
    exact same thing.

v3-v4: No change

v2:
 - Fix binding path in MAINTAINERS file
 - Move MAINTAINERS entry so that it's in alphabetical order
 - Fix formatting of DT example
---
 .../bindings/mailbox/marvell,mhu.yaml         | 61 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 67 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
new file mode 100644
index 000000000000..fa77ef639615
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/marvell,mhu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Message Handling Unit
+
+maintainers:
+  - Sujeet Baranwal <sbaranwal@marvell.com>
+  - George Cherian <gcherian@marvell.com>
+
+description:
+  The Control-Processors Cluster (CPC) provides Arm-platform specification
+  entities for managing the system. One of the CPC processors is the System
+  Control Processor (SCP). The SCP is responsible, among others, for booting
+  the chip, clock and power initialization, controlling power consumption
+  through DVFS, monitoring temperature sensors and controlling AVS. The SCP,
+  as each XCP, contains mailboxes for software-to-software communications.
+  Mailbox writes cause an interrupt to the local XCP core or to the AP.
+  The AP-SCP Message Handling Unit (MHU) provides the mailbox communication
+  mechanism to the system, and is generally used to provide an implementation
+  of SCMI.
+
+properties:
+  compatible:
+    const: pci177d,a067
+
+  reg:
+    maxItems: 1
+
+  "#mbox-cells":
+    description: Index of the channel
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#mbox-cells"
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pcie@0 {
+        device_type = "pci";
+        reg = <0x0 0x0>;
+        ranges = <0x03000000 0x0 0x0 0x0 0x0 0x100000>;
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        mailbox@1c,0 {
+            compatible = "pci177d,a067";
+            reg = <0xe000 0x0 0x0 0 0>;
+            #mbox-cells = <1>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index aaa778b95277..0d575f85283b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16187,6 +16187,12 @@ L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	arch/arm64/boot/dts/marvell/armada-8040-mcbin.dts
 
+MARVELL MHU MAILBOX DRIVER
+M:	Sujeet Baranwal <sbaranwal@marvell.com>
+M:	George Cherian <gcherian@marvell.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
+
 MARVELL MV643XX ETHERNET DRIVER
 M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
 L:	netdev@vger.kernel.org
-- 
2.47.3

