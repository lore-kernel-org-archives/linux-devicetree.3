Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376100;
	b=IhPMilwtibkVLstYyUoGLg2sRLDcSmBfavV7XUhG2Gv7wF30rZ5RqR9lt9LVPXK8OzFZ
	 fRpf7nx8tHhtjLk7an5dPWePH2Teh6ZIxZw3deQmWz5Pi3o6Jm6c4i9aofbLigBEEKd4Z
	 8cP8q39CWbe9rtlrGky+hTS81xQoKAqVds7HlCm73pqq5Q8UqHGAH4yRLSqw8ZUgtpMEG
	 BZo0OAHkxcG9pn9Us95OFS7uIxXsZL+asKcwTwj2ATR/y0Kym2qlrFQX7MPrAZVIs6SVc
	 MuL9daicQ7xyFZCaNLWy2i5CHWfX4mpW0zcKs96VSpfTvRdWZf3/SYxH1bR/xxf98lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
	b=PTxWJxq0edYcHMJKaqySACfQv0neBxZXm8jF7nOvWhtMlkBz85p6sOEQFYff8/veZury
	 +UuL2WivAdLNMmMipEARV4aZ9jx1H2SOX97BNogd20aUgcMPDt0UmiQgmLnbLb+cGlWe+
	 5x6pHPwdF9AK/UiZfVYa1LkHJINDlB6Sa6CW0L1+AydY8HE7r8IoyewbKZI2HeIMkZ8b0
	 qY0OWYY5HXLYcNSeyCnr+n72zS4BXaxzRcLcx1glTx/gYFa9nPtem2tWElIcT5DTNHK39
	 19/ONZec1pCTNYKUtFzSi2aQ9l1Wf8Qp6qAzk2w1ZAZP8FpaEgx/70M3s3qSde48UKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YRbf/v2l";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A18D606A322
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A18D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRbf/v2l
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso8412430eec.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376099; x=1798980899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
        b=YRbf/v2lue48ejybAVGpX7aUYpSmJ6RQ6h1UTpaY+OgqwEwIO6JOdouQzHMVDvZV4y
         dU7WH/zh4YWAwcT5l/GfMeiYcYdkjmhM7Gh/QIistWuWhi4eUipwf5h+LKbKaU1/SZVQ
         D5DQdO1EJ2rWucXTj7WdR4IwCMbOmCC7AEQrSbPcxleoOGO62ABSdIRYuZwzdHTbOpX4
         5DgJdxOSjBWYC34jopxcP2rISO/T7Vpz1wfR8Dhrmj0A3Ct3W0hXU5l2qG7pOiTFIEu9
         vO6IM0Sq/gJP8PPSfMWBKcLAFcxR9ZLe50xrXLjvOKZzc1VZ/bTfVXtHnG1UEDiDtRSM
         Rh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376099; x=1798980899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9+RUQRuJEaS7zdhJpae3hY8rQh8jcQrKCmgDToiy5c=;
        b=YIVFqiDTYuYjJIZNxXpFDJf9pv/V+mm4614CZV82KlbBAi+FCmHUfdvGX86k+u0ZLl
         4HzONbzFDGCXOoZLQm8zUMX2JQqW05MFLnqJ87akqHXgXctvoaX1pUVohR1zs0r4e0y6
         Vuo5izrlJ8o8WKmHi9JFQISziatJDHOZN0do/6Sn0sMI9f+pORW3kccug+SXeVtf2Z+s
         kn6VzP+wBJXdDEx4Xr++eIYXG7yBBBwbQZrVrxApqvswQlkNowpDhKv56p87TUK+mEmW
         ogtsYxN/ccAMnx5KvH5YACDzEIWgPx7Ua5tbo+vL7DqIfi99RzKoMVypNI+mQctQU20X
         uk8Q==
X-Forwarded-Encrypted: i=1; AL+hErFUxOhkd5db7oAITIbn2iM8bCxsrwtB+EOCCj2uuVjnbZ+4h9eZm+xBV5LQtKHyxtQ1Wiu/0ok0Y20d@vger.kernel.org
X-Gm-Message-State: AB4q+uGHtMEWZWfju0ClIymE674WTF8U6ggI+2U+i8fS6rTtRWIPdlEy
	vnnk6wmQA8rTozw5VjrCB63rIi1XTskiIxplTKR3vz7l+ZBD7OokhBfA
X-Gm-Gg: AZFdTZfShVM5xPSJVaEiQjQ7c2tZI2eqnAo4OldVgIyhFkzAE00fV+O9LWQtiwzDvo4
	MtntfbJkIwG8/xOpkgL2m7JOp2hoM8jcieM5aBfgVyj7KE+73TBrY1+f94hKKYiXpVi54shh3a9
	oM7Ysnl86UJUZuL8sqU2OP4pN2I3g/RKQrSym9XZyCBGK5UZhMyrUMG3W9iti+AOGTvWCfbREG8
	nfYWalS4NpdlAPVbVG7YlmBPu8P8u++TGXRdEaIafNBc2EMsipMylg08SwvgShqHmIR4+sGhQjN
	/VSCeedM3KlywzIhIw//HZwuLU2j13w5i2C+PkJUX4XlIQrzSxGmlBEzZ9Ef7Sd2mq0tS42EvqV
	cGDy6/I1CUL5SEbfISaDLs89aAcCmzxcSSh+kaoteSbJmEdPNumn3suPPCvL1gOwtV+fclBtSgU
	lyi4+MCwMbMx1YTEA0aRsGqNNmfUjsXgNU1oh3nVEIql91SW36pnHmv3uUVOop0ePBBwFiMhApb
	eZ0hOwDLDoW1WrrchJpPtwcrFeS/3Xg4aIBIqWXzsKZWb3qGKEvYDs5p8ppkBZimlqT/ji27qGK
	HJybGDrtlTTpgbvVeHEL+0RwBp/qEFkDa0b9kmrnxaUoXOcqaPzLpHhi0i4HkQRw4A7RC90o5lB
	+PFSLluyjYf9wqalFYmBFnALNtE0GKnQMzn0fkY6nvXApcAQyWyf1JFJzIXKz/j07TMDegSKsy/
	a2f3bOFS19/g==
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr27992983eec.14.1798376099377;
        Sun, 27 Dec 2026 04:54:59 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:59 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] dt-bindings: display: panel: samsung,atna33xc20: Document ATNA60KJ02
Date: Sun, 27 Dec 2026 18:24:31 +0530
Message-ID: <20261227125433.396-4-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

The Samsung ATNA60KJ02 is a 16.0" WUXGA (1920x1200 pixels) eDP AMOLED
panel, found in the HP OmniBook 5 Laptop 16-bf1xxx. Like the other
panels in this binding, it uses the ATNA33XC20 power sequencing.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../devicetree/bindings/display/panel/samsung,atna33xc20.yaml   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
index 27536eeaed8..1f5548e6756 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
@@ -37,6 +37,8 @@ properties:
               - samsung,atna56ac03
               # Samsung 16.0" 3K (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna60cl08
+              # Samsung 16.0" WUXGA (1920x1200 pixels) eDP AMOLED panel
+              - samsung,atna60kj02
           - const: samsung,atna33xc20
 
   enable-gpios: true
-- 
2.53.0

