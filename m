Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349472;
	b=05uvUEQ24qpRbhC2p31bMiVLCt13n+gxl+v2CTQ4Ts1oUcoikM84exGQd+zw+Lk1xfbk
	 SZoDS/dB8PK0M+ex8BcBnUDLuP1l2rLu7/BIpXoQOFRHFl6iXyWzvhnGjM/MqOES2NAcW
	 2b6IKFg/8NdZwkkSnmXfQD8/1D5rpnu55sHvtU7bHDnbLeyejcYHOKtcuSGS9LVlAuvpP
	 pIwSOMO7+I5TWk//rb5xR2I+12SB1ByLufhyj/EJuFDT9UvtdGnrYgiopZ5Q1Wo5HNlCB
	 3WsvQRQeKrujwLYkAtjNodJQyoa3xd4l4/YswHzUfBsOzllVkhOpX2Zpk2EZDSOTIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
	b=uG1maVYHeCb3hgEsXmfCaMBI/VAjOZ8N/qPeVBDwIQEQZmMjTsXBwtaGGT0hIVsM8xPZ
	 8wv4OqA1N8Ioyj8UlzeThdbkghu4+iKnCOwfmGT1MLNWM5xA9fm45OLkb8Bpuk62cLoyV
	 2mRmSTtZzC/rmQvFblmbO3VzSY3lICg9M6oTg37D4hMskCWeYcg2UEg5nmxBn68aBLq4s
	 +EWRBaftY6NwDJGi6jdzDiraNPU6bdF6iMbywk5Yv8wDdxUtyOFd+wVz+8kGseB59/S6P
	 mGpgWaHoveU1isEob937p2UiBFY5C9a1whqjvv5mmn4LPEnfvJwtuxBRhEHX082C0Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD2E60A2626
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD2E60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ca0025c1so167181666b.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=drE+YMrP0jHkebLavZMdmCretn7ws7g4tHixT9jfpuHxDid+hJTdeObaGS2dT3+GdR
         3gurcecky81kdaPIX1c5/dwdkGIw7yyJyXtO679ef8OOqdYn2pEWiijbH0mcwgAybeZu
         /inyVW6/qw+Sjgr754iJGDHm+O+w82s287R92unNLKgyvkSyZvbHDw/KCTQWkA3/TnGD
         HepOfg2CBSnGf3qynrGjcvAX5gXJrvMcZGyyFwIPNn7AIrlOKaYblcQ1zA2VJtxEy2AS
         HI8/A8cEL8BOJfPfu4sbt089ivaPRbUqXKDa8p7hcL8/8VE4N5/Ymz4tT53C6TufZDfh
         iodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=XG8yBg3JP2w4GChAwV3TBVa8eCw4CChKxqUb2ZPhkdiXYkzWAmbDiCN+hDf+JeVT4u
         rmjtERsMuRptkAceRPA9H6mMhq0i21dBOHOCwsTOvzndWm4jzZfEeYpJ6i5WGlNU1zWz
         CO8j8T8Al0PCdoR719FRdGzoO1OAZThRCUSmePAE1lEtzD9Z108cIFbJO+v2OyvdGifQ
         J+dNZt/BSgbon7X5JkkY4cxZvCC9lHnFx7brkncmRglz4jN+LBxQwJvpACml7GmdOUYj
         sUifAoyXRRBgymUGI3BotQ9UE0oTcPvuU1wOEt1yOKu6zx/3RnBZUVtwR62ZN6u0unEH
         9Rtg==
X-Forwarded-Encrypted: i=1; AL+hErFyqYsDzjD03HzQ9Ng6g+Ln+s8CUmK9gEg7r/io4oarL20R7aRkcbPvQ90psXhh3ZR/pTN392VfQuxC@vger.kernel.org
X-Gm-Message-State: AB4q+uFS0JimxESVan/wTfTh/qmaTIlcZayfp9xi283LzobaxXJA2YhF
	Rqtbnf6kB6e7diYdVa/C7dlOy49mY6nUE+/UmGs1p/azbOTHvLp+PnN1Ks9ere1bPI6hujOcUyn
	lkKMxSy8=
X-Gm-Gg: AZFdTZeo7eLxjB8TrPaMP1hv0x4cbZ1lFVmhAodJS1rRPdpt+jVyvgsCAM41mncgdxd
	j2JPxLiUs9Q2RE9cJROc4OYA3izWLSWuHJtYLoBrOMwNeYKW4P1GUzlJ5UksPILD6RW+8IRpTwE
	r/MDgmsuplXDHzZK3hn/tacXlbeXRS+RfVA7eEq4gKW57Lc5abHhQ+BmcGDOOh5EC+/X4tIo6Zp
	MDNx47nYgwD9tE/eG5j0hca2cIIw+XR+j8nNWEfUJYjfVafX7UJpC7mToc8GS4bXZv/Z8pDBZbQ
	Vd+nmklxUILSOuJx8WsGvSEQZ4rMa6SacWvYIynWZ16HUqa/fGMmTn8u/fqUDQ/Nfc8b24VqTWU
	kWcm2qqYZNaxZGB5psR8I8UHeUeMvbtRcBkvob6v7cZSmoF38XKBI5EE67MELJLpQyechaSYsw9
	zI1e+RExzfjTCvOd45G/v0xgkckRFkoarBHjyi/QrghSaorbnds1HqVHdg+WRrpFftLcC3wL9L2
	TKZh763DcGoiBq/cEFNIqQwfqzHi5n3riyPGZchwtn7sgwF0Vyy9Jpv9tcJ7PVhnnJlnUD4LKxB
	3dHqqQ7x0x3GWUjPD1Xb8s6tCrUVL0WtOqFuUjeT+RUlWbGK/u2YIsGEVs+OelPHXSYjAxigpAR
	PjArE/iSegGBsSZRS1GrdsIbvAFovRg7il2Iucy4=
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr725601766b.28.1797349470223;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:19 +0000
Subject: [PATCH 09/11] arm64: dts: exynos: gs101-pixel-common: add s2mpg10
 power hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-9-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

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
2.56.1.987.g2ec0ab4260-goog

