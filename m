Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117631;
	b=TGmB6JkrGB2ADpGg+xYgYKjtZdB/goW83A38apWI10AKExGtHewg97RVtIXO5qyOHSe8
	 0qU+W84SRuaOHs2VauLQRTLYD3KFPlnNvTekf2Kg/x25oFyEFNOl6dK8FOAymebkerQzT
	 4i2Xt6iH9y+FjTb5FCxB6vhKVT1WWHHBXh/RLGz2juFbC7vKIFjglAsHwVvfBwqi6p/VC
	 l3vkv6tJoTpOXoyk6d8Nq4bV3jK7Phjd61L6Ucj8ses9jb7Dz3Tw7KAhFMSsaEKHddBv0
	 nV1Cd9Prdgtc09quC2qq5iTGU8wuXGvNuIkqrnzHlWopHBHBDkG+QCVM0LtpvMyi8lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
	b=xX+bq5Li4IjsfE6ZObaosYUu0zrCU7b9BQx4u3VOm98RQEYRJS8s8RUpZHBxOaLPx2Zs
	 yQWqrsImFUjel/C/s+BdKETg4Pmev7Z511vGUeuOEVg0c25+q5dTL2IX3HlBypOp/sc41
	 J0K6Tiul+W4OpwH4Q77H/NlbZSOtaxK+ZGy5N06PLSL8/Eih91yeWPyx+K0LZG+E3e0Yd
	 1KDqUB/BqWrqRfdIyJyRohcK9gZzaCYLHaXENBu1lMxoG0vqT4uY5bCZjOj8IVDJTh7/u
	 n0kZzC2BaWn8vQQi7/J/PbiTpd8T3Zyom1xez9nyxoHWbnDJpqd0XXNlPsEoztiyfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2uJEKbvP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC5606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2uJEKbvP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1767117f8f.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117629; x=1798722429; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
        b=2uJEKbvPogP+4sY2cYg6Ag5wtMZgqxj6jX7ufqOIR7QYR+2gTEW+6FNxJ0DERy1QaB
         G4xD2AEc+B6R76IXQ6JmZsYE9w9uBrlg+MW6GwC98vuIWKuY1OhQl8yJ1QXQKSU35EUN
         Az9tyHHOtoK2tRxkEiBy0FjaJkVpGKiSVUZPvYm7NWXTT+kY6FTtk5DmZdFZwN2zMyzo
         flDVAGuFiNJQeWuXfyXCwi+7KHoEL73BIxLK+nu12vipMPBXe3wmmx0Zm8Jk+bfJE/4l
         z89gWqpHBdLD5vcvYiUltyPUIQAMOpTiZRbNmuXLI+V+7mWm9XtmuGMtqgiSkaSnZsb9
         d15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117629; x=1798722429;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
        b=udcI84nkH1xlAFRbN+dYb2rOmXbbg0xA7qgbuhU1MycdK5wv/OSnxrgyWB7KrjfZW4
         NTgY/JCof7KbDDc5KjPQUWuC015H9XHibM3MZhIU0KzOsrd6rTRxMN3lJSr+0NtIzCYQ
         5bKAelobPHUkwq0cnco9EwXOK5t4MRKl8YziFvMZXaB104xyLW8hEzwKSKG6+sATwf41
         ok+I1HMAw3bm0o2KnUUd6mpVYBJADXc202vapcdCSzthIkkkO9j/DQVX+tuAqPGyxz3g
         mxx/yomdPGr+T2zed/vbzJgZRUfoRH6DzajVuoOABLIPlkk9fSLCYUl6lWd9zDsB3fq/
         tNqw==
X-Forwarded-Encrypted: i=1; AL+hErEFXhqqqJG+ODRE/2w72Rbeea3Mqb8xWQI46uovYJP3tkSTx5kM9+iOkQUaZCdcT6ZukA+RlOXCXZ/n@vger.kernel.org
X-Gm-Message-State: AB4q+uEfWxUOpCxySh1y0nia0cyW3EqbgcKaZXclLeeeytGvVgr9JRbb
	NxYva0dFbAXX4ecL66MjOI7WVSDuSq6Fl5LEsULTFOr8DbN+Gcg2e8WHIyXlbPhZoqI=
