Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466666;
	b=dRRQEpO7WnobvKw5VE0YJ6o08prr3CpW+Tz8PNXDIOOBzCn7bjPpP0KQ7+rCtYWTzEIK
	 VHIBfCilVSvxxWVsPuNlQ6dxSRDSIssMkOmOoaiTZjeYOmHoKwygnCCsKT01h4hR2eO3g
	 On+kdEvDkeXOZj+ZlKlzyyuc6BnDpNYrMPpozceNZjQqlhNHKq5ySvTOH12jtqw8/eUTr
	 3kuvTERQvw88SjTlweOG40ANQ4QrYcpy+qJmIRNZCHzRXZvWTsSUL02RMMJ4jF8i0tWLM
	 JcBiLHR4qAQch82rMSm1TIlprTqed3J8qlyql03Li9e70Wxf9p8fSpJIfurlUb56gOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=kHWJvCIPW1jeufBDhsJzV/fXTVyERNVXCgEmLNvMAgAABLsAUNJ6Qbvuo0xKlniBvBUu
	 XrEoz7Mnk/4iQr0evAIB4mZ6iugf2rRxp25CORD7l38EaxzupOeoZS1SKQdMF8525hmp4
	 IKdv9v8lsHnhPmPrbTOSyAV9m5xtmtiyac+CuuvJGNBsCk3n9XN7Gc1n3eDmmnNXl+7Wr
	 Aff4SoB51mbJz44XiOEQJMcVz3ni1ZS+OIiQDNmNK3LdjznVRDk2yJcu8Pehw5HHb3fT9
	 evGzk98H8uLwTGZySmSB4rGIlkKTArCOySk5TRtaKQhq/TH8sZD+gq1cMIQEeq7OHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIl6aGk3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C664D606A337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C664D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIl6aGk3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1875725e9.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466664; x=1798071464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=HIl6aGk3pU8JphXq6Yo+JjrHRGIth1mPBHZYvzakTyKHI2Lc149YyLq+MpVmsFBBUj
         7MNagsWhJYkGsjoQtnpcL/wk+XGuP6zdnNNvCRl2apyUbEgn5GPmWjiDKPYBjdrRuQ2P
         dGu82bFOl9e+m3fGptUV9sdR/fVyCh/heXC0b5YiZNJ8X5YdA5Ju3fqQTsjp3lY8ncVE
         9OIAFPdj0436ooBTDg5YZvzNBQslLfw31EY6e3GNSod/mdHtfAbAmuNS0rwQUjZYQ/BI
         mdN0KTznfu9W+3UpouQo2Lw5a634CXomkrU1fpK4YmIUsyDvM/LcT5meRZ3fKde+Pt4I
         58fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466664; x=1798071464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=LcIAegXJQbL85R2cGWmtdUzCjIi1b9osObQ1S5Qq1m3jZZtbHFtJBR63n6PMs/ugdG
         Rav3sJiBpttgf6HxGIAnoyIA37wmW6g5rjoYSUQ1RtzA7Ug360XioDSHZPJ04MdyrflY
         2Y8QTJY1woXnphaB4Gwty8Z4hDpRqC8XoBv85Uglw1FCO4I4fg4tjCsGxuwi2mq8+nej
         FX8Rb6KX1R43oCdFM/a9MaJR8wleiICOM+XgBorwlhFjovbpDQQMXMqTR54TzBzYr1PA
         MFOMOxSNKGMqzuRdQgmFVHXb7YNPbfA6ElQUH/NzyJu2lqX5Cr6xv12gtquPmxG05BBR
         cxlQ==
X-Forwarded-Encrypted: i=1; AL+hErGVLvCC+9Yxd5zAidoirQmJez7mD8Hb27B72zqwdX3foAdtsTlNTwNAM2F0wYatKBzZ2enODTFSbu2B@vger.kernel.org
X-Gm-Message-State: AB4q+uE0iFxP+KCRvfNwKqHqPJZ37oTMYTkRTBUOX4xMLAG2Sul55ayQ
	9t6DqZeSED8k3IP8wNrfUH6WnNo8VWks5npA0t1/XwWtszc/6tsFAZV1
X-Gm-Gg: AZFdTZfIU56HFcZONTEsLFUtgQUcwYlT625jmoEDNUR5k/O8VBCtuUeaspnD0ph8cQz
	WfwW27FPtIYzhxMaixhtYead4DpNDkPjVU107jqds7olz+HXMc+/k/KML6c7tyIULyr5kdQegU9
	YZJLwmRKDrR3djM02ME6ZtegEHW9Bgkqm8kUeNBd3qF7t1OdQ30VKVE2DcW0Oh5+9JHHR0VSlL7
	w4oG87/iGAdevsEay1x/Vt3D7aMcXRg3gHbWaVZ2xvGbdKohgulZunW+TbECiYTa/02I2dCMOj2
	vLDKTDloZUb6jJY8Jvxpd3cw0MsfKhPZu1uPrp82Kva4AmqsVTP+hWco//n1gMszd0XzXJD1K1W
	4SeWcarD0M3rU7PgYj8DpG/zhT9cTbzO01Cs/kYOA8WTU625pzXBtEIV4pguOVNfcDUdKoFvLSp
	8iwsjY+eNP0ZsBJBwvq29hcSYqhkQdO5yypZAHl9rDyWfd19nLch/Pywfo8hiA1ntmlKwcv48ab
	5QcutVAxS8O8BsCbslnSUUYFByXD2aev3CulS+WgmFH9XletPHfb3xJQMMXdDQ5U2KYbsW3r7hg
	8UcWrV0hbq5uPiArsEU+BT6LQHZQk/PJvXDPowfcSVd+zLWKr1VHGvM1GM3dQg4y4pZ5CARohzA
	9bEdteRnP6v3y31JsRDwQ/7bYMm6vcENOR1GatmSTfwVrzw==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr2080675e9.21.1797466664097;
        Wed, 16 Dec 2026 16:17:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 07/13] accel: rocket: Add RK3568 SoC support
Date: Thu, 17 Dec 2026 01:17:29 +0100
Message-Id: <20261217001735.3242899-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

