Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431891;
	b=tChZhzXOXYuPc4i8DJweTkXb9+FyYfIJfWI4FIyMHcednL97dljQ0VohlZEYggqKdTmg
	 WDJXx3PzFWf6oeve7j0faMf+Y7bZ3ynr+au442ToCrNRAGIutMj6HutKodfHDqOk9W6wK
	 Q8M8Od3CYhUNAk6O39sfmCFy745UJm8ivbJ9Zr0vun1F9gbGfC0isLlSZubOVxYP4pTuS
	 g4QlHufLI25Up3nw3MPAEaGlAfq2WAUF+jrPqHPlyekRwHLqehEOPm+N/ec7QYhveR//v
	 8+GrGsA1Oy3QLkCgqUuGrCidMAxLy2+uNcW35q/PVzGrc/guEKWqn6x2pkkCI6NfX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
	b=BQwn10Tqy4CEvG1WRgHAaYJgaAjnd+SIURB14M7ioyFWFFH2bvqofbS85SubTH6Ta7sj
	 eKJcgfT5ulkbIyHA9fEO0wrdzDH9DiKI/g69YKlZ9V5PN1yFCzWnksH9QDcA3mEcrM/i7
	 6NrH+ubKUQLne5PPsR2947WqAh6rUcr4b4fepXWczqT+19tjtZDosv5dXbyFa2JtPyzgn
	 ZCaOWiojuL83ID451gQ/nQQiVf7nf+7MSkZ2ngc1gH/cRjgr5FXGEs1Gu83n2FIJq8aDN
	 tH0+YwgHRbwFNM3G/WjgNOZ8OqMPo5JIHL61Ag7uHYeys4XfErO66xr4uUzQaf7K44w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D06606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRPsJPuD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so11441535e9.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 16:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431889; x=1797036689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=bRPsJPuDy5jVTFJjMp+KNTUsVq5SNe40TTi8e+NOukaRAHGrc/iKW+odskH6Tu27ZB
         6kw6aqY5G3zaZkC4Sd57SIqjN5SQoQWp1MUxtPwWRCGct1W+/4gpnrRBx5b5V64m1RtW
         RQdOZrvS5ipjHBmhHZxqXUvuhOekg/1LA7V94A9VU43vnQ7u2Gu7yXs2xvo1wzuAnAf7
         43ibSe0YIeRaQ563CXNXHw6244BGG+nKXmtQRvQvGAIvzJ4TkvTlOFiINCrZdYpsybjo
         ZOpSId5mqslfGB3zINiMPOazczrASp4yVh2rTD5MYe2n1VD65VxNXALdMg3//4nSuHgA
         ZBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431889; x=1797036689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
        b=a0QglELTGtyDLEUnDRoTIDqWlP6xVobPUMyZGBy06l3CZQ1wEosfXcaTOm65JY7H1m
         Ct1ZpLl0I27h//NLxmCm7E0FdADkIPbjDYyeyaclA431hDHWVnLXyl76Qrkl8Y/si5Nb
         sHIQi3Jqc/LeqGN/VdpqokaJMsD0gct9iUKSW3DiY/8Ywlc66JEoVcv/z5gqRmqllSKI
         6E6cMxvVwyovCUB5GaSojcTiQWinTdFS3jl0+RuAypvBJs/On3zGWGOO1D8H8qKXnM4N
         gmGtzPuvJIjHWQ8eVHTWsF2Eeuqt+AfWS/fMIvpTA2Du9FDwg6Xp33m8j1BHy/cpSfjB
         S/jA==
X-Forwarded-Encrypted: i=1; AL+hErFTYx85Sfce8gX2opyFLuBO7rg7ck6wQbFytMsFgiZOGXIBJ2Tvs8w6n7YVWjRm32cyiMXXra/DNoJ9@vger.kernel.org
X-Gm-Message-State: APuU4Z9HQ+S/6d3BTnZXE2S4RSesC2W5P8Xs/fWC7tqFOw+EWijv6rmB
	Gw+cX2HgpFeuTX9ic8ru+wyeLoupOQijfJP6E+WU/Nryzn7pZx78IsFM
X-Gm-Gg: AZFdTZeIN7F1kZXb5n3voV0V3BGCAcOtiEqqYRdn6XVPLi8vfsJZEVoThID3AedlmE6
	Zk8n5NzhUUU26v+gZ4wW2jLvQu/OWTnUl1Mj/rx5/YuXktRT7DhqBWpNwROuYb5MmnpHIHD0LKy
	cEQEwVKi33GdLvMqgN8M4hY46ouQLhyWjnQxYODv9FQNik3WqExZ/IPuU9WLMruFHkkvECUm9Hf
	Ib6yGRs83ZgFSgKg9I5Sw0wQtk67+orIPTarmtbFZ+bS2PRgrvVpT0/Ng+qeqP8mkY6eG9z+Iwd
	Uvy0TbNmAfqev9cyHHvGXh3pwOabLrlm48uKaU97fQHVM0pKGm1VuoIfs5tvld1ccYQpCZg77mj
	QbFWG5jIFRiP/yuiPF/Ah4haemmp+UbCy+JPxV5VELuEjtrfIu01jDyXa8gnK082wxjczcxs1xM
	9CwkbcAcrvSClCxblRqCxvrPFAioDGttmcO5stEgWAFhWX+u920QlI5xcKcs/DBEbLQsopka7SL
	wayH4ioDbn3Tls+uBaeSOSPFOrrwWTcbfdOZZV5V64wbc2eFaHVn92Mj+7T8jKtS6fD6H0Tj6+J
	l/YfLnkuth1zBcY5BXOTWsjNCfpL0LgJz35AYDiB/1qUr0e2XluuLxvtPfMDOzrJluRVQ7uruig
	He+9lw4hBuxpx+KRob2R2qcxCxolFvI59NUuaQ47xATu/KLXHfgmi5DJiI8GtzWGkFOCD2ISUR9
	lpOuY=
X-Received: by 2002:a05:600c:4714:b0:4bb:d8fc:22f9 with SMTP id 5b1f17b1804b1-4bbeb877146mr68792755e9.8.1796431889328;
        Fri, 04 Dec 2026 16:51:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:28 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Sat,  5 Dec 2026 01:51:13 +0100
Message-ID: <20261205005118.884885-2-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Replace awinic,iled-max-microamp with generic led-max-microamp.
awinic,iled-max-microamp is kep as deprecated for existing device trees.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../bindings/leds/backlight/awinic,aw99706.yaml        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
index 60eae50ff742..0690e0e0de65 100644
--- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
@@ -45,12 +45,20 @@ properties:
     enum: [ 1500000, 2000000, 2500000, 3000000 ]
     default: 3000000
 
+  led-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 5000
+    maximum: 50000
+    multipleOf: 500
+    default: 20000
+
   awinic,iled-max-microamp:
     description: Maximum LED current setting in uA.
     minimum: 5000
     maximum: 50000
     multipleOf: 500
     default: 20000
+    deprecated: true
 
   awinic,uvlo-thres-microvolt:
     description: UVLO(Under Voltage Lock Out) in uV.
@@ -93,7 +101,7 @@ examples:
             awinic,sw-freq-hz = <750000>;
             awinic,sw-ilmt-microamp = <3000000>;
             awinic,uvlo-thres-microvolt = <2200000>;
-            awinic,iled-max-microamp = <20000>;
+            led-max-microamp = <20000>;
             awinic,ramp-ctl = <2>;
         };
     };
-- 
2.55.0

