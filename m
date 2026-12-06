Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524251;
	b=PTpnJHJmMGLycffS2cK3aspWMXrlhhexfMfkTTIhq0LiJTBGTd0cceAZ27fOJcXcM0ID
	 tTOVHjjTwXoKaap4fd3UNRqS5I1aaww3q++1Ikn9yhlg+vyQUpGNyQ2wDVBz5qUirnX5t
	 WJvXp4BtjvfAoMoYrATrHYd8U4rhmz9ulp2oEPaFIz90hmVUGH0iJ/ar68UOgwiB73TBZ
	 2SZ0Q/p88nu/AD2VZo+nv38Kck6szh11QWiraoCAfVoweIMySabpylbliutkR+oiL3AWJ
	 tuMbzBjYtLEOcpziHgE9HCc7IhRm5kHueuc5OEJNOOC1m/hFI3o0wWyJ42toDGTO9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
	b=g+TLIJAPrp9fRnEGSmSHxV8KbZT8Hqs1Y7G/Fy29frP8puK+lj+5F91QhbfMvYhL4R7T
	 n7EcwpCB8yg8klbloOa4ALgmD3mmSp4TZiHSGSKVMeHVkZP8JeC6EtBogRxeyu8jciTPN
	 nBcFbeDqllVSu8jiFavXi2OPHuYXr9skDKTqhU5TjX9lKDwOcZeogn11WiIgSjMpK8Kof
	 XK9lqPN0RhJdZBwynIbTNXs9yHVimU1fjTHYqQ+/9DiJuSmYQdvm2bn/y1KxChjjXVGgz
	 iD572B9b4cU0wAJ00jAZEPHrvKqLbQjOCL/+xhFX87h4DeHi8hArvMN6frXwiq2XSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sRmG/pzQ";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B5E606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 02:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRmG/pzQ
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so1434194b3a.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 18:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524250; x=1797129050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
        b=sRmG/pzQ1BAh5FNW9Blfx0F4pQ+Oe8HEhFDBoyN4CrSDH4ejVHLxSSOffNf9aI1Wkl
         RU7Yv53/BjfslT1ZIVX22An8uV6/dCamtsoBSXKCUUOtGxAKMTdp8UVCXBS19MIuxstF
         vNhL0C6UuQQ4ZGURAvgpZ83tEp1hGlWwniWoCXVgNnj/tZiEqcrnh8FUnBjEZnkvTiLx
         Dm5/MSKn+ABK7gZjBDtEw58hRi/iTPPphcc/36Uoppd2JitJuP+SnQ0Z5khuzfcuv+iK
         S7HvaTLxY+wMcMzh1G4aETBB4jGpiHgvTHuow2qZW3zUoLLDrAFS+plRtRqBHh2s23+z
         df+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524250; x=1797129050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4SIxs+yQqpYJnoEGQH2fDJsR22U0oy7VS3Lyi793Ck=;
        b=M53D+6mV1ReFZ3zLlfA4FnFe/r2kM6X8aZv+Y4VmAr/L8cbI0PsxDZGBoiFQIlcW7b
         qUFrxiNl5APUpEMol/ilak3Jxa4JoeYV2x9NUlhEHBUhnUGA9rhstVszMCrNySmPrY8n
         kEUD7mF04a7P5bepBcr04PeocWwFGpRjrVnxHMct6RnfIzABp8uNoZCuaNPspbZVPqFn
         IYdhm7ykTDfA5j/MmQ1ROJb385X4QcD8CEYXsBVc2f/JMSaXYliJ/WtYz+zZ1CMOqH0l
         cK4zzoFU+Vh1t2s5BDOBDbK9b9AYxUvk/0LYhjDbkP5Md8FuDiHmMjDlqZq6JBXuN2rq
         BGBA==
X-Forwarded-Encrypted: i=1; AL+hErGvtKgTXe7+vWd+/z/lwCEFXIGd6lAcAuNI4wZ3AHgMMpCswe8fh4e59InHglUkluO6ifwWc1bHtDl1@vger.kernel.org
X-Gm-Message-State: APuU4Z+UnnCwac2PLCe+M+ymT2hmfYXWYyZ7aficKLYWpT5gor4DoD06
	PH9uLWvNrIeSs4AeveQ10XRnf6uCtvXav0KTxcAHHFEYf8RWhKzkyk+z5oAgVah1
X-Gm-Gg: AZFdTZeZPRy+pL+d68G7jOLx24d+hK2wXLW1CqfmTA5Q8O9k75gyZLl5wKMHIVdEDZ1
	g+jqD+xqHjy24Bsa875LeQq1vfXfcuhYp9fKioicEEEVTybHDxsXAGWh23TCfxwr7+G/OEXdC5s
	mdIV7htg49fU8Xhc+v+NbShOD/t93yvrCuIIOG+bpATYLi4TKr1EICMR7poc+tLNdOx0T548iDj
	bqgdhvp2WHd1vsvxMpI5bZI6p2CyFb7FZfUKMU6IUcuXzlnWkA5F76WRUJWe+nlspvon6Rocc8d
	NB2TnSDeUpFf7NCNkKCR7iw/UwZG+Ewgd4hdLy17LB/Bkq1jxd8LW/6S76glD2PhycjyoE/wSg3
	84CFP89VwhimVe1EF9d4h1MBPhs8+KTpZVp5zSv3XbRWxk5hrGKTaiBfxG7QMYFGC18PKG3lctZ
	Zc5b5WVDgWutaawOsaCp26Y6cwtDri5AM8sgZ2NE8kzMYukHeuADGtmgO7YaaA3ZmsPSroWvYu0
	Fkjd23VUI9b1swUoqb+zELPNUDGDsjTr2S+Je276J59mVCvQGEbREgiXNNzrhxs5+xdn9wFYTMX
	WzyWVyMd4iBVetDRrmMKN+Rd1rNNyMQEnFbxHRwUo50DKaMLcEaGs2729i8wdvro821nH5EQkkp
	Y4w==
X-Received: by 2002:a05:6a00:1389:b0:8bb:1b05:dd39 with SMTP id d2e1a72fcca58-8de2c85ef51mr6479179b3a.11.1796524250341;
        Sat, 05 Dec 2026 18:30:50 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:48 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
Date: Sun,  6 Dec 2026 10:30:34 +0800
Message-ID: <20261206023035.36598-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206023035.36598-1-zhiqizhangg@gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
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

Each JH7100 pin group is documented as using either "pins" or
"pinmux", but the schema only described that rule in prose.

Encode the rule with oneOf so binding validation rejects groups that
provide both properties or neither property.

Fixes: 7431b391df95 ("dt-bindings: pinctrl: Add StarFive JH7100 bindings")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
index 3f14eab01c..f70e2e5fbd 100644
--- a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
@@ -154,6 +154,12 @@ patternProperties:
             description: enable strong pull-up.
             type: boolean
 
+        oneOf:
+          - required:
+              - pins
+          - required:
+              - pinmux
+
         additionalProperties: false
 
     additionalProperties: false
-- 
2.54.0 (Apple Git-157)

