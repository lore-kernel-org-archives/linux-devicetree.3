Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914829;
	b=aD3MOdnfBUeHrh0Esz4tWVnFjLu0mO7rBnk7iYFq1g5cHyH1FbuFfpgCXK768m8N5tkw
	 fhIlo9UufjBCyzwlsqSbhevCrsx+/f4crRZZexf0S2fMFCi2e97R4g86JVI8I28GlQpUx
	 Y/Lt5h+ujRpUw60sUejuFnGpG7JVk6WvPScA3jM2wg1kaTbBHe54Ygbj/k6DMnYmBhPN+
	 qHdryarUbQtA7rnSgBMN70UKcn/fIaqIGg4WuiAUOLat11RMq7w9Alc8ljY3Br8iLEG6w
	 dw5HxFnxLyX87kKO/mdEgbnN910x5iaENjcF7hUHcR4d+RHwhEIRt/OWrcM/B8TNnNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
	b=HBVIGiMOcKtzbQQURy624iKhlpfSXjkZ3lMNFIdT4BR/fvnrWL2PHl1R9HEPe8QjBXYN
	 CQOI8k2I3v8tCiGbwszlP/c/PbIqR1/OEP3+hg8zIkVnPictBKpBUPit9QO1KVwxazSrT
	 t2GSwUEdAnDxqBkmmg1QUL4G8n5FTNi7ruviOMVBJBEYbCgV8h4A5dG9fAYOBlb1wUqY4
	 VGxUIh5Baj1UBAkWqdtw8irhOaVmsMp+xI3vDI2Hh3sHzfe6zH3K1+2GVu3kAu6Rjp3bY
	 FxNMbzbbK3OIkuihbbv8jDrfuh9hucdG3+w08YfKe+A9mD6Gx0HFq8+u9UP+A8xTjAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGlWMtak;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BBD606A6B5
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BBD606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGlWMtak
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1327077b3a.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914828; x=1797519628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=tGlWMtakdUA+RVjwQgEHIQT/mjdWzTFfrB5VaaUOddTbOz7FV75DKMVDTWolgDYS6q
         YfOoAr8g8mWTy0hUx9ycPGW8xHg5d5M0jBwZop8DFo9I0qukOaR6Yn5GtyKFwjARXz54
         rpI6QtrTVSB9Lf5nIliiKI/wBK223Z3YdoH7MJzYzF2R1j4ZL8GuZ7nlW8Au4CV0cshJ
         jqe6pwgpwM2jz5z5F8PNRueR0jL7SPKwZsDBwYIfz93CpvXQEEXi/YfH7f9o77J6DMxJ
         O8DO/IoPavJCTCmzAPfB2aEwx+NLd4M95yL3+RsjT63BppMsmmzLU7QWQYPz7KH0SaR4
         rsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914828; x=1797519628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=ngg06HjXhgOcp7DX2yz3qRk5ata9G11rfSuVSZg+m+71dzRyGS/xSuPmVllp9RLMKR
         kn48v9C9SamhqypwuXsE7lWxSi7QV4daq6wz4sePn5MRwSzDkJbX+eMieCMwLQ4K3HEX
         /Rn7c6mPY4+vlKi/07uAV7XH4/leqcA/AC/97hwkqrpfczHr65Qx0QPJUw/73yuKRCjy
         drTfRcWLP5R4RhWAmmRKRLREhWWbyt+QOMonU/KX75VCRxFkU3B7BibdLW8BbuVxS0xh
         ibxFXt4NSm4gkVngRmivMNI0btZwV9TC5BRbV01Pv9uvJlmXLORYcv9+GYGqn2jbYG57
         NMjw==
X-Forwarded-Encrypted: i=1; AL+hErHwT7waYohdeppH+4ohvuH2FBg61PsvXn8EoCuNFn6KJM8Agsj8iW3BdtO8Y5b6cdYfIlZ6NL4zxCj3@vger.kernel.org
X-Gm-Message-State: AB4q+uFYi5ODfeT7+hI4AmbLwHLGam8Xol7M/x0aU8lt9AokfUrrs+bC
	8qMJT3OuJH7xcqC/SG56nti+JW39JUoyAZQ4de2X/0UVz60ZxNGQ4hl/
X-Gm-Gg: AZFdTZdqcBdO5sCuHFLQWdgndvHfqFHMIg7FUFK43kR6CWfVQa5sYGnRSby+E0QEtfn
	auY8OsAZiMir0kT7NPFIvUBhNd0SHvSxLYnH1EoVRt+JaQQD8ecXuyybtbRrQ6GQt0j30MCCJ/Y
	Ply6RDBDLa1oHtwsLpqX2Al7TfHA6IFA6kIuURnBcDqAsedV9RDHKc40elS/8caO6xG4kFz80/f
	jNxTxZfOc58wJKKMIkupVk1/BMat93Vrgiq0UvFWC7cg5kmYnCmYCQ7oATtBTlwVQ7bCThtstHP
	ERiWAoQLRXlKoaKIm1J89VPvZoh4MKIjPTnbiGke0tvkkhn8/ZzfEMY2caSjFv4FzwzXOdS/ja4
	KnW3N7oPfEs/M2oLWURxwal4T0Pi5qkNo8cYX4myhAV/H3gvL6VInT+wsTTf/tJk7dRRcM9d3++
	EgB7q+mJWQuWQUb59ORWvaeAn114c5zdl6EwNLi86lOKRQ9EQUq6vQZIjzm1Hx/V8D4SY7KrRHB
	P9/r4i4vXI9BI7vZJhDtS3Ka7mkwtUsar3ajG4Pe4J4/DQJw6K+OwRXXXQIfsMhrl7mr5cHo2KN
	8glRwvQ1rw==
X-Received: by 2002:a17:90b:2e84:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b86f36a62cmr6382994a91.55.1796914827095;
        Thu, 10 Dec 2026 07:00:27 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:26 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:57 +0800
Message-ID: <20261210150003.853955-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
