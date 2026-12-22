Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954941;
	b=Fu50G5FJScQHpyMlvgE56xsxQ2uPQ1Afs0j8bm3+EJHSTfhZ7I8yvX2yF5xVP6TzZ/kW
	 JDnHDYYhIuMKgZxZoIgLiyqjL7p+Ufe0hH37nDN9t0+BRsux99AQJGdSAh68n2fVgyOZj
	 5IiDh9ftKEUZxDQt89tSy8yQry1CnbVSUWsXhEOnPKto2A+blvxjsvYFUdQWalfuJUoTT
	 bored2dnC7FZwrWEh5gtoNa15XXq/6iRRKF9B7abx/4T42Riv9nqs+/Yc0in0nRRuOKRM
	 PnQ/nT+dDHWKNx1GUpL1KgTHGWvmSW7VOBDbm3z19fbRKcf7na3/lpTz4ozhgRCVdPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
	b=Svv2Akr87200hjaLKXSWoL6zs8lINFGo8PGqIa30ADROd06NEEMldL0QBvpu1Nb7LZcZ
	 L/oRcawzSfSrdNyrHinLdGoyWotu0+//lus1pHGtLt9aKz/XAsJwnhhFQYU2sM5BVLnnU
	 by97xqQuiRYA+4MJZQWtyF8q+17+m+fY5EsYJLN9Ru6CFt0nbwvQt2XiL1oZr4Tt7w+/t
	 B7UpsF/klOq+Za3YWaU6SDW26juEk3CRdCF5+yRAMw6V2shBKHwlWmta8SZPVnkAXai/0
	 EmO6Jvoo8dnBNnqO76PfbOXH8ioyD3lHTwg8xlmE5I7JD2aWRAXnEHM52JFnF0GsfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubKHogpB;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B32606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubKHogpB
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso597461f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954939; x=1798559739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
        b=ubKHogpBLVSW6MlR+DgVww3bUAacHQF/RF1rHGF5bRPKnXVWVWB9Ij1TP3bKWz31Lo
         +n2sfTH2QIrkJMri3NNX9DA5yH0zcfitOHtdRNvUGgMM09woya6eTceFID7b4/o6dgtY
         +q7CLgqSuPBDu2FirtlgxgCbymNP53rtCxpzCeJZgVoHZxsKHvSxWhjcLd57O2GyqZ1Q
         BBQrhYxB6CoaEOc0sf6e2OU81E0fJLjbINJM3moHbpB7X8J40n6nMTkPNJRqCaUgbY0m
         Aajzzsgt5o1uOPMTIjjl0G10t4ZKEX0r899HDqB5NKGaACn+ThGG2EVZQ+3d0lvtkSnX
         xfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954939; x=1798559739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
        b=qoI4AqoFV6+iAamDrrvgHW6FxKFIAQMlWPF8h95waVbN4/NUxRe1R/RQ153trhvPqM
         vEVbA+JXs+M135FzhSwLptrgFpVKeLr1ZnhlDiHeyD/FL/OJKGKTALEMJSwM+jPDmb4r
         zHsrXvbe/upE/2XFfWtvCgbN1qKT3od2w89h1pY70dfE3uVpkY7zduCX8XBJ0Tzaq+Ri
         F+o8DklLvbr8vMmJ7Kzh4qhkRNWeHQdosMxh//R8FZNwzBjSeEC1TRbPQStLAYjyLqOo
         ohV4mNr4AEC+Ez49r577dzEEPKLGWrrd3H20mspzTxSDSB6Mqi0aPNBcjoBAsijBejmx
         mqdA==
X-Forwarded-Encrypted: i=1; AL+hErG4PoGT7sianG6Ws9x3o3/L6sH4JX8+eTTvDz4+GyI71HIYHCQni8sORPN36mlUYX4PE0wYtrWWyWpA@vger.kernel.org
X-Gm-Message-State: AB4q+uHK1qzvhdpHG8zYGNNIkjV+/4M/85XqfFYRjxOAptK/JXIlEJkN
	tuPhn7dbZj+k4DvEcdnBV/1qgjOgDZ7WbszOa2ZnpF1tb0E9bcTKgP2L
