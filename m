Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575818;
	b=ElH6pE9Sel2I9a2M9RmUB8kgNY7qV/yZnvKdFOS0s5ILPbPUIB29sgBpLMS8jdFeJ1kE
	 3P2sW4h6xrKZxhCB5IlhOwq5LSj3EnVgYTDUjeBeOM/2zitSjNZHVDI5/CNUG8d3LeHlO
	 w25g19BNwya4Z0ywnxkfZyvbLfxzk19UMGnNLn++Vu0XLOQ0U+k4A3eswd1EXVMO+tNNz
	 cbS5mQcria9h+QCBKVJWLgDeO/7Pg6R0E/6SCGQUXWi2iKJJZQSr6NVUHK+ITPHVkIG9v
	 aC3buBB6JQ2954+8WV+6dm189z4PULn7r4kiKbnU74e6ibZq72hok/65YUUcAYCYbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
	b=ycFZ1MzckBrks88vhT16/Z+lbUQ4vUD2yXk7pv6KBKym6w87ebEuHCEM1ihndPWTuoi1
	 9sXCLs5iMTUku1KrgUOIOqLfzO4fqyWM1LDWT/ssWNCVPFfe653c+KUQvguPjGtlmzpJA
	 i8fjTVtRlfCzwIQgyNAspIB6V2qxosE3M6uUo3jB+7pwRAvdVcHaPm1gvc42z0/dm0ZpG
	 fahJwrW05WwTlUXzuYKJ/hsS9Ag+JYPTp6XdhrBcvTZmjws/z4yeQIi8N9VduGbyelC7t
	 nfvUBK33xeUiZwwJCrGdDpT0wNnQyx8/HtoENGEOJPSznAhIjk3gs3Oalf36O1lidiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA7E60A2606
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA7E60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56074c14164so77659531cf.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575817; x=1799180617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=tYFIYQJlGRsAmhFaTBUzeX00FbrDdmtbvMXqVeVi1psj9dm0GUplHNSp03+o6N2qAH
         fbOWhHQ1TJ18+S2F00Y7Juau7w7PHxrnjFot8yTjdvvs00/VVcLcCWnboN1AwEgv6AnH
         2jXuLKVK6tuhIxpdKd5masfn4zyidCH9ajm1M5rOK55fUUiXAb02rKSAXFhp5ACclYv9
         eemKtUKSfx8eDN8XHGe0fvIkPS56888FWHtBEdDuyluLXleg9OcK6mc4o2VfydBuXkdZ
         lAYCB4u5KmNGL6zISXPfbX3x7OjjWCat3xe/nVq6KAK8eiciNhqz399W8KhgGuQuAuik
         t/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575817; x=1799180617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=wtVyTjd4/+4KBppBIW1YLCmQCn2aMeT+Buh/f1OyrCw8SfhyCAjbQOpqFlJIZzVFYa
         sDLeDAv+gKioQt+8wyT2HE2NOnRLbXwrchuzxYGUGytrqNxKCVczd9inxBta20K+mX9O
         LwMR6Tkv1orpC4inKgqULJjyZa1EOeKSk9cGJJsj4d99xo52w0hya2uCcMm+DOSLxjdc
         L8pNeoeMXzP1os0rN4ec91suDSwa0F5+fqO87W5polWOLCyK2xBC07t5DhdvoCeJ8eF6
         WWKFTVPiGqqQer0lRVBi/ymvNmm3Yb5AvCVy0nEO+SONdy49MOlnkMjaR+sRxTFCdLfL
         Hdtg==
X-Forwarded-Encrypted: i=1; AL+hErHvKc4FdeRg6ZgHfFNZPmEE3Ttvuco9y1rFyNkjKc7pk0lujx5jF2ZWzNz0V5/6l9Az/QdMEFR/a6WM@vger.kernel.org
X-Gm-Message-State: AB4q+uEDBu47TP3igX55Si6LT7I71lh51D2MB1deZRJKdTBgkQbek1mB
	+65CtbsKOoh3wJLBgyFGLCKJ9vS6qf7/3DN6uVaxUUrifDvHg45mk1n5
