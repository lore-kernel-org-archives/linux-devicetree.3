Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=L9nchAKKP0TYH9GeEUP+E4Nl18ZaYkHjhN3Kr+H94WmJSkLpPAxfnNcZnGGF2xhipZRx
	 F7Wet5V0GitzkAQeb/bebXqTz7rBKBppds+VAW339ZeKo2es3RGq0CCMQfpUR4i+wPZh+
	 hOhZQ9vWEOk7qi9QoAxM62zL4WOXSl5Q0kb5LJPmrnujIC9sz1Jnb1XqTcLbw/UUB3HOT
	 tOXgwyWBAu3cGzrw/08qHUou0SI1g3XPpthMsoZdfufubafy0ZIdyj0ZxSR+eMrHLzr10
	 CKkJXGs4KmrtP5t/G10oeQaXgoV25RIKg3xxWnOTC2/2zjQUhPZFSztcA7DHN3XlnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
	b=C82Qhq6oWWztZzMarlJhUGp2CfvkDwbH01bQU+l7x0k9zgRphlVssrxS2E2eu+jHgT7w
	 XXChfIb1AYp3XEenHDKYFmPseC6LeQih7njwa3YHi7ozgP1exrLbx6yDONpMil8k/ReGo
	 4Q5ityw1ugaaPbt+cEY8xPgJijUOWmZaf64g6aMs2qTcqHOgjGM5X/iohusKZORZs2nzP
	 5uAOhR+tqkvaldGL1n8nm0Go8o9LrOVbIQj7GjyLn3f3doAcuzLLfyiV534AdyPMHDPcN
	 qRc9FgfbCZnCC31uOQVsqgYIRtueQg++56ZT66AFdgXbVj8z90fqDODYNSBOYOb30sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DB4606A6BD
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DB4606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ca0025c1so167174566b.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=K4ZfzteZtCGhfEDaWBmfyVM/3YEOu31yMjkGla24Ly8uXbM05I8xf+u7+dHPKiyV25
         HRKJsqCw7kdwpYCoK4c+ZM3C6a58WAMV2k4ZR1wVhO1ahiQdhyu5hb5JFWfWpGkFeGvx
         TYPz7L5C6MKsg4RRdEzp0zBA033nQIcx3Zmq503HHuGqrvha3rMJqUrftMo53GtOiejl
         ArvgbpJhezi69bB/CGdPA7WDG+1t3yq0Ie07kL+jkdZNAYcMQxjcfqfqNB25WGR1LTSm
         KVkJECgL8riy5gTstir8yJOGgYZv8t6h0oIybvCoyWpMhliTLS4qPIDRGwpH5Bpu4n14
         zOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=WMCMbobt69N6buxcBW7Jzxj8u6rjFlL9AJc8xYjluyAEgnOzGrcozvVZGbfFXHZ51C
         UNyDabd2D04c6Bk+VGW9CTsxs1MTVzOVhA6X3tw0CG/d9GMoiysAEl1374q4wTjKJq+A
         4oMTA2ONmB+IFI1cFWSIWRpA7ZsyPeSMF3sHwOOM5iKyZIHQaLqCB+exmlS6RWOYYXeK
         eVySfMRGKki3QxL8CCBVyQ8vgJxn23vipKWCJSjQ3GD4VAHig6iQbEWR1ND03opDWp4R
         r3/Mv+UnswvXKg4RlzQLp6YuqCWNAG7/DFG/twrdSPykKrRAijrs//BNZ+4xp76Md3o3
         0ACw==
X-Forwarded-Encrypted: i=1; AL+hErGny9A8VMg2/HRWsrIYWbu2IZertnh12W3Sc3sPniDS/R8s3Jof4Tpwq451iX7HQ7LVhNIKpLOeAJdR@vger.kernel.org
X-Gm-Message-State: AB4q+uFOlPUIkjmpAuke/s5NNAuNZ+7giBzcBzU9I7g+0ArRhz1QcBq4
	Gd6lsnapVTMwqA0crgiMmBUrdkgH5g6HtHziknvhpnUBZcxBTdiU/8Lw7jEk3AajNto=
X-Gm-Gg: AZFdTZcM5LL/TH8uPrUx1RwspssmOMNDM0Z700lGh5VPp3jkRkrnlvv64asUePD/prU
	B0/APef1NirZqBVfHEtujnr/mBli7xw5+sU3GWX1Hk64LOydKJPQ9jRJR7YeksnS1IV3751bpYi
	vSL6XUPgihOpjoQ+YsRmZPjJBcBTGuObFtwH0kZ9OS/IjXZhQE1UX6KbIwCyASnOupbm4YoaLMA
	GXrIW20XNC8wz/YASDKI5cEVjyqtoJp0YWFprdYMGcwoWNTFTSHAg0f5fZfyg1RoyiIpXZvsjDl
	47fgjNVqRI+2DMtB34GD4zF1adLdXDU1C6Yo57t7f5mCpJpLWaSFr+mLwaDi2H3h9Udgr98anmK
	Q5sRrLs9L7NNQp7B73geEkpv4tuzQNXlGrcV2BvpBTDheOMlkwaRZXOTkRnTZmDK63H85JJ8XjF
	CeRV3CkbJD8vNe68CkuLT1ZuW59oHDZMcSShIwlM258NM3PFZ3NdWYpSY/vYX4F+02cKG9QebCE
	6gABdtBrQ2Mx6VfCM6gR9P+pWNzLUpwT5uQ7vAsFISnGVGm9T3fhsrjCneK1JR1JH2/U7KlFvd+
	szaXguxYvnYMdocOXO4DIjODsYfYNV11Hf25Z/pXqEPDxkeiDuYuFQELsSptIbL1eVqfWsAFcSH
	g6IJz2yDz1+2LEWPs4Ff3yVjsNPV+Mlb30mpdN8w=
X-Received: by 2002:a17:907:c389:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c55f39d6a90mr771888166b.49.1797349468495;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:16 +0000
Subject: [PATCH 06/11] iio: ABI: add power, current and energy attributes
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
Message-Id: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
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

in_powerY_scale, in_energyY_scale,
in_currentY_sampling_frequency_available, the label attributes, and the
indexed buffer scan-element attributes for current, power and energy
channels are missing from the ABI documentation. Existing drivers create
the scale and label attributes, ad74413r creates
in_currentY_sampling_frequency_available, and buffered multi-channel
power monitors create the indexed scan-element attributes too.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..3652afe64ebb 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,6 +112,7 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
@@ -503,6 +504,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1528,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1550,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1614,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2202,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.56.1.987.g2ec0ab4260-goog

