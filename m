Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038953;
	b=VEftlR/Wrq2FgtgeDcZAxqEgTPhe0HxLbDAxxujHfuxmPPjNW/NXXy3AQMlCnd3nnKdh
	 ExO6MsTkz4bh8krQHvoBfuF/VlKUUCt5rfDjYBx+CO/uBLNpgcoGvLYyDxUz5UpF9yQqD
	 RxgYIXiDMzY7hXUCAJQrGICWCLP6htShsORrQyIITBk75Q4m9xFKXfetGcG1m/O6Cp2a/
	 IfxN8juQBLGvvTabQ6ca7XrgGnaKu4kisVK24vcuP+06E6GUlQNdH2kEyd34ciyuh40dC
	 M6+S26FFGe9zB0SsAYK9GJtdH1pbOzSYc0LVxpW8NrITi3b6Hn8Y5BkCpsrD30VUDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
	b=0UNmveGpkcCmU89xyRDm/f6ZnNcPyBV07c3X92710vOlUggxojwQkkh6zuB5DcA7GNwW
	 +ejvfoc8C8/w/qvEw2dF9UZCIJuqtd8rt4Zp1CZV9QbwXG2wj6QVsWPg8xSL6KeYNd6FB
	 Iz8jcBMuuteb6tALqcGlekgVahL4YKfeIJzwuem55wz/1PwV1l0rVoKl41M52PsZnY2bs
	 mzfUbsHp/KfiukS4c8UWqJTLnW4q1vPnTllrd6tR+PKrs39CgE5NnISZeyN0pZnXij+/o
	 kZdxV5KgO1AeaWj64Bw47eCwetp8ZJhNHCCWKWCRCOI6v/p2uxiOCtq0ZdNZiDqzkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2XD/TMo";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B5060A261B
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B5060A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2XD/TMo
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1739801466b.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038951; x=1796643751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
        b=f2XD/TMoQBpoaZJyn7NnPTpuCw4WnyM9/Dg40TA6+GNtmeeqqvo5dvKinAce79zZS+
         o8f2XFMo8v56IcJ8YXeOE3MPr7vlWGs4dVDCYtPA+tJeoA7SOG5ROrqPLwC0reFKrPKn
         nKsXHpV0v6Koj4262RiphU7chI9SUSRVlEysarl6gnFoDCZcUvQKGkStu74baLoAfrqr
         Cks/Rvb1aDEIrhoeMyKcLJxfZipbFUcw/wwwjZUy0HhJGjjAIjIdUUPqKfrRj1jv/89/
         C11YlOkuNSAaoYeVbD9H0kk9xyvY4uSSoNDxxqLCVtRfHH3sYRG7fnCmd3NM5zfwREX9
         i7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038951; x=1796643751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylv1Fvx2rAQUe3/62Br5C8TWRRtZnMgoo/McJEAERG4=;
        b=Bu39M77NHyXh3DrYosIbw4nbRHaNIhIYFFTJyeYSgyck/DrJwrDWm1HUjS7SxUUFOv
         2HtftN1dm91sFO1wZduNYmlwDfX2/f9S7dCllyxU6c98iNNjHRkiVYA6WZW3n9Ito94O
         T7f/1V0WbD/Gm7Wm8f/JA5PZj9COopI1z1yUEFAOJEIJ18lAHczDaCBRwHBP5kL/73Pv
         0DspEzDDpeLIalDuL6OYbsV14Vx1Fb89tPjVn6ZVonEV3zdC06tZXf1EddAzy6jhBT7P
         RN6obCyB5Vnu9NS8nFhtn6QRIL+PRikkOY+e8kZmEsTerxqK+LzjtdA8ozI/NDOshMwk
         j9lA==
X-Forwarded-Encrypted: i=1; AL+hErFZ9Yd+yrboeZcksMB6CHzhFCpin8ofNzhKXZ5XBkwu4Q9Tq6EGjiqQkt+fsSIz4kf0D/OnVhWfS5PH@vger.kernel.org
X-Gm-Message-State: APuU4Z/p1BDXthOoaObBC+VVrTUpCe95PyghJGdJdwui7WPnTMiOexia
	+KNhKxEkYov1Sn0V5qeDt/3qwh6/jObsOVVLqPaRhmlTFwf9w9aKCfBl
X-Gm-Gg: AZFdTZdtm0rXnA8qXrdYT4rkApa72UtJb8uo3ZjJ35363ZyTVkMIyZiT/Ms+EI4gDAh
	5VrlVeDTdHHe8xV2a/TSY2x9BY0SdFZDRt6pVBu7D2f3sCD86WBkwYeXOrhqXlrMnh0oPOmDsvO
	acIkQqQZZFTfjJ5vrzTIBzs11zNtLAKCA+vEafUUYHz6tU0B2BtGb9ofmzC03j4EKqG58BCpv07
	Cv7Fd42VPijdqUmepXjomKwDrU81rRW5AMkv0j1Frv4iLgrroDb/TILHalEKyYRoH+PosShV+I8
	Tr5s3GcArvD+Wv9dSzpSQRId1eb1r5U0dXdwXGZNHsXQ0ppYPUSc5klkw3f8aJmsajIz/yJenVq
	uICqNjcQYJZr6BXboJpC4iedtIW9KvM1zlv0PYh8Atz/tDTbLllN+MDTu7bEl9NMI2mme6DN3Ur
	MAOLYYj4a962iere4Z/01YOCQ5VaWuB0NrTuLIUCr0sceG1OcQ+HGJV412IMR0gHyr7ICgO1NLW
	wFbviYHk2dA4k2Y1HHb1GeEiRegOibhzP3is+QEalkgC/48qnCgkuxGQ4yUzBGJQN8VihzeSEF2
	g2Ad7PHUENYt8AZ9cATw1wfe3rITve4dZYf6Q+ulYfZe8uBH3iNrBL7QtyA5bi8iC0U0N8MekBj
	eoPoxlr6A7g==
X-Received: by 2002:a17:906:365a:b0:c46:50c6:f737 with SMTP id a640c23a62f3a-c513a88d971mr2121266466b.31.1796038951192;
        Mon, 30 Nov 2026 03:42:31 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:30 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 10/13] dt-bindings: display: tegra: Document nvidia,contiguous-rgb-pins property
Date: Mon, 30 Nov 2026 13:41:51 +0200
Message-ID: <20261130114155.72920-11-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Document nvidia,contiguous-rgb-pins, which describes the type of panel
wiring used for RGB.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 69be95afd5627..4d14fae3d606a 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -127,6 +127,18 @@ allOf:
               $ref: /schemas/types.yaml#/definitions/phandle
               description: phandle of a display panel
 
+            nvidia,contiguous-rgb-pins:
+              type: boolean
+              description: |
+                Type of panel wiring used on the board.
+
+                Default is MSB, which corresponds to:
+                LD[23:0] = {R[1:0], G[1:0], B[1:0],
+                            R[7:2], G[7:2], B[7:2]}
+
+                If the property is set, corresponds to LSB:
+                LD[23:0] = {R[7:0], G[7:0], B[7:0]}
+
   - if:
       properties:
         compatible:
-- 
2.53.0

