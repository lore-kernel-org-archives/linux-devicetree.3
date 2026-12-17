Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504796;
	b=1kS2bmXsJA7BW5/M2WxyDFh1vSqlalz+xj58PkrYkxwbj0rxDLuzMiK5Uh+dJrnB4LSi
	 i1LvKV3xXih6r6oD+iTA0dLGtoe1VDAi2My2oN6rnA6x4GEyFK8bH4aPtJNZQmrn8LBOL
	 TNr7ZEdK+4AQBvSNN/ZvRBNPVr4ca/w0DCFQ/gAmPjlxj8U5mGMBtzjzDx/w4AXRQpVcd
	 uoB/VB5dR8wHKp3uyhQw0vnAhUr6VaL0wV50zyXeqO2RhPxm2wcCU1nVZjWfxPu/hXIli
	 LbIOhxy+4QuWCAWwQyeeBcyjIUurZf+cyXa4QXVk1N3gYqPzHkalxSjeVJjBZtxnBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
	b=GAeh/pghUA0MsOSAChEdpp9qwBxbbLjReBL+d1Nb7K9PekwtX8cDN2pq/8f/GydCoCqL
	 u0L93Zi3z2qL0ZqrniGzrc599f58j+GN6nf4lrQWF/ljmhvh1ABhA7+tZbGlNihW5GiGw
	 pAS+jgwswtuw9skhsllhtVr3bjX2mxZplJs5JxkCmpsPX4RWIuMREHfEkqPuqo6VSZsTE
	 OiVJNMe4k006mTbXPCX0WkNs5R4cXVpsxPUSCnxvqMQEraRPtKORKgrU0gBWYRa6EJr++
	 88/dDvCFCJFFmZAGVdY00jssrUjZzxNMCwQgFQfex8oA6zYNz9XyA8LF0JTkdhVumUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bqFEs3JU;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C40606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bqFEs3JU
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so5263335e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=bqFEs3JUXxKwfOcoxBV3xW5MBgfCEbTpodcMVx8Zxr5J4a5HwFzcW76POjKF4hkuz+
         0PX4zbiylKyceVb1udXeD6Lsums41NLOEUvWKAPZFEl2+38YPEgAV25xagtk+v3f0DX6
         jOJvapqZ0Ry+66jNOKiwApXgWelYBhkENUvxttctXFNTAizPZjRj4p1EblM3O7R5LH7S
         fg7w2UMRHg2O9TjMFPPaghncCOcVuezquXQFihuDbc6QZ3Ymlix5+xvDqVDd1OwPu0Ps
         J7ELhn4OfRV/pxpDrXLAkpK7bDfg1EnD2AmXBnCDennCkUbbZP0uXelTxfJcO5WeQLOZ
         wKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=lVPPtv/A0BKK1EJEYo8IDj0GviCGlng4ZMN3x9TW15Oix371BO0uq4Z6Nr/PVpMnIf
         VodEpth48wCylTet88mxClKuyuAk0iivYaPuMqnV7DYm1f3GpX+qBYsS9KEpRlousPlY
         +yvwN38+BzTYQDIyZv3srCMiQCGKyuTqPwNG4YCJImbXcd83bTWGjjb9bbFOwTvd0DpX
         7DcaQT8t1Y9IKIQ5uIelHKSJ8CO/4jBBMeMiXFahT2qV5ura/YTLAIFUDBkg09Luxqo/
         5XeouiElMK6g58wSS7BQHHErqYmBS/EBRHEIw9lh7uHEHFwejdy8lE0Dsxu2W1iBVl74
         zEyw==
X-Forwarded-Encrypted: i=1; AL+hErHv8SAatcmVd2TsOjJKqzAVtxCaGX0zXNGlYtmtp8AaOiflIf/+St714dNtNkDiWYzt4RRzLOY5RXJT@vger.kernel.org
X-Gm-Message-State: AB4q+uGSWkZLfvrCRXvZknQ5ZBtUxM3hgxuvHaK02ZkWAyoehHe2CqWM
	FDWdBQuVECSJQCPjW4Kcs1WalsYTT8IeuDiS/uvJSP4CE9yCdrA8qVyF/Uj/O4CknsM=
X-Gm-Gg: AZFdTZdN0zTH+rZJgeHubu1/IqCI9bEAvaLr1eksN5JCaGfbmyjPF5Lf14Nhvnwd0kI
	JZXPf1IGXg67GsTI35yV0mOEtKXcGA+AvQHPq8UmYfxAZtZz0UARj9l7ImWjb83sIl5TQ6YOG9t
	PBlOB6tF4BCgjw1IcAT8PhI3yFxOlYoq81X/XZa5rRmvNUtqVuv9GdrEUTIynedRLUfBMRZ8YDZ
	3ylhVDnfrjG5aoRaNtHR7ncILNX+RcB7Tevy5OH9P5SxcWnVB3mVhz+gaalP/Sj1u3PyIPqUEUu
	GZtr2nxv3W+AyEZd+AMCyelYEK0hV+z+dwd5WVOa60I0tbNQgfc16RRtTSoZ1BOy2hoMoCm6ese
	AG4RRoQJdIcfXzZDDh4lz/DC34sCBLhjSXXKH7jMV5PgORDtOBjpVacWR9zjjLSOIw03aTLD/84
	eM8iUS5BN+Jg+C+8JW17Ru2YHhpO/zvqt9KcnJRP8Bc88f2MTc0Eq/0ugqx+UKWezH9frSEjkeP
	zxU+QwmtePvBPSoYL/qmq8Pb3lJFoQBww6hHjoSmMOv6TgmwKEey92C+XsY7XsPIyPRcPKTiSPu
	Yxr4BDgMrT3Bc0CJeJdz8FuM7bk6cu0PzrxFLjl+MEz1X2XuXKSVrfNBQPIyn5oMEMsA
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr28241565e9.15.1797504793610;
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Thu, 17 Dec 2026 11:53:04 +0100
Message-Id: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIABC/I2sC/yXMwQrCMBCE4Vcpe3YhWbQSX0U8xHSs6yHKri1C6
 bsb6/GDmX8hhymcTt1Chlldn7Uh7joq91xHsA7NJEH6KPHIeRq0stZiyA42jGzbTg5xLyGn1Id
 E7f4y3PSzpc+Xv326PlDevx6t6xchfQUGfAAAAA==
X-Change-ID: 20261217-audin-increase-reg-range-251420a99609
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1052; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=8jLdGN0gzRJyQE4xJ1bBlloN5oF9i9lNWcwSQuMPNzo=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+0UtWYwuN56NcnbVuK5+I0Zx48LtGXnpOR8UD7iw/
 9rL4fS6o5SFQYyLQVZMkYVl+r3fBaVqD40TThbAzGFlAhnCwMUpABPZZsPwP/XpvL1RB5bpWjdz
 BofUTEpxX5Z7W/++yc2nC2omNrFvfsTIcO94AFP36fMzXI+GFUs92dsg8bJ73ZTcbqOd3RG+G6R
 6mQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range, not 0x148 as it was originally
proposed when AUDIN driver was introduced [1].

This work has been tested on 'broonie/for-7.5' because [1] has already
been merged there.

A big thanks to Martin for the help in gathering this information from
the Amlogic team.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Valerio Setti (2):
      ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      ASoC: meson: audin: extend regmap range to 1KB

 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 sound/soc/meson/audin.c                                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-increase-reg-range-251420a99609

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>

