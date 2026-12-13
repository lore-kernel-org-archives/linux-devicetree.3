Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189452;
	b=HhMWEkwZVQ/ERtnzDbddrXHsaTVsWJXWNjtmslP2fjVtpk/NREvloxVG0mbW38g4Gazx
	 5EHja9dOPSwC5s1iNfTdNTKEtwI7mr9QJpJKeorHm45B3E0C8Qq9f59REWoI5IyTjylnD
	 hdgz+FIxbUB8jDE5+Vo3tO8B0q6GOuvU181wj+hxfYk3oXJxPVLh4SpVmq41oHzSOLJKc
	 q0cS8wqcI4eeoEKEWRLNaP4EvPBIS6GXkSMaKjpYSAYzhMO1rkqOxlIHaWXAOQqdhA1bo
	 KFqI/N05W+MTVhED7X8gA4CwWPUSB5htbQ2dJRAlZypmeTSYFgv0s+fsoueEvxD97pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fNYq7A+Py9jkWeJ1C9mc/LVaURPyx8tnwAocksxhI2k=;
	b=fkUnywwl81R6+t075Ue0OMCH/UsMKICg7wuu3QygXTVjOHKM9Qbj2Tbz50gqQ4LZLhXl
	 uCtYX/dMy6RhG0hqV3jttiMIId9IrBqNjBiSwPlh2Tfmfv12AlmODrAF20fkxZj7JtukD
	 nZ6p8sCTgHaFnrmuks+PLygA0cM8wijrecWc9/uIYwcIaxcph4EMN5h6YXHR04YGa5kxU
	 /KTkkw9HVPWkUmfDUXNpSq1iNCGfpFkNrY0cqDcY56OZpNAZpqnqRW7yUwEHQPxXkyyKw
	 wKULzJuadGu4QyC0KpLt5P9GjlWKsyb2jUVXd6b85i6JDsMunnRl0cjHJZURXY6Sl+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jt1c7kp7;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866AB606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jt1c7kp7
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38751528506so348519eec.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189451; x=1797794251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNYq7A+Py9jkWeJ1C9mc/LVaURPyx8tnwAocksxhI2k=;
        b=Jt1c7kp7XARrPndUNgxOr4tTp76KDcK2Hno0gEe5wsxCgXZ0Anq85QGpuPcNhtCiHd
         +MvDZp6/YqdDyEJ4+BPWPU4tPoXT3BBOzNfo3j4Nftw15kqJL74Nz0O9+QNfZw4TTQX/
         mpM5LHiU+SFfP2sLQ9WudApqoWJhPEGLw2/goWKaYVzneQVNyoP6Sb59/eYx3HtMBTuD
         69gWNEYyGxkNi1kLKJcjEMogKjdul7xovgINaZOZRpbENk1vpcOY81JsDtoeQ8Ko2QHo
         8GBFjXu03S6p/VGz4lhEGRLpq87+bBJdE6CHeCA0/d6xKWMCi+dlILTECSL2Bwmurrli
         UNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189451; x=1797794251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNYq7A+Py9jkWeJ1C9mc/LVaURPyx8tnwAocksxhI2k=;
        b=cK77z0D4exYjCvfJ+Bany9PmlAX+NswpOWQcP4fMKUz+bYwBnI4XZW4Xz55gH+2Z1w
         klXfYFrS/BhmqYdJpozGlb5NeacJSHQZArmVKgKfw/mWxKJLoIVt38jcbu2w3munPG/m
         S4kwBZz41ffUwSDQJ5Xb5rbn13MK+HjNby3QHuwD1724kvRpwb0e2yJLedKkpkKy/X+4
         UcJ0tQ1cMUc2iuvaFa+jm1qmO4UuupUv68EMPnEfIE6XhqmXZTjmVtwoxAEv+AjL1Iqa
         rGdDIcDw3qPTjGQ13niolGp4M04SRq911Oxu971spzea+WbnPtvMcZDigExQIKy4wfjz
         AXOw==
X-Gm-Message-State: APuU4Z83tPbllnJ0+Y+Y+uCyiBF+x8rSo/geDRXEI42RvBniblIcrctV
	Gjtis3SibyvZjoBFWZ182E16r9zdJzz/QC0RJK/XKRNjifRcdzh3QAWJ
