Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376937;
	b=DD+1n426z2FQDv6k4v7y87qrY8UbryZ6Tk/Zj0Gg9Nzcut/om1TLiSShdtlVQT3unM1k
	 vZdO3Go7SIDXCPHdRf+FXojDpJH4jvAE4x5bfHQIxCwlhCIwnrrSPSaNbTdCP567YvREm
	 ZTDYjegMmY+xKr4qkeBXbXk20WA5k67t5vhmHVOR863aioCrzo2tznhnmxI09wodWMmOk
	 rjp22AVQwjz4udZbj5AKJGeNYDr/Sm/4Cc/QOthXBt/h3zfhjQ/2hJqtz/53pd3G3u8a7
	 Ca+UABtdkem/xxFa/6OdjKyqYUlQLG0ZQtUAFxdqHfkv3iFYa18mi6d833gzJZqPNGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
	b=fQ0cwOorWQ//yVAgDqNVNtTsNrDXseyQkFd6bJYwCV9k9RBDogTNw4IA7IVQLa8UOQc7
	 5ZLAN3FgkPf8PDoH1BNNPb0rDHGl9DGo8rY3DsGGlEElMxSYKn7BPXhVeQ2ljMpT7YN+N
	 qneUOSQs7YyYc0gUmVdW5nJMLHtGbrSqplYFf4tX3PqnWqP0NOlp2tC18rtgzNdJ3Osf1
	 fURcXs6i1khwu4n3cMut23BdwhAKvL1jxYVouxYkCvp63nGJ21LiVuAJDQDsGNqAYbPCC
	 eUsSt6MXPxXhShwBcs0VeVScBo6ubFWjDeO1VeUjpYUFcmONs+IfPXVxPQmKBBvP1gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCz2cmPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08EB606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCz2cmPm
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55ade1de0b4so5603241cf.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 01:35:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376935; cv=none;
        d=google.com; s=arc-20260327;
        b=mVP/cbH5jP1i4ydyj9fjfk/AIrztgevXz1QXuHo292AyVnWqJuQ82sr0jtJu6jHLY8
         pBCbbC6/648ZjIYzG6AwSHlfc7syJ8eShGf5hxOqfcUaVBUAczCCkFfNnNT0l9qYRyrv
         G1nK5oirM9SSGjgW/b9KENwdYrPS77Iu/3v/qltlFQ93e0B25EqePK0EJS5LeRGnqsep
         /9QS5TWsHDfiYmLlwOKbbfk4WnDZcFu9FCypB3WauVYZQ0dzyCH0QtaMpp/cwImSRhTj
         oTGiG6Ej0enbjICKVTkrAG7894sSkUcYc+M5GIsPIYik1ZuSiuurn4y5rJgyc+PC2bXG
         zfpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
        fh=JYtOCTBjH5NXqXkZZDrLgEaGcTlzIWES9BM576zC3Gs=;
        b=nX4fEiGdXRgvYQpQer8nuBrC2MO/27CAZ8QIa21ecUBAC5qtZQ5sV2JYJXsDOlpJkR
         /wsmoJnRR9fXt/O+RV/C3jNl6vlf8ypPiZ9ta59W66eHgSiqPyAN8PevlZ5F6uZjE9cI
         gxn0gyHm8ow1pSvQy5W+nzH7BO8P7ecBkJ7QSF3Q82Guu6EDkEgNZbXuDhWpNNgV4fat
         OuSSrlTiWG20IanOMH/06Jw2qMxy9hgF7TYkPjVuhJ0tQlk9JMxQnL+zpGfm89RjGfRq
         Mp4xyuE1cK6WPk+5L57Qm770zDN3WtSRiHEK58d3WaX1Jipspzs8aS+oAVu64wECur/0
         xAuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376935; x=1796981735; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
        b=FCz2cmPmW4RVBA0prl/zf7yNTEeivkz+en4AiwoxLqg0z7lFUJYCxDLZBMox7c8/0w
         TNq1QGJNNUh1CV1hVHppcVFvsGFVxh8CCvF9c907Qj8Tc4frVlJtCCYUs8b1lViliM69
         v8OIftraX6C6ZqnAPgApsQu5+4gne2qfADDITaQGsFaMvKkK9qSmdHdN1Ps5ESQ2zyuv
         ltZ0Qw7kM4GsEpuL85akBnHbmeLkBM+ZZ2Hj/X+a7+xQ2htWwfIOZIsGufgDNOsF0h6O
         0Txmn2v+8dMF6bPSWY07DOjYojRKyz1OkhGU9zVWZ41/sgU/qzAVCe10FSzrMBO8E95d
         C6Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376935; x=1796981735;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+Ezpr/euyEGJ6XkqOOkxfQhAjF8vYDN7KMw2tgUCqs=;
        b=lrQM8LyermOEvzjvgv/9dDOxXV/rOGgSO/7rfJYay36mudn/7iDnl7xc3WXArPXFJR
         shhuL2hysw8ij7haX/Da+sL3Akrwn5+pKus6XKeJEGqV5q6Cdo09ghPoGzp1ZFNmr8fS
         DE3230RxOhvIEluNWuxgbtpyuwHETG+CvpXJoC3Jy/p+6PYoJnvhG0TpsWhTCIPw4cmt
         92lWaOh2V/Bsb9XDnbJlfReOb9fyXdWeHRsrN9i+AV0hjZCRgfKqAKL1P7Qd6bwGMmXe
         q4mlYcqXN5mIXDbNpIY7yy42hABai4ZomBO4citIuHe7eNyoz9mrQWJgv9uGDk4zTCBu
         c9mQ==
