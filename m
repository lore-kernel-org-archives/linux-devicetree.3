Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335351;
	b=NoC59rHr2P/ULr1aXYuz9cNvBMOu+91o9Pzj2FReGUE8iHf/k6g4d39DB6eHzw3/1IhR
	 fn9I+okjpbjQqT8S4MW8NydVVVDoM8BavzGlgcR71rS/6zuMAID+OjjsUiOaWFRpOp8ri
	 xSU17jXY/hXnuppXVqkyGhiMcx9kethWmVghELel7YpvU2bAb2rGik3N85IrwxgOgyWF4
	 FxMymjHlS6GenrwY5l41Oi0a5LR/acDp/H5Rf+DEIrCUSagbdR4PI8/b7BHAvE3x5V5HK
	 T3UPVROIP3gHDePzJ1WARc9lM5YKG2UuxnSR4SIkVNdkSdiZVfqvYNZy5+vJa56dOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1AuGl8kBgf3aralUhedWZjFDBCKaXyiCnBJ/5OsQWKI=;
	b=AAlUE8sqGKYVk41tT5VaL8EIKkv7d3yIdY/f8VyIxSys9jROcudcXw/yfeRld6h327ax
	 tFUi71MocyBBy2D4YTE8apEiX1bWDU7wMNTUKzxzP6ds1EpCmgHOE4B7Hm+Aq4QZGCjYv
	 DVHzi5CF4aYV21HRWBny6zyauhO2VxjOLGxahV0WLhDvYFPuSlT8aGzn42NfRU+znewKA
	 DgOwaJXvW/QdliAuujMqjGdvkOySQPoacXyEtQmEF641nzuGmKmDpaX0uwzABSjFRt2cU
	 ffBuJAOfaJamI/K0uulaZ1Enw7ae2O0iz9V4blGHtI9wczNFLYdmLCeIv9BgY2Ce97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZn80Gzl;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DE4606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 22:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZn80Gzl
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso1533005e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335349; x=1796940149; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1AuGl8kBgf3aralUhedWZjFDBCKaXyiCnBJ/5OsQWKI=;
        b=ZZn80GzlVvf2MrmOMKkD5ncZbTvpYqn75EjztZAyO7OydAVr4D1/Z+3Te2JpVhXeF0
         +Tft0pl/s2OQyzRRLotyhbrQ/iyXwy6Vcg6QjeB/UG9TPUv74XIpRAl+5YcetwIiQ4/u
         ebBCg2Y6hy9iTd3p2hWw1MZftk3KdSeg4xJjrlL+xj6P/6xR1G0fida9ZtYK7ncYBxb7
         mPm4mN3hqCMX8TniwB3JLCw4xlGvlEMnz8zMPcvQY5rqWPG5Z+4Ct6Y0mXqr78zIxjBJ
         EBHeQm31uQbiPp6akd5+bYlSpc/4aX/0vCJZ1C5vscqvWJfPV2zLxPBq7RErbI2Rgk8F
         Wmgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335349; x=1796940149;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1AuGl8kBgf3aralUhedWZjFDBCKaXyiCnBJ/5OsQWKI=;
        b=t6HcEogCpHX/DsOA0nPq8cX+3MAqfCAeiQwCqFQFgXi2+K931IVr781la9Nj6ihVXs
         XVP1gELcFVXDLm+BwYMo68icO6dOinljrYcse1jvmQGjQ6W46oD+BX/5RyCfp/5+b8KK
         9DD4/+xizNwp9yFbIWQymZAbNAB3E/HhI8EpvrPXM7dOe249k/RBqBPexMYtSdjFlp7D
         NgWxII4mzdH7k/yNPS0a1NG/mnd/iuOpvSusDzauqcMGIsAKwLh62H+lvGweUrLCgclJ
         ypJFFW4znSb8dYvs9GTH33NQTqZ3RrC0B3oAB4QqzZ9xEy9iYlPvUB295SCKM6rB0BF5
         xfNA==
X-Gm-Message-State: APuU4Z895LpwdAxqHIOMGIKjjuk0Izl1zB3tFR+iedZqPnzZ49RUDelf
	XPnhweIPfVt80fkQ6ptZpPoxEAeCZqrSLaeyusuBqS2FTZ7gNg/gwnrOMd8wJ7KWvyQ=
X-Gm-Gg: AZFdTZdUJORjiv4mnb+xVfBSfDG+JWjpTVoj7xoKwMituFi7ONx8qA/0kAuVkGYW+8B
	lrmGa+UpkOwYvBZggFRZPDfybpPSA7AigmBzJOcv0bSicGQ8BjFCbJRjm0Z0XMNhwbiwRmxhg/H
	a0mc2ODuLuJr7jBGO5YKQfS/RHircpVyvBd5d2AGpAB6coPjWAujBhDPUa1QerE37cy4kYjYd6a
	dQJlpPImhQsrDxxfmWmuIRjjd9AYoAalFJY9KGIqlrm+YpJ3exPO3YRVjvDRrm2BFDYyOJvMHIl
	Sgym+kTx9INWhpdUu4XWBzArHYN3lZ8wgHHCRfGlbBobPWWy6kn6dcXvj1UPbnDAOcR+PLECjdr
	z0hGNLwyvwPMmM+9UMzJC7ko9RLmKkw/Fn4mMUuaj5V3Du+OAGA/vjvfm6eiWrQ86CD8tvN4Mrj
	mWg/ryQZLDiiDLYz7I5eAsFkf/g1ijxCEHVmsPtJxiFKU4ln4yozBnoLTjMlBCFISi+6cQJr4sW
	iB/8rBdgTIyR2l1Ma5vpZKO/IjbZMS6aa4J1MfGnlhEQ1eqMFler3zjNyAWgNZvLYqzVbpjEp8d
	WBiX5hBUQcq/qRv48eE8n8Nafff50qvYK1ZRBQ==
X-Received: by 2002:a05:600d:82d3:b0:4bb:e5d9:d42 with SMTP id 5b1f17b1804b1-4bbe5d90db5mr52159745e9.35.1796335349222;
        Thu, 03 Dec 2026 14:02:29 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:28 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH 0/2] Enable NPU on Amlogic S905D3
Date: Thu, 03 Dec 2026 22:02:24 +0000
Message-Id: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHDHFXEVc1GZsB2qUxIog3
 r3gO8A7UTSbFgQ6kXW3YktCoLoivD7P9Fa2iEAQJ74W1/Buc/PltP44boUf0vouSufHyaEirFk
 nO+6vH67rDw/nlVVfAAAA
X-Change-ID: 20261203-vim3l-npu-dts-72569d296bf0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

Assign the correct interrupt and enable the NPU on Amlogic S905D3 found
in Khadas VIM3L. This NPU will be supported by mesa's existing
etnaviv ml driver with some minor changes:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
Daniel Drake (2):
      arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
      arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable NPU

 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi             | 1 +
 2 files changed, 5 insertions(+)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-dts-72569d296bf0

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

