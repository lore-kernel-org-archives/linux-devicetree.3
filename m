Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851013;
	b=ml/fc2nSLcA9pMl6FlH2FXgrj8CgxLpo1Dm+1iL1mSNOBovfpZvhHQnBdXeSgNT0wbAj
	 bSVyn+1lTFxCHKKmhWi87oirPcOg6RVabUi2MesXPJxM3CiIZ/CyMm/UH7uUw/ypf1bM9
	 i2SyCsx22mZR+t/U9gcEBL2ZE02heYn49uPyn7e6vp8txHsuXOvMnBJx1noaUkqKi26hR
	 eGzxQDEM7+9l0ydC+ORdca11w4g/FJhZmH/4Wtwd8x4O2OS5GK1CiOkbueUj6uPZqNOM+
	 0W/RiEPc7Lm20V2CG8EH5l9VEbcEEjDGMrXxIKfDks3yd6tO/NvhU+UlyzONoMil8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
	b=Fd4XLcTy7Sl3+4wpjPkoXY8YcnbbFgZHTTvDujz35faKqGaOHa2wvVatyBklXu0Ip9kV
	 vzg76/SFj2Lr9qFuuGlD1Z9Tt0U2GHHf1OV9yDdovJddyZBSB+I/1mlSWUG3kGKtXvV9l
	 v7nUg7MaydAzqY3J8SqtILnxoWNurshuqtsiSbkne44yEPkczQyrZ7WmB9RKTuCIHBgTB
	 J2ITB1emLUaUBuQ2U4X4cRa0OuCJ0xmP/Zsk8ADJDd4j7xd5zffGs4Y5zD3UAROwU9F9S
	 RXVJX8s+E6eErBVuEjO/AQAF6a8if2CT+ZmLapE+OJ5AgrA53N02TcGQzadz/gC9NKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/72nO4j";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C0606A327
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/72nO4j
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3861d608cdcso228920eec.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851012; x=1797455812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=J/72nO4ju7ER2urrudS9HsMgrXglu9n+4UZ5CQzbq1W3efghkzN1xk3x0IvmONtEHN
         66pLN9Off/Pe5An/xt/CZctb6ofAaL7Wmjun8WVRvfKawRcNspm+fH+ulqko3tj/R401
         ximW87g8WSd8ZZzIVQcpkzceRqAFlvf9PjHCgXFtB38NkOCaeUZ0T2xs7k17Y1Fj2Ndg
         M7Dz5bLDRv+p+0GlJEAgWkj4YdK0BSjVGzMA0tlbpwAODAkw1cK+tGFkH43vR0FuRXlS
         TKkMXA/JSqhxr6vb0YI8c3yMQE9ROzxBZDl/f/zie2cGLSusK0C6yUFk6HGY7GIP4bVX
         pnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851012; x=1797455812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=TnGphnwfosNC4kDJEE0GqlnBiOh2EBZYfnejw7VK1fy7BnEMkfZqWNOtmDZ1zMkU4r
         6MB+X1JbxG1rQs5otwEIksKlw9LIJ1SeFYOdzQ//wDZTSw1wgqCb7QYJTk34pRuQYIIN
         I7KgxpNL/squIIuDti0gb1Ml0CbG1fS5VtX6WwiLOhiqe1H0CsShirPCNfDa9VOidWJd
         RjIhzC2HEdcgEnMEifZfOD/gPdzteCoVhgWDHkbZp8vdkcOnFJpuuuvoZWmP9vxTPE1L
         pccrOwgHAXvWlGDimZKED6JvcGpcJJUz8UqWmit8N1PvL3v7J94Wy+O6aRMmuwgfUx5V
         Y5Rg==
X-Gm-Message-State: AB4q+uH83d7NXJZ/ryIJ9b6vUrLCHumW1bKSOvM/Jl59p/G7wamLPXBc
	f34iUkXddpF9EcyhLTbpX7AKbYydgk8r8i9F7wGyvzJu9lQErGT66G4k
X-Gm-Gg: AZFdTZeTWWsY7Zv35+4/KWp5qn54sk9XPr6+p5KcaXKlSLdQp0ZiplF0YU+NGz7F7hS
	ri7keA39GPYj5NIWS/tsGakUVfEr3K9ZpnYaAl9Ymb6GpT1Tlaw4iUythVR5t0iDli1lVS8KLCg
	6RZ9GPuYUPelbTVELoQPkMh5yb5XKuAYDUfDvN0iWwFthwO3nuzQvgb+sd9HRWYm0LRsyEPA0LE
	jH8lZgj00SHmIxjMt2G67eghOsaioZsrsHu3QMIo85SwLJV6P4lji6ur43G184XMBhBU/QA4aiV
	ZRgtN4FsDvTGGNB3A0PXL+r6+ZL/ePUl7AJPcGVneV/o7TTPkHVp9f3yXYiW5Foq1GCfTJFz12h
	nZlJSDIZWbBXWX09EUZw9fxr7oeqwxBZBDBbUImtlGnsNVUSG4C7BBBm1RfjzuBugm/flmOnOoc
	Tq4R9RPxvQhOoTzUPjZrA9rChutFq8GnRHZjsNwv2u64Gnrka5/50qmtXLTY2VgyVRuKmh2YfGI
	tP/VRJHDyi0HFh5PzRl5QFHaFnJPGtExBEQI5554P+DFnQm00HEnySny4UUZyUgMWga6Ht+FJws
	LwxYl6lvpEPYJ84uaChL8ELwETzpaHK13LbHI5PB7w==
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389c3bd3cdemr3595807eec.2.1796851011605;
        Wed, 09 Dec 2026 13:16:51 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:51 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:11 +0530
Subject: [PATCH v2 4/8] dt-bindings: arm: omap: document BeagleBone family
 board compatibles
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
Message-Id: <20261210-ti-omap-dts-fix-v2-4-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2084;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=yDy3qwhUbHNxqRrpYj3KgENvcONodi9TK8Q19eeqH4E=;
 b=iZehHa1UMktk14/MaNcDSLbhgqNc08KYFqDyoYXRpBAaIub3j/V2x+UByXK77k9mjR4gqmJ3/
 k2eTjBQVoI1APFwYMNM6dz5ej+AttIDlBuL9u0mLeBKH1jGcGlH0N14
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM335x boards derive from the original BeagleBone or BeagleBone
Black and chain multiple board compatibles before "ti,am33xx", causing
dtbs_check warnings against omap.yaml.

Document BeagleBone family boards (BeagleBone Black, PocketBeagle, Bosch
SHC), BeagleBone Black variants (OSD3358-SM-RED, SanCloud BeagleBone
Enhanced, BeagleBone Black Wireless, BeagleBone Green), and BeagleBone
Green Wireless.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index c97eb4953ed25..e0af554388669 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -159,6 +159,34 @@ properties:
           - const: grinn,am335x-chilisom
           - const: ti,am33xx
 
+      - description: BeagleBone family boards
+        items:
+          - enum:
+              - ti,am335x-bone-black
+              - ti,am335x-pocketbeagle
+              - ti,am335x-shc
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
+      - description: BeagleBone Black based boards
+        items:
+          - enum:
+              - oct,osd3358-sm-refdesign
+              - sancloud,am335x-boneenhanced
+              - ti,am335x-bone-black-wireless
+              - ti,am335x-bone-green
+          - const: ti,am335x-bone-black
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
+      - description: BeagleBone Green Wireless
+        items:
+          - const: ti,am335x-bone-green-wireless
+          - const: ti,am335x-bone-green
+          - const: ti,am335x-bone-black
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