X-Forwarded-Encrypted: i=1; AL+hErGipCQhrG6y+osPPMURfXqEGdwZNoVwRlohvdD/70Nz9pjYM3nBbrWuQrpYO0Jv9r6CknO8ZM3awkFg@vger.kernel.org
X-Gm-Message-State: APuU4Z8T8ZRb7cGDJrvm9d5n1xz6mmXaKguwq7EKZciAOTSinIm4tTdw
	Nr+f2ePneTBFPdCnkjTWnD6qVnu9QdpniIBjIH1/Z2fLi2LDkpWCI6ePpL288Q74KZFw3RR5z4R
	ftVcSUMQStroUSLwAswzY21ZdYYOVUkA=
X-Gm-Gg: AZFdTZdDUJ9AGSiB9DaCmsMjvU8AUqAjt+YtGhqXx7ntpjs7nfhfYvIoyO1k0xHHpm+
	TMwdC+Dumq9F6J4BLbOVwHZSQ8Rt/mYnj0bJaogX+DDxyE9d1z04b19MC3Gk/WdQhyfe2sKEP9l
	vqac8gEOHJStnkPftf4oe9wJTSaEsSWaONhMOvWsqQxvxrcgZ7I3rAesMGXfMhOSzAa77BQxLiV
	56wTxujaoA1nexHXr77BJBN4Tjpx+udJj50RWT104tUTceDOw+2ZIJZtUKToVdEzu6NH6rOG/Fe
	zn5j7DGt5HYrecKb2+v5tjY5tWnEoHLk+52rk+nHSVdlUUDl5v7gGsvdDPByk9Y4A9o4hboA1N/
	5xDiHOyGw8KsbPIaGll5vYqdNHWZZxAj3Am6jN3sMNaRjvDgs/dYFFPr08MvWIr21uAgjo5G6hR
	a4lJfGlkPVUyRx7w==
X-Received: by 2002:a05:622a:4c7:b0:55e:2d5e:b116 with SMTP id
 d75a77b69052e-55e385983d3mr19633381cf.9.1796376935548; Fri, 04 Dec 2026
 01:35:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com> <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
In-Reply-To: <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 4 Dec 2026 16:35:24 +0700
X-Gm-Features: Aa3M54pClD7cC3bcU43af_5mRxy9zQ6RXon3AuGm_0UlOqtBeT1qjuVzySYL_1c
Message-ID: <CADA=zOOoaJrmT6wNeVKevQpsd_gGj50bQP9urSXLrPtwpHksmg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image sensor
To: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, chernyav.a@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Tuan Kiet and Andrii,

I tested the full v4 series (both patch 1/2 dt-bindings and patch 2/2
driver) on a Xiaomi Mi A1 (tissot, qcom-msm8953) running v7.4.0-rc1 with
the CAMSS pipeline.

