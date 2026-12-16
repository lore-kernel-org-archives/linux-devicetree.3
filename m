Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442646;
	b=OSYTOvIIYdBCTlLitI3zwSkP1t1IHZw0Lxc4mchegOXKzuJhOp87UHkvp95clkJk8RDT
	 p2V7ZVavFfSIwltydJnk8Te78k5PkR6nchXCejSqaklg66F2y98W6KP1ltss+o35wS8+z
	 DltxCMmhQb5JZ/z9x0trp3sVtXY639gcXdWksq/bYwauOUuNkPIjaYXxNXfni2MzsDNLo
	 tFZBKQX3NKrWwfLLzSwQ7yuD3U6PE6S3oA/OiV5h5pLbvucv07qurFGEndKtfzLIldxoS
	 tcthtk1FeHWYP2Tv+qhRrYrhBSoWSGn6wwszmhpTi04Z1WXayxYfkoamCpv6Zd1C2bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
	b=KYilHkvnBKVrkUYSSj1JjRx0qXtD2S6pbHmc/0XAxd0BzXWNYcN1HtDp5Dpsx0E42x/V
	 UqhGDtN1QOE4fB9sEDXGIN+eoGKvy+9/JySIf2Wn06wP55aGtx7IFIRip47UgmfgYix91
	 1NqLN/5X2gDI0fgJvLeTf4KLpiqu5qvxDOsnJaAmtu7spIn2kc/rwfbuRNan/zyBSRUYM
	 BgEj8Upx+5SGFz/fjRu1a/oZcXEXEkI/PclQGgZhkhQHW8Rt7JFe6yYdrOpKHedsG6Ubm
	 +D5qgOBMH5lRLReL9qGY8iFS+9lYHY4VHbRA6Q4xYjNLtmaDVMhIGBRQyy0jxnghC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpIFVmQ8;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C16F606A33D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C16F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpIFVmQ8
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so4281094eec.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442646; x=1798047446; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=HpIFVmQ8BTthpY2YFaCP6G0ExwNCjUs4iy9QtWsYs5LcF261z1gcOV+JT6PBuhmCUe
         mmYrKgNeM0SX1utQmfhWTKM3X4rJ4V5yU44/7j+TX2r/aVlqkFEg3JO78OxfPj26h5cN
         NGOIaY9MbX0JjEomh7nDQsv7JJ2spi3Mf1WmPwP5uk3ZQEHlVXrL7lvIyN6uTce3UnKA
         KQiV/CBTLm8r43h3yFAVSCvX5o+VIvbBkvO4Q0qnA1Z1YPc0udOV27317IXRRw3JkOxd
         O7RUKtiUBHxrB4W4zfo/ii5txew8gDOprz+2V+bSE+gXfEbyj+LVTtRMmlqo/8YEIdel
         +p3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442646; x=1798047446;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inNCy1s9iM0jC+FmkCAL54AYYty3bH63bO6/hKi6YaU=;
        b=blyNkL9T+FPU2BG2AL2DJNE9MwfGVKvcRmhsXqstLcmsZY43bSj4RTNUfqL/fgv5E5
         cXfMW91B9JmjFOOBh4Fw1ToA67XyNRGKBMs0nXbb9DAWL0xqbR++AGPDAft3a+x8rs+b
         V82bLjuZutg+ef79cA3HEzJ40gMSxHLr5ZdxfXjCL5456MCwRfyUQQAt4fP+0A6VZK7x
         IM7yAut03D8JOtFZKGtG1K2qTTmL6GBRo2d4b58IO/RFxapXAi7CKIdb8WoHwmLCh8IN
         HzZLzNkYFjQa2jmWpqT5hHGky/SUq+OXVgqHEcEzKaQAjaL0ahpBwS2f07nq+6svtb3o
         scpQ==
X-Forwarded-Encrypted: i=1; AL+hErEK2S+6Z+UeHuNnaELS9fFgIa8yUKJjuOVfqqRmoQiccLGkv0vUIqoZErpcHQfxRuB5EOF4H1z8PJmU@vger.kernel.org
X-Gm-Message-State: AB4q+uHKDTqqci+s333zV2WBoMYaagIuOdFlOwaS2JfZFnmHtaeUDgSe
	3fbX0wZ/DZPXD0rrePlQYRhXzQOeKRSB7drXvm4TIvzaBElaM3Mfkyg2
X-Gm-Gg: AZFdTZcsfLySp1ZPP20TRxxom7BxLa6KiA1mQYAOJ7ykjFcRpTEmLAWtW6+SkI43PmE
	CJKABIIO2IHA+8ZZsNmknIVFQi1tQnR4EOPF0hoqQEEczfQ03WMG1xNXgxERRX982VwVxYtvv/3
	4RcrQRE/IGGkJk0Z1zEUa0AhffoHxiqPoCM3wAOivwV6WVOjd20yioffsqOj0iO8YrWFMJP6rqO
	3hs6JTUGEguxu0QOhNUGi2Sz0Wa8//qnKjhK3YUxRsKQrHRc5GE2qPoQtiL062YBiKDEk03lu0u
	5EN4xPd+CfNIfZEhgeHyg1+E/OyfzvHx1x0f4YXDnEdev8ucVSYOTLIFAeCM2Ogs4+dMqyUcyCX
	TZkvm8M2b848PiNrg0G2sRxBl4giKndHMhpGQ/WYINLyeExrQNAppRxdHMVeuRP1jYExyXaQUaw
	b1sxrN8Bj/rBQ6g3n6l4bznn5/PNIpDPMclgAOC8c7dXSmyEzQ4kUGaOB+5PBTbECMKRNEUttE/
	jums2u1Pd4MIPur0pW3SAPqRq01Guwcc1dBW+xkLCOJ82IaE1mANijCfTSWLiPLmzLKZ3TrzYA6
	sdTNEDwNVlaQZfkD3aHEf+wh3FDdpBp8PhYVRd6pE4c4W+7VoOQeJ1EjTwswZ6+xcXwACHRDCSi
	5U5HV+XTJmoM6v1hpOoJAu7k+Z/1shw==
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr5061692eec.14.1797442645539;
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:25 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:19 +0900
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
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
Message-Id: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1671;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=l9m2SZ51l3NHQsS/adFjGyo2tS6FZ+paO6Ecl24boiM=;
 b=dw8+EcgsJ70PstIYDkV0NWYIOPSjzbXbD4l5UhhPDi+x7CFAvvZksvQbV9RiM0owufaNX4MSa
 2/amEuD5HX+BMvqwzd4hB4EUqZtrljZX5faZo0a2nbRHp4Jp379J785
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The table in the description lists the groups wm_aice1 and wm_aice2, and
the driver registers them under these names. The schema however only
allows wm_aice1_1 and wm_aice1_2, which do not exist.

Use the names from the table. The old names never worked, because the
driver cannot find a group with such a name, and no devicetree in the
kernel uses them.

The driver's function list also contains the same wrong names. That is
fixed by a separate patch in this series, so these groups cannot be
used until both changes are applied.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested with dt_binding_check, not on
hardware.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index 74d52a741..eddbd73f1 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -176,7 +176,7 @@ patternProperties:
             then:
               properties:
                 groups:
-                  enum: [wa_aice1, wa_aice2, wm_aice1_1, wa_aice3, wm_aice1_2]
+                  enum: [wa_aice1, wa_aice2, wm_aice1, wa_aice3, wm_aice2]
           - if:
               properties:
                 function:

-- 
2.53.0