X-Gm-Gg: AZFdTZdovfnAwF7s3btQL4GX18Yxc3x+2LtLMT+Hdqhi4t1CxDFpQWRgImvTgJKeLLQ
	th8UhQQ6NzWbj/4JS5aho8gCJVkrEqj+lyUDaFQd5Ug2sgXAmBdyxBP2z/X73IjC/ieTy3fOoWe
	tD3TxgQrV7KPnNuBwMqBRaLeRlI4wJkc63wpbSgeJKUhEk+95LFPKegKvE4VOChkZhPG6jLihXk
	beDNYPyqxQyPVzxsgp7joc8fWLHlYx4QF5ffx6WgJd2njsGZjG50pzPTDKDztO1wiVNuSdZiCQB
	a3Dt160EPn2+B8bPgmyAaA8eWWe8pMZWT24M1ArIlf8w0V7l4X0FIZ/2w+4Dm6PSHHLgNUdl98D
	KKod9v5YwChy4YPVPRWayaWDXHvLYhnmfNDFuC2TQRE+oWR6t5xLqSozU0zhqxKvLbA1EXNcIQs
	xCreHYuhiqO+embK4AOOQYq136Y4HfeL1zjOT5VUu5hOJzAe4krQPqPKNKYUeCI4wbJmQOuRhgj
	d4trjbBHYnoKoDH4fo0Y0XZ1GMpINHan0tNZcpLdA33RZybMwBjzkXpf0OQWLVeX4olABTaynq2
	uCxCwwcw3/dILxeeC5b/n5+hBLUsaEKJleTom2Qo6DdlCYdD8zlaiHa0YRjMEPpJdXettCVBvJx
	EpP0jxQDoJswp
X-Received: by 2002:a5d:59c5:0:b0:4e9:b74e:67e with SMTP id ffacd0b85a97d-4f00dbfc844mr14701637f8f.21.1798117629121;
        Thu, 24 Dec 2026 05:07:09 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:08 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:48 +0400
Subject: [PATCH 3/6] drm/rockchip: dw_hdmi_qp: Keep the PHY initialized
 while bound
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
Message-Id: <20261224-rk3576-hdmi-supplies-v1-3-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2470; i=alchark@flipper.net;
 h=from:subject:message-id; bh=z3IVHw4xzXMLGRE31irvIuy7PSoeD9RZ/sfRCFoAjuo=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5tpLb/LPRFqUDWaJFGR9Y2YMW/z2ofbQ0T3ujX
 er9E2GJHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1KSOGf+bvTv/Q0Z23qSVH5XvHhyDtS9rz7YuWP/rV6r1i6/7ehtOMDFcXf4q
 715nPFXs5fW3FiZhKa5VfV35caTuXdpD/zhelUhYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The controller depends on the supplies of its PHY for more than driving
the link: with the PHY's 0.75V rail off, EDID reads over the controller's
DDC fail, and its register accesses lock up the system, even while the
PHY itself is powered off. That is the case on hotplug, on CEC traffic
and right after a display gets disabled, as the PHY only gets powered
while a display is enabled.

Initialize the PHY for as long as the controller is bound, which keeps
the PHY supplies enabled without powering the PHY itself. Keeping the
0.75V rail on with HDMI idle costs about 4mW, as measured on an RK3576
board with a power monitor on this rail.

Release the PHY through devres rather than in unbind, so that its
supplies outlast the controller's interrupts, whose handlers access the
controller registers.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 8ce991a5275c..033072b20438 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -605,6 +605,13 @@ static const struct of_device_id dw_hdmi_qp_rockchip_dt_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, dw_hdmi_qp_rockchip_dt_ids);
 
+static void dw_hdmi_qp_rockchip_phy_exit(void *data)
+{
+	struct rockchip_hdmi_qp *hdmi = data;
+
+	phy_exit(hdmi->phy);
+}
+
 static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 				    void *data)
 {
@@ -740,6 +747,20 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init encoder\n");
 
+	/*
+	 * The controller relies on supplies of the PHY for more than the
+	 * link itself: without them, its DDC and register accesses fail even
+	 * while the PHY is powered off. Keep the PHY initialized until the
+	 * interrupts requested by dw_hdmi_qp_bind() are freed.
+	 */
+	ret = phy_init(hdmi->phy);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to init phy\n");
+
+	ret = devm_add_action_or_reset(dev, dw_hdmi_qp_rockchip_phy_exit, hdmi);
+	if (ret)
+		return ret;
+
 	hdmi->hdmi = dw_hdmi_qp_bind(pdev, encoder, &plat_data);
 	if (IS_ERR(hdmi->hdmi))
 		return dev_err_probe(dev, PTR_ERR(hdmi->hdmi),

-- 
2.56.1