The sensor probes cleanly via CCI/I2C and successfully captures full-resolution
frames (2584x1944) through libcamera:

$ cat /proc/device-tree/model; echo ""; uname -a
Xiaomi Mi A1
Linux maple-box 7.4.0-rc1-msm8953+ #4 SMP PREEMPT Sat Nov 28 22:42:18
WIB 2026 aarch64 GNU/Linux

$ cam -l
[0:06:17.184274101] [1688]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
[0:06:17.259942818] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
's5k5e8'
[0:06:17.260069990] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:17.265982488] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
'ov12a10'
[0:06:17.266042064] [1692]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:17.278319400] [1692]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 's5k5e8.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:17.278449904] [1692]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for s5k5e8
[0:06:17.281595974] [1692]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 'ov12a10.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:17.281699399] [1692]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for ov12a10
Available cameras:
1: Internal front camera (/base/soc@0/cci@1b0c000/i2c-bus@1/camera@2d)
2: Internal back camera (/base/soc@0/cci@1b0c000/i2c-bus@0/camera@10)

$ cam -c 1 --capture=5
[0:06:35.395518653] [1693]  INFO Camera camera_manager.cpp:327 libcamera v0.4.0
[0:06:35.474926338] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
's5k5e8'
[0:06:35.475027580] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:35.481332511] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:458 No static properties available for
'ov12a10'
[0:06:35.481424170] [1696]  WARN CameraSensorProperties
camera_sensor_properties.cpp:460 Please consider updating the camera
sensor properties database
[0:06:35.494173709] [1696]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 's5k5e8.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:35.494338019] [1696]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for s5k5e8
[0:06:35.497772754] [1696]  WARN IPAProxy ipa_proxy.cpp:160
Configuration file 'ov12a10.yaml' not found for IPA module 'simple',
falling back to 'uncalibrated.yaml'
[0:06:35.497915556] [1696]  WARN IPASoft soft_simple.cpp:96 IPASoft:
Failed to create camera sensor helper for ov12a10
Using camera /base/soc@0/cci@1b0c000/i2c-bus@1/camera@2d as cam0
[0:06:35.499929099] [1693]  INFO Camera camera.cpp:1202 configuring
streams: (0) 2584x1944-ABGR8888
[0:06:35.500690030] [1696]  WARN CameraSensor
camera_sensor_legacy.cpp:501 's5k5e8 3-002d': No sensor delays found
in static properties. Assuming unverified defaults.
[0:06:35.501002089] [1696]  INFO IPASoft soft_simple.cpp:251 IPASoft:
Exposure 4-1964, gain 0-512 (1)
cam0: Capture 5 frames
395.707603 (0.00 fps) cam0-stream0 seq: 000000 bytesused: 20093184
395.741053 (29.90 fps) cam0-stream0 seq: 000001 bytesused: 20093184
395.774507 (29.89 fps) cam0-stream0 seq: 000002 bytesused: 20093184
396.008681 (4.27 fps) cam0-stream0 seq: 000003 bytesused: 20093184
396.276308 (3.74 fps) cam0-stream0 seq: 000004 bytesused: 20093184

Note: Since libcamera does not yet include a dedicated tuning file for
s5k5e8 (falling back to uncalibrated.yaml), the sample image shows raw
uncalibrated colors/exposure, while frame capture and streaming over
MIPI CSI-2 work reliably.

Sample captured image (Xiaomi Mi A1 front camera, S5K5E8):
https://github.com/hikmahgumelar/xiaomi-tissot-mainline-notes/blob/main/7.4.0-rc1/s5k5e8-front-test.jpg

Tested-by: Hikmah Gumelar <hikmahgumelar@gmail.com>

Best regards,
Hikmah Gumelar

