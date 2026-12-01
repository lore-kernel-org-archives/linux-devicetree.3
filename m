Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124508;
	b=MEcqUvnp6B7g43yMzj78ONDg8H7pmDid8EoD6I1LidRF0s1dJmp2vjzWIQnj+RaCVYep
	 0MT+4k6vUOH9aSrPckyLY9I92SynlVACg7ThnOlrosCAy311q9+jhpx9R5s+U/o6I8M0n
	 FcNVXIr1TuCCssWWJFi0d4UenMKvoyI6Mva7xQuIMKrGK8SoRvKUzsRF332LP2aqao6Va
	 HjNvio5NEkDmru7jxS0iqeXZJ3NjqSzFvhxrsfiD/OavTc783cHow8Oo+Rjbx/FH2LIza
	 59d7v34OjbpVe9dv/8W54bOwwi8VvA72+YsVYjjjlIhzY5pyILru091s/gBOcKhwziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124508;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=mWRAdzdvsnkbHngy4ZVJd7BrD/5giMelKXKIlfXP2N4=;
	b=niGd/ArMzLqdR/NY1/uQt89dcjDzb9mfmDW0GwT9E1OgbpY06BjvrYkqAWjkf8mQVQi/
	 DM3kzS0Y4K9/YY3yUeydh/Fzk2CH76qcZrEYCTf1BtuFpw7oX2NPn2AtJdms99PWgmtav
	 TYBoz4v46mPewgYQ7IpQ47FZkgsUBkiDdx2fOiF1WJTHsdlJ9sTNAk/WJ3u2SUZsxKLII
	 ALmdRrgbcRY9Ny1Bu//8mhIwb2tiOIZdexXSNZ1vjl9MT1WJ5ncVDspTzAy6753Cn6te1
	 hemvjXD/Ki+suOPlCslJweATa/rJAOqGkuRhB+n/PSB2tCEIdAa6VLDJfprI/WWc2kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2TWdUgl9;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B2A606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2TWdUgl9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D1288C2B9C6;
	Tue,  1 Dec 2026 11:28:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 367F0603CB;
	Tue,  1 Dec 2026 11:28:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1552911EA13F4;
	Tue, 01 Dec 2026 12:28:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796124499; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=mWRAdzdvsnkbHngy4ZVJd7BrD/5giMelKXKIlfXP2N4=;
	b=2TWdUgl9wd5T4jBwFL131op9G3Eq9GKDPacrSH2fkybUQGoO6/e4xlQ6RLR9YND1RTnFMZ
	8rXnAwuAA4nL2+4ysYV8YW9XXm/LfK44FdbjDpOVqf4BcKfqhLdLsotwSa2zoxULSI3XVo
	QpvH97bjPHuXiSOBvzoLLuk2mGzzLpNxUzgA8hdmnzhmt+R7/rCLEpyF4biBeLB5DjxUtq
	3V/ZHmMwXKcrQchSplV8dNvvCZCoXUzr1mEMyvFt3kvFPVQNRZ10wkF6fGja5YMntVLZIC
	luHabai0aZHEroCTCBDg9sS4C3O0H3uuyXUw5M+hCQU+bn6TlnKN5mxxbAT0gg==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v5 1/2] dt-bindings: mailbox: add Marvell MHU
Date: Tue,  1 Dec 2026 12:28:03 +0100
Message-ID: <20261201112804.92793-1-paul.cercueil@bootlin.com>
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
---

v5: Add a marvell,mhu base string, since the MHU units in the
    OcteonTX/TX2/CN10K are basically the same thing, or maybe even the
    exact same thing.

v3-v4: No change

v2:
 - Fix binding path in MAINTAINERS file
 - Move MAINTAINERS entry so that it's in alphabetical order
 - Fix formatting of DT example
---
 .../bindings/mailbox/marvell,mhu.yaml         | 63 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
new file mode 100644
index 000000000000..43f1d5fa5b4c
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
@@ -0,0 +1,63 @@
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
+  This driver exposes AP-SCP Message Handling Unit to the system, providing
+  the mailbox communication mechanism to the system, with the intention
+  of plugging into the SCMI framework. It is designed to work with Marvell
+  OcteonTX and OcteonTX2-based platforms.
+  The mailbox has no other usage than SCMI communication. In case of
+  configurations running without SCMI support it should be disabled.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - marvell,octeontx-mhu
+          - marvell,octeontx2-mhu
+          - marvell,cn10-mhu
+      - const: marvell,mhu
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
+additionalProperties: false
+
+examples:
+  - |
+    ecam {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        mailbox@1c,0 {
+            compatible = "marvell,octeontx2-mhu", "marvell,mhu";
+            reg = <0xe000 0x0 0x0 0 0>;
+            #mbox-cells = <1>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 65e8a4b5c90b..8f6f98acc8fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15825,6 +15825,12 @@ L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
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

