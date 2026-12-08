Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739852;
	b=Wyzp3dvB0sbXwpkPdzZQnVDsW9FH5v8KUMekEht6TQwuvgu7L4zWUyWL/NUxQ1ShcSTP
	 Q1cU6W0fn5vpaTOJCkD7spb/4xpmRMuGQKTa3X0EAh2UOypcyrCtbSHLk9FRZDTqrcAUo
	 eVSUZj2R2D5LmHNvF/BQ0iPBehu3oz20eCXf9gDce1828bs0NA5zGaTUQBNcxK5Rp/iVw
	 4n8Gl4uQ0F0DA4Y9qaedS/ZKMgwYxkEwD4bzwkXTwnxJvBQ7HrTwKaCqRqOqZMjLeXOfb
	 IHAMp2PXpErq9/2r9+Wz9IkWdgVCc7R/jRV6lT61cutbeB9gBxNU4+nxAe33EfqPq/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
	b=F17hMjaAKQ2s1YWsHGKt8h/ktocIS/9gR/WWwVPfY5LZ2tYO8+yZZtTWm7Svlui2mmBt
	 i/WACJNpqCvyboEaUcfhuY9xUSnG6bW9vUM9jXlv9yOpweMK2SXq2gsb4AZ3CgTobssVy
	 MqPhFBLa7Lws7UMDPceO0u+veNz9BmzXcW7Suo87Q7ctOYG+n+hbVr2ODwr40aHo9kVfY
	 FgjiSbELLLJd/TD0+jbLA9nnGFxsv1tGv3Wo4ogLCmrrXjURl/Gx2VnZ3hRlov3d695OT
	 4TmYRWHgti+hqjW975gMvQ4PsXZCxyQEKEtI/xYgVAc1IEtW65P13YzeSNXuxSaXaBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5FqusA4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31EB606A339
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31EB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5FqusA4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so621991f8f.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739850; x=1797344650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
        b=C5FqusA49rbGzCFWxHT2SZHA1/82dPcCW5HHM03oXz+R76KHa2cjg2atM8vRzwFrzF
         n4J6MKr1hiMQxOYN9pCSa5eCK8pf4yrdCBwSfqi8Y8qXDTJBv0RNsCydvqJTsS3RVYdU
         3zLbAE0uA8FgGD4Rz/u09wbo2vyPgV2FP+6UY1J1X53mWst9Qsl21Xbm4kbJ/as1nSlP
         sGGp5Qv6gEmvrcqAR44qJhq/ymGHXHDfdWhzOY8iQZfHBgzE+yJl0ssbP145gdS0HK+X
         wevYylCEOlDx//XVquuNNuz+8c1zVqKoLjzGvWD10W/haZYu1sSGRZMp3GNOhrjFsTRt
         eaqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739850; x=1797344650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
        b=y3x6+YhE2VZy/25iw5iQW5sxKuGSzsNrQNjulzMiL3sKyzgXs3z5ah74cJeXbsBiui
         jQmqBhlrSnlM7UOo0XX2cW4LGqJSRmhml+t2CG+4R6KEpPM4LiD0fW+Xi8TVTxL3VMLw
         y387qBwdxL+IzioXl7x1iWCkRi4z1mWxyd/fE3LEMuQ16bX+NE+WzIjygXzm4hausv5j
         rVnJb7lMe3N5XeioDle1gHn0crhXaVtO574FVc1IUpkMjrUSxrdK7g4q7vboZAmEQ5h7
         f316oDo659pY0z/a+8zO1H7TGyA3UEk9k/oPw5JH8xd8882X6swnC1AtWg5VzIeEXB4i
         LtdA==
X-Forwarded-Encrypted: i=1; AL+hErEM+5nUyCD18kx9JZR1uWvD0sdq7f6SGkDuXgdiN0PovqqETr8LQ7EsjM6Qv2qM9X2YVJcWrHbGqKoT@vger.kernel.org
X-Gm-Message-State: AB4q+uHNFLoEOpO9dpUSqNfldAhzCYzWKkwcQbFV8GdK1nn6kCdMMtQh
	Aplqx2c4G4n+gHCvfJZVobfGQAeBzXrR5ld4ZGclwgICsrKOR1wK8IQhLcBToN+vMJPGv6tAUft
	b/HjJ
