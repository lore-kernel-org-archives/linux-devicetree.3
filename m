Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262336;
	b=Vf6xFyc9j2P/tIzVUoAslyDaK8LIo/tVMSMLUnQQZw8hpCRetBIfOHul9pEF8kmyBXqC
	 omAbRPULpXL/IkRS6oCoEmJhV3bcpmscsTBtvKoRjnLbOqVrF+U8CTNx7od13C7455kuY
	 kBKJI0DnnDmABHdhA/HTWwXWYv+VfJhvZ9+WYqnKSI8JXppLmdbHpeFi1Wc4xotiHnbyq
	 sJLAYtWRw4Nu1eRo1x2Kfs7fd+rpvxTH679d2sMvyxq3Sp1x+1V9e+DP/rNkWHe4AZbrE
	 Na3WHEQ8+PTv3Y7Vb2Mb34QmPVMh1uW/EX7Zphidz/ish380wp2FsZALbvTw+bjWRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
	b=xk20tCixbrrzgOo9vyBqHTvcmVNQjW4IX+cXQ+4VSIdOWBQKmBmIonkKRoQRy1QKla5T
	 K1xwQP3v7gZo/h4kYuvuVqiRTZdvfo50ZOesQEKCAG+koBr+ErQWEFCOPBp4Wv9de1wEC
	 pROQNWmJuj+9jTR/KM36x5ueG+Znrqd1x0l17Ue6jYOq5f61ZWL4uoeVl0lFq7y+DWiZM
	 inJDyEjrLHTxqXo19wvLCQbKyK7fkhko8qCF8mQ7JL1VDAdW2XTxLIJyhKu/FcvXokp0C
	 q+O6MVQLIKkpUgrxgjmLL0sVFhvzYOAMnm/QdMhUlgPh6iiDHw2Sg8TL6FAZk2la0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LZ1OqCgG;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BBD606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LZ1OqCgG
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4cd576f2aso27706057b3.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262335; x=1797867135; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
        b=LZ1OqCgGROGlloF3k+oBYJw91p6CCLrxjwrKGdnS9lCvgtgsHRNsGU/TNUvWNaETaH
         jw6vYRwtt8opVbn5pIAnu5d8nbaqBrX4p58uxFXIRhLAWpH0Ns1X24s8Mrpz6+6CnY2V
         c19Je+4gI0NftVJJSAKrK9rRv4Zqh9GABlXnel0N0KNNi5bqwGDok8NxXjmpJJpC2JYY
         /AtmEE/Flqahci+icF36M76AaIq4tdolxBl0m2ZFeLqgs7x67hf0L2oY6tWbye+1XEzA
         IFlI9SEETlShzNuINUbhUFPjkpmjsKlqZ5dSUUs5rT/E39Zk4m1B5Iuw5hofkilkNlOU
         KHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262335; x=1797867135;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
        b=R+8tiOHd3RZbnMX1SCdtHH8bpBsNX8sYyz78kW9V8HcNVHMnQ5cZZJqpcSgkrGipQo
         FHG1ymQt3P2ziiS/FnvkBj+1KQ/H9lJqhbA5Tzj3Jfwmu2gBZ6XpJlwH/+UcMHdvJ1Yn
         Q3z6MdCTMLslpapDrJMIuQpOKm8YeF8F1EI3NXfTyh01+kHIwWxnhCi/zMVopKzyGEOu
         ilkU9xhbnZzCpp+/e1gO7vMEBNJPVMO1+deoZMRUivjr0AaktviPsGuFfhAYCQCDiEVl
         QNovBb3+IutkyFQ79WSdyGHF6Xgi8JaSI/yv6pXeWXAhEXNDFYBR6FiSO6+gy1wjCWyM
         OL9A==
X-Gm-Message-State: AB4q+uHMZmzwVR30hnQUN/9ALGnOSim57Gfi0xW5kdH4jLVCqTX+/G17
	mQSgFpVPmgQ34HTiOPLxf4KWNGfjjmocPZRVmA+lVXQ1Vaj69L5qZR1KKFo1LXH5cBBPP3VAuKJ
	b67TgOALTJw==
X-Gm-Gg: AZFdTZduXlwAnse9w3Msns0TJOSKSk+Hnh8WlfdJ0d7vhAwyi7GT+PdL5pl4S7WlsBq
	4w25q+eoPPh8z+rmAIrJt8DjamVjXFx+atdNvcUkG+2MP9pNsQfGFaYOkRS+4un/aolikZr199u
	CmAEqazwZwNryQWp2whsxwVdj7vwPb1aGTS/LZutLONtUJRmNM9nIdZECACzW28qqECFAMkiMuf
	aB3jABHpKjkoE0CU/vFfmDfl+hUnhEP53+GUkkm3gzn1Mkd4f+WuCLlF3fxw/1tk2lfPaVoYOE9
	jSzmhUdN690vWBrES969tX7Id5JP/gtdnOm+4eCgrY4CCknh+D+Ietsp0lhUWJPgR+G19udZIVM
	06I1WelQYjB/3K+drM3QUM8mGH7wt8t5A94I2ssZS5p9MNoQVTGTln+h0ZY6R8mK8n9lvme2Qir
	LY6Y4nu/iCxCcpv9GqnW7ezIjb7JzmKXECEDvSUiEmTtNxoay8RBqg5Mm8mJ3qpi2lY2EwLTMn0
	WI5O5DS2UtgaoCu949UDlxDe77BgylwhKTvFW0o2daa8gZBSKUPYofeMHWVqJVVQPcN3tebIWf4
	jpysBWQQsp79EQJd4VRHcah6Wds1Yp8=
X-Received: by 2002:a05:690c:348a:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b77766657fmr28967687b3.63.1797262334686;
        Mon, 14 Dec 2026 07:32:14 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:14 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH v2 0/2] Enable NPU on Amlogic S905D3
Date: Mon, 14 Dec 2026 11:32:09 -0400
Message-Id: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMsQ6DIBAA0F8hN3sNYoqVyf9oHFSOeomKAUtqD
 P/e1L3rG94JkQJTBCNOCJQ4sl/BCFUIGKd+fRGyBSNASaVLJStMvFQzrtsb7R6xVnfdWNXowUk
 oBGyBHH+u79kVAiaOuw/H1afyp/+mVKJErWUtbe3co6J26I+Zh0C30S/Q5Zy/J06AS60AAAA=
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
Changes in v2:
- Add Fixes: tag to patch 1 (Neil)
- Collect Reviewed-by tags
- Link to v1: https://lore.kernel.org/r/20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com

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

