Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130756;
	b=A8ZYDrXm6KJ6pvLA9yMvA0Vjoir85KAwLVMq2hWoyVRfKNyChmjI/H7bZMX58exB1doQ
	 seyTE50OF0GIw5+7HIKcc789aBs2HmVU9EMi9z2ha30VQhxEWehrwWfWBUb0wejQn2gfS
	 jMSLBwziX9mm7bsN21hRg/aw75oRlLvYeHKIJy9VaXjzAQuXMerql2pkPQcFHhmA9O7X+
	 n5wsWQYFpyyySfoqHiGAm8WW1g0ZlvXHDIaiC5jTq2fw5LKlWduORlSYKvYLO/kMNw/jl
	 qfpeBOkWzm8SPviSl9dHDDgtEK+ILuK+lv4MAZg4FXyK808MDLChIgBcgv1hbQS777Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
	b=byUOyqntYB/2/ROEpTck2+WwZsOlfJCTp2jb0zm+flNRK1iqRIK9M6mMvuR/gRC7BR3Y
	 5ab1Z9EoEyMfF/Ua2E2NndCpaLsybEPcm0IfPsj5wanMgWuvX1qs6+q+T6CQloGHkHfum
	 +Gi73CHsu3TABc8brjixrfLj42Zb7BBQmhu2ztrtKDxnD/oL9969YNMjGwEovhsNzaLm5
	 lj0cCWQZWOMvVO1Zlj03BsBgVWHLDDGpGJH6Poz081MU/AUZHxTFLvWaBUjDUsWc4EYq7
	 r+6xcp3y7Ab6jNe96K+qq8Z7WM5cyiESt3JDMd2jvMoECZ2uDslea8Oo0Nkv+9Wbd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AF9606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AF9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so8267604f8f.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130754; x=1796735554; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=VuqJah1xvoH2hty0yFsVds9DCdsouxICTF12rc6puc/nYyn3xZh3ZsJTsZQx8nySeT
         emOVS8+RWbAG//Kgo4OIsUeDJVFJ6jZS0VrG1BC7gImbsx6x8xZx353jtUcS0150mvPd
         3+avCWpO+v7jvG+ry2R1iVIbMUp9RYP9f3WrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130754; x=1796735554;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=vAs15SABtc/yH14Ax+J/lvKvHtWB606Px3P7jtdLgxscwbENZO13/kMgyfafXQKmvd
         ywE6T1JQCFDPnyHco1y4wqylKVTNdW/U7JE6kSl7pZ+ITEqPiN1sSAhp1fRioZDl7YDS
         EiizNqsmzi7Yg+S698Y3jyvxtVJISEHNnrpZwXP/x6Z8bxgSb2rwU9BvTdIh3DpY2O+r
         ftWHYjJctTK5E3qJQlew/8nlHxGJrAT709Z9by3kL2WlQ0psKZV8sMuyxIYgYRQ3zOa0
         gqfs2I5AP39xqu6w4oyLGK7aTNqd+p1ouTlPIN7fosP/Z2r8RIWxg68RVmMnnZmYdt4X
         GWdw==
X-Forwarded-Encrypted: i=1; AL+hErG/UGQAxsGWtYylJPmV5sumV5L7QhrYk0MtlytJnrIOdZDzTqmmuFAppTltYETMClDHr7kUT9uUa065@vger.kernel.org
X-Gm-Message-State: APuU4Z8HvlRG0s8FpECZVS/Agh6scgJr/+nMmSPsywzxWNkQ8NCpfp+S
	y8gNxgF3Afgkd+xtY662s3T5twhaW4CFtE4IzPe+DPdqrZ69l606Tws36B2lmsb6nutpph0pfs4
	/imBkH9L0jK7Dk96CJAWLXuHjdS4x+OT7y9psZUaaRipyMyELJGCtmIbk
X-Gm-Gg: AZFdTZf5d7S+IQE93zDSzMKKMg7UnUt2ttWmlTOG88gfcq6k68bRdTTGQ724S50rT+w
	uRHC5P4ncvrni/2g3MIB4auq6HIngJjRkFDv7+c27gh/NEYhXIlnZsZzifIKIaRbykhXGZKi+zV
	BPWCVyl0U26ah4zv2MYVanpstaMllepl+DbGm+6pBGw9iENq6UO4XpFhbW4OiN0xUibsAV34c6W
	H0jF9QeKIW24AhbytorhlxcWQKzCBLtaFzXDIWCUbcTEW/jaDzYu7bHTbZiNW2/jupgXhMIlGWK
	1uYfSkgpomeUinsglFx8722HxzAFbcX9EnJj2HEkD2XUyEHcBxFP5zHQ5NY1ke1rkUfTqX6hOBs
	MKBHFxnsapzJBVEcCEVwzFeF7EVHhMG0CUgWdCjFdBF7EBkGGUu3ijru94/Frg7mGninJHGpJEl
	8bE+w5tUqtkR9ByCY+jmaepuUHP8jSAt3/EOP7Lhy/BFZxHbwiKCyWDJkQd95hPuBuo+Zoh7ZnW
	Xkcs9MQdjng/nlAQyLEssTYQ8yp0gNXh5IdZqg+bGrrhEPWjOxl/8B9VUkU4Ts+wXkQ6rEGvt7S
	F7Zg/AnI95yk6hwiSrURcVCuWnb0ajj4oR9VuTN4U3Hl2ywA5G1srNCL1QnWSg==
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4b628a02b39mr48960651f8f.21.1796130753945;
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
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
	Simona Vetter <simona@ffwll.ch>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 5/6] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Tue,  1 Dec 2026 14:12:08 +0100
Message-ID: <20261201131212.161224-6-r.mereu.kernel@arduino.cc>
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

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
from each slot. Right now hw_params turns down a 32-bit width with
-EINVAL, so these hosts get no audio at all.

Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
widest word length the chip has.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..cc76000c0888 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *dev, void *data,
 		wl = AUDIO_W_LEN_20_20MAX;
 		break;
 	case 24:
+	case 32:
 		wl = AUDIO_W_LEN_24_24MAX;
 		break;
 	default:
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
