Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223895;
	b=Rb2auZw7L0HrauSAX4d3SCd61zy/i1bUatvxiZrfO2tCxzWFPJ94FuZRdQ64yHAClcyP
	 bnUjEXKS00I+LflqrbhxWy/JuPWpKG1D13gujb3oCiNsEK5RToMo2mvF+Twj0LBhz6e5s
	 h4EzHNzKqTUVJHTPIieQ/cGVQXvcKnLnDIEipz0Wtzac1F+7THnkQr7rKUA6RbrbTyHXz
	 0zW8pdhOwJQ9TH3bVaMmRuRVksYrCpOiSXFxvItD4ZlmzL4UaXX7HaiLbStE/fnJcArk1
	 N+gw4WUW7dZICqv4zI9aFQPg1iXsHP/a42fy3Mn1v/iD/F68A60kmCwP9indayLldVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
	b=rVrF4M/RE0D1mO57EUGKjq/S5/8+9m0ZMacB0merR2ueN14xv8u3Sp4tIWVRCU+VReiT
	 RCvj5FWzmBb1f6ZggrEa3OM5SLISuhRLDOVfvZl1CbzKJH7U9vG1sP1PlJF5XwGUxpWlz
	 tFO4EGqFoNJXgc34UCLKfTJh4o3mJ4duGPx7DWGdK1lmlwFlW96QYjXd+EA/e5zhZ4CjW
	 PGQSIkWcNzchSK6pBeWRX96uC5Gncqq9HMnh1Td4zg6VuXZO6bVi/73gDN5VrwqKpEUy4
	 xPsrXpzqccIximKqMfYVKq3kBmtfbqSjpPzX+p3Y1oFuFfmhP+jcnm9LquyP94MoqJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=cawEI2WY;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8520D606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8520D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=cawEI2WY
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04f61282dso63147305ad.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223894; x=1796828694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=cawEI2WYq2qBIuO3OSQRgYtS1el8r0Dbg/N8HcaI9oxzlYuCQ40vweN1uBgefxgG6m
         SsyWiVv8+6oWvlyRHmCYvaQgHvGcLklHUWVI5OkKiiDsv3Yvz+NzdJ322Ku6U8NfUd4P
         +o5wqjQcsPu27Q7FGakRRHhk82oS9OWyUyijHWmRXdc8Tk5wW/WwUNu/5Nl1quxwqjJ5
         Wi2ZBNniDxRbq3wOhIQ5Y/NJI5Rbt5DmETkHzyh7vJuGPuWPgqQ2FcW4DbbDiwTnt//1
         6j8HTJldEtEt2V+VGFKy5sAcr3XJ9izWiAXA09H3w5atkg0DEnw+NUTJioLUARvNSCQt
         N22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223894; x=1796828694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6qKUwpxTZR9EVKGzvEdFG/E9O3qoFgvxD+6CWR4qFP8=;
        b=0qVkppuIoBcGV/2CBD63+WeNFbqdZG00mkiLAhQZ2tbwxSmuUkJpjjU4wXKs/a4dBZ
         9/7cA7C80adjJukLzadiI3LsHaILt1Krj9ZR+jJtLc/5jL5oj1+x0dTCB3eZkQW213Ux
         gHOD8zFH1bRvu2GZXatRBkez2JOko3SBqC2y03SssuBCx0ukwA+azOgl2fj5tKqN5NjZ
         I9Cf/GPBhHfxNRTpvAhnDcjY72+vD62Zefu9Q3MLDTC2A/TZW3SypNrcrvjtCHHgis/1
         qOimRxIWsu+WQmfJb5+FpIPZh6CU9pVcCBDqTRnSIFWMswi9R7xM0ThrQFm5rKcObASJ
         KT0g==
X-Forwarded-Encrypted: i=1; AL+hErGbcpMBxFGBKC1/QqpK5fEP+3gbYZBqkxdXwm6ao3hhevguKa3U1gH4SlUOD3UenhxFwGBPQpXBhd5h@vger.kernel.org
X-Gm-Message-State: APuU4Z+ho06VL+IMUK74ZKguk+CbqLBNA+GFjxT4El5iJVjW9mhR7q9e
	19qsP3FjaVrwTqJUTO3vPLO4GVDIhHmQ+TLa/kat/R6e0TFCgTIfVlKYH/vDhQ11IgOv
X-Gm-Gg: AZFdTZdd1P1y0gV16XlwSVrVjRj8u91OcieZ3wmyXipY8154QdG1l+sFYPMq9iA/s++
	IPH/oyZ8YJkNkAcyFsRPy6LbGiAGEoezmcGaL+8W6A9rl0I62N+EryCVMW8hm1ZRuIi2TJegiJU
	Y3hOlAXTDOIhxEHAaiiX+mwDJGZ+oK+tfc/VdM9k69g5YA27IAg4LZcMV1QWSF85TLuhfDbgwWM
	tmZ1UPW2b/kY2SQJRCU5wGYv1xE6iNGXrbej9E7az/rVDUI7wcfJysdwQoGUHt/l11nawEdo31Z
	/8ENTOOLJ538MclA5c80Xyu9PZ+f6M5iuV3a9GOqBHPMaBJb+Wl7gAMMhvkQjiB53wyPOFQdOEl
	GzZbos+tHO6svTUdvPEWDlNuUO0zjfFWLz0P7UvaBewLBjgHSrsF7Jj/H70IHawYOKiOmTuR7uZ
	X4icQCJJa3MT2PC3Qrn3zDcTJyVNtc3VkYbSPlxzWkc9so62RSnoYu5yoZDQ6mNWJb5+fpMih52
	Fe45TDEwW6PAHhZ1sC8vTbmJU8CdT+oAVbYT7EKd26eQTTz4tILCAbN0XHwU97+flBv1BNVqlNa
	jEc8XbEF1ULtqeZZK61ruHa80iFNXkhTwwXBLqQ=
X-Received: by 2002:a17:903:4b07:b0:2ef:de9a:e59 with SMTP id d9443c01a7336-2f03f1a1767mr393098535ad.23.1796223893791;
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm145454695ad.31.2026.12.02.07.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:53 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Ban Tao <fengzheng923@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:46 +0700
Message-Id: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 DMIC uses the register interface supported by the H6 driver.
Add its compatible with the H6 fallback. The documented FIFO-status
reset value differs from D1, but the H6 driver does not access that
status register.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
index 763b87604..2dd107be7 100644
--- a/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-dmic
+              - allwinner,sun60i-a733-dmic
           - const: allwinner,sun50i-h6-dmic
       - const: allwinner,sun50i-h6-dmic
 

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

