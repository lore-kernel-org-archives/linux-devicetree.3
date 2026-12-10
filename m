Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919306;
	b=JUHW69bI9LMOUBLS4QZzJJuTYCEmxR/sgpMpTVbrEIG5rajEiItBIJjpl2X7sxdFx0jd
	 SGfSGZSmWSp0zp/WvWQNWEDqMOJ6mnqH044qCz7LMkhTSX+LWoAchEwgsb9panYzVunOe
	 1k1hoSttuWWzk2vNjgH1/W/8kLAfZFmup3NGLl9kkqRFLb/TAlAakBqtQWG4Xbc3gqgji
	 2sSmERw+dkkgn4KyshddpxHMbfh+aY946EAHZ/uU8NmtlA4D7p4anEyZfuVog42wR7cAk
	 abaWSJLZl4k4g3FwEHBZvLHAc33Bzb6hQnRnOYa6nhm/zpEnBkOU+z9yqCoH9QU0cLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
	b=m2kdf7zcF8sY2j8U/ow/0eHxgN3ab426gLloNNCtYkQj99f0yl5G7I+Sb70akZ0UWgCf
	 Nl/aheG2pBriJjYCfCjQ3YBHSVQ251Bu5ywvOf5yXC+vQRGrBRbHf1J0gqCu03MSalh7f
	 tkF/wLmeubVnbA8UfoxnQcT7cPJfAnHVG4zzwmOLIQdIL6rnhH9UG1kvhOCfnM3QGe3kj
	 tI5l+1Vh3AdmnjcKoLjPKHRR48a7EZdRQs+gLo9f6vuMigWULkbK7KcmHkxCyh61OnNCX
	 KUOF427n8JebJPvgUhACZdajIlCklKaqeP8vIEKP6EU5OgNg9QloMThiTvDpwiTd3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4AE606A689
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4AE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1387002f8f.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919304; x=1797524104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=PDFT63d+yG+9/oIM9TNyuvQPCMdCXck1ORhy3IwsHjSl1C1FT201Z5EKoCgjxYYTQn
         Op65U20aMOEoWklH57QYp5zmzpdTDBqojGUDaYMdete1/UTpH8+Fssxw6SY4OKKGAUb1
         NFJ0WldsZtrCuWKwADQlPE80PTH9jkV+u8s7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919304; x=1797524104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=N/+gS1CDg+9S1UgDIfNDtzSn2WjeEV1fNkaRML+5fs18dbJtVQBPUS6g9gJfKXH9X1
         /Buc2ZsWjazQDTr7Lx8gSi3ZUtX2B94a0J8UiKsPc674NKt1oTQ8cqAGt3o10P/uhFwA
         8ym7JH5CU22xrPH5Yh4krm56jYjhuo+K1XIjrrahOeMEBSIYQxm/p9xrlRsfXdgoPDyl
         Y1la9F4mtKZDr6UBfHY4sWFJhjBtfS+b4UM7ecqCQ2uySoD8MI+nIj4qxnikaydSe0lT
         J1CCStQxLtnHdVYV0pX9dNuGLRpHrinDbnNuGXwduE9utGrCsHAMG8XVsCWP5mgvWwNT
         F8Zw==
X-Forwarded-Encrypted: i=1; AL+hErH3uK0n/ZAvGScW2k5WB0E0rxykc/k8c3m/PDKEtNDYIDaOZrQqjlxD60hOxO3JXSGVn8JkLJKE1EU6@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dd92B9PkozE0Lv8AdI34fr5D/uwlAx69d/Yxr1NwMsvyP4ZUr
	kM59OGhDjHGork7bxTaWPIyrgP+eUW3Jj2pmorpoENaYEaYaSY62LLzDFgarbhvw3mA=
X-Gm-Gg: AZFdTZdNZSwUtG3mzFK2bYtSrTc4nyKdLp0jkSz2Uxma9X88cE1JhACbQgxbUgfx3to
	L3JOtVkjzwqcNI/CFf7spehmDkKH08xEvVPnJAGhyF0UeW/BBu2QBwmX39UAaTTWC9KcKeKuL0O
	rnvyy/B+CrT6EfAcZfRFf22fOmiQeTqq8ABb3ba6Qb9IiixslGV2hOEwBGxP8/n1Geidh0O9kgy
	EePm7Sq5VNPOgrR1+CFRKY6zS7YFqg+H1yzjMTNLks0dEW8/mdePtkCgeHElTXolN0KkZS/nO53
	j68QW/5mZ5guHgBPvp2Ayo5InCvxS/KyVGA8t1gBI+5xFACRCsLIrldGdan6mnC4B4JCNYXIPdF
	XO9TB5HqnobXNT0976PfYNghJDTNYd8ZAMY03/Bmbel+A0eoPr9gwHgM9DaJhao/r7qhp66yJIq
	myUkGm7/oqmqnUHgGE+BATPBniyOX241/EJb8AuL0SPBox1yajgJe/aVPLmA3mFjiAj0Ea8xvsX
	Wzn7poqbHvDtkHWLOyRVReOQSYi72ue2Ryr1sKSfCsfyq2l9Lt2lMV/OeX/voNiQP7aS7fDSv9Y
	UUftDBWMikorNWKtZY/eZzn1Fz1lNKERFDCw7N6kOyldiaC09+WZ1zyOsAY/FhU=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr18894755e9.5.1796919303754;
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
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
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Thu, 10 Dec 2026 17:14:56 +0100
Message-ID: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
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

