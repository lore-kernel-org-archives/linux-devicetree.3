Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189464;
	b=WNRdtCciV+6YtmpOLoRDq77d/jo3M1AF9qYeFSne5ap0aYgpLmJjaYK/fphnt5sdeU0+
	 xrnASwrXmQ9eNJCdkwORR9Tb68dlOAAb//M00tz79RlcBquI0/1lIQy+vxUeXUI1p5Ew/
	 91a/80dygI52IJj2DFYZMeTDQTj3vJl5mgX2QSH4AnbbH3Gt7yRE39fH+anUe1H/Q8nzZ
	 yes8cR+8evylrKefyfuwcxwUYButh5npwb78Y/CKFAR/dh8GOJKUFqsaxspZ3oE5aoGYN
	 IIt2kYloZVw/j3Mnc0wfaIke04jUUXhmFpYW0tPCU24oO/yWjF9jsGaGroIIw0YIYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
	b=DmMCwGv4CnNGjGk6S1PerLUed4qKAdgrIhu9gaXijJ9mKJARogzE+z03W0WORQyFjU7C
	 jvBLJwmODbMMHHeqplIJpA5RQCx4M/iklwmT7N9PA4rHmJruFbBtTDFHfUG74uowio9aH
	 8sl9LDTRqVNURDDzUWLnXcULgr1m/75xrnPBBly+mGAxMdYPJiNoiCa+TY9xa7eN+gr4A
	 C8NpWxn1AePeyddT1cetzwXejxoGde/vrUpe3b3CGpFPbKNBzqMm23iWQnEhzlilKVu70
	 ZEefoue2bgb1gJVT8q4LKNszi4SDoyHjxWIq3P8bYg673zOisCl/omQEXsYsot/trGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TedRS8hM;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB01D606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB01D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TedRS8hM
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3875618ad88so191107eec.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189463; x=1797794263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
        b=TedRS8hMQTlBkiw8+kFBMT9sngQIB5R4Vh9OsVhUoO95kMY2OiEK9XYeutzt753B9h
         iBf1NGYDTAKro9wDStKDY5hw6R+DZMNOdjSshpYmt4Ys7JbfAKPSZ7vN7RImS6Q0WkeB
         SYcRSmE4rLr0B/vlFCdJU6S339I1yzSxQNqcjf224Xu2meUXpBQnBwR8kyqiipvIf+PN
         mtHm2LEy9UW0lNgmkaApZvoHXfpO5DUDdRDEp21xWo37wv6IAUStpTKz8KCJEfdaRKvq
         TezVxzw/QbOPAieXNTqATL1vyJ2B4kmP2nYO69ALcCJ0kRYK8Ra7GTSaKd/yNsLIqc60
         v/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189463; x=1797794263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
        b=hbjhzqsZr4HJkMlxdYe3sIJ/UcfFuoLwO2F9l/uHze57ep6BnY7+35Y8YuZyhERISa
         MVETKJI9U69eDvHCp5Epv7ly07n1LqKU/xR1NCSWdAOjYb9M8Gr++jSTPxvUfaJIJtZV
         RZu1s6TWtII3I0DGQoEiCVo/Yd6D0iwA5HFbCPCrp80lXG1ZnQdoYxiGFhr3GjvkAQTA
         i5znx4+Hw7O9BQdkpq98/JkMLFqyUk2g0+IC3038HfOqMto1fu/NSvL0YwY5Bqj9eiWy
         WYDHxaMm2DXb8A84ZUES/Y13rlylxMz+togi/uUJJzsXHy+4EKa4MyS5N/dVvfdbGfLi
         KZEg==
X-Gm-Message-State: AB4q+uHBU+COpYHP+B3NBWECh5bKOQluEizjxswxogPUreqmUzKBPidn
	rYgpQI1jfmjf4m/6hU7pPYvMBYELVGqkZE85S2KUeutJbuFt4ZJETnSO
X-Gm-Gg: AZFdTZe/cvZ8K2rfHzEzpVXuLvzKSZ7U087R0tqzmzRzxZgH+H9AFBnNwGiiCq/xQvH
	RO9uy1/TGFi48dFys4XtGT/3fZXmwrF0Q6yHwyLLVZpPjHzrH0RkKh/tXBIyYW/VcUuVE8nHm59
	HI94+gEFEhGeOSL3YKVq8r2rTo6gyatyr/peWvNabtFjED0jMB8jXvz2ooJwDJuuDEiWy+shJS5
	Jy5lEKefeKr5aP8FJb5F1PSDD/jk1dknSUnaNQ3UHUsDzozKZo4LJPEDVMPjAJTDuwJaPF6kRj2
	UbqQa3x4+ohUzidmpKxqZkaWQAbHxI2Kd6vQlHtA6qAbLCgVkEa/TsxmUb0AjRH/Z1rITP8xcSY
	CBhY8Ln1nwLYyJDRpgoq5ScpJqRezS4WBGVSJhTOoV/GcICvX+JBLFYLawIx67N65TjSOftXMDN
	Cr6XVUFpOeZoV4XjABoP0BGwBRvLlGy6DsO/8MzldUYpyGgIcNsehLP1bhZ9cxKe5B0WZCOPQb3
	DBveSiETppYwWmcBfUQloB1rbNLgy77jQTFRZam+cN+ADYFg1qYRwp8tEW9ZfwLov2z3Yx2xLRx
	XJd3X8tePfBmb7jDoR3JJAXG6DpKHqIKyY6rbjvNnw==
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr4693981eec.1.1797189462945;
        Sun, 13 Dec 2026 11:17:42 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:42 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:47 +0530
Subject: [PATCH v3 6/9] dt-bindings: arm: omap: fix CompuLab SBC-T3517
 compatible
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
Message-Id: <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1587;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=d1LeYgrjn7SCfYbMlaXxAGzkjmtkWfJPrN+/8ordZVI=;
 b=J1vv2OMHN4tUaSHjy8yS5FWsEY/kuPpTKhJvsBH7HtMIhmCd41azVzUUs2q+RmuWpdQZj0mR7
 IthmnFpy4avDpQ6UYrRHWSVWmmft2tJ9gY6jXwPxbZVLnEERnuZHd7c
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

omap.yaml lists "compulab,omap3-sbc-t3517" as a plain AM35 board, but
omap3-sbc-t3517.dts uses "compulab,omap3-sbc-t3517",
"compulab,omap3-cm-t3517", "ti,am3517", "ti,omap3", so dtbs_check
fails on it.

Drop it from the AM35 list and give it its own entry with the CM-T3517
fallback, like the existing SBC-T335 entry.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 0a6047f1f85b9..86c68f118c5a8 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -133,7 +133,6 @@ properties:
       - description: TI AM35 SoC based platforms
         items:
           - enum:
-              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
               - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
@@ -141,6 +140,14 @@ properties:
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

-- 
2.56.1

