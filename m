Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136163;
	b=TyjCBIWFrY+UCD6PIdPwQF1lVZYw235sHD8Z3RMx7wdJCDd2AWhVO6xfTwunJ95jyzS6
	 JtPv8h7r3fflfhSlAJSdPD/DlpF/ce70m2Q/wzuEOumrSNIVxC3301wjaIVMFo59IjYP+
	 MR0RZt4MZKtnse1MDNaFuSP+4Msoh2yR4k/G9NFsBalW/zi5/H8eB4lbV/e4RPROY0Wjd
	 Bm2slK1inRq8euaWXq7X2IH81QHoHPiaL5Vv8bT+q3pbrSzdcEkqRFo5qF+vvPtxXDCfo
	 T2rcBv5qCXa1ALMkvBrUNrQcfZTzzXl39HrSZmx1hI81Sw+pPN8FJjsqQnSnEtWb9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
	b=CQdbMq9stfaYO4mCbD/cSnZBVqOZInvxp+xF/bL3Afcp8YBxtWkvfIRlrsyjLU0od0pc
	 J8LBe42bEND6S2p4OCt6OCzAYwqwKANX49xV2zQPNfEpRgjqIyW2Bm/pu99msAXPgs943
	 M9DZB52fe1hB6RzG+KR2KuG4u1bre24o4uJOg0L0mzNYLlfphaQXKpqde0dOZoRL3Q+rM
	 C/Pb899+CdGgpplLwD70WK15OrPNGBhQW3FQmTXPSP7v5T7+BFF5erk5jFrLgA+VtnirQ
	 PsyQg6KrHT2SiVsGGJmw6RGoYXTJLx0cJ2YIoerlNiXdzNsTFJPcaPAmBrn2aEHow3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=meyEqrPu;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1B9606A32C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 14:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=meyEqrPu
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so3348083241.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136162; x=1796740962; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=meyEqrPuv3Nm4YyTe0zHg9FWkzYU4/QsE0HdCKKF8hrhVFiy69VrZoiWBDsoSbByHx
         PvvxeabDfEmpjOa4x8IujL0MrkTTVVxRJABpjNjnYYF9rULITswil6Xky9Za47CJ7hmN
         EPImGcLymg6+KYMzGddqPtBhirGpjA3Jxk/AE6HcoRM9+QnJ2cLbCmE9ooaDuFdSRyX0
         j6yXCfG7wFJv8IWNmT9TY9yzcqq9TpO44nAIJP/ximWqUgaxWm4khoJEOPWmeAaNg0wN
         win13koxvcna9F2Ld7yeNVs2+YTa19vPioYWWKaRnVyTlfK4pAfYtQzkD3dt06hncDve
         g69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136162; x=1796740962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=Usp0h04BMiUNCdC63AzqD4VTtpWz6S3dkY3VsaCeYw2fL6cSSqESToSWBDkyB17V8Q
         btNiuNkuVi+XAlZ+bki/HogfCfyTZDyOG55Yw5yKReez+QLONLtcQxOBclhWJ4SZuphF
         T+boMt6zlvSiuHaWx5RSVd164fp57aVZ55gPpAGVrcmJfYJScv0ZhpftSoapJ1buG8n4
         2/r4ddRSMoPRJLYV6nXb4RNzHKTbZS0GlF9PGH8VUqyqR62UPxRe70ZxSX8DJYuY+cj9
         Aasi3H+Ncze3lA9mC4pwOk0su/Z91mWyNHcKBGJ782LNwsTHO1T9YuZW+O1j989c+6fp
         O4ng==
X-Forwarded-Encrypted: i=1; AL+hErEOSX1qjFwuPH8/SvS+cv7XdNhPJf9yKsLbR3DHFbZpT2Etc84llvQwQ6bIUhMe+QCHmU7NLvPq6LfU@vger.kernel.org
X-Gm-Message-State: APuU4Z/sr8MBeg0avjNUQ8BD69dsyX+xAVPodXkNuM85TYDhqcQ51gCM
	2VXsIRuT9iT5sDQj7Oz+zXGZRAfkyVIn57RNvDMfibxuWQnXYgl/h7QuvRcRvD9/zoA=
X-Gm-Gg: AZFdTZfdwHgs1SLAeL5XC4I/HQLwftSTz/Viqb9jOiAV2mnnmmAE0wA+uEH/+VpopHf
	2xCawKUpnWfdSsAGaadJHNPd4U7pveT8hvEr6bjWfiUt8oNC+9fvD6oo+FBWZn1Tx/WzzvoLHAC
	4aaEE/WvFyfV2MK7TgVpPRYKAj798mdLmnHyT4hFTz4Hvf2tlmjsLgSxFDZAqTi5rqPosDVX8rV
	X2xwKO/K8AUjpFLtUQojanmpeZ2PNi360NESJ4yqzncj0SnLXB57NQ3X/ZYCM4N2szxB8DpSADG
	8ETl+IZZ3yU0uZ4jgfafgQVuG58YhEeeb/8if18i9/cSq/MBJdl0kBtZqXcE4tejU0rt46QjZ7L
	6TGzfW0QNWKc5j7mRs1bvbyZImCDs9nU9B9HfiY397or6W6wmwvQq9LOxf0nAoMOFLmS8Q8O8fU
	2twlIM24yp589uEIWS0aacXpwODzDT05+YTz4+0TPNMPEOjC6N66zoGHjKja4xUmfls2G9dq/N9
	80qHqPOj5DyfRCIWGKfJbmHtgW7pDbjsCdYQ4CfR/eYuJeWThRZh65Pk1j8lf/6HDJS7P5Nb5Cq
	vOWciS2CtI3YeuurFsZEs/849GyUNNdcjlyRlMoD9I724Y079KKpmWBcquYhM2PbeZxYPvnI6Cj
	EXNhEi9PRUw==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr22848097137.4.1796136161898;
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:40 -0300
Subject: [PATCH v2 1/3] dt-bindings: pwm: sophgo: add PWM controller for
 CV1800B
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
Message-Id: <20261201-milkv-duo-pwm-v2-1-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2

The Sophgo CV1800B SoC has four PWM controller instances that are
derived from the controllers found on the SG2042 and SG2044 SoCs.

Add the "sophgo,cv1800b-pwm" compatible string and update the binding
title to cover all supported SoCs.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
index e0e91aa237ec5b7e917b86d132a2c1a356d0616b..11544b47c1b373f55d984c0b0452a22c1aa26be5 100644
--- a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/pwm/sophgo,sg2042-pwm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Sophgo SG2042 PWM controller
+title: Sophgo SG2042/SG2044/CV1800B PWM controller
 
 maintainers:
   - Chen Wang <unicorn_wang@outlook.com>
@@ -18,6 +18,7 @@ allOf:
 properties:
   compatible:
     enum:
+      - sophgo,cv1800b-pwm
       - sophgo,sg2042-pwm
       - sophgo,sg2044-pwm
 

-- 
2.47.3