Pada Sel, 1 Des 2026 pukul 18.02 Tuan Kiet Huynh
<huynhtuankiet33@gmail.com> menulis:
>
> From: Andrii Cherniavskyi <chernyav.a@gmail.com>
>
> Add Device Tree bindings for the Samsung S5K5E8 5MP RAW10 CMOS image
> sensor, including required regulators, optional reset/powerdown GPIOs,
> and 2-lane MIPI CSI-2 endpoint properties.
>
> Signed-off-by: Andrii Cherniavskyi <chernyav.a@gmail.com>
> Co-developed-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> Signed-off-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> ---
>  .../bindings/media/i2c/samsung,s5k5e8.yaml    | 109 ++++++++++++++++++
>  MAINTAINERS                                   |   8 ++
>  2 files changed, 117 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
>
> diff --git a/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> new file mode 100644
> index 000000000..3aa50bd58
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> @@ -0,0 +1,109 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/i2c/samsung,s5k5e8.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Samsung S5K5E8 Image Sensor
> +
> +description:
> +  Samsung S5K5E8 is a 5MP CMOS image sensor controlled over an I2C-compatible
> +  serial interface, outputting RAW10 image data over a 2-lane MIPI D-PHY
> +  interface.
> +
> +maintainers:
> +  - Andrii Cherniavskyi <chernyav.a@gmail.com>
> +  - Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> +
> +allOf:
> +  - $ref: /schemas/media/video-interface-devices.yaml#
> +
> +properties:
> +  compatible:
> +    const: samsung,s5k5e8
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    description: MCLK supply clock.
> +    maxItems: 1
> +
> +  reset-gpios:
> +    description: Active low GPIO connected to RESET pad of the sensor.
> +    maxItems: 1
> +
> +  powerdown-gpios:
> +    description:
> +      Active low GPIO connected to the XSHUTDN (powerdown) pad of the sensor.
> +    maxItems: 1
> +
> +  vdda-supply:
> +    description: Analogue voltage supply, 2.8 volts.
> +
> +  vddd-supply:
> +    description: Digital core voltage supply, 1.2 volts.
> +
> +  vddio-supply:
> +    description: Digital I/O voltage supply, 1.8 or 2.8 volts.
> +
> +  port:
> +    $ref: /schemas/graph.yaml#/$defs/port-base
> +    additionalProperties: false
> +
> +    properties:
> +      endpoint:
> +        $ref: /schemas/media/video-interfaces.yaml#
> +        unevaluatedProperties: false
> +
> +        properties:
> +          data-lanes:
> +            items:
> +              - const: 1
> +              - const: 2
> +
> +        required:
> +          - data-lanes
> +          - link-frequencies
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - vdda-supply
> +  - vddd-supply
> +  - vddio-supply
> +  - port
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +      #include <dt-bindings/gpio/gpio.h>
> +
> +      i2c {
> +          #address-cells = <1>;
> +          #size-cells = <0>;
> +
> +          camera@2d {
> +              compatible = "samsung,s5k5e8";
> +              reg = <0x2d>;
> +              clocks = <&camera_mclk 0>;
> +              assigned-clocks = <&camera_mclk 0>;
> +              assigned-clock-rates = <24000000>;
> +              reset-gpios = <&gpio1 10 GPIO_ACTIVE_LOW>;
> +              powerdown-gpios = <&gpio1 11 GPIO_ACTIVE_LOW>;
> +              vdda-supply = <&vreg_2p8>;
> +              vddd-supply = <&vreg_1p2>;
> +              vddio-supply = <&vreg_1p8>;
> +
> +              port {
> +                  endpoint {
> +                      data-lanes = <1 2>;
> +                      link-frequencies = /bits/ 64 <420000000>;
> +                      remote-endpoint = <&mipi_csi2_ep>;
> +                  };
> +              };
> +          };
> +      };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f72ce07a4..10b7bf57a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25013,6 +25013,14 @@ M:     Andrzej Hajda <andrzej.hajda@intel.com>
>  S:     Supported
>  F:     drivers/media/i2c/s5k5baf.c
>
> +SAMSUNG S5K5E8 CAMERA DRIVER
> +M:     Andrii Cherniavskyi <chernyav.a@gmail.com>
> +M:     Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
> +L:     linux-media@vger.kernel.org
> +S:     Maintained
> +T:     git git://linuxtv.org/media_tree.git
> +F:     Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
> +
>  SAMSUNG S5KJN1 CAMERA DRIVER
>  M:     Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>  S:     Maintained
>
> base-commit: ccf78740d63813c452c035b57d17a650492562fa
> --
> 2.43.0
>


-- 
Best regards,
Hikmah Gumelar