X-Gm-Gg: AZFdTZfjByX2Lts519qB+OwiEbal9c4SxCp5bXXy121ieBoTOrIuMsag5M/f+xTxIfS
	eRw8eGOEo6hA7516zqC3XPo+h9kKrM5bb5k2mvOQpoO8BxQWFrx/HF+Y4AqLteh1EgIoVHaZJyA
	AlRFAp2hJlBz9ASUWE+e9OwXAF8sVXY3AI8wLj5ku6TQabx+39JZCeFA/modUrVLm6OnVyxRUel
	KVl36EAuvf5EQzhENREzW2OcdGf6asAPB1ABQiPLd8ayxoEyDqWevBT3yMbkZHEEif5zGsmYGqs
	4jR5NXdRVL0MAzL4GL2RWRXzSUz3XwgNdCk77i670pJqx5VSMQghJ79hNpcWNus7tNGnnRLnwvp
	3F6Ia11ywqh2qrJhsSWN6TxU9NTST5Mh5UIK3ZeYjwJjN7R9s2ULOCkoXRaA8ziZRBp32rzM1qX
	qYXwpBFkbvpuNfxCMVJXAdTyTeli+lSVyCjDaOgamN+SNnHBOOUgbAE7k6niVLUFwfZlHqbsrN2
	3ZhZUDL5JM4v5X/ef1U80kg5ncIh/POWCmYRkN2hLCC+wDfMFi0C2Txyd+rDZv9z4tK3rrj8mJe
	gYsCaaH5X0TfWy853Iqt3JM+5u9yJssGbVhFs+YvHaRmRyDw8pC4JFEgjZujW4CTbZ/O04TSMfN
	9kCjJ9ypEs8hlccvtvJsQqbEylljJOLx0RmGnl1TuaQKPLk0Ua37TNBUuRMFr
X-Received: by 2002:a05:6000:471c:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4f00e0e021bmr5612280f8f.35.1797954938920;
        Tue, 22 Dec 2026 07:55:38 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:2cfe:4331:e987:f2e4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm24022684f8f.35.2026.12.22.07.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:55:38 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: power: reset: Convert Axxia reset to DT schema
Date: Tue, 22 Dec 2026 17:57:56 +0200
Message-ID: <20261222155756.17593-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the LSI Axxia AXM55xx reset binding from txt to
DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/power/reset/axxia-reset.txt      | 20 -----------
 .../power/reset/lsi,axm55xx-reset.yaml        | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 20 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/power/reset/axxia-reset.txt
 create mode 100644 Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml

diff --git a/Documentation/devicetree/bindings/power/reset/axxia-reset.txt b/Documentation/devicetree/bindings/power/reset/axxia-reset.txt
deleted file mode 100644
index 47e720d249d2..000000000000
--- a/Documentation/devicetree/bindings/power/reset/axxia-reset.txt
+++ /dev/null
@@ -1,20 +0,0 @@
-Axxia Restart Driver
-
-This driver can do reset of the Axxia SoC. It uses the registers in the syscon
-block to initiate a chip reset.
-
-Required Properties:
-  -compatible: "lsi,axm55xx-reset"
-  -syscon: phandle to the syscon node.
-
-Example:
-
-	syscon: syscon@2010030000 {
-		compatible = "lsi,axxia-syscon", "syscon";
-		reg = <0x20 0x10030000 0 0x2000>;
-	};
-
-	reset: reset@2010031000 {
-		compatible = "lsi,axm55xx-reset";
-		syscon = <&syscon>;
-	};
diff --git a/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml b/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
new file mode 100644
index 000000000000..93851b6bd313
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/reset/lsi,axm55xx-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LSI Axxia AXM55xx SoC Reset
+
+description: Reset controller for the Axxia SoC.
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+properties:
+  compatible:
+    const: lsi,axm55xx-reset
+
+  syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the syscon node.
+
+required:
+  - compatible
+  - syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    reset {
+        compatible = "lsi,axm55xx-reset";
+        syscon = <&syscon>;
+    };
-- 
2.43.0

