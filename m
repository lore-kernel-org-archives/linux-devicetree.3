Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=yxeCS3lPTCSXseD2G0FoS/cP/htsheUy63IR1b+6FCCjkDI81XwcOeDnVVR1m1CiSNHt
	 eVHmuJJ6cC/YEZ9crPaN7+os2+sezGYQOw+hTvP5/6p6/EqrOdXaAD2yomwXBzcA0JFlB
	 Uh1og5Rrd6r3ypuQYhNwUJ8FSSv0idyrjvONbPR1lIwW1aMtapbjFpsOVs4iOVYZ8QgsK
	 84aa5geHX/j68Pd7rGBte3qcU9dg5L4M1CFbICelopkfS8Ins1KqsuU5TPENSB0eBix1x
	 dxTb++SppfQpDGcbcMMFOPSKjWIqXktAVzcT7FdNNaTo1KOovEKU0caHxmng5ZJMQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
	b=KZl3CCs5eux1ZDoZWAz8FHUWzH26uiYqpq4zmOc8mu5lrMdQu5LP70L171NS+r1pTSKU
	 whHRNZaYtbvxKaYG48X9rNw9XBBxTBDUFg1kAZaaR8/UjFCpvBML7LhIzYVL71qr9ZrM/
	 Ps7T/KRy/+VMKqqJIdPdmMyLV9LKgLs/NOHXNcBkbOZAPEWC7DHAyGeBsQT7kZSpf9SpV
	 Gg6JK0EjpLThsjdlfISwROL2zaTl6N2PIoykoJHEmg4U5oj1UbaBpkoWGp3qz1M1NUCfi
	 UZhvCHIDdbW8lb0+T8V/BUFPhnseGCrmn2K4ZmWZrx91dtHv1lfn/yRvVf9FlLFiGJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFB0606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFB0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KaIqpOiy
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso28414966b.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611991; x=1798216791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=KaIqpOiyEbSsa4T1cBWttmepz3B5dw3STlCSDHFuv3f/Ftdjywq6SvnSQgSi7Khglk
         s0omhT5y4JVDX3iFiZYKUys/KOl1GjeD5MyJb8qYkA9uhIK3HuJjd+Wh1UiQP4dpkdf9
         gjf9T/CVxRhseSSsuHrKju1cyuWpmSCJNxwAcl2eq5Ju9aDSh+VY3GO9kGLAjAUHeykN
         yGEA9LHNaMkFCYRAKnHX8LMG6KcpN2ATb/52GC0Zk9e5yjOVqctY9OW4uu603UQU9eXi
         02VhzPW0DvEpRRq3iIBKPGWm9nAs1bylporHib11LiJeqk4absBqLbLJSga1EDkB95F4
         hElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611991; x=1798216791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
        b=C7Nn68tmRwR63xA2BIFpoqmFQGzZmTv/o4//tF4UyRJVdf18OMv/oMsXb2MFf+OYuq
         REjE8PoDr04hHbBzRpIQ4zyOQHmLKotJErEYK9XRivLB6EvsNXBskjM+t+8eXTk2zUoX
         IyL/7X/IIwStsL0/3XVPpa79VXQytWtBrYFHcPv29MmfShi5X8UNNYWJKz0qVrA9Q2XQ
         vAGhlW8CYC5WROgGJKeccffiShy8/bxJ8TCY0bZzdneyT5Y15JiF5nIukp0Ws75A+7ba
         02TwJBRAIbYGVK61w9PEPF3+F9DdQYFYZ6zbToG/cMiTjyIsjxec4/jcMye6QSYMBAXK
         ZcYA==
X-Forwarded-Encrypted: i=1; AL+hErEgGxitPAY9qhTur//2fAvooqXcSn3aN0ElZ38vD+AEw9j53+CUmxYl07PnYpLtYy7btmHW64/KIE5T@vger.kernel.org
X-Gm-Message-State: AB4q+uFMMSpqmP6f/XarK6y0g6o4bR3FkraygJfwVEIeIA/Xp7hwwhZd
	JpyRfqGUjiI1tpo04nMlZdwkZeJ2X2UjpxPoRwFA/xCDvlZvMMMolaGRvHyLKaI6e9Q=
X-Gm-Gg: AZFdTZd34gaidm0GoVyUE9bIOv1LUW20NS6wG10j8//3FntUXblul83m5jDzNDXuTjX
	ZnFicuF2Rt/2PDdGXM+DyJMJ9ZSrMEEO/kA8hCnc/SeVU8/Aw4vlCUXYCpLgaYsM2dVpfANQfZE
	O1bJ/bsFgeqmIvdWcDVUhfER51lhB5LbJRu16Bc/KSNp4M7nqZ5+8cExyNOkU7YOorGRK6veXBS
	jH1XTOnL+Oy7mpALAUB+3hvJ/jYQblRLMnBDN3RP1sAyqqg5CIHUwE90TOk4BqVYse//7Qe/GiR
	DbCQWoi5fU/kJqC9xR1Kol+3TfzQEm71y6FJnVytQV73Sngi/J165PpVYyzXpWeSNLfZVsleJAj
	EnPncxTkHCfatTEEI/oTOBifhNa7YHOh+hGcFWupK0YtKx1xN+ZQPmJzrp6KYhWm5zWT9UOt7EU
	Ndg4lQv/9Z179ayzW95nWKpojHQTvKMH6gkmeJl2ELj5A3uTyCTMyvrRkQzoim5A9OFHyGWvNOl
	po16CGYXQ3KTx5HfxW34ZKdN88l0zlD03ptYX60TZpEyvKepJZFX9UKF9y5F/r6Fu97DbKpYu2N
	rCIRlbB5bGg2uvPZbxJqshVdBU/HVzBqOYeRXA5MRPaVqkEJ32DVjBgh1eZxoMqrIK5BfpqT2ql
	xlkJpJ7f2OvDizPEusqWvjUF4TKT3
X-Received: by 2002:a17:907:3c8f:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c56a37589a8mr451362666b.37.1797611991245;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:39 +0100
Subject: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller
 to SPMI device types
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
Message-Id: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=930;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZuvFJ5rE2dsYcoRfIZO+6ep+Vr9H7Q8d6P0f/pKM0yE=;
 b=Y/H6G9mvAHq1MFLcmCSodl5O17zDU2OVi2je2e7bY2Hy5Pjaxocb6dMyOUGYPYZoRM150V6Pv
 Qc42S790btlDO7/MiDurnFU02lfVJE6NaqT8RZlcJWe4FzWv/CtCNxZ
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.56.1

