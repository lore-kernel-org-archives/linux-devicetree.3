Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996320;
	b=pX640mhuz994VVSRxX9o8esc6VnobZu0bhCgvbs/q91kO2PR5rBv/+BJi6YYqrKsdqKA
	 1I7NHtaeN1tzMoEgxS2SKU6wRGw9bz92RySgxtwRWvQ2LzcnboiiNhE06lF3LNm5gVWoh
	 +hBfH99s2g2UhSp/usTcdcEISOUb7b3Z/b/ZabTU3d5ZENWWeXUk6LnBRpnDvVacylCix
	 /aYsLOvTFUmyIzaef7fcFcx8arYWcF1ObbYSobafXq+Mxhr6IjPviRY9UTCR5U6Ut7QQr
	 Hp3huAd851ArdekwFNeWn/DGRGVsFyOfpsBJyXRATR9vTRCqtKGByVVCU039wxvhJYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
	b=2hnHjCYF8Y7tYCW8YsxQGSHqbCtVpQ1BofcV/fT5bt9nPYZ07357z3VXvh9uBHD+XOeY
	 82rk/fgehkdkEgETQTZPwKZ0y8pLeVeegPvyJ0m6JH8YrcDRCsQfqZjshmOfpzdizqda4
	 49LgPH6es+9O2LaY28NT6uw/tLbyZ3srQY82gxD4qGvYxWOO61RZjLxgp1eBYkDug04eT
	 I952SI9Gw6kCHtbHEmJkUgMYJoHL/bZSGxe1Lqna1j8m3I0Y3kfXdoE0aCNEQbCLwN0wI
	 p2ESfX2kOwdFumXrA1h7YJH0/xnmbzOrgW8bn/+voUK7qIKg2dpMbGRVB7Bw/0M1h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX29iVgI;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F82A606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F82A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX29iVgI
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so630968b3a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996318; x=1797601118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=PX29iVgIzGP8QAHJ+EARwVUlnDCMpM+sKcYOEgSTXOX8E1lio1Ggvbha2VbB0LpEG2
         MV9f5UZOih00PMdux4V+jiG8TQFs4je7kb9LiJsFOQH8kWuITNBfC2ZsLJsP4Joh5tUU
         ewcUNxerYjhemM/atR9dj3JJG5JIl0JD7kc2JNwc2ISimrFZj5EWHXbTZ+JPBD3VDLm+
         zqEI/7vtAjmUi0nyTBilbRS/aGuxtoMFpwIPVF+8Pk9fazYaRcxyhYKkzcradLSOFqY7
         ZbMJsDb5iu/pKZFtGNK85rbtlJfuxymiPbIOYVtcnhXstj+9aNuRPd2JF/ghlictdUKU
         VE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996318; x=1797601118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=22JQw4oQYS5lb1wbZxsTrrmROV+WHvtxVl8SYIW2fFXxSmtAooZLycHzIDu7hOtQpW
         jW+MOen4Xc9HexQjQvjZGaTICaKOLshtOSthUetF2pLhZZtFQCLI2TUJwIKwBEkARU6j
         7R6i8bentlWgAoVbeaZeOb6i9SmW2YUA00K9xDn0ysGKLD6FfKvgwJ3l5bar/eE0LArU
         i6xVRl4ysbNklEJX7umR9OIjWd81wfNPijumAVVncmFbBv6J+QllvzxMQM2O3DpXEiiV
         vr6pMwk9RD+E7qUO49SH6vySY75D+tR3P/NVPaag97SS+ap+3u88SOudb+O0/7Br6OJO
         jxIA==
X-Forwarded-Encrypted: i=1; AL+hErFqxfQDJTHfTKp9e1kLdgqHXQRHH6HmsS0YxUV6cajSweeWNzjirPcZHg0oHFokKmL70StTVG3d7uwk@vger.kernel.org
X-Gm-Message-State: AB4q+uEJUsGNYJ/duuvUHNxBXsgFf7jAm1cpyZ1htsNUTcEwiQbwP08b
	MRVxLQL4v8F9jyVyx9i+MJCLRgLYYm5UEIozeeq2jfOCrQ+ihwJi26/4
X-Gm-Gg: AZFdTZe98C1bIyTFUx+5zIH6DQG1a6B3Qfp6k3tNUWOzXRvyxl/G4a2Qqq9IWzllja4
	56l/SyGKyP0DKFudg4TwoHtbX5e5v6Z4ujkIkrg6zyDAL5cZVCMXyPN8iPFdsCppj+8RO/Wd7JW
	8BG/V4LCR4W81JmrfKRexCAGjloqZkkogbeD2YnF0Ab9hjk5dPpGU/AZXZGg3qrnh3QKf08Z5qD
	Ou8Cm3xSI1wXvFCADguceN394cKnjOhBG3pL1lY5ZD0PGFfVjIf7pDtjQ2xRPWDqSkEiSCuAD8e
	0hKTgJM2BQ2aiwiRITpuKodMjBaW8tfC1xzz4lPdez4GfZ/gd2k8talYPPfInymusMfVU7MxTAk
	aOdMdkWNUMaUgZ9r0eWBBp1fT5pJvxUj8/rS3N/Xbje7FrgyBf8HnAjxd2uqgn9kqv0RC4lkL3O
	vO+By0iRwx11UgILzrPxMubIecqF6dElOvag9Qa/1G/ZkO3547FjauaxCvAd2QVSXiGjcF0B3eH
	PqqadZ19pFb0DCo6rQQVpmQYOKX9tczHuPwL+iN/a+9Cqmhu8h+qQRRTNEFiA9H1HSD6ZztDIpO
	aj+YK4FFQQHQ7kf0IVlchqmkAHWaY1cFAI9W8MFuokJRRZy3pRVNrk0ofEWs34YFSdeI4OsxmDn
	GTQou9fref0dBy85/m/uncgg08+lA
X-Received: by 2002:a17:90b:270e:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b8ba811a64mr2301947a91.44.1796996318584;
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Fri, 11 Dec 2026 19:07:41 +0530
Message-ID: <20261211133756.18950-2-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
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

Asus Tarkin is chromebook based on google skywalker platform (mt8189), model no. CM1405/1406

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 5a4779d9b..700dc4293 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -390,6 +390,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0

