Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944376;
	b=aX/3INj5GmetCV9cRjmEns0cVXm5qosR4ajq6pu0coTyb0gm/fKdlZAi6FdaQrJfV3eS
	 uRVAy5Lw/YW+AXcAKF1QM4FEpdoc/HthjnCYC+zaHS1rSfO22lHzFMuBRHZkclwCKjmYD
	 oNlEnhMlC0BSq2plRepCyXmIDr4a3zH9s3TJieKe7FoD7FVdgRgJpFT5GoVG6TmjJdpgN
	 hFKMDFQSw4gZv2IOCBmyRCkQRNV107wytCayzvNYeS6NNvRYwe3H2yN3YBqpVum1iO+B8
	 3i13W8iFDh6702FweKhLtEMTsSSt1xNe9H1ZaXRK1cWoeqT+l3pfBWBvid2RIx2C7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gSRIwsynPSV6wfPOHJ+NM9mhkACwRzwoVmlB/Fs/nxM=;
	b=dv8E2KXAqditb1gPWVt70oB2Ori6FCwCuV/XtYxVNu2YBIQqmiQuINOnoX+oWHd8wZbo
	 laiD+uLwUqbKwNRI3V/CS+pgCx4Y0nalzesUImg6DwAEVheeuYXXIzJGbPZYZIapRMPt4
	 yx5q5Q8HkxWxMe2A5t4PRLkVa87ziqcsz+eQXqQ2UIBvfhYz/4oGOZG9flepxEHjKwfe4
	 2GTiJoDXIKkpe7KMTGSFYkLsFtZA6YjvPH+lphKi1qn3mD8+K1W7ZwZIPxlEnaC7Btj4z
	 99JLm6gDxgAoTeef2PumFLc3hIxUJkmfThOGs6mV21SRXeSpIXvzsMvwSY7gvnlaHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aqEl3DvE;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D6A606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D6A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aqEl3DvE
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70b875f6f13so185003eaf.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796944374; x=1797549174; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gSRIwsynPSV6wfPOHJ+NM9mhkACwRzwoVmlB/Fs/nxM=;
        b=aqEl3DvE7wW0jh8e5ZQvGubxj45A8vXZUHriROZhOgnRvkcBOaELtIoNMKOgxppYmk
         StRRnjIh8sZVZTvv26tq9q5XxMmIIHfZH03YKbS10pZnG+N4C4oP8wGPyv87ENPCGoTN
         usmd++FbGIdseHueyVrrpWOEV7FA8L4w/J9DrAuIN1UbJTxN8i759npZXSagap5r9bjy
         kGsgjWi4vySvZ2TbsT+3G4ED6mAPzIO53BhJ6tiaz7r45aa7OlbEiGDTIZYkPUMng2ha
         laIAVTQ44NlNf73jAdRYDKCTeCtxX0rsxW/nVOs6znQNcC14QroSmtKUOK8pxctsL3vy
         MWjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944374; x=1797549174;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gSRIwsynPSV6wfPOHJ+NM9mhkACwRzwoVmlB/Fs/nxM=;
        b=N/OsjYvD4rm/ixGtZEVt3mlaWzZw5HkC0lmak7jTnOirj+5KA1AUlS3tW79/ZOGtxe
         uY7Z2wxkYW+Cczk0PS+oyJbmEEOc5jrng3svMD5Gpq284Gs8b1nj+XX5X03A4PBwxPhM
         Zt8bIP55FbZM20/TetmPfp2V1gySeMHG6IJN+PJuBrt0/G2sYRPkPbTTYZ6dCfGrSDY+
         EClcE49v5l5bjlMK3ML+iWyZUmY+6VcD7Ro4qDKjMjAM3jdoNjWkQdwdlFJUb6HuwZeZ
         J8ki8KnoFu0C2Qgj4UzIiP48Gay8F2slA/i8vn/BGx14BK3I5k3QzNkWhwx0E+VP6G+O
         maVA==
X-Forwarded-Encrypted: i=1; AL+hErGUGySXJQMsKio+/q6PwfSKPm+Hn6wYTzK7HpL0KI+4H73NzlUHESBrSbz4Bsuj9GyjhJDqcq+eKtu2@vger.kernel.org
X-Gm-Message-State: APuU4Z8MOKnPt1OXOJ8O5i21JzAMbj3XOxN1RUp4Usm62VCJZxKzW7dQ
	a7J3PDYufW+BhSTfFrs930XmKRM20fRqAnmD9fn2Kr0DKdhd9oqRAtq4Y3bArPV5HKc=
