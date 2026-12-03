Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302058;
	b=Fpo01ZPTNessKhavrm7op3H1vHV5jsl8i4SyVU3r8jLg/4rojYXpJzyPKZfeOyjIz8o0
	 Omda7Hqgq9d+bRkdUm/xXbuwjBFfiv7PZOx9o3EvEUFFnxdjOOkarn9Dwk4NOqc6ndA6Z
	 MQUn/VIhQVfNy2KcODqRJjTMCKh//GMUuhidapeXMiPywc3yuYoCJsH+7rzRQOhMAgPBU
	 EO1TX3TJhWICBMsZv9k9n2sd6h4nzhAMMo966e7uVQLPSPf5XcOQC+iZbym9/GMt50FZG
	 glqkVK1Ck324Gs7HCiS2wqjeRldAL3kk3HLJcLGUxR88Ql02eH1TcHkmTBJ3DLcfhrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
	b=tWelpNHmfs23WRo2rns6I5uSAO6Uz9nLexsH17JfHliafCCCY4FifYvotCaFOBpQ1dEI
	 kfzNd3Tq71WYLxiQPxmhCgX9BgMnlx1VyGFawZBYNmRLKla7PD0kBgTfFNxMaPaX/+s7g
	 3CqJJ4QIP/BPuU+dwcW1BMxEwuUwLD6zyMLjQIL/sy+XpArzOBg4mMy2JbNni6zg77Cno
	 y5iuErX/yfYF3mrpBF/L6ivEXW6TkHU1/+7Qe5A13gcxmkqFBGop62RcgC0XCO07wJQ4f
	 HCSS/Hniw7NC8cbiJI5jPfKiswtl4H79KPqxd+hqinrzsCjOp4UpGYlyuccnGF/gIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbHilXLO;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E876606A33E
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E876606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbHilXLO
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so11819807f8f.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302057; x=1796906857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=QbHilXLONQLjiuIJtGMvUGoYM8JIfj8qRYd+RenAxJpgbHyq167aP8oGbFy6msZ/6d
         NJOZK7rbuxYzptoDCYhDkD7eLYFH9yUFaUwMVzJxzBouRA3fADEM2hu5XpmXa6nDnRL4
         4DtWmEWegKA7Ktsp8G/zv3kwdaKSWpwC/4YZJgfrckwEwxceQgq/ZLxBo5555aEJIjYC
         lxD3xiC9Vs8r21J6dxyFen7s6A9Z4nYQqE8ovpkNPIIFuW8hlm2SHzEuGlVsnLHFTQMo
         BxT4H9n+J4n80J4yCOmC63x294VGhnURipyZmVOiqcSOMP/+qb88aYxF9+22hFCRRZ/E
         Pbvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302057; x=1796906857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbevf8ZRdsPN36teUs9N6lUaf1Ik6GkcKqNcJ7nldkQ=;
        b=Mt46429ltFPbVTVkQZXhAPG+ikf/m0cAVPFIw1THeIbIceuNLC2wm+XLK2gHB4XBSy
         TcwXh4tByg/SVgedseoz5oGr9yar0B6NIeqEfi/kqtk5L5lBvEfwfsJamJ4glL+ssKyF
         /cScwvA17CtFa4UOp/hawaYvW73/QkqSonVoGC4K5MfdlL7Xz05E9IB7rBwCfapuLS51
         AynpHUM5cKviY897OHvypTusc7FwKO8xYSBLaEtpM2bc/4lMeVe/rEcrM9pBtTx1/zTA
         bg/XwsP7PjbCrXA4Q7T6NPPirwqOXtACI3BsmJ0/Ub4xnsfdWr0yupOVu+HQF76wkvAU
         1pQw==
X-Forwarded-Encrypted: i=1; AL+hErEkpy7V7s2+gwdmCEPtiKHxJ9hZlLqqH5wqLMj+AvmEuhdzxrFHIGH/JTK7SLjmoLvWaHA8JR6Vm3sz@vger.kernel.org
X-Gm-Message-State: APuU4Z9cBBfnHgFdx9XGDLhSAwqEt8BYweQA1lAfhrQoMIOoDSbYzzIM
	3PK9Nzj043Px3DM2u/E/RMhcktrDls0y2QVPSeca+bOqVEsf7UWc7muh
X-Gm-Gg: AZFdTZf8HNRpDDcWl5jK6jqZpeHEYE0L43fIi2IovQ7mMFopYPAtkhRAprSbHYsXgSN
	lgcX+8nim2CdK2bShOZjD2B6b3rYMvEta63mm9VFUwPnaG6fRfa2hBCZZ5Q3YLrCVeEL6ssm1yv
	3p9WzgHaqNNJ5RMfieB0CmGNAHEw2jZhP4FurI+6EfwzLE/LjzErbhqJce9joFgZmcJhWyM/2Ng
	QyEXsvFt/CV81fFJMnKFZuIXioksQ9oVq1M392MGKxseeetE6Sl2jvRHwTNI07SUv+jCf+AVkYh
	9AgF2yrLnwa9LZTNehTKHcobhgFnhAhoq/nvSp9OMyLAbC947Lo8+PujlwQppzmlDpEyyUeJfc+
	ElA38V4qau3ojn5cOZK5QyH9E6ieNEQ4WP6Tv6DLWwMGO5H8Lj/mUSh4Zxy58PVlhCnuavy01HH
	BBNUHP6JiJdHEhEh44h322osItTApr+AxCEkJGsnebQ+MVo+Ztkn4kW9CQZPZ8pvbfkfcUsV/SV
	3BtKf/JfT91CjmkK+EPIyWcX/HDK+Y4CPEfRQe46woyHxPiPfW0jmP90OwnHoz6Iz+iSxKRd/2Z
	nY1xnUIjW4Rd8LGxmCsVqjMDrIulbbJdfG38
X-Received: by 2002:a5d:6f0b:0:b0:4cf:fa10:2d31 with SMTP id ffacd0b85a97d-4cffa103183mr2668720f8f.25.1796302056597;
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:36 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/7] ASoC: dt-bindings: nau8810: Add MCLK clock
Date: Thu,  3 Dec 2026 13:47:27 +0100
Message-ID: <20261203124733.2101884-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Add the master clock input. trivial-codec.yaml has no clocks, so move
the nau8810, nau8812 and nau8814 compatibles into a schema of their own.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 --
 2 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml

diff --git a/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
new file mode 100644
index 000000000000..285dc08ab289
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/nuvoton,nau8810.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NAU8810/NAU8812/NAU8814 audio CODEC
+
+maintainers:
+  - David Lin <CTLIN0@nuvoton.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - nuvoton,nau8810
+      - nuvoton,nau8812
+      - nuvoton,nau8814
+
+  reg:
+    maxItems: 1
+
+  '#sound-dai-cells':
+    const: 0
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: mclk
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@1a {
+            #sound-dai-cells = <0>;
+            compatible = "nuvoton,nau8810";
+            reg = <0x1a>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..9fd2802bf391 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -27,9 +27,6 @@ properties:
       - dlg,da9055-codec
       # Nuvoton Technology Corporation NAU85L40 Audio CODEC
       - nuvoton,nau8540
-      - nuvoton,nau8810
-      - nuvoton,nau8812
-      - nuvoton,nau8814
       # NXP TFA9879 class-D audio amplifier
       - nxp,tfa9879
       - nxp,uda1342
-- 
2.56.0

