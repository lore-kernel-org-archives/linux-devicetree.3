Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442638;
	b=VYViB2OEbsvmOmd4cemP623U+xKHAvD+cThtMDvcPHLONwXtgQLllxVAi2dOBY7SjqPE
	 P9YOsmMgrAJqFX5wWAmrm/ZrqLtx2tfLrWnoJqu5zOundJIZq0IwZzNFSZyr8DIloXbqH
	 vExrgYu5D5U+FAzH1oaW1mUyvP6UHR1GWeqMDK1JPHeh4dhE9/qoRW7J8ubFkV8uu3wOJ
	 4Ya5cBqW4MAzkZ5szz8i8cVHUBUTjqmRD8c+rEQTUX9iHZ6xbfiIVP16XWNJa8jfF8EWE
	 r2ka4k/9GH8+VZwzyzEP+89aXtn8VOX1kwkM5OaoeHTW5M43Gc2/QwsJKxXndpu/KMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ws2qcfpaB3mRgf8hvwtTjAt4gFAgDyYUdcRuUjAk/L8=;
	b=ermR8a4kjalbcRoib4sVimaN337NGZsF9QorXOn8qOdf6rjdOS1OSpNeZ6HqSDa9Qep5
	 fOks1Y6ZUyb8nj6ZJzfWeiYTc9zfdLPgAbjGYG/RW1u8KJmudBvgPNP3vnLobHbb1fbiD
	 L9uR3lko4FBv6vT2xRKlM769OUnZzI97MTpw7CMLqsEZ95raqQmAVKMH980uCs7dMEHeV
	 sIAP4YNvAL7GnFNYwfcquLYgNhqatDZ7N9Hakn9jTwlZVgIVPbCIyiQfyxCzZhYVLYod+
	 8mZaH4Xk/pX06Bq6U9M9fQboyL0l0ZTbZxXhmUgjRpWMNg91owkw+tOs7MauCdzjd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yf++J/BE";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753D5606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yf++J/BE
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so5599508eec.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442638; x=1798047438; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ws2qcfpaB3mRgf8hvwtTjAt4gFAgDyYUdcRuUjAk/L8=;
        b=yf++J/BEc8RImIDGKBWIHMtF+zJH6DuZQyXMvNZ6a51xmNy6ltM9MjCvtbonyHWrOk
         Qy5BkXUbT/LU77U6W75tzO4+oGUFe6wAH4LcNWn5VXAilpEI+Rrb5paVGd6CEFtcBOz9
         4yFAquFQbBfUHzGgZdQLh0IO8QxsQSfzrlMXUCqTXxwWV6JLIH2iyfw+reo5CsfUKahD
         a+bVtme/1pWV53jUHRT+MVmEAMei0O1yuKsqraO3vTA9Hwsm9l3ZIN/fCCFa9IXyxzEU
         snnV1anU4nOR9U/Efl9H7BgfjvnjasL68RVIZrMR8RgVA/1JS5WCIedNQ8OD+OCU9lHv
         Nj1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442638; x=1798047438;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ws2qcfpaB3mRgf8hvwtTjAt4gFAgDyYUdcRuUjAk/L8=;
        b=sL+UDXT3IAww3OqpR9xTq6T3DEfe284+5pz6uNJvvc5yib1UZgCbJahJkD+jl1Laix
         sHq01VMci9xj2Ubu5tw/JSLOOSKXvOkYPTVEx61NBOgJfslDdGvNzipQmsqG3oxye6rx
         zba0Y6iLx4bBvJ2JrcWFN4ZQdM0yXo/VTYPA8g3t6fbHFHwUlhiI8yh7I1kS2l3CWz5A
         fZ6xNHpFOzQmGqKk0ITsOru69HBcxNELlj006wtFXkiRoq21wcj9ErGFNg84jSkr7OKO
         UaI5ob6dr783ve/Fq48EZEOuZnvfHh30egstWfL+Rv3RFpHcwaYLmYuBNmyUum+UGQ1h
         EL9w==
