Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117635;
	b=Q7rhd3IW3lg4w3OC2rst2Fpw+FuzfjnqPdVlKplgiYtvAIBaOyg9qtM6yJATu+0uUxv4
	 jDKCcPhiH9qLxjujOBVHQfBdMqRVevZv9qQBkVyCnPM4aZ4h5Gwh2dpZxFivUs9YAbz02
	 QJ7QY81hc0ilisVy/io6tyoJ456bDI4EtckhW2zn4g7a/M45OAlGzQZv0xfRLOcX12ngt
	 5RcdaAlntBJyvkGe/rSaKxKGTyyXZvBP3iUtKYF6B6a/rbMJkBdtdvdTzqVlYCGHPSuyZ
	 ymwOHWk+1AwiahAcxpvBZMBAD3L8i1J49tkNcJN1q74AaWsCrobEKFnXRcHuAsD2ocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
	b=ecYzjOSxIEPk8KOLd09sNEqemONxYODCUcsudzPtf31Ksxi+wQYPYMbyMSphcyWQG2Mk
	 Rnz0tXiJDucly4ishHwRxcLYK4bv5pifxJlCZ7Q4eQaNMYt2x96c2CYwPXXHlW2CEKB4s
	 f/7Ztu0qEYmfseDsEvDX85ThVwss/tq5vVoZbCWxqy5RODmuLqdmmTAVICne06ndwBUJd
	 4S9XaUyBAfxuytMwIp9IJ5RFvE+nTcRn/Y4PqThAkc7W6Nph16ospcwcF782dsi5uA1J0
	 ltgsMmS5y0jLXTqSvgD2Gwvd5viYzpv/zQqsLfvyKwrCqw/6DyzU1uaUqDcH0PHMGhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1DoWyPMN;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D28606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1DoWyPMN
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1573086f8f.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117633; x=1798722433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
        b=1DoWyPMNHWbuMySPF5j1vupK+Z8CtdJsoKO2b5z+W3bzyBLKG3NVzj70khLmLXMGKM
         myG3w1uEp6qk8ajn3Kz5xkVvXqM/7biWIvx+JOwvHNNm0saTaSC9UtFykOaZFj3/7G7O
         sU5/wRGms96xyBowzU8wfFNUICVTr+q30a+fR9j0CkOETOzpmZCT3zIBvZzovKF7mbxZ
         YusJZdNcLhHp4Tl7T1Q1bQdAtgE6JrMZMwqi7M7H+fTBE6w7wb6TdX809Q11KnbYJop3
         tIvBzOmHmfE2JW2yw9P9aRMTUrnHhapLuwZDQ0PuZ8B+m2px9LRCrKdXFkbo5Lf/rG+3
         D81A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117633; x=1798722433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
        b=n0+LmLzYvE/hHxoLLmKI8U5CvZPo+iOyy5XYNNlcc2F/2XiOPa6Mtp05F0EjNCtJEz
         7xfypaRJvLCGOKceZasAhXWY2kZfm12LQIyptP/hDd/45qDBbgy2SAX/Lo98tjp6jjcn
         wV6EDiyDTF0OEnqCgJHlwTRKNeXagSyE4JAmX3FgnqKkEU5uqJOqiz1iYlyFo0zdgkCQ
         0qLCCkW605iazhQE3OMlUmqYGTVOT3KHBz17e5tA/qQIXQF6z2h6ZTt0wv121ntwDpRn
         SIfwCdyC9uBMfDi/ZHElbsoccw8gUqX+j/0vsv8ORHvvhlioLn6Z8AVrE5tcj8/B+Nn7
         RDVA==
X-Forwarded-Encrypted: i=1; AL+hErHW/KDjtserWbOZfV7DQr8GkzsfV0pAQh9WA4mmgOCNrlXIwZswXOLIjd8GTujkFQ7wogm3pqEQY7Rz@vger.kernel.org
X-Gm-Message-State: AB4q+uHIIUV/bye7/7YDV/25QCC0KdQPt1epwOA+SFz6aQgFIp1xe+ju
	+MzlEiq2GOu03TEEkj4cyP0QG6Omwvgzjp17V/YDnU30GYM9VIfDsGGcCyGcUGky6H0=
X-Gm-Gg: AZFdTZckmPgz4QeZT7YEuQPuD9qfvZP1yJALVPxeJI9gx+EOpTFqwc54MYWkSeVB6Eb
	7BUmmQ8a4szPZR/pAYxV1uxvQIBCogIMAS2mHkFMn41AmNpd7H+Cw+V4kP3XfQRhhRKOwWketwa
	Qit36Ued9Fi5wUK/WgDy+SPps9TQObW5nsthfWx9FVMgNmwC4SvofU5tf8vM7p4C8I5nTsKpfMO
	oPR4LD3n6aZnA5s0zKfuGXfhrkzl7ibZl1NQ1kq1hcaT+rf50A7CXHybGU3NSC8LrCZKAF7XvmC
	9m86SjhtxyiQBmxSXe+RRTT92Py0ZbH1yWlZDJWPPiLNOdkiC3LVuV0abrul/tAgdt7dallT0Oz
	R89QCZlZ9sRUQhjsl/FJyPTdfH5/Y/y9c2blcvrDZETvCc3Wm5LwMJ2rOqmhAnl4BNh1guevPZr
	rWVZiqIqlI2nlzHfihyNUUTz1ijN6sU42rOjl/sXwKpa9ZI/81bjyozP0cWLKdMUkgw9a2uT+Vv
	ZSV/t0oiYM+HY3ey7+s0tuFJDRF41zoRQ6fbdOR6MiZKcmKCmF7+9J2vxuBGSn9ln/oNqH2AaTU
	a/xew59sNuPpFNfDUhTjptPqC25qpcmiqCzx2x9MmM7WCCgKuSLP6ZPAQ9IXlQpog3s=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr15535888f8f.33.1798117633274;
        Thu, 24 Dec 2026 05:07:13 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:13 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:49 +0400
Subject: [PATCH 4/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576
 EVB1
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
Message-Id: <20261224-rk3576-hdmi-supplies-v1-4-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=729; i=alchark@flipper.net;
 h=from:subject:message-id; bh=AyeFRfuoezOh5w7CKsmhdBF/X3mHUwHcYpJxEDHHLUk=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5/SXFaM3RvOPBywrXn1BmZZ5oOFtafxuDUlD7x
 +VXVk2J6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCq60wZ/qmn6JXeTou0+fTa3jg+juuzcmHyebnGTd9TL6z45m99W4vhf6RhgpD
 InwXb85aerfD/lykRvHu/0r7zeW8es3K/uZnuywMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HDMI/eDP TX PHY on RK3576 EVB1 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
index a9b27cdb2dfa..6ffd03771b01 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
@@ -410,6 +410,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1