X-Gm-Gg: AZFdTZcX6gR92MbQXhmICcZNdRhOxtjOKhMyO8S4okOsQRDuiga5P40DBBDWNLsA2wv
	vFNxD7r63a/5ZEfSaEZvATfsAhaKuf3X8q+ZKeT+Xu/ifdS+8ad03cFI/b4SntMEFY8inrtAdP9
	98Z073wvwnDdtv8nj0maY+Ivyc8QG2zpgMJ45pmThInLB96gai8ze09C17p3t8BuqFOE4keNVuu
	ZSOeG3pDccW3EFypHcA5d06axsyko1hjZK+rnvSQEXmrVTtL9JSs17zyGDo6fe9b1GHSuUQGBGx
	icEzXhe3n2R8gEAkUx7Bt1geGP58R4WZE6A+E5m7upMrM98qnro/L9x+B/Kp9z6sFLsnG5U5ncX
	7msBSkWMpDUWs0ZenuZhuIX724EJfXyN160EGu+/TS0YU+MePw6uh5ywTOIqfJJxhPsr9+BO1Sh
	FIp3O/nelalsHv6C6nX+WS5Cgll6B2chDx5GcCkdWlNnTySUqYJIKcOGPHxwIr37hzr5fha9kvm
	5KdW8CW3kRnJ81ybFq/VDkej5RuSSxDULR6lkCU8PVIwjGlevYrUH8CU9VOg1WMv0SCwV/nTenP
	WTZsiQp1MjACxEY793RuJfGAhNw2UkPy1LDFdhNYecWyC4o3uA==
X-Received: by 2002:a05:6000:3c8:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4d1ea4b3ad2mr25912666f8f.41.1796739850071;
        Tue, 08 Dec 2026 06:24:10 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:09 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 08 Dec 2026 15:24:04 +0100
Subject: [PATCH v3 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when
 ADSP is not used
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
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-1-e48a2a7ac84a@linaro.org>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
In-Reply-To: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=qLgHBAy5yVHY4y11rDRkNQ5dBUsZLYQo/Lfq39/mP/g=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMG/LyiQ4R7ab6r5hwTwADF5hZZjhlZVs0+GuVl
 vjyLbQmJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBgAKCRB33NvayMhJ0b22EA
 CX3N822Y1AHsmTbL1PgL6ZZNTvrECdfC3f1sCQiRb1WKzWdKVtvvYoxdlkrsg3iuYBFKC1L8lcvqfz
 U85H30TJtLcOxJfzWDt6kx7U84WiRZ0VFqBtA275mOjOUsHT69uimF5igrK+b6tru5vALp1MEpWLIQ
 FMRhIAxTT3yGHo/2RKlQczq0UsNTy/w4CdX720KwdS/VXVMJUmz8VGkDotSHv8AsUaD/lbYwy9dBty
 Dgs6kV0XMdhxP1ObYe64POg7gsR18/W3r/cZoGWkohvFkpy2iStzDJm9H7+hXVN7Iy81BK3TAM6gA1
 8+oJ47p8CowwepupCXuUx/ruMEEz/QnMo0MODz0jZV1Pw0U1H5Hl/bf4gE5XQpOu1mo8llMATQkH88
 XyzHbLolZykUHz74SDOQj5NGM1Oim8eY8zHeTVRKMQjSTgFNfCtDacHEflfolJHxkkJSkSFFSZvOaN
 gg+/Db5gSVAz2ZkCqXp6d2QhWZ83IopBSgE8ETMGcNgqveeOBIrrwZB62uS3uaqgYcrS+5SvJr/0x5
 s/ZS6keAY0Lxde1HAnVkDcRZ+z3QX+8WhY4j1faybRqwm15reSe35WeoDLL92AwGyLIM/GEBJE1umO
 GjzaHm3laiy2Qgk+APNVweRu0OuYDgdUTQyDGEVr9Y5gROER4yGme1qkiANA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the LPASS TLMM
is entirely handled by the OS, the LPASS TLMM block requires
a different set of clocks and power-domains to replace the
clocks exposed by the ADSP firmware interface.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
index 1bf08860a4ba..aca8e0735102 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
@@ -29,11 +29,23 @@ properties:
       - description: LPASS LPI TLMM Control and Status registers
 
   clocks:
+    minItems: 1
     items:
       - description: LPASS Core voting clock
-      - description: LPASS Audio voting clock
+      - description: LPASS Audio voting clock, only for ADSP based platforms
 
   clock-names:
+    minItems: 1
+    items:
+      - const: core
+      - const: audio
+
+  power-domains:
+    items:
+      - description: LPASS Core HM power domain
+      - description: LPASS Audio HM power domain
+
+  power-domain-names:
     items:
       - const: core
       - const: audio
@@ -79,6 +91,34 @@ $defs:
 
 allOf:
   - $ref: qcom,lpass-lpi-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-lpass-lpi-pinctrl
+              - qcom,sm8750-lpass-lpi-pinctrl
+    then:
+      properties:
+        power-domains: false
+        power-domain-names: false
+  - if:
+      required:
+        - power-domains
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - power-domain-names
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
 
 required:
   - compatible

-- 
2.34.1