X-Forwarded-Encrypted: i=1; AL+hErE6/h26pHzwKQ8WajxgH/nEZrQKwdbcfUz0apHeH33AN51OawIbsq9WZdEPgmujyVCDqsItF/k/xKt6@vger.kernel.org
X-Gm-Message-State: AB4q+uFbsP0cW7z0pojm/dSYU11AYqu75NcpJdnkwz7PTUsctbi6UTiS
	XnxJJwbj8yOBEVlGmGF/pKfTuT9LyQ6uJYDN31dwMfj60gwWc7z/3uzD
X-Gm-Gg: AZFdTZcEMmO7HLRhqz1XXXHv3Qif61A/hQAq1vf7HEfko0ZmTDrENhoP61ZNo6m1HIw
	jgsTkQexuSBbRw9EpzwP879BOetzAXgUW8NxN4ub/cntW96zSLkyyU68C0EwTbhPnK+0r3dVs1A
	vBSwNp+AnEYrGfyoGTgasnIaYBNWIqLCVjOQUpQAanfxGRRnSP4Nujy8jKr2UFInApoDNhA/YoF
	W8l7xxLJSZ843ZUBbmZzscoIWVEMKuajAKCDR/zDMcDSG4ORzdzpI3Wd2d7mWCY0xxIOoIq/zi2
	cYfel7xci30hy2tkITYyBrVhIdbpCms3ojDUSWwc21/q8y2eOow5Rcu1SvBLN6pmOS22hoxsKXR
	QLh098U3DLZogigBkMD/dPf0q7SlRkEQ6nlJULfX80iS/GAt2vZbsU0jeXJ46oYe2NRcrDSlpXq
	TCn8qRJgULRnf+hItpHkiO/BRWlbTscKlfbgF1VHn2EopxUt5u7/k92tjdJuDfL+lW3evBBu5bS
	Cu0Uh9Lllex7y5Cya2O+8MxrQzo5DhChBrgSjJIpKXiUxAhYHXZL2IasbAg+Z+ZitSi3OoyvY3i
	1ZnyKhiyAXGKhOT3c5zpFB9Ar83CbX355QGHO/Gpkip/PP6bSOmt4yPjupDD1jVZ9lODRC9959m
	5MUOz8OdP1f4+CV/ApK1/LOqaFTme7q7v5pkmUcB/7ebrC31rSG0=
X-Received: by 2002:a05:7300:f691:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a577d55a8mr3638560eec.26.1797442637450;
        Wed, 16 Dec 2026 09:37:17 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm14442128eec.27.2026.12.16.09.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:17 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:14 +0900
Subject: [PATCH] dt-bindings: display: bridge: adi,adv7511: Fix DDR input
 clock value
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
Message-Id: <20261217-adv7511-ddr-v1-1-3ba99e0a677f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3cSUMnNTQ0PdlJQiXSOLlJQ040QTS/NUMyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBqvwtTbwAAAA==
X-Change-ID: 20261217-adv7511-ddr-28ddf3a497e6
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442634; l=1647;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=+8SjbHFkD96tjSf8dnRmVtBQxGITvhaMbl4XJNZN12o=;
 b=iE4g0ZLRLgxApMLz7BWmGLbwZN9BmeSHx2udOK8MV4VjdLik/ZBvFXQ6Xgs4qqAZXzsIGoRw1
 fjYgBovPkfZCbdTAtiDQvX4Tlvqr45ufaOVu8ZqAgTLmS2szixrtYpW
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The text binding listed "1x", "2x" and "ddr" as the values of
adi,input-clock. The conversion to YAML turned "ddr" into "dd". The
driver only accepts "ddr", so a devicetree that follows the schema makes
the probe fail with -EINVAL, and a working one is reported as invalid.

Use "ddr" again. No devicetree in the kernel uses this value.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: cfe34bb7a770 ("dt-bindings: drm: bridge: adi,adv7511.txt: convert to yaml")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml b/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml
index d29a0d061..a4e5912a0 100644
--- a/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/adi,adv7511.yaml
@@ -88,8 +88,8 @@ properties:
       Input clock type.
         "1x": one clock cycle per pixel
         "2x": two clock cycles per pixel
-        "dd": one clock cycle per pixel, data driven on both edges
-    enum: [ 1x, 2x, dd ]
+        "ddr": one clock cycle per pixel, data driven on both edges
+    enum: [ 1x, 2x, ddr ]
 
   adi,clock-delay:
     description:

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261217-adv7511-ddr-28ddf3a497e6

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>

