Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485073;
	b=LXH9eBQm2H51NXNLvFlQvbLBHGryslHTNsQXiF3BaSbOf6cmDl+vhsEmaaAeIRkBr4Bb
	 6EuLGv8jBRPFBncQ7/uP/QIGHgmnZaqGmYm+vYh9qplsseZMtmr05ZCl0mP9dZR2aQnef
	 4dDzDr++AFXgygGTdmBOykeMwiF9ZicB8Gwnqg/TqzVTVea/wJ5GO3cCl083VBJMcepXF
	 LmF8kNCfprv6nq190WwKWc0+dMgYgu8EQDVbp9lJQXENZYrq85XTytScEF8Mh5w97dBLN
	 uVXxw6RsXq3hUW9Y2APW+2iyNT9GswC8dzUP8dqZLZrI4N6WtVgk7jSAWHZoWPkTLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Lcy+3wI43qnLbVPt78eTNiWERnGQiOZyeQi15NELbg0=;
	b=JDFxVz9qCNn0PLDLuGs9jbpgLcYI0TVvJ/YZL2BMjHa/X76B8p+hjf3HNjIvCoTFun8a
	 2Pnrnzbq12foKFRCX9IR+sHtOATOUAhXfAYBUNlJDT8XwCpn0TIOoquKI7Jadm7Y0Bvkp
	 WG5NVNFp+YaTN2mqF7LYSlskJwCVcqgp0dYeYkuOzM6S676DiHCGBh6+VX/IXK2wr8TII
	 UTq2tX/nNPdu3Yz0tOgGM9IJjF8erjp3di+gzq8DC67S9q3imQurhoc2IL2DSWy1kivCl
	 Mb28ejLRf0yYXvKHODVhX9OwwzF7iWvEnZL05yxhkkNF9zvbjTxpVhz/hxg+CVydqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8wiLBTj;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53AD606A335
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53AD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8wiLBTj
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so8080216c88.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485072; x=1799089872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lcy+3wI43qnLbVPt78eTNiWERnGQiOZyeQi15NELbg0=;
        b=L8wiLBTjDh9635dQjvYwZBMKyZvJx4Gfaew2fm2yXGJOydvB2UWMmzvr9EfC7p/E/E
         XoNY2HsuscDjL3bpkLcC705WwOir+3BZeo1WohYFL5pcWIuTIgZ1/lpu7C0RaS6LeGa5
         vt0m6hLkO3peewgFk4E0z92BZKA2eDdtZhtQpQU/MmEtMEdRAk20abwPavUuAadEorXH
         SCzRnayV80wgyrKmc8HoxweVNlA9KLQWa/b8avyQ13Frbstx4mJnBeI1eA+uNHjVcuO/
         wQHmLrY3vw6JX/uBhTn9H1vkHPf946bpPO9xEm0uN+ZGRo5YfTVNlqHXcNnGnCwwSaIh
         +c+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485072; x=1799089872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lcy+3wI43qnLbVPt78eTNiWERnGQiOZyeQi15NELbg0=;
        b=HiKZAlK/DFRD2y6RutmRRVlbnuuRfl8vlqBtxJ40ez5t/0xgvbbu0TbMhJI8FRnh90
         yFP+o83nQ1H4Q8uUHzLcn4h3NvtouPlwJJ7xsT0cp9N1S1Efz/Es7jeSpIYbyAx5Xh0K
         BWMcXQCbF6vJbMAitWNk5gNH+QH56IR0Ghd0WSro6zL6ub4d7xf3Riujzd7CyAasO1oE
         m8Rf1z9l715fCdLCGoJuNuZ3kXPcHCOEF3+IY8rj5Zp8UGmZzm7bZsLdf/GwiPGTz8cU
         w6Rdq2I5I4mqUPhLV12jP14LpxCiSzW07IL5F6TeOhWodJx+g2GQfQGBP/il/mJsmlL2
         1uBA==
X-Gm-Message-State: AB4q+uGKfDpAdlpW8MmRHlKqNAwjw70XCRGU83Q5lGHfl3AjJ610bddj
	KsAxd9NH7U22auAHsr7Ge+Ur/IGZxAoqpVoC+dqNts/IpjYMRWR+PJ4W
X-Gm-Gg: AZFdTZdtY1xe3UFBcvaNBYCRTG53H8dsKlQ9E8KFjqWfbwJe7qiYLpbIHqZ4trATE5c
	B6hhtWhMCPvVEtW1m1SNbii2pf+6PXaslq+nyDljN8iGNdy5Pz1Q8VSUKYw6/ws1vIera0gi80r
	vTfiE+fKnYvdeMzUVGn3B0EpihLUdjeU2iHTzCC8BGxOe0phHA9acabrEv6hGfmofcMTpkMR2wR
	tAM1ILuYD4wgFBtS+I61Do/92NIFYqu5bl4USk5JTnG6nvHmxMOmfOs/5KwGx6LNqx0ncqyAVFZ
	1tyqU3P+q9PDZ2Z0cyO3uw0DE5KZA+9zAMzO8ajREavX/a04qpGZukPaF8XEND/ZFhPmPcFP2p5
	q6u8h35O9Mw4p97JuMGDpuYxLLtuxEhiyRwixvB1ru71mgv6roe5run2zilZTNuxMXAM9fuIN/a
	b+tQdMvRjTbZU4txF+tqTX+KHso0hU0cvwd09v6j+nAzMq3E61+U5CPeqyVZ2eUK5h3bopqeSDG
	nqnu3eQ5tka9IwxRlz1sEpoYKqPUeXKt+5B/ibdDgVXSZdUxVIMHihQV0WNxj+ZbCLViTARqlen
	gRsV+n23sjVfLRPrquTOsKZVAPM7r6MXm5wJn7OVDIeiysfG3/H2BSerdrIX0AL1PjIlW9J2zwl
	rlaW6meeiWnARPqHq/KQYuM5apHOPiObF6ChWIEvqTBo5iyEVI8qcPKae4eu2X1YTkESdLAJ4Xy
	MRJSo7dVxp5zxi2TFvZ7WGpbSh1YnH5UaT57JkCCi3DFj34uE=