X-Gm-Gg: AZFdTZeY82NlOACzVmb+s+L59j0fYeJuYMBWbOvKwfkNz6RVJCFHJVPamxssn4ZUfi/
	L8FzPztWMDoWwW02/dtuZ0h+HIW0tArvBVSTSWnENQS+drOtHaml0uIJpNMiyYOWmgLPw1sSUva
	11bbqj7mkwB5XWSJ86L16F09kiv5Bmi0GtSYI8GxWvx4NUCoe/KETcCgSP9tnZEmx3hs/InAigg
	7gqlGLgrBvePLCqASne+dDFv4bk6LaK2p8kfwOaCUIuYZQQaNDhBICBq2dhpe2Gg+6QFX4W2VUR
	BPqibzZJ+h2scIkHGcEPk9GQ4nFNZrFcyLgSIOekeYw33N9uFkDIv+jrRtClydCppsGJVxOBcU0
	KRXU0JencksxKiY5nW4AGZYmEavsgvzvR/fF0RM9pCWAf5fM85GJP5aaMqvTpF5yrepd6USSQMr
	BrBq4s+qfiKdFDsUpmBHEJYgxSaQjUlyvJaWHMqhzALLyQLXBCXmZmhJw8uIpc+LNIuPuK7Ttur
	gJrSXUTecalTy1JBPXPRVDTzQRYNBpN8z7xN3a3lxm0CuoXWguIoyo/8XgOOVpW9ymttnnT2luH
	MGOUd6pulIJ+8kj7i+eWnUOa784wmqyzOEH/MckpYA==
X-Received: by 2002:a05:701a:cc90:20b0:1b6:2ee6:b65a with SMTP id a92af1059eb24-1b62ee6bc05mr3886166c88.1.1797189450494;
        Sun, 13 Dec 2026 11:17:30 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:28 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:46 +0530
Subject: [PATCH v3 5/9] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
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
Message-Id: <20261214-ti-omap-dts-fix-v3-5-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=3934;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=3AY37YeKolp1nPARx7Cghnn1PtzAcL6f27+BgJrvLbM=;
 b=gZKt+QlH3CsGQcHGqRS2gScz+fxQgWDZxKHTRNvtFZ24ER3W3CyMWzsquvUl1n120WZCS0vKk
 hmgcSsdqu9BCaqFtCb/kQObSU96BU8mkUs3SFTAYVdzjQ9bTImsYs40
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several in-tree OMAP3, AM3517, and OMAP5 devicetrees fail dtbs_check
root node validation because their compatible tuples are missing or
incomplete in omap.yaml.
- Add missing "ti,omap3" const to the Gumstix Overo block.
- Document the IGEP OMAP3630 boards.
- Document CompuLab (SBC-T3530, SBC-T3730, CM-T3517, SBC-T54),
  TechNexion TAO3530 and Incostartec LILLY-A83X based platforms.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index e0af554388669..0a6047f1f85b9 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -50,6 +50,24 @@ properties:
           - const: ti,omap3430
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI OMAP3430
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3530
+          - const: compulab,omap3-cm-t3530
+          - const: ti,omap3430
+          - const: ti,omap3
+
+      - description: TechNexion TAO3530 boards based on TI OMAP3430
+        items:
+          - enum:
+              - headacoustics,omap3-ha
+              - headacoustics,omap3-ha-lcd
+              - technexion,omap3-thunder
+          - const: technexion,omap3-tao3530
+          - const: ti,omap3430
+          - const: ti,omap3
+
       - description: Early BeagleBoard revisions A to B4 with a timer quirk
         items:
           - const: ti,omap3-beagle-ab4
@@ -72,6 +90,7 @@ properties:
           - enum:
               - ti,omap3430
               - ti,omap3630
+          - const: ti,omap3
 
       - description: TI OMAP3630 SoC based platforms
         items:
@@ -79,6 +98,10 @@ properties:
               - amazon,omap3-echo             # Amazon Echo (first generation)
               - compulab,omap3-cm-t3730
               - goldelico,gta04
+              - isee,omap3-igep0020
+              - isee,omap3-igep0020-rev-f
+              - isee,omap3-igep0030
+              - isee,omap3-igep0030-rev-g
               - lg,omap3-sniper               # LG Optimus Black
               - logicpd,dm3730-som-lv-devkit  # LogicPD Zoom DM3730 SOM-LV Development Kit
               - logicpd,dm3730-torpedo-devkit # LogicPD Zoom DM3730 Torpedo + Wireless Development Kit
@@ -91,10 +114,27 @@ properties:
           - const: ti,omap3630
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI OMAP3630
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3730
+          - const: compulab,omap3-cm-t3730
+          - const: ti,omap3630
+          - const: ti,omap3
+
+      - description: Incostartec board variants based on TI OMAP3630
+        items:
+          - enum:
+              - incostartec,omap3-lilly-dbb056
+          - const: incostartec,omap3-lilly-a83x
+          - const: ti,omap3630
+          - const: ti,omap3
+
       - description: TI AM35 SoC based platforms
         items:
           - enum:
               - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
+              - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
               - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TMDSEVM3517)
@@ -241,6 +281,13 @@ properties:
               - ti,omap5-uevm
           - const: ti,omap5
 
+      - description: Compulab board variants based on TI OMAP5
+        items:
+          - enum:
+              - compulab,omap5-sbc-t54
+          - const: compulab,omap5-cm-t54
+          - const: ti,omap5
+
 additionalProperties: true
 
 ...

-- 
2.56.1

