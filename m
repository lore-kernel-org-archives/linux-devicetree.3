Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575821;
	b=2+ouZpY757omvrAvocVMCF/yocOKGz/d1M6FUWf3801STO4mXveMlonAbFn5pLpFF5hW
	 G/2ogQaUJbeyNBdfuWqknVEqfn1C//NBmB/tt8leJzCiSEezstRdoEHFgM9kiEXrELSHz
	 luSvrsSATJEcbPYRbAkZ2CZEKslceoiYcQr5fH/kA0v2ESB9vjrSQK+jMt0nBaWJJ+sjv
	 FuRLxrM36cR7aswefXKsF41BPmneamqBAdbuG9AHfuir9wAahBJlEGjJWMnX/ksqePpzP
	 P29FNcGYoc9DQSmJ2Xm/3aZOlY41pold/SfjwfATu7+wxu1v9MlH4RdyBiHQ63yg0vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
	b=jyM5p6rhJe3ewUXAL0ZPMzvGekBbogPthm2wmSHW41w/J9PMBI62ic2bDpKYSVXxZ9yQ
	 MS5jogN2pmf87LEFt8e0ptFWLnwgLNqzyvUOgm+AkIlJb58AsQG9zujFXn9KAGwgLz0+I
	 TtDYMj2dWguHGpCybtKNGNz86ZttJ1nJinnQLNQZWfJMPQSbWIdm1rmRXxL+QDlQO4jKS
	 6TwXBU4ULx9vagwlHXmsStscW8l2yB/Qve3pVYN9kUnqv/xiMv/El0t2RGGOBeo6/q02H
	 leDdSywuRO5WcpXQZLBL7HO2wC+PjQiRjIAW2DZWKzzr1Mya5COrsoNagVZy0UYUI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43EC606A6B6
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43EC606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560203069c7so75899881cf.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575820; x=1799180620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=EVc7WLWKjW5YECWRRmZJ5BRy+bX37cENKZO6PHJmj4Y2a7nDwaAKe5sZtSwBNayH73
         cP6cJE811W0xo771TrjV28yr89MtdBvJoSWYi3+MMqTosL1EKy6RPfH7dwnbF5qeafMW
         n8BTD6KqrDrklbVcv15eawMdk6w1MZvY+q7bhLZWbHQsWAStjRyVoYgGZgQa0WJJNMzg
         2HwyK/Jr8s9BNBq1z6PLinLYjFZWX3LsrzNf994zUNVjvkzKzyni+tOLXkioGe0CRSTm
         UG7q7xo5R05of5QdH0k8OvAn2Y9CQ8Bk/4okvsOGxfiJE1m8+l5ZKmN4eBB4v5fv+Fk5
         Br6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575820; x=1799180620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=N0UkjEKAHU4Vcps3hb+PX+Ti3vzQ+Bb4HBHmiXhPIFZc8uSlV3Mxp+vkosgVexRKcT
         2C/LTWFEEMNcRQKOINOVXKNuCkG4SHh/OgZZmHLm0YqJGJW29PCjAmKPPjVYJiDoXIK7
         ETqboZpkuiSXppKoeYbCC8y5Y1PF9cFuKn0qNP5s0QmWtDxlgQARbC6sN5Af2jbFr6WW
         hBNNU2hN3j+PMnK9IyFyy4SgrtS915cykGq0tDCgXbUNeIATlTj2pWDaXfQ4AlSPwNFx
         AjvXcVjyx8MeaGVky9ukRQfC9rQW6wdnAg6vMFNs1QDri/Pz6e0VuWOfAeevaAg+w/Ni
         2rnA==
X-Forwarded-Encrypted: i=1; AL+hErHIsFsOgYxJjdcOoBf9gYfptv98PY61TN7KlU29MKb+st9lhvqKfyufDS0CbMYnal5fhHH7ooO8Z9yq@vger.kernel.org
X-Gm-Message-State: AB4q+uEuZ4J1TVc+XzAvqQDSUkqBwuaBCeGL8J/xe+UfS/818U2PYSGf
	AVT1D14zu0mxqzMv0OzH/G2ulXV+iMywwe7KBS4JfdP9XoRFj9i7FkhS
