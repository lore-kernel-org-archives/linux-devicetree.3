Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546863;
	b=jCcmhpPoLxsvSXNLLTqVO9TSrvMt8dyzHsLjgOxbvcVLE+30hWPvPhhg3soFbz9M1t0r
	 T5MEWW74jbGQlvNu3Zo15oASfn0AUeBWBxLL41Gsho5Ez5SS7m4DNuZdcCQhlRnx4EiVK
	 PgzdDL56h0tpuRwbIupsgT7Sg56ghzLYUJ0TIMCkWlI8AMPgPlwdYilse6CQBu140sFes
	 NdJE3sNUAKEyzWo95nAJF1WbDpmAam5vJbzbuCbnyN69LnRpX2S25TM6vqmLo6O/BU5q4
	 wuiTG3CHMgAf759SMgO5lITz+9zZty/+RF4lVWuPLoo5/R790eNq4QgPtuZezUVsPAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
	b=y13chpQC6JEdn32ME86rvSSLXWxgc6lDdv61eCw4TYJbb0/80sBQbHPoSibOWZ8MYieP
	 LwsQjGTkDPbpb3hbvHNQFHXAXRI5aIRYqusxqDWX8kBhmkvfa+EKOfGwd1Zg0aUO9zrEq
	 5E2a3+qjwa0L4+LH/Z173dJR2heJX1QMKDAFRgiwzt3BBTF9ZSXREuRALJGxmC2P8/SCj
	 5EKzEQyKsSC8Wfio68ppQ/j8aAiiNFfcy6h7TTcY9Cl3GmESqcW9+cSN8dpvgwCymn10b
	 lCkYMf6TJTNP0H7wF0/2XhL7xCF+quP2oIrr0/U2QzIZGis5Whq/ndDi/vc+xCHpuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="WiIkkMU/";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735A260A3831
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 735A260A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WiIkkMU/
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso160305366b.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546861; x=1798151661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=WiIkkMU/1vPbddZpISGTS/on8QZbkxSrdr367JibnX9+nBd+MndwevRxdVmIRl4tL4
         hWHIssBAjG+knriV6zMkKSX434Y9SiPs53DKp12ApD5Y25cEjhFNvqk0ZvKTBwCVG/E6
         bTFSR2gmYrx4jlTuxI6oN8BFV2j2GHx+A1ydjgLGdIkeIyaEBRFRKnWm4aPV/xAXx8zZ
         yBH6oVxzBK0WliGIOKnCZKy7XbpV4C00jwq2tY0x7La5RejijxErJyI57dGPXuojWijr
         7inWJHezFpSLn2bLHfU7WNv4i0X8uNsaW6aEAaM/GSmUGLaiSWNXod6P5d8PvzCK/xKD
         o1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546861; x=1798151661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=cIrpSdyz/AhlIIQ7UvsZGYwus1t9o8HnbyvwzNMxAeUDYRvO32Ux6tZO4/Ja1ArJUN
         7euoMggINreCTHNo2mGdJI+BvQLGPi+H/vch9yjiTKsFo3Js7Qs/MuoOufCFOfvQCJQY
         unVCDROn03TZsMcbly71uGmFEdC9XvMYKYp6yaeImLsj46az9M1hGgvH3rq8R3wVd2zO
         VV98u0e4pEGBsZsOHQkfaxpOGKsqCUKX1XlCkPnikLzZ+HqqOO/HkWDJYIQP46Ec13FE
         9FEpqjx6Ou9DSh5f7kEzL4VFJdS1Ed3TPI+qspyBrvwjuuP7RIAIXuLSRib4E3iUMcz1
         qHvw==
X-Forwarded-Encrypted: i=1; AL+hErGUaoEKeyPvYeQQvwtsLXv/edAknCyCOBWagqa4ufNQ76O9BKx5JdpUkbdd36X0RhIBMfBWMH8GV41c@vger.kernel.org
X-Gm-Message-State: AB4q+uEttVMyO1XnPOG++MNHnQbHHKaFhLVCTfPYoSPcVnp48178Bkdb
	ILGn2aL4DGIXO++XKuIj33h7GeZ1Yud3AqUJNkuI9g2qEINhaNEvDD6czQPgvoTcbDU=
X-Gm-Gg: AZFdTZeJVHsmBUpIbp6UuxLR2ssgtc+fCpeGb7o50YXuq/brj7FKo7/tc9WVFGx91oY
	pD0tu1xXmYR0LqwNFgsSrVwAOQPLjUBDIh6v+9c6Q2qzjLK3O7gIfp8saJq52JNWPHqgQ63Apnr
	eBlNY69RSu5ttegsZPh/6taKbJfBZRKMIjp5DBkkLmDMN/KOXfqT4wRKPtd0xjQGHvVFCEWXyOg
	zXPPwmmm/NZBNjPioDNwOaGzuErHndQ/dxOS+P6cvS8diE0NJ8wW7sCWtU7ejg+pHLy0sKMs3Al
	ITb7jYgd+LsM+lck5ohBFsG3DiD1ysUaivY6eOO03WUTQAHdWU235x7oypgAR24ruHQouOiWF2p
	z36bwCKUWc2MKTCSj/XqE1+1wHrUB7qMG5ke2GjLlh4kwNver2cvr7k28DWB8iexV/jSUq+ZN6I
	AnH8fukQzUrknp1YRDt2AfRuMEiKXxZtmGUhIn4reiP+EpNwWBiIzh/lQ02g9aA4x8jmHDY5agx
	IiNd7SKW8VHaaIFUBEmITIUx6VTe/5fW1+NFPCKSCo9q+DNsVSLCEVwga/rfOt1L8o5niAu3JQ4
	31eKWzPVme//t64T5R614KEnIM/9d8NgKTQXnK7ZsJ4SiuhbYORcBmQ6gPu+/hWDMS1fWTcsj1V
	2fwS/wxxASQS/wH5VO9ilJLiED4iGYO5bw8bGTno=
X-Received: by 2002:a17:907:948e:b0:c55:a79d:3ffe with SMTP id a640c23a62f3a-c56a36db3bemr244543866b.27.1797546860886;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:17 +0000
Subject: [PATCH v2 16/18] arm64: dts: exynos: gs101-pixel-common: add
 s2mpg10 power hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-16-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.98.0.rc1.299.g237ac43ce3-goog

