Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189439;
	b=vDxBppsgOkUnazfED0Jh+ZtQVXOUgnnQeGadnZ1Yb9Lo5kkrCP+e3IhBgrlK46c+QZ8i
	 0brBByxcTH/kYqSzV9z7C8mh/cUFvC+10mdZZLNq7nhS6qYRKl82Sfz+DAcNZpYM2hmJe
	 mq2a4GXFQNXMIuOBeep5d3l5q/OgKuJrFVcBNUeug0bYXfAm6SHWGo+fgkLTjRnQxYYYm
	 wojLQ2wuXXF4YE6h8WJtTRMTAhkY9Ge1H0hbfw+3LVEmFD4t7ARQs54gyQmSi5NT7QVa5
	 T1byvdhxLisTMn161PlhuUolStY1la5e9eiB18x5PsuDY8sEaJv5rii6X4RhEZ+Janw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
	b=1aW7sDdzW9dC5ZsTpFS1RGtO/wSgeEq+c6IxTRUXt02Nuq2g3aEaSil9fuC/pVwNDTN+
	 1fH7yTw/v9igh1QZfflMgLG0/0YLQynjyo6qQxKfMoKuZzLC+xvk185a0bG62/5s/lvZ+
	 UtVZbShSPy2W0rZF5wMqEXLDv0114T3oC0ENrALzDR0HS5X5mMnEpFuoP3u7KVE0PM4cd
	 VQ3PKccjhGcYrXTIvQsA287zQVxb5I6nCRJwA0NQxSrbeZrkHkrOGSP7BYfDyNj/Qu2h+
	 UVlg4Kspj3K/92dAninRVCIYUE+L6pb8A8lGgh32qhf2AjRQ9o1UYI3Pb1ZbeEXjf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEG8yuG;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADB1606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEG8yuG
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389f28bd89eso216677eec.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189438; x=1797794238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=hKEG8yuGEXesYIz/6WvfsLx0cbFxcjwIT67yLALiXXN0loNH14P1NzpxQkM4p//ANX
         HPRZeb1F07Zc2j8rUtWFhfdZOshdrq/zX6wT6jkyV4MdNpYTZDBZlLreoq+4VY/pfsJw
         Mqpr0hbnbtKc7VwlAkFTyG2zxC+7a6AsRRSuMKu6Nxvub+OtmhHQ1iMTM9uGSNWLVP0z
         UeQJWC6zzGP+i79C5AcZb5P/Etem3TVBYfa8P+BCNoo/Cy1Xq16RPK5NE293/V3zupd/
         0Kw/pNXht1HBNf4akGNzYa1n3/CL7nRLEBPWF+8Y9HzbYRibz78X8eKq7NvSrKoJyA6+
         olgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189438; x=1797794238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=jtNI+SBn64bqFm4Ejvsp/Z4AQgsMMuQ9nJPsi3fstpeTOxviiBQr/KCAWw9NPgWf2a
         vVr33X75nmkOQ8XhdIS/Pm2dg/v42XIcpEVQwlwMImgZWrxPm3G9Cbwk+4reB493KHrT
         0UXI2XX/qh2RKqa9vQ1q6g4r/IUEZ+Hc/JtZPWmq3aYoFmRJSb1T3nSvx2j9KiDHNVdN
         JLPjcS8fYzRypHvwygRUJNT42KFLrY9VgyxvwTdnrv28AY7nfXO61QZtqmzJDzpdE+c4
         cT1defs8PyAa/MPuLb4WrBdOjZBf7b3yibUReErHx5TPjG2ui2QflpgPMUKC56l5Ckel
         kuHA==
X-Gm-Message-State: AB4q+uFkymzP0L8t6u+6FGH3WT62esqca8dFHdnEK87xuP1aDoY3xNFD
	i6Y2mFvfeGJADuShVgyfayW/mEEOGwUrWOWJpbsnkC72phpAGnBoMAOaRHdLOw==
X-Gm-Gg: AZFdTZdB/uQJQyxJhDQ+3kq1LFACy09b+kKkaAFa/pBWqmEuzGoniZVeyDxp74N9qg4
	0lQkAu1vG6kD/wUS34E9nlDg7UTCpWn+f06SZo6J9M31GrOjBVX8Obl2gD4xvtZFSFJg+Qka4mW
	GsQh9wO0ft/4Ea0S+v69PXBIfMwFS2UeBD6qm362ztjzCUo5DMyM0kmKqj5Sk4N88z9yFyAKqfY
	qHcDVNhrLb6KKCJ73d1XF1KGtXBvZcdNT3jUO02zdgcmyLsrKsBDg3wuJzZ8mbnEIu+d+Eixkbb
	uM62AYIkkQoJ2KYlydrJd+GvYOjufVevwNOIsxA04pHyADINIR69KrQ3pmLyY6Mp7VD/Nhq7fJm
	z0DW/A2yaS0xqqZDnYkVUeP17nRY0vBDoLbcYM0sbImX55Y4RIoEPPfLnPYzIRK63IQDVQ3/mLw
	DL7tFrGG61T9iQf3bgxedYUpdd6D+KrQC5jtDWy2WniJXNfQavLX5+gGpcrfMnI5B3dyTI3Cy3l
	P2RLO2NU/3N34lzht5YrDhrPdRnjta0Os+U7vdqyUn2EbxBM3MKtIzg1z7e266nmJoQfPOr5eIn
	izELoGeKB2JUIUtbgrhtJ0H9oNUU6T/YGLdbAhyjh1imcYrCqnOS3p+N+eU9BerG
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr7530568eec.2.1797189437971;
        Sun, 13 Dec 2026 11:17:17 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:17 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:45 +0530
Subject: [PATCH v3 4/9] dt-bindings: arm: omap: document BeagleBone family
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
Message-Id: <20261214-ti-omap-dts-fix-v3-4-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=2084;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=yDy3qwhUbHNxqRrpYj3KgENvcONodi9TK8Q19eeqH4E=;
 b=J+tssGAwhRIZXq0Vc/zVTVrl3LyCcynb10jx7z9OpvHT482GrEVEyIgd9+/Vozwf/H6V+D9d9
 dDb8lmeF/z2AfxwN96+DF2qRf6uDZDAsZnIf9zb3Zgv4ea3vA7fXMq9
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

