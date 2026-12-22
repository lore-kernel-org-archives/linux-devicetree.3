Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934725;
	b=q53byqSNywCMUpm1UsapcxVOhxb+2/imZf/cuy/DpXp/K+itQplXU0FNEphGpT1mMS9Z
	 sXafJH/pG3D8KV3TRpqqWrqb+cyqNK93L5Fo8rxA4KDOtbzNQ1Y0jV/Zq0NsMkoE0Swpc
	 IZy6sUomtKearHasRHRV6V8mq+hiI7nvpFMVj2ULB15OA93gjI283eu6vuL+yVfNjhhea
	 arLt8eOvOPSNXpemjm2obGCX51ArwPuMjtfj8xvx7HFED7EwfDwFtqyT/MToRJwZI5F/H
	 AqvOFsEVJX8+bqj+SPu2d4z6aidwBLtcZYCrpvb8s76DMxizUMBV9CHvGvATPEf5myA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
	b=ED8wTsqCgq4EeKl/uDHM2eE5S7YrM/ZOi/UMiJHt6fvU5nrqYVefvbioGYUsntkz/VRz
	 6M7KesByx/upFtFvIcEA19UkKrdo11nS4SlZi2hWUG/lydaEiGvXD+OIYqPoKwC2mlJ05
	 EMkOSIyiYN/ikB5tkI/KhysAZCkdQo14IPj0z2WuMh7zBUi77kGKZKcCiP/Sl5GAIiwxZ
	 8Y2me5vBaS3Pak2URDY0gNsS40pqf/9QE8Rc89TJhcnR/y14Z9QXo9PRG8zFOnFCOWCHl
	 dYVz24t818pKm3rwUEJV7HVIWYls3MBRyDIWPLJI2mCu1zO/fJWhaVHossf6/FHmt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HHZqeYeG;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A64A606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A64A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=HHZqeYeG
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so368725a91.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797934724; x=1798539524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
        b=HHZqeYeGnSkLvzMby8TvuCQAR3zDuB76tsbRfUXNBgHTxUfti0YrLduLiv6yyuA/sb
         5WH6ZMmfUKWUoxVMfJ5fuj7abaTPnRmhTX1HO39HotVyBfNI81FVK4gaBTWZ8opSuJDJ
         0mHtLK7K7g94qTvu+sCZhzIlT0esQoT64E1If5/Pbyj4RjSj2p4HVx76rfbnmJ5B8EwD
         iz66wBqHBelD1ZyL+zS5iz4qywRDt6ncyT96lJJt4gjOt60xz/TU7DbW7tbClqE8r2ED
         HwKPG2JCJZMEDp0lDzmjs+n00BXnR84a9iCShQoYGx3VfIlD1ZqgauLtEo0jEB+VDk3p
         A7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934724; x=1798539524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+qPp1FMJQ0jmIxrwnZSkhJGIUxLE5GI2JuU79wg/R0=;
        b=e+yQUeVQj6M1zkVGtadHDFcM4ygu9xBrtSIWavDXFtUtHvjFtth+ck6zsYg0lQL+Ru
         5qFP6wuRxRZVDoT7QzpJ+iToRddAH4yIm5NWK/tQ+zENITEiEqhFAvEBsZkFI7FdOdB0
         zpJayHA8aA2aWIfznhWYTMJVvqjXxX4Y09ScmBAdE7Xy47tfWLqVMVXXyPfVx0dpnA+T
         qJp/eu6ay2zMp00sTOEfpGqeQdHDyOmAuihSI/8wLBXjOvSpTmGeJUvRAjhrt7/gliFF
         J111gSD3hSbP38icMDaAutGYsoSepDAJeaMtBShL9xTrO9fGVhQlkm/6De6bXOxiRQql
         /UiQ==
X-Forwarded-Encrypted: i=1; AL+hErGxqrpF3840y20kbPYR74pTIHym0Lj7Y485zqeCkWwQ7y72h4a0iRrvmQacgXcpf5nFQouBUbnZFjbW@vger.kernel.org
X-Gm-Message-State: AB4q+uFM5JW/2mrh7Md1WpY6YPq2Y6lQUjK9SMToRANIfuqEBuNNWD/A
	RdvhihSPrAuytwlEDrDGU283SkLG3rnJyR3XXShdk2GOe3/q0V8D6cLfhUrJ5orvoZQ=
