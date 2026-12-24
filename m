Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117639;
	b=t5ej9JYiTI63j44r7xhMPK70ZDR9gYdgVUsU+JLmIQJLUvrpOd5QZjsroBwQcui4Nl1a
	 DB1vm2+kRTkDW4jyPX6Eb7dCo7nis2o9OCLproH9juiYOPN14pxol8v6PHqqhECsZZouf
	 ZqU7kgH9Ue6MihD4LciXBLGYNW9rriMDDfYmcuVKn05ffVCIaGSa0JgcyKWrpsgfFjmCw
	 PjrpmkwTWmd9hx7DRgqpYJuOjB69ldEmejDG0T63q2i40dg+qRXh37GTGXi+H+IvhmHFB
	 vBD82RrsvLo+zmBzb5t5vcWAxujs9PpNDJd56liUZaES2dDk8A5JrbOX4jSgDy54cOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
	b=yR0s4xZz0oUBGqRWHGnp7F2UHuSPRCbQXlLoNtKZyPu8KyGYiQrQUlwC+m5gSvCgXKPw
	 EO4FLIbjhUaWVt7bkQ5dk4R9KSX5sZIazJVHbAVXL1pZQJzN+B7ySu0XvuYIgG+NoeMTP
	 yyvcmC64mIS550OPdpXTYgwncvUJKVUsX9mzGc6Y1S/fnkV2lSvNDB/LyMHPbuGokD2fb
	 qq5CIg3duWimzl4KAqXdlta03uUFBPMIfttLKxEvTggG29IloXFGV5kkCmt065oCjUT/s
	 NerkiI+rAiHthU8le9BSgk4y3yY5vS6vTIrZjcIVYl3u4wsXNePjrcbv0tngJKQ0Dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FT8keLN5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C83606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=FT8keLN5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1732627f8f.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117637; x=1798722437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
        b=FT8keLN5FKA3nrH5woJU24rA4oLHX++OlzXU+7Lr8zowsarSp69qbkY7K4CCbyYj4W
         akNjlBS2T8O+pImryIjXQ9EZHISyPcUi1anCsKqP4PrJm64/Ux0Yg4tfJ5fY7+NM2+qO
         KUo3qvMvu0sWXHwW5kCx1Hv+3fQq15h4usYEPKfF5d5LmJJqlrGLKRi0z4tgzBBi6im9
         dPfPcoDHgZ5N3aNtW0PB8DhSDktwgBkkK+m7L+i0KjpEt5erdKFVUVRlAX8/vSQenN4x
         xuaFfPdIQgn6gtr8O6Gy5c88RODjw8ngprb8NzeN46A06+CIMPkKI1t9LGgG9ENJGZSC
         PNsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117637; x=1798722437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
        b=l3e5J8HgmQ2BGTHmSV+rdvgZRC6CkQlQ6696rTFhhaJQg4yd8glaU5T0joICiI8Ny1
         35+oWPsgCsD/IQSZO3r7Oay4kIxqm6sq9ZFXJDB5Dq2bbcLmqmM+Ef34+a2Iz6EL/8Ju
         uBoJoVx/RFSowyQJbcoBIaSJDbsDHx8gLoLQ9jjb1wyCM5qjl8Sqhz2jvyLb2JnlSy4Q
         sIY3IYwehzXhxs4LJrzsTl/tiebEuvBw80sSV4yvfKtL6gH4Wje/r/lDNWb3KN40Q7n0
         kv3otpQVg56pX7YCIGQhX1idAlFQP+cyD3jnlczIPzEkZb7ZbeZTUGUxro7Q0I6NL5hL
         nlyg==
X-Forwarded-Encrypted: i=1; AL+hErES1At0MYloPqZTI+43MKgBdldUrB58PF7ccK7/HIpBKndqijU27DczFlnIqfgvavO3Y2qhHLlHsJF5@vger.kernel.org
X-Gm-Message-State: AB4q+uGuccXO+2unt0pXq40CgtxUbIefonHQRyfuuwDyucOyFfU3SbVc
	0ZA7NtycqytAJ+xSVgHLYehWOmfiqKOGzNiZjV3j1vzU+MbaRJvkNtpC++DjkTPPeiw=
X-Gm-Gg: AZFdTZcpcSktkU0hTiqkHqD8WIpuXnNnfCHvJMhdhL4FcLcxjnGoDQ01DHXKhwrxSo0
	69mD1x07P+FGxuWRafvclZdQ6XdwGlqODGGJZ5OCsJVPcbxgKiqWwHCgVQaBisf0X/GJN7arKAN
	Ye+L4K8JQIYgf1ewfiu3Ng69TrEFd1J2y8g0xG950lnw9+WhfabeJTHLYsbL/BFERDDhOL9NROh
	nSCMzEKYOZhPeCpQ04Ayn8vARSLJydKaiZMXFpyiAPHkx3LSMo9ozj8TEFw35qjNMJomx7ZqG4m
	h5GjK/gSqXgHgTR72Vj/4f+RJTAV/Fhoey7WgFHayAVxoXBBy18a2wwS4JzuXToRSKnS1DFoXvk
	vuM4KYKtyz+d2vHRvM3Ed1H5Gb4/s2DL5o8Qt5Ad3Y0PeSTUryDCgyi+2B4cphHKb3Ujfs2voCh
	1f5uSkmLtJk3QpsM88OCKuRorArRae8q6Uxhrn6nvaBkg1UGsN7G8xMft+iRWjKK6vkBMKv1bFF
	h8hPtTC9BaepbzRl7ueRiAFCKBYC3zdRmv2Slb4ZrYjtE8uTIQ7FRqZpd/5sGqExbpkITeogLnl
	tNghbiDLE2EifqMTDH6xYjHk9H66UqcHTZIg+s8wzpygCo7uAIgQfhscwOMKfziyldj374CQnwA
	ZGMCY9mFObEqg
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id ffacd0b85a97d-4effbcc8640mr14498160f8f.25.1798117637290;
        Thu, 24 Dec 2026 05:07:17 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:50 +0400
Subject: [PATCH 5/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576
 EVB2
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
Message-Id: <20261224-rk3576-hdmi-supplies-v1-5-de2670cf7eb9@flipper.net>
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
 h=from:subject:message-id; bh=d21QaPM3uPRoqI4HQvIXbsgxVEz2xpUmDZzxU3Z3nsY=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryZ9KDSK0krL/Zwy5/4x/dn+Tw802IvVWKx1Smf9
 ZbkmjLDjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6pZ3hv/9a/s7ft3sPb3A3+aXd96/8XfhR9Tm9SseufC0XW2yQO4OR4W2PUWy
 t3dfpF5kc2I2VOxnatul7be8KsHrawJ+luPEKAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HDMI/eDP TX PHY on RK3576 EVB2 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
index dfc756d5ec5e..ecd55c5d93c1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
@@ -398,6 +398,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1

