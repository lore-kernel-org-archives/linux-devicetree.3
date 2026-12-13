Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=EnXK7rT314ga9sg8c6BZIpwLYgs0tfJrsH8Fj6sDfrkXK75bE/ESBRspWRWQSNebNCrJ
	 4CRVPJp2gbcELK5JkqU85WBPrHYDYB0KJmgM+1Sh1jlw1Svk2UQE61vgg7cg9xCLY20PO
	 OIDtlxbrwB59Hutq1DOyoMshBm69iwVFf7tACgKOCBE3gbTzoRKSk7+ScSK4xuLOR3sxZ
	 +jhqitZkrhtLFYLn/huNAsLQs6xeWYZ/lv3xAdS8/wSzsVgnS5qveSAD3gJzV8OXiHJrT
	 MPYrHJJr8ju9eKsewulOqvav9eMU151RTyufpJ/hVAhWUL/yu4Sa/5cyo6aDixRC4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
	b=iwGLvVwWVluGlvuXy1Vi4Q+/J83je5uFmMKigIU6BL37QIMMjbrP4SBwOKkB3BmyxEcD
	 4spDvMqLTQ4tAbS6jTjaWZD0Sfjdby1nV8i8GTl0lFge74qy6ZiQ6ChrmMt9HAtZCncrn
	 eTVnSv7gjysnpbRLNL+UDR+H8pNdxpFH4ptAthytLyzeBeJ5/eK70F11v0QWC/tqt/9F+
	 8+Z45smDR9MD6y0kaBrEyMOOQsTxCpAbYQxVOVwdQOfu7JLYVaCVT/plOsvyqWo7vtjd8
	 YoeL1aFsKYkDoD5ZWTdGddtrUcSqa2uZBrV8B9IUtbkTdpidxnWGduVHA1l7YZcTXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E59D60A262A
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E59D60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1574355e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=ZrrBHj+CNx7sdXYou42qqaZ0MclsvhLJC0vInHsH2DOdRcytULXBmKjedc/1BslcSY
         /gz8UyJ7RcI/frMT5YIUC1FYwJ1lxjfZx9YcGoB0MYDCV/xD1FSRkGbn2v3+VoWg3968
         9tizrPx3vxvBI7NPuYg21EwgdsJ12rAnUA4E8GAZ888CcGNcUzfEPLyb6rWMF1EPHK1T
         PUUpEs1B61TsHCfd8mTcxCogqmZN+Rbq8exV7ZEs1PimZ3ro3ZBjldNunULbU1azTMBO
         Av0eVcsnCvEjO2gkbDOCEW26dC1Su4ff2SewCEON8FYiKNAhq3H/LxiOE/6+kJ6UZOjb
         4n0A==
X-Forwarded-Encrypted: i=1; AL+hErGbZD5m1sPQyZVSTAkHRF4yAJpXkU2c86WE31KUrSQGm7pCzK9tPU77bLObp2g0Oqp3ye0ruUIuSErL@vger.kernel.org
X-Gm-Message-State: APuU4Z/ornHfsBYl0hlfAEKpCJiCPj0Kk8vX/UHNYTcwkVVmPBFjKTMC
	BWBxaU6mrs/6iJ6iJomrQguPP7BePBSXy7ifvqoHzcf+4MwMxTMHF4pQ
X-Gm-Gg: AZFdTZcnz0XC5iPYtwd75+tclzPVkQSeE7nF5dv7OHT4j5YYQAKWExYyU/8VFkcgPGW
	z7uahEUjToV+V3AwMPv/IhXa9+099QnTURRAIBBjMEg+K3nH0wIeplvcJI/XOybBOHxC6myQfzv
	Uhc5l/TBVpUTvxze1FvlTdYd24zOB7crwkoBcCnMG3vCspz2lmBLP0fTo4ILQ0K3qGQUXZn2pqK
	Q5e5MA+VbyeDbS8LOh7Poi2kW7ECohl0TwzMpifFdv7Foj7EgOJ5yf9k+ZmtGjiHR25oSThLs8H
	JNNCF88lnm7ACJxcCxqjP0hfeRvHdhcu+e+sxP6BQSfRf0oij6CqMTgFZza9EuzmqIW9tjOg+aC
	LGkcO8snOtr57j1X4IFM8lpagin8KA5nIjms49VZVUjO7Cx8qBsr98g9+oOl6I0m5NieqT7lFAc
	IPf8wrRJnlBVLl2jVU+GHf9xHiSg7GBTSsE7Y1jtJ/+dI4rHO/u4CkVT+NEdE/xZI2rSq8TqLvT
	zvNTRk5N5KMBp5rWlnR/UJoUe0zrAvawNrP+LvrfCksuE7Ueif07NJT6yQFEjjLMdVH6pKjxZ5Q
	In7GeXVvg5JSp1WOh705SYpU+2st2q4o2bkgiLDJJobEBYJGT0ar5RWnBo3N14WVfwQ/tR6TbTy
	fE8SjWH6AGWYF4lyMn4Fad6hi
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1

