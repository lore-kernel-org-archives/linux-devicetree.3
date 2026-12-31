Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704859;
	b=pskVp8bokB0H97Eo+J8CiGFXUMHb6XH7KGvn705SESmq1Q6BeDFYi8yFYVLSYSajxOzl
	 bTCpS047crGJGxJ0XEPvY6aoGo0zqEChTSRyD3UPQz4wwTe06nMI02PU8EUvfKsg7oLIK
	 iNAkdBK8BzhEuNMBajXH6FxgbnIYshzfDlsmiCY7i6H1gbe3vHumQiBLDWLkwOg/5ThwI
	 DsQbPCa20GfTZrBP+y3PhexM15V099/sgVMWgHrFOgz3PGkaIax9BrklmTlrjmA7tY4FW
	 ZvQZFCAXud95rTm+njLo0c1EmmlUU4CfkcjM8vDJZuCzz+OGIXRfNmIZ8ubo9228VLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
	b=epm+tRZf0zh6uW2uaNOEV6K5iBy7iYkXGiQcaT+X4E5V8YdFH9fYrLJG7ftHbPAch/eD
	 a1GyrGK8OawZS1nfj8Bw6nuQpqiT1K9dEgKTTkt+0CkHHCQWFUeR1hBNEv3Zg/xK/z1/V
	 FiNEVtWirrITAJMegFusq6N1bufcDHmFObcyJRbDItI843H+egrKXDgHcsujdJy5+Pa0l
	 v4Wgi7/3kESiqdQqwGo48xLKm81b7yKGhRc4NYvXsbrOZGkUsNsq+1TpeezqkbVY9hZw2
	 XgWKftXlIkRBjk5kMZ4LWljeVcCEHERhiJQMiJgDE3+len/kfP3nFdjcjSH1L1jzgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793A7606A68A
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793A7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gqADqtmv
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so3830975a12.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704858; x=1799309658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=gqADqtmvGLyqAaxncmLYFdQBDbwNboQvOJc9CfnnATHW6wEIESZR8A1NdKCE4Mo5zU
         x5IJM9u5YiTR6LsIdmAc0gPJw2FuezGROFka+9gFPF2C/Jc/V3r0WTDxqzLKAvf7jgXR
         gnpx0aqiQtC3gyPsRnMAiV6v8mS4Ciyax7pvDbYPIkw/gbr6j8P7/be0maNx0odKPcT0
         fZwKduAGFbDFYoJp2WP9TAwtAr6tx8+UcIts/jM2xgUdR17N4mBmoWORiNo4F/YkHM3t
         +FL6eilhteHnsXaEWCjLz62lK4Sms9gwRCdcoLz7UBYleBnZEAHn1cNH7/wBRzdXcK6w
         7blQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704858; x=1799309658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
        b=wfOdZkDsgGyQMQey7Ueics2SJsLLS/XSwNYLO1wJz0j40q7y9AZYpue5OosjTnueay
         ZDN2HTZ+ymlswq+QOrtNnQsgBBvrrynY3xR9WGJuzBBfQ2biIF2xH63uOWG+/YGNDsSV
         IFo4gnKIjrBb9F4QhJBJ2BtMQy3pJt4hDsLmFIdcTYKLZYkVWiu/SLdKCn7w4pozQeJJ
         MqZ+2Ll81H84QObMK5SGvP2AB6smUZrOZslhjdCiKiHNQ8tcaH4vC/Cphh3nQi3JMYhE
         OchjSnbgucgH0xXCXZLmCDNBmX9JyVF9jeOdyDhUslCfgJIPxrDLF75vMQDJ4yiFWSQu
         5B3g==
X-Forwarded-Encrypted: i=1; AL+hErE3lvsNfs4CpbrDhhOo3Mi7NBLROS1KRWTO6z+OUvFqQeG+Ex3X+YDj55L4XQhfC0Q+uRBZFZNYlUEa@vger.kernel.org
X-Gm-Message-State: AB4q+uHDg0T+GLC1rMG1SKHT3M80jQimrzTIqqlPPCixOPxiGcYN0PO7
	g5G4aCAp8mIYqCnVQIeIefhJHxyvrA1mw7sAIQnfX/vJJYztRddo6vgx0gi+rdpwO88=
X-Gm-Gg: AZFdTZcMMH0ZoAfiADWzcnfuA0FqDPppePRwO6tFsJ4cXeUjYGH4cZw0amQk4Cu41bp
	rleeAE6aoYIyTgbyQ+YFC5yu90hWL18aMz9AEOFm5zq+IynhoRMTI7g10Bs1wUk++wXfvtS4Fra
	Oez2REpvB9a+ccAzLSIwPDyBM0GP2771iuKy+n9ZKfUK1Wao4OoK8wJV/Fzz+fdCrgKV6kO/k+N
	763JjjcrZ4GSmvZwMzz+v3N9wYMhNbp/iTsQsN/Y9mz/a95GYWm++WXjweAU90k1M1zWb1Iey+4
	TZn8g/FS4L+xcaH5i0u5Bwdx3et33t7IY2mNfZVwc0RcnEKqb+U5UOTDB9Wmjlu0O3WX3trPxX1
	/0QqYT6wzSwMM6w8EJih4W34pkzH/APCoibYnoSiGxTR+bkl5Ij+i1aSC/W7HfFZENoipTWpfi9
	h/b8sk8PGcGYzCAbTNYQJFcE6TiRhuefBu444YG1+rjhDq7XFtA1rKu8aUyuABauc1tXGshYu2P
	2Eqzh+8YisFuT3eArtoTIsOHxRn4uqiHVdebkS0k2yyeRkpBOoHLBPLytg1RceTIu2G8v6+hnQl
	dMEejxskb0M4AAY8Ry6eYgpIk/Nv5AEFUCnxGu791aR/vAn7Q5hRM8FQMzWaOn29R+4dEOUmS+O
	qAjf3Z9kUJRG3FF2z2UZ98spHR/IxLblvFUHDmb+pKjwJrCGCBtpb6FW+FOO5qAArPQ96l8o=
X-Received: by 2002:a05:6402:1953:b0:6d3:12f:305a with SMTP id 4fb4d7f45d1cf-6d3012f3095mr13901728a12.12.1798704858049;
        Thu, 31 Dec 2026 00:14:18 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:06 +0100
Subject: [PATCH v3 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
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
Message-Id: <20261231-px8618-v3-8-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=hLclEfgBGChRC5ZlMolWbL5r1rtVaD96ikC/8rXcP/s=;
 b=xu4VXZtNgUlzGusBPi3G1on1L800ecZAyQVhGlgUR2vN7R7UElLEL6CtVkRGK8FMjYV6Sn9SG
 GM7iFTmiMEHBNJCie3My7n9qs3mn3m2leUUDJ/foRYwUFvJyy6k1R64
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.98.0

