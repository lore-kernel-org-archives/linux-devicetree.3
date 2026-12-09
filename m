Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851024;
	b=Fz/QUjhk71fKchJNTk5TKC2uHgCTyqyNwq5Nv0HUWPpTt4I+LAHNpijsZdPlT+u/Q0dE
	 622Rs55vNNoQrtgE/SI5fCfmmJzhbiZYe3rL5SX8++nN2F9Abp/muFDE91+L+33+/AWwc
	 MW9ORSH8BPVxbES/PuZe9nMxpcPQrD6Ha2E5xq9fOXjq04mSzkjO97M0YbY4ymvx05IZs
	 nxHVe4iPVVrRIXKzTp70dC6chYF/4PNaKZtP3LcEgfDGRmzUxFwALOnwMF0QqXUWoR5GM
	 6supP1LAtpehPZ2jmTVenLJdwo1OQ3e6MYWNW3ZhLyv8W1JD3REjR/HTOnvbLxe56PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nsnz2/UwMHYzE+szgyGpMQ7JiGXAiPB5B7vyPk/fLl0=;
	b=X1ZBroBMMqm0Jfl8dRP+QnQH48r9x8V+5CK5D/hnsvuKUrM0y5lgsrCCCjkYWdHL6OoJ
	 d75uzA+ZAQeGdkJ2y/3gMJGq9RKOKjksfe4v01ofsb8yRv9PrCmrkyFZpF6h3enAlfXFu
	 zc71+zEGQ0Co/UxbzpLDcLb5Kr7zd4tRkD4pfXDI9wgzMkCBLzf5mx9BOhDMb5rsgfLt9
	 5mjzASkg4XkRvlH/zIzZ1icQXDgYp+Itk9g5S1DgnBAzckQOV82Nbh60nYdW4ihYxZXCi
	 1jN/3umuDT10umDHTrmuON1w1KbMKu5Ki2/ECHYLZ/8IOY5bP68zMmacIDP3HtiviUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQcfMibK;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4871E606A335
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4871E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQcfMibK
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-384d59d1ee1so161486eec.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851023; x=1797455823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsnz2/UwMHYzE+szgyGpMQ7JiGXAiPB5B7vyPk/fLl0=;
        b=KQcfMibKzW1lkVJtqqre40t+Z+QBKjpBl+4ThF2KPkx2JCuHvLNY73MTv2szD2AsdG
         WBZeYCiNJ8bT+Yxm0nn0BEpfCYXdUkUTk6ve8vcr/nUljy5JzouPxRqXG/8f4HAqphNw
         34hcwTKcXRCwBpp6lj4DqGUdUzfSNTpEJiC/5aLg1X4qgL5+4fDszEp4L1sn5VETwBYT
         i9Yg8a0z7vU0luA10WihPmeUQhl5MbGUK10n8U448TlVNJx6KGmC8KC4Xayro6D1dYLV
         imojJ9Xt1kEZxOvlhpy94hSARAWUiLCc4Un/qvCqIUg9nN58CgL1arnGcemHKmRga/YN
         lqWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851023; x=1797455823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nsnz2/UwMHYzE+szgyGpMQ7JiGXAiPB5B7vyPk/fLl0=;
        b=XNGqRC13ZA9kmcLGWfCsweJa8jPqZZayBacvF1u+9wpRwpKgaKMcbTX9p8zmSnyExy
         HgmITa0/4zNuQOUKlmIlURVCix/Fd6mM6mbg9njqKJJOvqi8tK2BbVRipHfKQZtGrmic
         vHDnSU/rTJqBQYR5pLWzd0Rg1G1n+0Lw5uCCO8RuuxMgqu2aYuN1AvT0t/otcuQx5bYU
         q8cKLJhwK9nBE5XEFjI2jaVpbL7d87611o6BfV9Rje4a9DMFWd3iqeBd44VqWJeQUIOq
         M8lBBtTqpzvGlUJgaCxZA88DymhzFUVwyI95slS3GuGoalurDGDjY2qaDpmlPVtOctH0
         ALmA==
X-Gm-Message-State: AB4q+uHnrGEdoPvaDNjnoT6i73e42AX8jLV3u5Hu5zT1l6qwyL2rG3Gh
	LK0M5FdThSS+IJaLt9Xu4RRh1oXVMYbxZUwowmCXAlvU9KOLj5tjpqnb
X-Gm-Gg: AZFdTZea803bKsS4uCQ0LHwGz+CQswGFFJivpt1ivzXkgBER94B1+AOgiGsyXrQL+aW
	0BWnNDw3J+pDPAFIsChyYlpycX6s7vLOF6Kbw8agIs9RT0F+vMrrMxdYckSGJ9/FGKijv13klg5
	d5CRnH1Ba0EvPBY36UjO20JHQ9sa+tqLMoJ553+UJ1IYJQ3KTIXOHbEzGm0XBNI6LRvj7W+1UUU
	uNECN76hTMuV9j//hMPcPyr99irh8wMBPdrj2NvasO1AMBszScjmsLfRIvUCCYxyYIsKSaDG412
	3P0VMwteOfYJTleKZq+3rg7uYXLw0n1vBKHBOw8hV+4yQtrB5bbXD2f8lb718pbfnDoB3ROfw0H
	U8lDzMJxZQ5B6HMdrME6CRTyj6FJrLrLiU5XtvNTFHZNQqMk+CcbCvbX/ClgJcx75AIe8O+dnAb
	Vkk4ElBPz8tCn6ggIHWx48PPbQG1x1kN5hDKWmZKAMqugIoHVYD1CjChqIXfLKQpbv01tPudv7w
	LlugOHLUzjrJx6HJ7WWjkjj5Jxlaq399gDuFC/pmNe0weLZOofg+PRHADsGR9sbUoq2JOUbSzBT
	eqvZ6xO5yXSrH2CBED7khfE2Q60lFoB1HglnB2RDAQ==
X-Received: by 2002:a05:693c:88c4:20b0:381:6297:8f99 with SMTP id 5a478bee46e88-389bcc30bc6mr4853857eec.2.1796851023527;
        Wed, 09 Dec 2026 13:17:03 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:03 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:12 +0530
Subject: [PATCH v2 5/8] dt-bindings: arm: omap: document missing OMAP3,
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
Message-Id: <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=4346;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=FhkJw/sNFeEB0uIyobQHUthDpDwOyzAMls2bBrjwzXs=;
 b=R+xt6AYXwVCj5TectLU60lq2pCtcq5Tp0+xIrv/HuKbo0INt2xswrnRZKBAUMrrROAjAAJOj2
 j1vEobOpWUsCbVequb0ErQX/tGSgAZue+M7IivQ6CjBh8qs6mYo1lEW
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several in-tree OMAP3, AM3517, and OMAP5 devicetrees fail dtbs_check
root node validation because their compatible tuples are missing or
incomplete in omap.yaml.
- Add missing "ti,omap3" const to the Gumstix Overo block.
- Document the IGEP OMAP3630 boards.
- Document CompuLab (CM-T3530, CM-T3730, CM-T3517, CM-T54), TechNexion
  TAO3530 and Incostartec LILLY-A83X based platforms.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 56 +++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index e0af554388669..86c68f118c5a8 100644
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
@@ -91,16 +114,40 @@ properties:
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
-              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
+              - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
               - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TMDSEVM3517)
           - const: ti,am3517
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI AM35
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3517
+          - const: compulab,omap3-cm-t3517
+          - const: ti,am3517
+          - const: ti,omap3
+
       - description: TI AM33 based platform
         items:
           - enum:
@@ -241,6 +288,13 @@ properties:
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

