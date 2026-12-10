Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944377;
	b=3drWW27WjCnY7zwkQwSstmMbc6nlIvJwvwqJHvvp7w5XnQG6avb5dRWQF/ytRgV9Hb5U
	 +8U1cWyPhRNt5cNPbreLq/Q2NUYdtm7IXRNwIAeBxEQ6DJq5W5eR2Rl4rWAAaVDmCS1fC
	 Qif89O2sbwdLludtp3IW9EHz27ScHPm4MyTxwnTuCn8c4MXJboy0IC3LSZexdyki69UiM
	 sN0i+6VvUEjn133e1TXiJaTHTI1ERTxT50zAd3nacXC0ozG0aq3ox1PCBFUFI3GYPGt6a
	 O9bX1LhiPyQ4ruyDZRf44fUQig971fNrjmYk5QYzTnv8FvN7MwA5Pj97A0BJF1MuNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=H6syNE/r0ksXZTyCTCyiZ5sAKF6d3mYLWLGTghEpaAY=;
	b=kIJWKK3juvHstrzPhJ5cBlBZaEcKHFB6OScSxvBUtGUrlr1Zm97cnjGJS+4s4ulgCemn
	 ZquvYpYx7G6eljCI3QRiXoR/1emqWw8gMEGN2XMifqAVvNosOIg6UJdt/EWRx4nWFVxkP
	 ejuVseUgHMl2sp3LJyyYLhUHnmRIZLV5Y3AJem76ONEeRhBPnTSA1Iluz4k6oPFg8UTd0
	 8+IZvMcC2JMUEY41TfCFs4qve5uLujt/dX3wbdV1bpKfE8e3RRbtKtRrhGHU/Gpke5NSF
	 wxDTEVfX2AtRcz4XW6Oyd3jwk7sonyGJO+vLGUEhH45KGShNYVWs4yLuQA23xJ3uiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="FPUhrV0/";
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85421606A327
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 23:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85421606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FPUhrV0/
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4a85c656c58so72247fac.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796944376; x=1797549176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6syNE/r0ksXZTyCTCyiZ5sAKF6d3mYLWLGTghEpaAY=;
        b=FPUhrV0/4O5srAMV3LN5NC+yqsAA3KT9FdNPOPaSmiR8T8+S+RlwFtFR4MITbzzIKN
         CyDa+u9K4yT5psu9BVzhffaAivxVG2JAShhT4NccnkH8xwBLHMMIJleN1BNtAscGjSWz
         InweWiUlICOoqmaGzrtFdL2dX3uBbUd8mwLy6IwsuQUvLQJihP9B+k12Gq3X27yVRmrv
         DYTYT8OsRc/l97zbC7bi7lYm/w3PzaG6PMoi81rWnxBm1RqnyC//qWBOds5Lf+v1JwBF
         t6pxoMFyhAz2B8FhHGo5MyPZ8gMFhQGea8xlh77WnGoQI+WAtFd2hs447mLKXxiH6omA
         pS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944376; x=1797549176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6syNE/r0ksXZTyCTCyiZ5sAKF6d3mYLWLGTghEpaAY=;
        b=fM89G+S2GSpeW5DhBOBd8foVHem9xns+2tyKWN03ihjY5I+mJphamSlf9abSbWcjTA
         evVqJ3kkivFlDAntkNXzwO119CsCDRiL+PRyfQ66v8JO3lLKR3ALBUe0il4NQqPdm2yd
         R3G+6EmJyZcSTN+DxhUBtRMYjWqotu1UN7eYetqX0qEmcbUj+Vp6EYh15c4HPF8czkOj
         AjrbmnCOCA6t2BuwspZOHkp4itsxNZT7m9PBG0sFMKOmzK+ySSIF7bwRO9xL3wA6O3Es
         GfV7nPGirDFVtZ1MSm1KJfAdNAOHnj4lYVl5phsOpKlvV+Xga8WCDyvlVDrL5iWnwnzg
         0J6g==
X-Forwarded-Encrypted: i=1; AL+hErHcStUGgXIk0ECekQMkwsyT1IA9y1DN6FkR4u/0tWiJ6xnLiHt+UEY9AIR+wP4pd91HuubTqKvq+lv1@vger.kernel.org
X-Gm-Message-State: APuU4Z+opP9jI/UtxXzO7Ez/+b0AzFpUcLMmu/3nLrzjk1UQsFqQ8WEZ
	RhNCrWi7xFm4lsabAaABW+I1sXlfO6nMCwBTFxbNn951k74uCxtobzgKczRScUaUGOryxnKwm4o
	stFKD
