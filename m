Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919304;
	b=OR2Wbq4afaOBJ846T6CmRLq5epZAccnB1u+LSP2gg1Z8Dih+/N0Xh8wRPxD2pdlVfdz2
	 2OUZy1rWKIJ0yIjJs5mY3wpTu58MEaucn1Pu6qUYDPZ/R1pidQucMboDCCH7Vmy3yhHvM
	 SrdrVwNpzwbYQRYkpga13o1W5AkHWcwXckXPOL7GaSPRCOQkTHFsRahJUYu7R4jnPqBaH
	 KthJ3fTowBuSzOwpGiX1vAbqkf08zpiWdKTOvAIa/fVNazF0XqGPI6Q30TBCZAlOZFSOi
	 MwOHEoQgu/b/zvOnB1BPNhSGS7X5DEeH9q+zWlomk355XiyhtlY/PYYGMyKV5UNnPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
	b=wCVIrZzX/27YhL8vV5JxrSFQYpxX+8PXpO5xrv357IN71KfQ6pGWJl0+WxGQaYW5KNwn
	 Lbdq7/fD1y4C6qnQPFbY83DD6+/67q8e7z7wYjdWTCExjJ8jxdrfyazu8ys0YDFt5Sdaq
	 Y0uG2Tb3RE5G/sOc6WAK2r4kqWsGFB4kgjzUk/AjPiHk4SJ/kPNxPrn06d4zxGGzgMe8S
	 k7vW1P0rzSj5Jv+lBE4+cUFuQrtBviXuStMWKSXk2amPZ1/s5NEnwxnFFp8/BC7/RySYF
	 Ovle1oIYv+IX66kguAeSDUpG2LqU+yMX6v9hLsuZV10XdWkGw29P9+fiDUMkEeT+dDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05657606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05657606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so17631705e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919302; x=1797524102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=S4RSjnpXBGc7qr6FY+xbOxuz/XRHxAkLVVyNyGJBZekdiGfTcGQvrGR6wLVhWb6IjS
         ixUPHUFUhz4yI/3rvOgpU2ta4Lwe2yszHbH9FkU2Hnl6MJfPoBZQGM80tlPDOVcfGSu9
         zNR+f+r3hsEvWVxRb9TgYuf/HMTRjzcyGK/xs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919302; x=1797524102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=1iCEOYA4OCRKzdjSMIupY0E6x0o31MJlJ2Fo5u9aHjizLac7XCZf9MQ6KnVyAu6Xji
         wFpqhY+zwQ02W3SsQGebbrnhSf1C92uwFq2OETzdooS4GnkufstwRw3vM/lXHxhrepmI
         K5zPYf7pAl4OP8+Ky9JY6pQlcBWfMXByk7Q7QYRPWeNn680TTTDxkUoaGGJ9UEPV1BiM
         ghkQttDUzrkuzdh+TdqjyEKsgAyYwX4Qf3fhUYeW7g8tMkqPvagGn2u0dDxOcxeV9XL2
         xXrUOHk+6K4xWDHxKkyZvBLYac15awDX4jZ2DTYj5OmW4phm8Ll5WHk5rwutyXBjWXvh
         XdHw==
X-Forwarded-Encrypted: i=1; AL+hErEXpnCofINOALmOTlk4Tl5Qvr8fbDn0DlZSrRLVE/Lb+k/v7Fwuga2WiUH69SjW7Bb5EzebPiKWUXte@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ji2wK8lOxMTCZWidkUbMTLwRDa/1/q+1OybwrYLvsMQMMsqlr
	TTuzbgQ09uVmjleD4V5Hi7qDa8nr6pkWUd4iRY5GsjnY9R5HeZXu0B3AfeL8i3x9uhE=
X-Gm-Gg: AZFdTZeXi9p7cMz3UGzg78SqBMOjK7N2kQu7i4AFs3Ia/r5pmrhu5N/yAEhyD3C+1g/
	Up/9/l4ECUpV/JHpM99XuEqrVk3p/bUHQLH7TYq26ssglnY4+DodGHhpMPOQ+jASu7Hr8vtpDoC
	DGw9+pyUY7XzFt9dxmeU+pQmqbLSd5mvi9op/IoxO1NzUBZYic9aKZh4vXdydEqYw6Lb9WqekFv
	E4Jk/p6DTiZE4R+9r5BuCer9JfZExxwss/SEkLQ3xFess9IceRjfJRd1dH0xp0BuGNsecfQ9Z6G
	wzq32OxyZ7POqhorabc56bA61dlT86+LIPEG3F8xOJYEsAy0hg6ONh8jjSgn4+KaGxBalGvdIug
	E1NCSsQ2REDqIKUrqj//svNHpshi2OWLkAhbzOXzN7Qnn4KjpEwPBvCbipbau9QpSt23qq4OcM0
	OLINDOxk1UwMQsuNF6SxTuYfPpxGspT47Yk1jh29rQ9xNpG6fxwxNiq0mGECStFHNnDRPgxtFTZ
	U9iSEj3tT/2yCnVPr8BmbFSfeDjCn+eTpbVA2Uyfn7MiG59I0XMNhRdkl6R7NIpQvu0CDD5rtgH
	02/xkI7+N46WHAJjX5i5wmHy69w/hXWiFKaYn48htMBdIHoryrLx2LI87JCMyA==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr114965175e9.5.1796919302441;
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Thu, 10 Dec 2026 17:14:55 +0100
Message-ID: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1

