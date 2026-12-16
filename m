Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414830;
	b=i0pNWlywDS27NLIwmpHw4vJ+MAkjhfazbV1WyNiyA10jMdwLrjGvTynKkePLg29b7VHC
	 DxNnB+ncdAzDZvvwtBb+sdN/pUwY20Iaz28FnNPSaWq5rMhY9Lhp/4hpZpxHkpFOwP/8+
	 ZlphXEKT68Fo7OljSNgLwIy1geF8Z8TXG4fERFqqzkFC1KzrEcz9XYUcPJaILRNryz8ir
	 SQ5gB5p4DIOpmmZYfhDLSJ/Zn/os5/F92i1K918q53r0OkpgOEtDpsg/0QuTkAHlm4wW/
	 5I56QsTRrQpFsagq7QaSnm5eUXMQB0R9CKCDOX8uduuFW63uIo7iuaalTZFx05r0fCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=SswTUbtcTIGRgcThPFrVhtyHYNRlLWYalnyvB4KTo0nXi2V1aT98Z8QmVaQceC0tpf5I
	 +KwzSTZ7W3xqdIWD6vY3u91GUQg9q4ENGzLFQjYm8uIADGbS3eXClvmaOf+4+rVWKIA43
	 gQSphTIoc/j1eJ8FSu2gl883m1D4c6iGKJDEU4FAlnX5TEuiJKnjBLQlQxpsZKjfZ/PWH
	 NZAMcg7DMQkQkXh/yfAhJtJt+F8rt5z11Qkcl5tt9NystyaqyAm4e1ec13skcMZ4nD8dv
	 P9wWHHwIyJ+yxI91hQMHSCbbDu8GZ5BWeHzAFjlpP7dNgB5QFjGhLZqFX1UE8cGll6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxsSAHnu;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C909606A6AF
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C909606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxsSAHnu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso15457425e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414829; x=1798019629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=GxsSAHnutaqJwNVmSaqFC7o606HbHYrGQC1svgAMZ9kwz3AESDDsAUiMqHUFVMehEy
         AVrRbi9YWsTIJxKgdkvM/DcPS7JeepP6dbTdbMnJdmaBqYPc9347/RpSBQV2RJ0XySF9
         PyHY+iH/isFhAZ5bpnPuMnS1ekebhktuPNb5OoLHvwI3CWY0pLsE8iGUJNvFpx1pyqrV
         e04+5kO4eQQSzAuTxonTcRS6GkEJyDqaG5tKJYXbPRRSiUPo5KVQJt4omQ6fZAiT+3zb
         Zhakz2An8E/ZpVfJVNGLIQZ9oaeQsREWGK1DwAeL4cNJOsC++O203uBajbs4/ZtRc03k
         r8eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414829; x=1798019629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=pDPHixbZ2ybng4dBgc48idTa8/vWN0V6Jsvm25CwpX1/iQxPQJ6w5jg5OujnqvQ7wx
         B/MGQYZdLgckE/uRhUd0qDxQ+YXFtMQe4mMxmP+hUVwOA16Vg9v35tpg8XkfgDtUPaba
         x+86c9pYFb5/Dj/WANBKPag3PlQ1vk+PPaALZvwmveGsNS/718XSC5XQfi4Q/hQBCKtl
         WoBP+D0SakWQsFE33YBln8nBAxrGvT+PLPQP/npVjIacR45ojtJt8CoZojJNS7uSLQW0
         fHZY9/+6/i1MkMmIh7YWsMuGZ+Mg0GQ8/sbULZ2X8ZWh7gP5ACX+COZKRiJ1fvRoj+GV
         5esQ==
X-Forwarded-Encrypted: i=1; AL+hErGViHDxzO/AWtRZIs6s51dudwBgK4dR1Jj8WWUfu3lSDl5IIsocQXVUAtKroYdUvsZ+D/Oov7NDsEqy@vger.kernel.org
X-Gm-Message-State: AB4q+uFnJEbuUUeOvPkzZP6cuP8d3fPvHOhVoSOJb/2bAAhgWm3Vv9eX
	CA9T6BqwkBGJPUD14pCzkvnCsF/rtekaYlgpeNKcATL7O8SYy7YtKRqQ
X-Gm-Gg: AZFdTZcUKF41GSWHQ/hj/wnoO/HX3qhdkJlpIFd4UI1y+bF5H4V68sXv1e9baCcamYj
	x4PbDCeXqHckGGtXjXUR8T1snQIxIFrEWnkyXa/arJ2qCB+xvVcROgMfzV7bCLyVG06izuf7zHX
	14fC4QiYgotxCz9SiYzJSDS8wRMX7dUysYZreiFDLavJuCg3eXtji/E9XvVrV6yOtunpoHW9Gre
	r833D6Vkg7jBzM5vSow4vk7glAOfIqgcbQIFdMnpLZ9Aay32N1nUBpnm0V0a7YTt2A8Pzi6gUJl
	G+uPNe28kXH4vnL+/et/EY6A8QpKNKh204fkRoh39rPuqVqcG66cyOwBnrCtkKfIn2rBxR1Sibs
	eLZpMjV/xCniacas27ekIj3z9ju7a4U4oMCAq33ghI+BurIwiENc+IAOqDAdb5deWwSTwpnEa1/
	vYgSeq7eGProwfqyCFtIBVFvAxxlvWzqIjurgMAl75vpgAceeu6GmNkHlCGk3GaEM0nUo4lMB1/
	Bmk/X5G/WeMczc6K/5BmUTrlGgJ7IkEvqq7iiiK78eOUf9PmDPBirovsLwpPk1k4edAqwZke6Yt
	TlSSYEZlt0FGlP09VeEWrsQLNWhppk5AYUmgtzSzMnPKNCR6bOjHxDB7w4dhc42ysND/IQIQp0Y
	XuZLU90+jOlIvi1L9EKy4Yw==
X-Received: by 2002:a05:600d:8401:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd936cfba0mr26651075e9.34.1797414828630;
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:48 -0800 (PST)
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
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 10:53:37 +0100
Message-Id: <20261216095343.2504526-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