X-Gm-Gg: AZFdTZeA4DfNLqxtePM45w+wa5Vm2o1MzHdMhmzi7AYtMH9GeDTZ8twg2WJ2Y48VygQ
	2hJyhlGHE39WkzhKf4mdube8Br5aOuYW2kvSyxk0st+fw+Tl2geml5KdKhhM7WRsggnZ2oOXyXD
	uXkM6c04/NjftL+0FLeAk483+/hySca9+8KePS5rDCt9JTcoG74DKJsl1g96nGZ13r7qf2IS91E
	SxOKYhMOBvIYhCfdJrfRft85BMeuH7r3B/tAItCL/tKg6kglx7EQC4pwNdyOJ/V4dKMD7xVJ0u4
	/inpOWtUYrbOAaofwh3ce5M60LL49VGDZsBvEVDNSzuNKXTRnAtr7BiDrRoDwWTYw9/9txNqAWD
	E4T9RhLTqUtd/cCusjQ6Y/nGqIakv3OhJOz/lbtkfADFMaXxP3qysZ8fJlKcArY0Rth3rFHkQzo
	tEjloAlode6RIiQqbWZRVXo6B4NWjhMmIHUDyq6fcBlJ9oMqOjqAmKF4fxWUwFUCfP2oqBqJ9vZ
	JYfIU4mlIeJsKVORw/0m7AwNXKxtca9SPnFftQzj6KD80hJ1RnjMkDnhCA258krf0oBVdbImlxx
	zoPcVr67ekAgah87HV09Sl+rYtDQuMvO/GIFwbCtmc/twYUv1g5wGbxHa3CIiZuUSehAV9b1NNF
	rbM71EM67GBp/vTc1oo6T4zV/aoxNVp3BrTQ=
X-Received: by 2002:a17:90b:3941:b0:3b9:b659:5621 with SMTP id 98e67ed59e1d1-3bbbb9d8990mr1248352a91.58.1797934724188;
        Tue, 22 Dec 2026 02:18:44 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm11781720a91.13.2026.12.22.02.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:43 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Stanley Chu <yschu@nuvoton.com>,
	Jim Liu <JJLIU0@nuvoton.com>,
	devicetree@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add nuvoton,disable-gfx
Date: Tue, 22 Dec 2026 10:18:42 +0000
Message-ID: <20261222101842.848164-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

Headless NPCM8xx platforms that do not use BMC graphics need firmware
(such as U-Boot) to lock the host-facing Graphics Core off via the GCR
Module Disable Lock Register (MDLR bit 3, GFXOFF) and skip selecting
GFX_PLL as the pixel clock source.

The host-facing Graphics Core has no BMC platform device node in
devicetree (nuvoton,npcm845-gfxi only describes the separate status
snooping block used by VCD), and MDLR is a GCR register. Document a
boolean nuvoton,disable-gfx property on nuvoton,npcm845-gcr so a single
firmware build can serve both graphics-enabled and headless boards via
their devicetrees.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Companion U-Boot patch: "board: nuvoton: arbel: Allow disabling
  GFX via devicetree" (sent to u-boot@lists.u-boot-project.org).
- YAML parsed cleanly with PyYAML and passed checkpatch.pl --strict
  (dt-validate is not installed on this host).

 .../soc/nuvoton/nuvoton,npcm-gcr.yaml         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
index 9f6f009ec991..8ee3cc69d876 100644
--- a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
+++ b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
@@ -32,10 +32,28 @@ properties:
   reg:
     maxItems: 1
 
+  nuvoton,disable-gfx:
+    type: boolean
+    description:
+      Disable the host-facing BMC Graphics Core (GFX) via the GCR Module
+      Disable Lock Register (MDLR.GFXOFF) and skip GFX pixel clock setup
+      on headless boards that do not use BMC graphics.
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: nuvoton,npcm845-gcr
+    then:
+      properties:
+        nuvoton,disable-gfx: false
+
 additionalProperties:
   type: object
 
@@ -52,3 +70,9 @@ examples:
         idle-states = <2>;
       };
     };
+  - |
+    gcr: system-controller@f0800000 {
+      compatible = "nuvoton,npcm845-gcr", "syscon";
+      reg = <0xf0800000 0x1000>;
+      nuvoton,disable-gfx;
+    };
-- 
2.98.0.rc2.307.g244b56dba8-goog