X-Gm-Gg: AZFdTZdh62YtdMrNaVBJw+g40tl2rcfVNexX931JQaLErb4UfytplFn99ftcfMlHfPa
	wTKW61uSIXXLs/E+a+g8PfAt2JIvX38d34oZEkTxdWeyLcfsMw3MgU/citA8AkRTqx/zdJ+fDKq
	/8qn7K1+nUBy/GJO+9Fo6w6o72t61sY9u1avFiRyNjVBrmcB1xLZk6xk5SiC1DzdHuJ7CSZCcXG
	xhx3WSbr/m6xeksKYTk+7xaB4VGNhqJze0PLX17N3tYJzbVjbmq0CNrW6vOR6FC/hYNksye27qd
	2gYAemIp9dchuCR7rKzadJvx72vUP4w9/s9cH04jgVh8w48nUJ0Vq2lttd1SikHd+XyPovfNtw9
	mUG7mM3w5ovj3UFy04oCc36yrrQCRcpVoGEp53UfA2PfmBQm7ze1QtFq05IXE+2mUb3rzyTJdTW
	R8P7Y3XHAL7rlrUJbPabx8vLq1NS4Gh6neKH+GDOJX9cEfTLtFopWFvk6z2FuIjwJuVDcuBC6bZ
	fcVXaKJVO6ljPoYJtkxWYF9kdz6iNZY+HVn2bK4G5xszlQTR79f9Oq6rhbkUPmmLN9U1DuO0HFl
	QvijIXFduD4ww5uEL1YFryo6LEV4iKCKxA==
X-Received: by 2002:a05:6820:2912:b0:71b:c1a8:d01a with SMTP id 006d021491bc7-71c4cf0412emr494436eaf.31.1796944374502;
        Thu, 10 Dec 2026 15:12:54 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm428455fac.13.2026.12.10.15.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:12:53 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Subject: [PATCH 0/2] iio: adc: ti-ads1018: add option to disable DOUT
 pull-up
Date: Thu, 10 Dec 2026 17:12:32 -0600
Message-Id: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw7CIBBFf6Vh7SRAA7b9FdMFhUExfWCBRmP67
 6I10UWXJ7n3npknCTg7DKQpnmTGxQU3jRnYoSD6osYzgjOZCadcMs4oRAfKBEZZBWZKEXzqe0g
 ehDpiVymrpaUkt/2M1t0/y6d245C6K+r4nvsmZrylrIxb7Gdsij3fYgyE5H3/AEGFtFZYVXPeL
 Iz8n7tfjjh4GNIdsJRaV6bujtx8q50KCHoaBhebojQiPyF5rZEp0q7rC7ATQ5EkAQAA
X-Change-ID: 20261210-ti-ads1018-dout-pull-up-5a7eb8afc6f0
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1662; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=wrmTXesiDb/X4bYoTFY+inecdC7CBJVjXZU5QUeJcuE=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGzHjl/D3Xg3O7C5N73OMyZYopG7Krjri+xqwz
 VncAcxvXzqJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsx4wAKCRDCzCAB/wGP
 wCHSB/44KkGaVBv6rqNh7v7VCQtKnok+RYLPkyZEq160tK3DBE6EAP2AR/RyzKexOqMduVeGaYb
 xJL/Yi0tgaGhRXL3BvNVqc4l0uGQMkGZq5RfR1m/vsX/CDfCGBisB1O+wD/ihF+/Ou0U+HGROTq
 utmDWiKI5lUqHpFWlZ5BNrC1Gww8WE4rtswqA8ctwf+DrAMowszgY21ceTW7n0WETF7ep0Hz//e
 nQG6erClIp0bX5X3hsDWtMuvywmWwCrSewy8N5iMowkm/NkP2p/ao0Fjq/QAqGgAA7ehfJoCAuQ
 y+TiX0pSl2ObbFhCLdzl3B9GOXwCAKdFcbvHFWKU7+UAJvAX
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

The ADS1018/ADS1118 have a weak internal pull-up on DOUT/DRDY that is
active while CS is high. It is always enabled by the driver today. Some
boards may need the pin to be high-impedance instead, e.g. when another
device on the shared MISO line drives it low, or when the board already
has its own pull resistor on MISO.

Add a ti,dout-pull-up-disable devicetree property and support it in
the driver.

Since this is the only configurable pin on the chip, and pull-up enable
is its only setting, this uses a simple boolean property rather than
making the driver a pin controller. There is precedent for this in other
bindings, e.g. adi,tmr-pull-down-disable and cirrus,tip-disable-pullup.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
David Lechner (TI) (2):
      dt-bindings: iio: adc: ti,ads1018: add ti,dout-pull-up-disable
      iio: adc: ti-ads1018: support disabling the DOUT pull-up

 .../devicetree/bindings/iio/adc/ti,ads1018.yaml    |  6 +++++
 drivers/iio/adc/ti-ads1018.c                       | 27 +++++++++++++++++-----
 2 files changed, 27 insertions(+), 6 deletions(-)
---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-dout-pull-up-5a7eb8afc6f0
prerequisite-change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922:v1
prerequisite-patch-id: 68645f0d8f63c50ec5e774737443895585fdaf4f
prerequisite-change-id: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d:v1
prerequisite-patch-id: 116756deab45f8b74385b44af484d97532fd98d3

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