X-Received: by 2002:a05:7300:6d23:b0:38d:290a:a201 with SMTP id 5a478bee46e88-38d290ab644mr19301405eec.5.1798485071876;
        Mon, 28 Dec 2026 11:11:11 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:9372:5047:63db:fde8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109020719eec.24.2026.12.28.11.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:11:11 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com
Subject: [PATCH 0/3] media: i2c: Add SmartSens SC2336 image sensor driver
Date: Tue, 29 Dec 2026 00:39:58 +0530
Message-Id: <20261228191001.19030-1-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds support for the SmartSens SC2336, a 2 megapixel CMOS
image sensor with a 10-bit RAW Bayer output over a 2-lane MIPI CSI-2
interface.

Patch 1 adds the SmartSens vendor prefix, patch 2 the devicetree
binding and patch 3 the driver.

The driver is based on the Rockchip BSP sc2336 driver. It supports
1920x1080 at 30 fps with 2 lanes at 405 Mbps per lane, and exposes
exposure, analogue and digital gain, vertical blanking, flip and test
pattern controls.

Testing:

The driver was tested on an i.MX8MM custom board with an SC2336
module, using the imx-mipi-csis and imx7-media-csi capture drivers.
The test ran on a 6.18.2 kernel, with the driver adapted only for
the older set_fmt signature and the devm_kzalloc() allocation call.
Frames were captured with v4l2-ctl in BG10 format.

v4l2-compliance -u /dev/v4l-subdev2
v4l2-compliance 1.28.1-5233, 64 bits, 64-bit time_t
v4l2-compliance SHA: fc15e229d9d3 2024-07-23 19:22:15

Compliance test for device /dev/v4l-subdev2:

Driver Info:
	Driver version   : 6.18.2
	Capabilities     : 0x00000000
	Client Capabilities: 0x0000000000000003
streams interval-uses-which 
Required ioctls:
	test VIDIOC_SUDBEV_QUERYCAP: OK
	test invalid ioctls: OK

Allow for multiple opens:
	test second /dev/v4l-subdev2 open: OK
	test VIDIOC_SUBDEV_QUERYCAP: OK
	test for unlimited opens: OK

Debug ioctls:
	test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
	test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
	test VIDIOC_ENUMAUDIO: OK (Not Supported)
	test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDIO: OK (Not Supported)
	Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
	test VIDIOC_G/S_MODULATOR: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_ENUMAUDOUT: OK (Not Supported)
	test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDOUT: OK (Not Supported)
	Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
	test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
	test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
	test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
	test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
	test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
	test VIDIOC_QUERYCTRL: OK
	test VIDIOC_G/S_CTRL: OK
	test VIDIOC_G/S/TRY_EXT_CTRLS: OK
	test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
	test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
	Standard Controls: 13 Private Controls: 0

Format ioctls:
	test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK (Not Supported)
	test VIDIOC_G/S_PARM: OK (Not Supported)
	test VIDIOC_G_FBUF: OK (Not Supported)
	test VIDIOC_G_FMT: OK (Not Supported)
	test VIDIOC_TRY_FMT: OK (Not Supported)
	test VIDIOC_S_FMT: OK (Not Supported)
	test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
	test Cropping: OK (Not Supported)
	test Composing: OK (Not Supported)
	test Scaling: OK (Not Supported)

Codec ioctls:
	test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
	test VIDIOC_G_ENC_INDEX: OK (Not Supported)
	test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
	test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK (Not Supported)
	test CREATE_BUFS maximum buffers: OK
	test VIDIOC_REMOVE_BUFS: OK
	test VIDIOC_EXPBUF: OK (Not Supported)
	test Requests: OK (Not Supported)

Total for device /dev/v4l-subdev2: 45, Succeeded: 45, Failed: 0, Warnings: 0

Suraj Sonawane (3):
  dt-bindings: vendor-prefixes: Add SmartSens Technology
  dt-bindings: media: i2c: Add SmartSens SC2336 image sensor
  media: i2c: Add SmartSens SC2336 image sensor driver

 .../bindings/media/i2c/smartsens,sc2336.yaml  | 108 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/sc2336.c                    | 901 ++++++++++++++++++
 6 files changed, 1030 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
 create mode 100644 drivers/media/i2c/sc2336.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

