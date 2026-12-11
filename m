Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031720;
	b=Zi0nWRFWUCGaELiAU/bnQ3ofkRtodRTZOjnLURVwpYxa/ohWMM/wmzth+wWwpfUNkzuH
	 XPwNnxB9+h/OJdxqUBYGk4d7G3da4IvSZ16Y6hiqVtCm/aW1D+LbvX2ybSjdorG/5V/8y
	 uiAfeihFerZyDNHyjlyXd5KaKmDP5UqVvwLl+6odPR/Z0QJOzuIumL+mLk21kX6OgvV6N
	 14INInAP4se724ciglaQHIUTg/WHk1z3nNceCRPzTd17Y9uWyhPD2JddN4v9uMAgWKXvD
	 iP1WxJf05B5TRprrtFM+4j4SqSbX839PDMIrdnZPvYqQk7i4klXtBtHkI9HIypMCU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Gn01CbgtjAS9OUFFAhdGMrjIgYbIxDm0lwrC+KiNwo=;
	b=lhrvTZq8usED+wekJ5ezVLcKOZ4vQywCfHhcPVSC6tSmlMSaqy4dqSobPnpAGpldxr3l
	 aaVa7moAaEeHjy/WEBFYCdC47fWK0y1/LXoUr8WRxlEB6B+p+Y1piKQuLq78uey9qwBam
	 GpE/PSh/vidNqOFkk3Y4kKD2OQEgBlt4OVb7MydQBHfhl4PbxKwzaoqCg01VxVLvAC5ww
	 W9tLdkFWRTdQAavv+UlIzdi4W+p4XxUcLccpftoJNf7VzOFIiAZWoLV9TPznRSwiYuqjH
	 C5oqrNxiB+XnQOTn3zspJDXUKZVYEzl2atXgq14SAiM74BjBzNMuMr31SuZW01i/jDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGpXHqk6;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481AC606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 23:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGpXHqk6
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so1770299eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031719; x=1797636519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Gn01CbgtjAS9OUFFAhdGMrjIgYbIxDm0lwrC+KiNwo=;
        b=eGpXHqk6CPDoYpKXAUuo8MhfDpBfQCJQVsOovx/7Y2gxErRO7yK2aMakIgG3Ll5gj+
         LfRv8hufl7QKQKjRQuRq45iKf36khQpCCV86SFqb9LQdKdWnwyblk3rYds3njaFa8qF1
         6iyNt6BDZjSyNH4B2w/KIZUCBfk+2ZVymKsXvpk/qXOrP7Lc9lfXoQ6N+bJ+ECEbVhu8
         u3BSmzmN+6mUutwtOUc+nKWRFTtPBFnuAvEZhgbSaPQ1qgg7bN5vhcXhfPeb59TOfDh0
         lUgHdGhZfMjBgt1FkZ47M7/DtYqOIWwGx2Xf8o1IBpySKD9I7VqLhAZa3TRY7F8AfIVK
         jDXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031719; x=1797636519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Gn01CbgtjAS9OUFFAhdGMrjIgYbIxDm0lwrC+KiNwo=;
        b=DglR0NUn4xBoF9QjsR2KKnnJdulcIzSHTtvB/NwjNd8ECSqdWuClrLwROfYMzx9XLG
         gVPeEm6IHBWRaT47MTbILuOSeYzOY8lOCCOWJVEKhyoP5F/8yIL9XpKtT7KPIYvgYMzV
         63lMsrkwIypbETjaEDXmkOntcX0c6vw2u2zd1FC7ox5Oco+SX5lFSB1SgaPYRJK20puH
         7mJKyurHIiBnjXpSO8j1OGqv1renTFva22UgZKMyuIZS0y9sb+0mFwJjf80Mi+iy+xgY
         urbWUVyYf46PtGWJPgtqWtLDr3v9gxIrSi1caGuh/K/wvN5FAcAggX2q48hxZjIMutNJ
         3VXg==
X-Forwarded-Encrypted: i=1; AL+hErFUsI5+HlszdJlYwUjBfMGaxLwYlkPq5MIsB2+Q5WBU7QOHt5aGJlqcx8d1cHbSZrraEoA2PoxoVvzF@vger.kernel.org
X-Gm-Message-State: AB4q+uEO2Auxet2Wdc2DVfcQxJC+p45j7OG2gRVIsOAYww7X1rQmOqUg
	w90Cw4OgnvaFx2q5X1nqz9XEU+zkIL64caWUgT5KwbiFcrW3dQgcYxY/
X-Gm-Gg: AZFdTZf5jeq7Chnf3tJiAd67zZAVwwUuI6Q4vb9GauAy2UuNV8oTrMtq8l5W7M7iajl
	EnQQJBQ0Z/Fdo266KpCJemrAKmj6+s4kreuE8IYu9xyfZ+UMmD0xQBouuWovHOIlmA7qlIt6Cdz
	Ep94BJldZxLuFcWDetRids37B1awXrIWikILEhnsYSoMnT/y3dyRp1VH8scNYt58iiUCwbyGuip
	9PvaCxoPWTBfAEmukIKS43lpScJWxkJTj28WrpfycVzT7y5aZF8NukfGeMU0IjUI7J1C+NRqeuh
	n8AnR3jhuGGLn3Q1lZUhLcVGYWVOfWgcOEnkGZdL6nXpEHgCFEZxIe8MwQvQtQN6HZ49ZLIT3N5
	Ft8oOSqweDuH/H28GvTR1ZUghz6JApn+gsd4oser1NnHC66DyZsVHZtKLDX+ns+fI6ifFvwerY2
	TzRBXAcpz5IHEaI8I0350ULIFtMCIccJ9PC+2BG7UubH84FHITUbweALOK1ttOgIe1e1pKeNz6U
	kz36OFRhlzpXseSYWg90vAGr/Nl+lHAJb/rIasWZ7XAiBaL9Kk7AJTT8najYIKfKCmBcZe6ydzN
	ESC1SzSRAPqzHgJhtA6nP3xXpdjJk4fMEvbu/g0RXQ2UtDZwEbOJfWjXDB5KaMsuM9wTQKX572m
	TrfxIqCjO5MPChK/X+2xQ5LI=
X-Received: by 2002:a05:7300:80ca:b0:351:2958:1740 with SMTP id 5a478bee46e88-389f63ff12amr229556eec.37.1797031719245;
        Fri, 11 Dec 2026 15:28:39 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm197947eec.29.2026.12.11.15.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:28:38 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: neil.armstrong@linaro.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	LW@karo-electronics.de,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/2] dt-bindings: display: simple: Add EDT ETML1010G0DKA panel
Date: Fri, 11 Dec 2026 20:28:30 -0300
Message-ID: <20261211232833.1103571-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Document the EDT ETML1010G0DKA 10.1-inch 1280x800 LVDS panel.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecd..b6cf85591afd 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -135,6 +135,8 @@ properties:
       - edt,etm0700g0edh6
         # Emerging Display Technology Corp. LVDS WSVGA TFT Display with capacitive touch
       - edt,etml0700y5dha
+        # Emerging Display Technology Corp. 10.1" LVDS WXGA TFT Display with capacitive touch
+      - edt,etml1010g0dka
         # Emerging Display Technology Corp. 10.1" LVDS WXGA TFT Display with capacitive touch
       - edt,etml1010g3dra
         # Emerging Display Technology Corp. 5.7" VGA TFT LCD panel with
-- 
2.43.0