X-Gm-Gg: AZFdTZdcYILh2uDXRPVZ5vlv7hGpzJnX4WWT3B0R1vP3G8CjB+Wt36eq8mbMIDq9Uis
	8+Jkl6dKNIE9EEDopDzPgldxovyNk8M9tSACMidUeAMS/rPXVrJ/Latd487wjy9uyEBzC6FmdS5
	Irnplhsi5hiQyZe8TSiANdfCIu5HwNJiGWC6Hv19W3J2uFUbbS2Y2hhcwK+SkFiCpcAJiTTpx8T
	xIvbIR4MeR+kTovB8ZFMIXFXElnC6gge3M61AOCrr/lz+3q/D7eRZ746OlAmrOg+HmHiYjD5SSx
	p/y0UBgwSwpP8SUqmMCppvtu+k/Di1USmSHLyDcZuodA3F2r6pl3Meek01U166tOfcgLDkDsYOx
	IaFj7BayDz/jRdQ5Kelxvp1buYJEPT4Ff8e9xc+6y04u8jJzSvFOXu/0O/cJjfzFj/Pu6xAJjXi
	7/sx9WCdiMcaeEjbo4BBojPGppYaYjl2xOMC36B5Ldkhjszqs2K//Nlk68es14hx/23GBH8Oj2W
	Lcd0Cyel1Wxa7WSOrUXNhwMjqkTOpIeOZz78D1EFHPIH9bqN0HfWKkJXm+mzNoy+nN/6oD6gBSi
	ahOnsvbNnzGDDgdwExfuatg8GztN8PKP9PMw1V7yU4elEjp+aXjVMVwglxyyXpnGN7P//CT9Z6h
	LCyaShstpozgnGZRdoWITC/OWoDWJD0GbPvZWkUDjUIchhwNvsCmazOR8ob63vShy2SA+fv+nA3
	1XyYbodw==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr402401551cf.71.1798575817494;
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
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
Subject: [PATCH 04/12] dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:47 -0500
Message-ID: <20261229201955.731569-5-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) have two watchdogs,
with the indices 0 and 1, and the same PMU register layout. Unlike on
gs101, CLUSTER1_NONCPU_OUT is at 0x1520 and CLUSTER1_NONCPU_INT_EN is at
0x1544, and bit 4 of the OUT register of each cluster enables the counter.

Describe what the cluster index and the PMU phandle are for, instead of
listing the SoCs that use them.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/watchdog/samsung-wdt.yaml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index a32c47831577..cb37d489e72a 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - google,gs101-wdt                      # for Google gs101
+          - google,gs301-wdt
           - samsung,s3c6410-wdt                   # for S3C6410, S5PV210 and Exynos4
           - samsung,exynos5250-wdt                # for Exynos5250
           - samsung,exynos5420-wdt                # for Exynos5420
@@ -28,6 +29,9 @@ properties:
           - samsung,exynos990-wdt                 # for Exynos990
           - samsung,exynosautov9-wdt              # for Exynosautov9
           - samsung,exynosautov920-wdt            # for Exynosautov920
+      - items:
+          - const: google,gs401-wdt
+          - const: google,gs301-wdt
       - items:
           - enum:
               - tesla,fsd-wdt
@@ -51,14 +55,13 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos990 or Google gs101).
+      Index of the watchdog, which selects its registers in the PMU.
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos990 and gs101).
+      Phandle to the PMU system controller node, which controls the reset of
+      the watchdog and, on some SoCs, its counter.
 
 required:
   - compatible
@@ -75,6 +78,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - google,gs301-wdt
               - samsung,exynos850-wdt
               - samsung,exynosautov9-wdt
               - samsung,exynosautov920-wdt
-- 
2.98.0

