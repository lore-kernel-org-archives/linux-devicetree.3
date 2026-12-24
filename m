Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133897;
	b=db34Lf+7TmTcQXYMvK4wJwEDkSIpjp+M+uQxrXBbioN3WfDBWJQGZbrbpRIiVV5rx6It
	 YAEWHtRBTQOC5RwVHqlVkFjNajVzj6xv/J7aBUohWli3MWAi5Kk8Z8Odu3ncsd/KeXgwL
	 reTYnA7OWkJIJWGAxE6xwdBgmiSJm0cq+26PPXRfqKVe8PACWwd+gNI7D6o8oiBGX6kH0
	 kf4jNr/P7W9i/cvajJ1vPZcek5KxCw95NvVXAPWQTIIoD88rVI/Kjry2PpcZtGiqDqSQF
	 kxWNoDR5xOHzZrA05YgxX844knQBb79T7aa5Y3EpJv/vhi9CHrqTxNT+RVp/eX53gSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
	b=08y1u8OiO51bstISGmXbca9NJz4pjJRCqp90mMr8N+APx7m+mdtAkCAmusARspDdFGYb
	 Y1dek+H21OdM/RWfV2uQD/Mah7szz30AcKZlYObsZJX6B9gUXji/uKjk9pIuyKh7bDIZx
	 1u6MgU2FuG8PWOLgCIWQxzMx3ahqPTvkTb7DaQlZ9mpdIsnpWxZA4FESrrTt3mHNey0Mj
	 ppyya3p/l504sRdORz9ReQu8i2zWNxzI4QIhZuIKIL6yoUPNMbkJr2IRnpUH+cmRb+SCa
	 htA+BM8LMd2bKVo7fQ91tWWve376usr9KJyc7njmnDF7Aj80f7gutI4K8KnsP1m+Hdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGVa2tCG;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16656606A322
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16656606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGVa2tCG
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2022901c88.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133896; x=1798738696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=YGVa2tCG4Ni2lOwPI6rDXOUrvOdncAFAALAOtyNqixyHS+9yey2zKtF8QMbkpl8luU
         b3kpQ1Bl+Sijf+VckTz7a/MyxGNxUeOFo0iClrPll8kzVlto4gxeV8EG0u0BplhHKZIY
         op3DcKUBwyuAVkcEGdmjgGEYg5MGIU81/okDYR4L7YovdM84Xles5IeYyYe3Dj6dnOIi
         uHlX3brYwTEB/c1olk3QrPd+VP/96H4Ka2QXwr3I5xsXtI/glcnM4ats9udKJuZRK9+E
         zjul4Brhz84z7VhjXabPk+0g/VgWI+boWEGa5WLlJXo/LNOMV7+VBWpSmCmXqEh7sPTl
         IQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133896; x=1798738696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s47TgodlgAoGhi27jgd2poUq5fKs9+yUV7yTbUVBZ9s=;
        b=POP6tU4GN0icaqTeEdzFjajMU6/w9O2gbnG3DB5E+3a6dGs0+gD4Bvbgp7U/yh7tLa
         zJ5hybqFdbkYSmoTfUGRl7UAryzG9j9S+LJla9NqCh1GWxKNMt2j2IW3rl8Tb/4CF5rn
         +GtHeCCOFByiwys8BlaYHMB353Qh6iE9MEDN15Rr0TLnjkql3HB98EcQh/GkY7RnDG7q
         VU6edXXcTB0jW7FO9czJeGrciJvFTZiMbGhgL6/YfVGnO3y3iUqOb/HY0Ix26Xauhn59
         U4qLttEZt5SrJ9RPwYNNuaWqal5IGZCB+iN3iGctlqxt89QhyceDNHGy6fK8DNQ+R70V
         hEeg==
X-Forwarded-Encrypted: i=1; AL+hErHD7j04jIpLCSWIj28pXRQIKesViFKv/9kK4+YP4Xxt0qe2KDJgIx6Uhpt1UxuEJiWzxzfa7taCeIEG@vger.kernel.org
X-Gm-Message-State: AB4q+uEa+38IUE+CDq6exoatbt32Onjm4/1j6+ORyjZt2FX4pDNzjKo9
	dgj4P+NvVZtyGeCop87NyFP5e5lOblJeRhRYwQhZho7z2TFFdt8r/uSAciydV/s/
X-Gm-Gg: AZFdTZdnhC0VPhBzAz/snzZoe0B2Sws1ITjT2hpKSLCUjImvkk6vyfZzaq6q3uau7w1
	lr3c4dS9DkzjB4IvpI4+GgGItKmpJE2vROdf+y8oNQDXc7NFNMWYq5IhkufcaLvg1x92rmDYhb2
	MC9/hbziWq2UWrySnN76gBoyvZR4hPRbTUk8VpTeuFkQwa5XLWzRfhwGvwqv+hhXAyYEwSkt8Ut
	TNrd22m41xr6Pg7OECW65IEDAzp73gFkYIYKzMmgkx/iZEIvID/43qHXT3xCckh6E3B9n5bm6w7
	ObArRROJsJ6bVK7U/tp154fvDgiXXaFoPWKscSgmaZkzTyRsw4MEZQz2NPv1GxaT/nKjNgDuzRz
	dlh7QvwwWCOKyCUCAo/7w419g6ABkw+tAlDRHcS/Legb5kDwkHt8BkMZOfsOXUNLYLqJ5JCkCHT
	r2vCnmllzPksJm6haQuigb+mxS3VcfYcrtFPW+a7bxjPs2eJnZAcLyFYO/cZOqaR0I2J/LdaFds
	k8A4u9WiypB8ZRIJDRD60Lw67LvPRke2v+wiW7JTMiIbJcLO7eGEYjRFq/6/oYIfiQX2qJd5elQ
	Eiw+o/w2QNRMTt7xK/8mHtBQGUqeuLuk1nwAm3w7ZLW3YA2aXoff+4VDbHcv
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr8356129c88.21.1798133896143;
        Thu, 24 Dec 2026 09:38:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:15 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:56 -0300
Subject: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1544;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=udpQj7HdhFOCCvNitOvoqoCcuUX2LmaFbvHTU6RoHfs=;
 b=iUtqWxLHc7zfU+O6/AkTkKdXHGx+UoIqqv9y4zTihqWl8aveeqd1SIE2Xm8U7G5V+KrdavO+/
 SQuiSd8MolgD3ctyIkqfLRWJen8Vz8JubIX5YnLZfneYqdhpHnyeFLG
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
needs that NoC's bus clock. The CPU reaches the SMMU's registers through
the same NoC.

Allow the interconnects property on SDM630's SMMUs, except on the Adreno
one, to describe that path.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..b964fe92af95 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -670,15 +670,21 @@ allOf:
         clocks: false
 
   - if:
-      allOf:
+      anyOf:
+        - allOf:
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,smmu-500
+            - properties:
+                compatible:
+                  contains:
+                    const: qcom,adreno-smmu
         - properties:
             compatible:
-              contains:
-                const: qcom,smmu-500
-        - properties:
-            compatible:
-              contains:
-                const: qcom,adreno-smmu
+              items:
+                - const: qcom,sdm630-smmu-v2
+                - const: qcom,smmu-v2
     then:
       properties:
         interconnects:

-- 
2.56.1

