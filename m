Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546852;
	b=qhX+Z1LIy63Ql2Q4jiWnKvxPy9IoLUCz59i4cgEXTxScqhxNDzxgoitz61VGroVBlSGM
	 EzoH27/SHn4txN/Bh1BkufFow1SeF3KGTgZiK3xHvAv6yTc6kj/FokZaPqlZARZMNMfL/
	 78Skzm7ENCk/CstzS6Bsqpw9OOYd3Jw2OS76bSzJtoXXmRo3Xi+uVocw3Xuco2LGIDv5v
	 1VFutAJBB9lwExXg/0mP+z31vSg4bW9WTA948rP596aP5yhfo5HcuGgWlDbHK+Zktum/j
	 tNSZh+queBKTea8tVoTUhh/z+q7PRUxsE75oKFwNlb15UA1uNygb1YlgVNLbigHMZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
	b=vpWdcPvPY4Kk9n4TyAiRyVXuM3TJzMy0YYblhN30VUpiBSyD4/4+Nvt62XvvBFzHoP/g
	 hAxBmAwpF7qUpxcjdU6EzSvJ2X0EK8Rfbe4kwMlHuizUAN1g5QRgSOmO2ZWrqQHKhE9Cn
	 Vdm1NPDtISqsPYrznHnvs7rhuayf6CH3jBYDxlyefZpdOxw5n3JkAlYBNsoHGkTTcXvAC
	 4OTFbqXZzEe9lNBzvIIUKUIcUTafKFqsZNAtl0LHNiwR4hSzFxLCDbg93NgZdHHiB5Mt0
	 Vzu9YQ1fytA2TFaCkoq7t6sGiwM3EkHbtYSMUTx2Hx1u0SuM+VCK51OAUZs1PBnos4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dB7oXPlM;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95F4606A6AC
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95F4606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dB7oXPlM
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5336a723adso193035266b.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546850; x=1798151650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
        b=dB7oXPlMNNzVN2Gyu9Ez45IxRdrSWeM3yG6GGbV2DRNTrDHL+2KXTpbYnSkO5rIx7g
         RylRQDfOlLL0eewavp3wdrKIpDyYfSWfxOnevlwoy8/aO3Vy3OiqfkwO91AHZUiLcyqD
         SzqgfIgH2uMx8nrzE0v6ZgEx0NzN9NXIfrVKErsHMluO4Zq5a5NYMRVwTSrKS95O/szT
         9Q/4O64IIhzbvaIU8nfJmEXQMZBtdBhQs+OvkiQTrInN1kWF5FwU9uyI0tVPQNKZSVEE
         v4V6EgKA7D2ma583+sZehcMauc6nBlBmYCOnd6eozUuyKMU2B3AeUffjA0b2kBESMBt9
         T3eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
        b=HPnIH92wpob1IzegnGGvUFCEyxx83xj02aBObYmAEjP8RCHSEnO8uhU50eWropCi2l
         3H3d8hd/GC0pQbtPl2QKIl/BninTybFTkYftRyjfQ2v2FZcFS34Oc4P9JtDwf42KUzxY
         7vsxe2sK9FbHRsyxAJqUQJDCt3ev2Lf+wnxZ4XCB02LpIrI+X+/yP8PvIcZGSz/e/vRU
         uA13yC/3DQbq089co7d1Q0UqJpgfWVonM8dumb2dC1veIPC7zUO+kpk8GshArUDb4V5A
         nuc/Zo6P2IarNC+uj1gbxGvSf20LILDyxxIVAKjaSh0+MLhK3+RmS4VfWPqVuCzwm/bV
         AdCQ==
X-Forwarded-Encrypted: i=1; AL+hErHRt7E2MRpJNiwNrT1qwZ8399/L1PJ26pULHr6wyQm6Z1KBTwcMYsO3KA2lNcBxmX6u2uv5St5+jpna@vger.kernel.org
X-Gm-Message-State: AB4q+uEF57eilXkaaO9wpcr9mbqEXSt5B5DMsmOstDXo9eyk9iRghE9I
	po9ndQCKP/22RL7nh4BUBkiiF84G4ZP1Wq0NiwIjSPiNIHsnKYNHVSDGi0l1DEdV2LY=
X-Gm-Gg: AZFdTZdDMbkuHNFTjl6QgNCZ1QiQPO6Aff9lkiEJ6cAYf4HmOQ/mEt6Cka2wd+e9M4b
	TV+Zw6BK7YfYBaVfDobY6nyHBYNkTvN3p1qcqc8TCNGa9qVx3TkJLCdffAdE9quyP1zWwxLZ35+
	JC3my0TvjP3UQPj71m3dFhYYV9xnsX9LA1CtmcTIaU590DV4OgWz2om4iSW8BWMCvQPmnbt3yhY
	8AoR9aEKdLTwAHItsqADNQB4tUTJZ9Bf9A95j5FL840N7MOw49bhNQxaXUbGfKwL+bKE2bHK1j1
	z+FAVOhGX9Rm0pFRX/fJM2vScP8B/XzNmR33NSgM5kD+mL41JqiBJRSRQNP01xEpU0ixWTmSs1X
	+SEcIR4qwgXpSNUC2VlMYUT5YFhZJ8szhQnQNm2KBdGd3g5DpgnCIGIFgI3u31ys3BSU/YGlDZk
	Kf2iDKelr79P0HoUDGcy3wzVBOS7gYWtKavJxLaCxLoLBG/Id9zQfKiF+d6TFjzVraDMabxpowK
	B705eDfoarATN5K67xEdNlsLZXH+2N+oPGkaM1q2f8ezIotgYBCfJSQJ9YKsxR0+9HWOJgz9dX+
	aY99DUuZcuf7mnMA7yrVf11JnLT6iNbfYGl4QxaEk5Awp5dOjDsCT+dSu4Xzm2D3n3OE8P21+yY
	BqOnv2fKlezqppfyCRFp4tqPi5NDSJpVEDKcanOc=
X-Received: by 2002:a17:907:960b:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c56a36fb71bmr229088066b.30.1797546850135;
        Thu, 17 Dec 2026 14:34:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:06 +0000
Subject: [PATCH v2 05/18] iio: ABI: add power, current, voltage and energy
 attributes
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
Message-Id: <20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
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

in_powerY_scale, in_energyY_scale, the per-channel
sampling_frequency_available attributes for current, power and voltage
channels, the label attributes, and the indexed buffer scan-element
attributes for current, power and energy channels are missing from the
ABI documentation:
* Existing drivers already create the scale and label attributes
* ad74413r creates in_currentY_sampling_frequency_available
* rtq6056 and ad4695 create in_voltageY_sampling_frequency_available
* buffered multi-channel power monitors (such as rtq6056 and
  cros_ec_pwrmon) create the indexed scan-element attributes.

in_powerY_sampling_frequency_available is created by the Samsung
S2MPG10 power meter driver added later in this series.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..5af98f25b1b9 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,8 +112,11 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
 What:		/sys/bus/iio/devices/triggerX/sampling_frequency_available
 KernelVersion:	2.6.35
@@ -503,6 +506,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1530,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1552,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1616,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2204,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.98.0.rc1.299.g237ac43ce3-goog

