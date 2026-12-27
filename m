Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355750;
	b=vRtYyREuIZCGDTlEmWkPtcCQPg6UDUNVfhWrXdid4xMYJDaiRX5NBIS3pSmqdGf+0m7j
	 Vh4UBHftuQHtbDv2eLFV9UfHP7+hmRDTyj//C9RUHFnDBd+VO+Fm4ZmO+oH6aYylhhCNZ
	 skPwWx6hI5oFBbilaL4912FhdSFLwJV5nWmVFbwXrDg2GEWjtl+3PVH7dze3u2ieDS3yu
	 lOa44AwSDLnkRGD3cuY9OIcps+u7ttbN3PV66Eo5z7Y8NfZZC2tOE6m0eIaN7iqHlrpis
	 1Eo/hfFWAUh6ej13MLM6H84yMf9kEF7+lHPlKuj33RawGWvUfZZ0af4TybmLUiFQ+gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=kACrRnuz5kdgEAzjP7MRpt4t4uBN2S2kiObYD8lkHzZNVP79/wlceRJrEULSW4nwwZle
	 2dmsjiQszja3hwxR4sgVdiUnhrBvFiu9VVD1upCokaSAVUkQaYJWWvh0m4+yhwyciuEnX
	 XUVH1SvbmIHoJJLCwkGzSXITpAMzjQExTVKBN2QBPWbwdXvkkpzev4tQ3C5ac+lLETkaL
	 w8Fvd6+b2DIYv1uqMBrhJFvmM9zyDmKDzGEWm1x2LpBOj1DBKHFc/ef17mdkBugy+lTJA
	 sXHQGacb8/VU2VPPd6MPf2pj9BR/RCwVlsbIK2IZ9YjgWhiNc/Z2ZdQBKOR+MLu3HPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B986606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 07:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B986606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so39660855e9.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 23:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355748; x=1798960548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=xJoMUAYuI2X5IVzZGX8mQmqhig3L9Kz42g9MkujrtYGeD/iybwNXRJTsza0oMTL9JZ
         kQZeZzgLsWzgw+H3ScARMZ29NPRZi+l2NWQAM6tHblBlvK12333rW5B6E99n++haiyTW
         Q+SZOqpSRIvB2vs5N0oAtMpBo6vv8jE7RCbcnL2udxC1orSptPG34IdJiLCuSmRMR6Fj
         rastg/tv9PK4gCKWI+FF65ku0LR+4E3MtIUgbxChshFfZUXoJR20/goVnUQnVBomHNs4
         d845LhqY7+TFKuX2IPIw6kO2xx3ocXSXG4gx/C5Az+coX3X0luvTuTaDpBipEVJskxbv
         43eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355748; x=1798960548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=QyESdc372Jpao2GAJkErm/aQyD8rodiiy4aGXcRVivZ3PsUQt7/ISmGj9xAVQxAvPw
         Rawj2BP/S7TSkb/ZiQDcmCZZ/hoBSntpcqPoBhnyys5k99J+I+rrD7JOTBkrRPxN79ge
         qqxJ1EmwMnuo2XlLxm5jY3VMrTpLYQ/6LkWIe1wHsD51mZl1mG2hjYEqNFL9zEGx7Tbv
         rhGsc5A2ivdHGwMnnZvolCblc13azmRG/St96Oo+M3Nw5USSyuRn7Yq3VIymrcK8BlB0
         tI8PrNUSPB1A9/9A2nnq37s64vI1A4h7MBGBsAmq3QFKNAK9sgpnKCZY/WiadprojtRQ
         ucvA==
X-Gm-Message-State: AB4q+uH9EY823YPkJNgbOBsR70Fj6PNjxfQoEspbJr8hxMujSqaitfHt
	proOE+4qtvsakRSJQKfkKXRkB/F6976G3K06692faKWjXIOME4cYVDxG
X-Gm-Gg: AZFdTZc8Zc2JS/qXyexlsDz4U/7gdkbOBvAAe6aEDaMWTMtt9GrQGQbZnRQnPMOWL/m
	wsGA1O4zghl7T25WeFw0LYqI1Xpnmn4mMrcYmJitmqUV+rOMxhezll57DqB74ce3JBgdyD3sYLI
	YRVS7vQrOjzrVMudbozo0cp/Jk/SePpPCM+tj2wwb2c/NtmihwC52D629xc/tZhBaQ20o8zoU8n
	N/RhcpNwcyfre2OncPPHjC8MrYKYHWTciiPbo8rS7LaX0uqeA3hFPC+OlF04o8B5WuLQnMUWiCy
	YG2VhsksL8m3C7vvZHxs3uOOd7pPFx9YUfA6gDnaQENsLVFNA7PWogxl2wevaOeRpxWsuxicHQ3
	GHFauxCKl5TWPmu3XT2ubCg7FS6fGyMd8OcfPsZ063wPXkolDNXx6nMOzFgc8Wlyin7gNo/JOS4
	FG7MCz+sxwD1IonONHd+TdX5xQVcZVlN/pLe/8VgyYMBbQHnPqcVAU0utLE+K5QWwen32WMxZMe
	JUiWowMDMzV/wDx2hAke2Uh0v5Dq2Y2cWyFFMbhnLGqC+NV9NuTntzb/LQKxChI1NmIurMJVID8
	dHAXnWnfFQMShgjmWXU/6TvkFuNTw7fu4FjA87tr7Cypo8YQtNuWzHgYJQFLQ2OdcbX5fIoZfAt
	yOTJGc3gMm2H7h3rgp+fwSYm5KaA0Shr6SAMs4ynqdyMc
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr243423245e9.25.1798355748167;
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:47 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 08:15:38 +0100
Message-Id: <20261227071544.11513-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

