Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130753;
	b=SMFnMYw+HgWuvMcp0y9AUm5kgHNCbbC+GG9ovqr2qmITh9OZE/M+moj8qwVxLxUkOBGT
	 nX7uC8O/YHU7u93qc7HCou6ij/quvgkm7+OOSCNBJjx/mz3qTgYIGUNdvY+WzWFvNqrY2
	 WtQWLmht1O2EcWnWi/TTV8ysqfCL2ZDaZTWOMZEm8n4OjkOQuxq+1ckN3E5D44Fxi2UKW
	 RNPNUVwGWPhcMoP4OcM6Au7qJGvxLY3Ewb0/MEF2uAonoN4HiCV1OKnZlfAbqvUCmdV2v
	 nEFDVZjs27WPcUlEirFkXv1dR+JINAFH5/ZnF/w68tztl6zyBorRJUHzAcIRQYbRtXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
	b=APiaDv9CpynRg+CTCxNO/g/VJOQPqzBuvltxYvj9PECtcqUFK6BmZIfZ6Ghl4KCYbVVW
	 RLkoJ56kqbwqEL6kBNyj5sTAXD6dgbZEmMRw/60wsyguaQk1xATRzrpE2GYPVRl7NUslK
	 sQXaZQ32ahrstVZ2S81PPYgdtjY0IHk2uS1TdzFuluA/yrsYmTs4Wx75SPIqvjWHiDqX1
	 26vQNyhE1/5BySAJ1On71fgpwH3/6fvUga8sVRv7gkhlHWHxZBZaMv077YsQocMW+1y0C
	 MNECKDLPgoev+GJb6KaCrP5RVnpgLmJTJA27zkPhaJ/AuyhTJJ6fB9JLT6UmQ9i768A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50446606A33C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50446606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so121224675e9.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130752; x=1796735552; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=jEW1V2aJkmdd65Rt1H21gmjCrNmt1YBpg+RbDGKLiqwGuiJWFCfYr8BtkDimfEzt6I
         F5IDCGzz9MzKoiznT7Hh+IMVLYuG2OcxtiANa2AXxsntbY8oKijWcyYX5ng40wk/LLs9
         oHr2WYNK2tAXEZPcV4nKT72jctM7HrECOw/Pw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130752; x=1796735552;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=FJ4UaAfI4YxCOYVpuKSsE1YchHJfSV9beb2SDm5Y3SCZLKL6PhNcJnjtTC8iBvbLou
         EZUGyceemgJo2aC+BDZSjGNjYnSulV1Pzb43+yXDZxH6nLkyptsCh7S0Rl1Lu1o4RMLy
         HAwJTnlbF3vN8BE5RnzMXp0dy8yqXUAoR/muU1MyJfVARasjGillqzV0LW21NQvZ8aMx
         5+Fa45jwZf12wv1PVVmkDZYtttnAjlGCnUQy077hH0vgtahxyvemJQJE5Hd/P9eeUVvL
         E2WZc6diuEcQpi9ImzlwkjrdN0c46yWv7mUqQGMaIJN74KMPSm9fgzROPUL+uEgoebs5
         WWSQ==
X-Forwarded-Encrypted: i=1; AL+hErE/RzMRhTqxj9n+huWNrmcxNPkIdnBdPiHw58xRuJVsSLDmiH7xAjPK1N7U1YsvQ+ETvKyW4Y7oxQq1@vger.kernel.org
X-Gm-Message-State: APuU4Z+Fj0f8lASRQG4bWAXKlmo3A+CgeYO273ZDp8klMGf9mN0dKCXT
	bmFsHdDmeSazlbMj3P/cvKocxvWYrobb5FOs2duGFP4m6NMwGEogtkW4dpUdQXD60m4yCw0rQ0H
	aX7E9beEcKQbfSlwNwECob/RFQGM5Z0zSEzNaSLWlrE7FKUWP4qa07/m/
X-Gm-Gg: AZFdTZfv5dG4nE9W6pQ23FTKXaKZ3TNhAHhlNNvZ45BHwS6pwmK27IyHlb0xb68E4J+
	EJgQzhVHItdPxYOc88CRj0B1A03ZhiqVQ2hSqXvfwNd20LNf2nGKJu6bAgRjjptWwvj0OWx4KUv
	PntYCQ9KqWvNiwEr8VovykoKHg66WXBLNR0L8/wI97i5jaVF+y7YYq1K24Okeyuw6/5KUIQqI1c
	ZMJFiBSEh/eAAhdUkC2tpkjUuT3gVR+KL0k2Naq28bwcZkvJ2EUyGpYPg8nlc1CV2JiCnIiKng4
	5xLBVeslusrlNRolp9g6NRX1N6ygZcV/Gls+0xwoxjn7fxqsnbw+UnC+eRjbw3h3fBy2rMb9wN+
	8JRwN8Nu0KZe8hIMTicpwr9TDPlTjoDv/XqTalH4B6YdWmdAwSCKZeDN+usRuQGWrX3I4AL7Tua
	elZo5wfhIlOZ64wTVK8TvkidZo2lSOYh6Nugor6S07D0BKlzPmvOt0zyyupmTHKzjkN3Br2JCj9
	HPvXtvYss/iwRm5iRV8RNuuxU5NST4Q0uzOOyjeKFWCgGLBCklJ0GBhJtt/sqbbLXQ56rCL0N5/
	jGkwi1/CgQPkqf+FGMHkYQVlHXf4BoNYHZ2tcyWoYsv7TtB+sVVi9NnXZrTRXw==
X-Received: by 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr783584545e9.3.1796130751671;
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 4/6] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Tue,  1 Dec 2026 14:12:07 +0100
Message-ID: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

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


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
