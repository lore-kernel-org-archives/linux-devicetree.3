Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704852;
	b=XU2gbyzNtJDVSj/QFLwE2UxW5JMPsTUUkooirQp+S7eA/gnR/b6GAzlim4p6stUWOVJH
	 QMwImvJNN1qpVnsns65FnrkfUxb0xxP5IriVW57/Vom+WhvG3qG/P2sw8uHy5gXsiqoqS
	 Qc/EIC8feZWV2ZMio/p89rZCp6iVVn8bgqV/Mxz4VvrcChLng9WjrXbot+weiFiYWCAWc
	 Tmc852TO5CA5HRg8TQeroZD1lpvXo/6xi9F+Iw4ExN18hP7vro71HRfyjSGdHzXy9lky3
	 swxRKlkTLmhP70WNSK59kvtQSo19e3Bccg4vLq94ZGUyyIepHQUSus1IOjr2zapxwrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
	b=FLh6+/kMxsd42wpZ5KdeBvEGMD6j98PaMft9JgXyFns0D9sFBNJtbTl5prjPaOX21Qya
	 qUlGnkptTQVpZfjusYezNteV9Pbvgdhp6XMee2DHtYezBLqeDp+ITRHd8YcjFRmmI0nPL
	 eeFOoy7ehyp8F+WKNhGVBB5hpCwlclUIqnnNaSHR3n9+TXoqATIbX0q1sDbwlCegRq5/c
	 fsK7zoH4AcFbL7ac8CQZ9I+9FX0fcYG/TAhdSjn4yHCeATFqSM26I2s2774Awt8c/5cH/
	 2ifn/eK3J6VkvEDRC1jmc5TC/wCGd8vL4RZQX/XmSVnSlCIhLz3GzeCKxLV+ROLaEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C39606A6A9
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C39606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so9404996a12.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704851; x=1799309651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=g6nqxAKCPWgNKDIh8rTvx/CMypwMSLdxLRnrdVbX9OIvnzk20Sy5VbSst4OSDoLFQf
         TOJUkrLgACIz/oEerNWnKnw35VnHnBBV+60s584xjLP3SQi1z+AdRHRlYBv9H0IdZQhI
         T9IBteXJZndjTeXeKBHnOorj+/gAhhWfI9Kc+OeBpMW+SQtIlB/0OiE65qEf32vrgxyE
         owSeUZpP6MurUHtTyn1doW4eUF0S1TFYr1uwUa9PoW3k03v1w3INqc1dBGWKO+xh2PXP
         dhJsDUk02kSagvZPe8h9D3i04u2h/bnjludFJTqdSLft+4Q1Cnwwre8FuCPEfeRDz8fF
         3MDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704851; x=1799309651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=mKxGyv9BVV5Kf1TOnRkOoxZacsy/l2QXFSGm4pLeGhvlomXmAGnEDcy2C/uv7VCwfe
         Fy6F4szALO3XrfKCDxNOntneqrgTYiaNpzdrRsgyLwhypKdj/V8QCpQAHB61Lt0rhEeM
         AHHL65Ws/Uf3j1MSBVfxaOqCaRtBiBK8QnkW9+vQY+2gYAewN2hclYi3CnBzhwGPjC4e
         vDDdEsnuSvFPXuDa3YTHnXvLluxP5o6LDRkb/yCwXfCUQEqrhb0NwPvC8n2lWY0bMrLQ
         L2SfUubXLpelfMEy3QwWaqWtad3rGdeMC/nC+iuqOEm79BqKt7Xm89Jup58qNjtze+rL
         6uJA==
X-Forwarded-Encrypted: i=1; AL+hErH31pRdogw2Kewcb9w080WJZLFoUNjf43ipcjR8ywCaLZoEl/MtIKvIbHfIDjyUyj8iE8HVgTqufnxV@vger.kernel.org
X-Gm-Message-State: AB4q+uGp8XKXMdPLV8eF4IB+c8S7zE01OqIEXGOJyHAsA8tJK6+OxfGT
	Co235Ty/mPA4t5rEXcTpl1Qbg8PtpG1kL/381adx/OnnGHBAYVnOwPxaUHppCf0FaVk=
X-Gm-Gg: AZFdTZfkHibabzCF4o48OJswqmFvVgMYdiMrXWglOP4L33jK9jj/n+WY+QJE57U3hWT
	ul7k6v/hs0vpwltf0OQivhG57HU/tzNM7ZGlwHz1vgCLnmu+AWmXfAQXNTzsH/I6NiIpgCz/XWS
	56PQoVt3lQtJ2cgmk5xmmW8jdjli1AOmyXTYOlCATv164rEVJvYmJrj9w/+08gJd/Vlju3ImxZk
	baRj1mpQMRFDklIpiAijYElSclo6WYcHZ2oVOd491EYd0wLHZXQk4Wpl2nFS6WF2oSZeW35CHdD
	h0iKHiS1Rf9tj/zAcqbNhMYDGOz/impPao5FllZj3gWrxshdQmVRuoq0WjAOuqLJom0XpKVjONs
	0vrBKyce52KLzlCrLvVF7+oybNk+mH+gDk1joSW/nObNYOfcL2WYWEdRj1zCqTfnB4ptAd2Vaeq
	zNPXq7Klw4h5yIBZ91Ynjz3kvRIKBNyz0KVd6kj/VV5llPYcVUTqGCPB5E4sWnIj99PfxgmFamL
	Xa8XHZs3KOTS4pIuglvMlDUOiG/xep9EEyEQD0ADLWH1UjZSqhvmTCg8L4Meel6hwiGjYl3jIQ4
	IOdYtcgRaAz9wx2UcaWKuHrZPhpE6aOE4WUZA/KYPTgxQq8n6dmDnBIQqjUZfDzjhR4ZyJodf3r
	I4GFH7LKTzwUgp+YzIAxcfjEbvSRBCr0KcG4yMORIVHzFUYE29bsFY3iO1Li02diajNPr+0tziR
	bPl8ZfXy2U9grIipHM
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr11416278a12.2.1798704850964;
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:01 +0100
Subject: [PATCH v3 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261231-px8618-v3-3-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vEtV52/8F2sIlj/b6nF2o5Ncaqw2YKh3e4tsnIC+U1I=;
 b=L4SGe7MI7fpp9dvhgpWfnG3T1dLx/2fZOA7tk+kQagjzh1VxUTgQNDVbT4FPnzAGjbDd3XA1e
 O48CzvwgrdjB/TahtDNCDvDcKgODOjTKsUnf3YJn/I4/sg+GnVbJT+E
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.98.0