X-Gm-Gg: AZFdTZcVoVMdhEhaIj/lLQ8daZDjAdE7qWqH9ohwNFTOrknV/0VPjQ53Z8HU7fIE9qm
	uQY3n9WPcPU+rzn37bFhkMcpAMOoMdRnLKK5a32SWLs6JxNUd9RFH/5ETtN51GPMDyTAGH9Mm59
	pfpRP8sIO6YYL/4ODQMD6XwuZPiAIW1A68wtU4/aQaBJbgweNDLWwfPVAmKB42zn7/RWLacVvmw
	M/bIQP2yBGp43m2JCBx4Tzxcz4W0l/XwnFcd4nfucGz3zKXnEx460hJW0x0xijjTEE1utpVVRB+
	KHImodAWeAiBnjWFmmTzzP0o0JxgM8I6hg+P0PLgVv8ZpX4Fj4N+3jLO5f1cOs+KNTDBAxdGEJn
	/EYGtSeVuMjh7WL3RhzsUJcMLui8PjpcnwOMsCKqGV2rAWV1SGZ1YS+EyMrw4IB/+42Lc1hiOVA
	ZXDNpi0oNaVbqP3zC+elA3MJmJKWBDnouzyq1s/4R9owfTZUMQEK9AfuaBvEH1CUo1npinP3/wO
	JLEyyCGxQwf9mVy1ooXhhIth4+sxnNmwXGhWorACcy+vHfxDUcHlfsOoMIN52OkSXe1Bf5RcWpY
	sF1qyDpWWzC/JEBauV1dfG0YsIkUw/bPOA==
X-Received: by 2002:a05:6870:8262:b0:4ad:2386:45ca with SMTP id 586e51a60fabf-4fac600964emr672797fac.55.1796944376462;
        Thu, 10 Dec 2026 15:12:56 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm428455fac.13.2026.12.10.15.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:12:55 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 17:12:33 -0600
Subject: [PATCH 1/2] dt-bindings: iio: adc: ti,ads1018: add
 ti,dout-pull-up-disable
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
Message-Id: <20261210-ti-ads1018-dout-pull-up-v1-1-a9857d195917@baylibre.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1300; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=gD2gP/g9l4QOJNrfQW42Y4WJq9j3F3aQEVgGF0pjfEs=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGzHo1kNM39fakba2+kAmm+3SlkRgAUqnkQuII
 PvCsl4a5bqJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsx6AAKCRDCzCAB/wGP
 wBn3B/wJbR+6JgGbswPSimtAdxAiMpx7cF0yZddOdt77PdyRjh0TUyC16oZ18qqDZuMk+e02JSG
 GpC9jD9MOo4u4tLuXgvuay/O1Qkw8fR5zG/jOS2NsyXRcmOfI6gBGDzN2Rzouq7rQNn8SmqgSf0
 WG8ufHIPd2hHERdNftnj6/32k5XKnwY+A86sI7cyTNhuwkvw7eB9ITKuaFqy/0tjseKszKY3BAv
 BAvKuF/iPHOm2hcAypPN4hye9Kr/e/h/4l8VWuqBuRdpeqIXqI+pWt0tzviJxI2dTPFIf/OIxuS
 jJcg0ELQUjnTYwLsb22SQfJ1UUo5Y0sjwVQev7GmczGBMhkC
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Add a property to disable the internal pull-up resistor on DOUT/DRDY.

The chip has a weak (400 kOhm) pull-up on DOUT/DRDY that is enabled by
default and only active while CS is high. Some boards may need the pin
to be high-impedance instead. For example, when another device on the
shared MISO line drives it low, current flows through the pull-up. Or
the board may already have its own pull resistor or bus hold on MISO.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
index 81ee024be2e3f..4c86b5560a4c0 100644
--- a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
@@ -45,6 +45,12 @@ properties:
       interrupts triggered by an SPI transfer.
     maxItems: 1
 
+  ti,dout-pull-up-disable:
+    type: boolean
+    description:
+      Disable the weak internal pull-up resistor on DOUT/DRDY, so that the pin
+      is high-impedance while CS is high. By default, the pull-up is enabled.
+
   '#io-channel-cells':
     const: 1
 

-- 
2.53.0

