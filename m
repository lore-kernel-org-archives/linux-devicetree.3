Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335354;
	b=01Z+G/rdrBfKfdOf879Ex8JBp8fKjEI/Tj2gFwXFy/XMrnIrqF/RtiAw5YLvbwh0pIRH
	 fPhhAkRXEqIcb5RgPI49tKSSH+CN4IAJ6zry58LUsSDm/GsEVzFL5a7VIIpsbBN/WO/lW
	 OFOWbxWWG40dBxFyMEqJqeJFIko2ln0inpcOik6/QObyYZ1BICU/XlHZa2PKoH4oNKBPy
	 QrvhR1NNwmZWB5icSHsNFe3F5h4TQAAtoB9o3DgTz4W9PqlzgOPAfjog18I6Lker89bmX
	 MP2cJSFbOjPLjm7Kh7DJwW4efKB28bjxUmKdnu2oU/Xw6USMAbBU4by8i/IuEw8ldYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
	b=Fy0M7M1QosafvrZ+kctajIME2vu5cPuF0gfG7br0Fmv7LuDFkbAUWmg69gC6JmNxzNm0
	 QBrCrgkPdlKjvID3DhnGON2qfrrxBpOU9nnyOsYN6HV94Pqd+qUKGlM4UrFZWeY3LxMTZ
	 /A0M8zVZSZdLF5MEEU2XW0mWilySGUCXtkkL5yII0dJLqcAA+hV3Vop6MoHoQkIE3AW9k
	 CE7YdAvdJrpBlkIfFrzM3ZKtAR+627A9Md6+lRiH3svFmLTGHZQ+JTBZQcY2BbQ/YQPdl
	 iSfxQoZhFiknkBElW20t3Na3LQO9NNhhkvsbpClRTTxTHz1maqqruqGc75HUN+gYt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=koQ4MoFG;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC907606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 22:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC907606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=koQ4MoFG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1694515e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335352; x=1796940152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
        b=koQ4MoFGRo9Z9zjKYPAJPjkYtEDSHsmPZ+y2glGy8bcmTUZ18Wwn3u+B9tY8l/QBo6
         ONhPSUWpqSHcdI7/A5b/0c2KOjVyst2lZhk7y+aoKxCJzgpyUYoA0sV3PFDXqxgqL3Mb
         NMx6mgr4ZsQ3imdSYkxgLuiGKtO3PDMml6WpscZKJ4RezPzlryoNmB0oSidzNbj/f7Jb
         swZBZpNcZcNfv79kMRDqyqLk90hb0YYqhCZq150cRHoPj1/46AqOMEuwSpim3yoHlKMW
         UzkIXBiQ3KpVejeb/GDJEdvwlO30xPIQPJ7qSTCxHrZl6wmfJXLZ7mKAEa/01UomgQS9
         773w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335352; x=1796940152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
        b=xEmST2kYfJiwKSF8E3ywN1jF1nmjdCnAItEJ/2hR9WGNx7rB8acwtbsfi+ZzXGFUA+
         fs2I8PJGUXgiuDy/dFblN6gdb+PeGFERJtpTGLjYefXiUmytWfrtBR1wEMwFBtmVkxiZ
         VCijiq4AHt5kOE47v6X2Bf9FgnuydqjbY+nnjQUJt5/lOUuT9hOEnFKApr9awWp8e08h
         uB7yAMV8bEHOsYQTBj++y6OiZfWboMz/xnCL/UQEWorsZ2UKtaTdhrpE9zzW6N7whFeX
         3aNfNwEER2L4Jy06NqXGpJSTYCa/jRk1lHEHZGKH5q1tpOZOKUsh1JGua7VR1EgSZTw/
         R98A==
X-Gm-Message-State: APuU4Z9O3DAgh5knA5Bkt1vJOx0TLYpJfmL3ZQKsn82KOz6sWIWf9zEt
	ThRSsyjDLq51ZMi3Pu60YiFlhOVcDTrbFIu6JHxfZZZY/952WBp+UKwRnxCQcJ9EApw=
X-Gm-Gg: AZFdTZeSFaus7Lp9YeYDh0KpM7ulO0cOF25GxqAJdPe7BiKMg1qKI5rGU9OeTfdUyo+
	RNLOSHDuPbesDgtNTsrOWCLcB1cZlnrk0n6YYH6PRg/p6Koqm5F/OpneX83sJ1pgb2ajIzAijlT
	arj7keEIS0d19ap2MDJWUO0HAREerocs9pGlrv/eVNZjpdYnptJkivfaQApH43QG6f2dTgdvfYZ
	Wb8S5JzrlC0hJmO8Hpu6K/Ajp6lkHpKfugcjFgHAcroJP0B3VA9+FmOnR6PQymPrQ7jHFZLJMWa
	/tsriyGPSYz15nAwhkrvuyPNApBg8pCfY0qFWIytm8mS/EKxRUkFxPwIhbQ47cis1/5v2u6XyXH
	VHYRRIR9SEnDCE7ow5vI9MWSWa34HLnxLAyHyHPCJJ7/OuMqvGX1vC83pJzekPlBnAPu8ZIsFCM
	S1wzi5dsqJUqpN7cL1JnYl19EcPzdHoBO2KXvBYi1UnMvAjZhjQ05T6vFsEFCmY2gJ1bMgIpNws
	ZTczzkmDH/ikBzNRwEWGDl5RG6JaDTVsgS5hBpebmv+tYfCF0irtO8rZEs5Hq2KpKYty4arf216
	4cxzPA17iYTe9s9YhK9pC7DeDsM50Uf96DalcQ==
X-Received: by 2002:a05:600c:4e93:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bbeb8c4879mr62355e9.23.1796335352425;
        Thu, 03 Dec 2026 14:02:32 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:32 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 22:02:26 +0000
Subject: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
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
Message-Id: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
index 4e1e9a502666..fbf5136c5631 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
@@ -97,3 +97,7 @@ &usb {
 &sd_emmc_a {
 	sd-uhs-sdr50;
 };
+
+&npu {
+	status = "okay";
+};

-- 
2.56.1