X-Gm-Gg: AZFdTZdv2Ps0qIKXIOfVVPqiSaXDEyB4ONTmMynYC9j1i0PxtwG3E7VK+4kjn1Z7MnL
	zf6HwDot0uVz3i6xKdie3kBwLziJJ98EJfuNS1wQ1H9pWA9sTHG6r5zKfoJe9yoLbTUdu6XhnHh
	rCXpbyRsCumrxYpPSf5MJtMMR7rj6ngcXN0WJktF+fPAy3ENKISfBv7+3m4f63iUjc/YAR7EH6N
	cOu1gr4NGj7REpZPY2p4ywuZOCeKW1N9OfkGjZBd5RkUPJHGm1R5PIt1B72cCR4pyga03lbeZYj
	hHQsmNPZpxiH49o4m/qjzzChNs7KkEcaOHJi0opsdPUcobm9QRit/zu+WMhowMsEC9Fs4W5qwha
	+jN/hU0aNJrERzU/3Pzq4+4niMwKDoDRvCIZA27UHawjqY3d7ckD25jcEcwMXxU15cQWMJnQn2K
	pQdqcOQqV1xynpKhwO+bODEYIeH2hapnx0h3pVkIx6Swfok0qeoPYc2tAS4Zm4bYtWQgWoX9Njq
	xE+JQ+89Cp1UnF8Vq3smmR0TJ6Qs36I5ws90669dxBIoZd4e5+bDEE1yLMSmJ9dmqg87B5dNbOQ
	ZegJunGcqnPM1vFqjh7JLnd22JMH1ENOowN3iMEIoIwVv/aq6q0fxoG+FyE+DbXWVj3V/pOJ3Cf
	9IuEuRVf+OoTq05lw8vHa2AAJL0MwNDk5xLQYmMERx694EUsWOTCcIsyDxt/ZT/kBBBcF3zdRkY
	CiAz8s1w==
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr434538301cf.4.1798575819875;
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 05/12] dt-bindings: arm: google: Add the Pixel 9 family
Date: Tue, 29 Dec 2026 15:19:48 -0500
Message-ID: <20261229201955.731569-6-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Document the five Pixel 9 boards that use Google Tensor G4 (GS401). The
bootloader requires an empty ect node, as it does for the gs101 boards.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/arm/google.yaml       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/google.yaml b/Documentation/devicetree/bindings/arm/google.yaml
index b5977e20f393..080790830e5f 100644
--- a/Documentation/devicetree/bindings/arm/google.yaml
+++ b/Documentation/devicetree/bindings/arm/google.yaml
@@ -13,9 +13,8 @@ description: |
   ARM platforms using SoCs designed by Google branded "Tensor" used in Pixel
   devices.
 
-  Currently upstream this is devices using gs101 SoC which is found in Pixel
-  6, Pixel 6 Pro and Pixel 6a and Laguna SoC canonically referred to as lga
-  found in Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL.
+  The supported SoC families are gs101 (Tensor G1), gs401 (Tensor G4) and
+  lga, also known as Laguna (Tensor G5).
 
 properties:
   $nodename:
@@ -30,6 +29,19 @@ properties:
               - google,gs101-raven
           - const: google,gs101
 
+      # Google Tensor G4 AKA gs401 SoC and boards
+      - description:
+          Google Pixel 9, 9 Pro, 9 Pro XL, 9 Pro Fold, 9a (Tokay, Caiman,
+          Komodo, Comet, Tegu).
+        items:
+          - enum:
+              - google,gs401-caiman
+              - google,gs401-comet
+              - google,gs401-komodo
+              - google,gs401-tegu
+              - google,gs401-tokay
+          - const: google,gs401
+
       # Google Tensor G5 AKA lga (laguna) SoC and boards
       - description:
           Google Pixel 10, 10 Pro, 10 Pro XL (Frankel, Blazer,
@@ -53,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: google,gs101
+            enum:
+              - google,gs101
+              - google,gs401
     then:
       required:
         - ect
-- 
2.98.0

