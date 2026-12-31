Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704849;
	b=iIF1SJ1K9cSrnby87Bnu5Wd8KkZPK4BUnL9MuI2+ZqsjGVFVQ9/TXAOnIh2cMG6SQ5up
	 IBq4YV9EeU9f4zlwM0AoCo91XZeKHmwju+/7k9uuthY3ukZp/Ie2qc9gcLKjMKDvpWWnY
	 3wv8HXX44xq6P1AXYsgm+Sg639BzWcP3K9zZcPW1AwtShWJauFZxPQSadZd2cprTFL7wl
	 D146rhJ5h1OC9hiLfNCAaJzGf1lAdH4N2WJiAkdKXT24F3o559SntMGNVSiDf40qg/sF7
	 NjRbiDY5buW5rLcFbp5touTGgvNIDygU4EfIXmIiwUaThsbAPpGQrjtclFtqblH+Bjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
	b=c1pOP/vOuzaLKIq9qQFEbErRwS44OUd24xb2KKZSQsmUxmlWvcjyaUr+d0i35WKm1ing
	 /bvhohXQGLJNoD6tS3YJDcq/CFA8V1PPIXZ4nmYmfFJtpg5tS2/MOY3YhfSXsnC4YMppp
	 wzO/1Pyo4x/g55KVRzFUdjuCmybLPZl62IBQ1tSKDwzsBjg06ThwSkbWs8VmJTWXudeuq
	 uZ1Bi2llf2PvANFOZj7Xm2F0JU6xei4kZtJvO8akXrwrbSN0z1LsozTbq23UGjsgPSivM
	 prcbjkT6SH9oItOObSynK3JotY9bacdwXBHSv+QzXLxuHlnqdmlQeSpehskAx3Pkrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AD9606A690
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AD9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=4CWkBd86
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so11082369a12.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704847; x=1799309647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=4CWkBd86TeQUk0g0wFH5dQRyTbXF6wkfyi+FBcLPp+ET/oPFLaYw4ReF3phOoLYzA+
         tNhPRP/1f+s7A0nNx+WuYOvvBaoqfkIQnYUU9mED87J/UcQWf8I5PvTSkHgPZoEjqZhh
         nhsgdTMpPxFbU97VPQJ14jUspZXX8IJ1LbPNcTcIbNTJZtskMwube5EqoDSFDPWm+FKL
         bu0Hrdq4YVqftNsj2iBph/CNJ90BIUHuloxGL3u/9ZvctYJJfB6PDpftKLA8aeCEKbL+
         9iv2rcb0GcEJGQ5rJafxg4GHuNCNLN3EtVZiN1xzTfHxvQq9weRB4TdAIaZnSMpwtVip
         W89Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704847; x=1799309647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
        b=e99nV+i5aTEs4Th5z+tbXuyVl9L0XsJ5aoi6IQ/eKZ+AtFwmiLEs/SuUQzC24mtm6A
         VJRTvV0H0QeVNwtrnAjxZiOi/fB87/w32UR7/4lZQp8Yk5A0zrUansuXepyVsAKdUbK4
         so79YvPUCjs7lI9BRxCnekrRcWBLijfiClo1+oIhQsMHi7DuqklCME0O3fEgkhi2FwFN
         TqayuITeQRmyo4VMEozAMh+QE2Yq9ni9IFc0lHQGBG0bvQkge7Chaz0qd+elORxxdlLD
         oIe/85EfMDRuGw8mSnGRzQMMHCFQtypqqUpOLcAZB+JIJnzf+60jorRxAVQHhNOVMbqw
         IFSw==
X-Forwarded-Encrypted: i=1; AL+hErFb3/oMGVGYbkRkw5ptyV3+0fLBAylFolRg/3FFPhumTHaSqVhx6+yIBfd4tfuwhm1FIT/Z68k2E/jK@vger.kernel.org
X-Gm-Message-State: AB4q+uEmsH1+RoYkbwsjVK73cRT9MHpT0Ji5zdyUOKdFBS9cXkAzg/BI
	zl1RRnG13ocXhfo/Rq36fNayINJcf31SuQeCWhwLbMoe/zt6Gsuhwcb9TwFQKuDlGxk=
X-Gm-Gg: AZFdTZcjQXJeE5SGqKRqtyjF/bQK/XNKlxsJWB451FuPMTecQ3uTHRD5LGbrO4kUhIs
	BR9082pEWSv77X5sdp4EamQjixd4EmQNknHymMBBJgVCn8lyrJER0mNHregzhwPhj49neIg1pPc
	c4iyZV1sExnEvZCUVdnVrHBSuqbeUcMTP5JQP4tys4BMk8TYSEj/TsRU2T4NuneqIhVrcwLOkt0
	H2uMg3SdRE6omNOpql+thmuNb0Mk20FLWeCW+XWGPzWnGxlIw0XreE4FBqTl82vBHy5McVV4jQ0
	HrUzFaqMUz0wGSVRo/J5nf5SMba1pnW6PLn49djfeTfioSDE2hBJ1146zzkSbBAXWsH7Y/1DTOh
	qV+tCnydT04GSzO2n+ZBQ2tE2oRhU2IBXlZ4rWX398qjBEoSr9MJaLxhgKZZVtGyqoX/An+5gba
	6CNbgeVUChMAYpHH5o7x+kRr1OogJYyMF+6U6LMP6QZmeEdWsEfLKDL/Swwo3zCrv1yvKnVx+uo
	hozFVRSbfk1Jy7rNYTNeA1PgKuU8fLGBIoksX7dq2khuh0dhEmjm+rAXLtSqHpNrvAMsJOaVdHB
	uS5D9vyKIdTq3RT6u/OEc4FrZVEscY4MwU5yWUFV9IMy9bpQ5zVrczpbuiL67GJi4a7DIwmi6xX
	/rE0snVCAkB9DbzwEVb19XM4+l+qf5oWip4cfiSyVAVi36Fj4tuMhfKb1eGIHvtaFVIDS4uU=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6d2ffda3506mr12934778a12.39.1798704847622;
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:07 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:13:59 +0100
Subject: [PATCH v3 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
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
Message-Id: <20261231-px8618-v3-1-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=rCTHwOlMD2x7VRKTRLBmQS5jfqxBPJKUzU3nbqseqCQ=;
 b=gVl0+cQ1PY+QcwUGCfIUNai93FdqtsdHWl3O9GAJnYRavw+CLSFsUEIDq7kYOkhOb+gmphL0T
 e0voCJJY7A0CEcy1AxsoVCBCu/MmQwHBPcBUXWfWOl9g9t6yQB4T/fB
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.98.0

