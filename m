Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117622;
	b=LNgnmohFcCHzZpPsw4BYTv5KxfXivzSKVijj0qwCKpyMhkn3vKgQaeMVfl+5zP1T4Gt0
	 Mv/xym4rmdAS4mql39xQfISifcyDx03ylq831lsaB8q+KsRqQbvfOa069Ia3dPbK8CqLk
	 pfDCXogPwsd6MyCmAdAJ8ZI8sWbStElWp9eewZAfUGsDJ97iJUK1xLD8Lktr+ElOfqe7X
	 dN6FziNIYhnVLN1kb/GHl35V6zMFJt70wbRuWQP2GgIeRdaPO7oQShRwa2iwK/L4qPt/f
	 Mt6cb3h0Rch95biczaw72HOCu9HALivchN0BXkeDEwl4NuuvrYUEXSojzDKNcNtAXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
	b=FBAroiHpyoAohEt7ly3RWfkfKn/GRM5pie4ULJcuCMa2syjj7hiGX6OvvhlM2Am3/kh5
	 UthbmwWzHXkEZHZcDtyjXF06wDAqe5Fx3xxHwj3tL99aefyW6xInGa8H7Sj6S2CcGMTvw
	 HBwi8BLBaLriZ9FuntvBaljJ+WIynAHBDspViwV7vxoxPoRnH8ZERYUtGTug3CKVgC/K+
	 Gu0sF86fnQ0LlsDlPmQd1Z8XCYOt+fT+TAChUpst96Sn6dMZP2JpB3wmbFuMuF8hrQBPD
	 5TyUQM2NLvL+6IDxJgCrbh9sQSTGyYUezUC0mrG/IvjVD23Vq/tI91ZGdHEYumAk/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OPOMNw5L;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04836606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04836606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OPOMNw5L
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso24972385e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117620; x=1798722420; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
        b=OPOMNw5LwK/lGtjXg3felPiiLRsr8owYv8R0E7T72bLnsqJRc4unnSGswyA1KEwkG6
         MElGPXKxpAVEd8wL8fO+Z1afu8qKpmb79qB/po38G01e/lrCWORQQCc0xSqcS1/RxJFW
         Dzh8oXn+iTsSSQNumQN0ekiMTo4WFhCqdnBmmHEpH7DDUqILf21s8LZL1gLXhImlaTus
         MpIruZY2Q/aboeN7wYegn88rGZnm64IZIJa1NqmHA3BiHw3kD9iNgHljvnR/vK5kHURP
         rTInpMfn0n/+hOWnmuk1GeOIkGbcl5wcvL54NlVVcyfffAPYoRPgmRr2G3SbFWXhv+rG
         3tuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117620; x=1798722420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
        b=M+FXK+t4BpEuvbsGwqAdEkfrbFHanAauzPV1Ih2umdDkMPzwrgH7Ya7nzSFt14Qrbt
         H/YuopS2cAcD2/MbTlazNhfIdodSPDlUtce73JrxxtN4SPe7FMyrh26Zxj5LQbTejC3g
         VIZxWq3YMKlLK9eeo/6P6Y3I5qX0w+0qws9HhpXldjcUaSN+tKvQgXjSKcRj27a/evoy
         M0UVHwv/n9xDc7Xc881SgA4rz/LG4fYgQjheTJBU5AM09+S3lB5bSljZQCWe7OcujKPl
         PuITrUZ3pmSEoP47FUH4nbJeD6NcTFzWeGeTB3jByCUieKzOJZRS+k5l5fSfI+JKHpKD
         294w==
X-Forwarded-Encrypted: i=1; AL+hErF4j8umOKyyWQ6MOpFsx/etldk2ZBV4YBeV3Wz6D2iU8MeV6O0H6acb4nLxMWyRWhKzkax64WOIuT+f@vger.kernel.org
X-Gm-Message-State: AB4q+uFPG7xcRLNwx37eVJchgsQbsMhNT5YLyi7oq6dqhrKiwoIrRDLj
	NVzB1XVXX3veEhd7p46gBswvNoPhDH/RI/UJRxS30octylD6T5ybY/Evf/YbDqAvrZY=
X-Gm-Gg: AZFdTZcCfvaphtvQbAzFvFcHPZKkqS7Wb2mItaCJbIJ3tojMq1sbLguYOhD+E86Lvlt
	Detzi7MWb6PQAZEI5sFak3FD0IfSO/1cDkFjnEPWkaG2RTjk7M4bkVhs+uJioiVmdzo+xdjwmhn
	qjXgoS9IBTn/IozHV0xCL+WZektdRCabC5dlgfi6GOKTxcU9N1NWFlQlRGCrxxW6Z1sPnVPsL1T
	9Rgw30lmVxpuhXHbTILdzt5nyeVHKWO5Xpy7kNnGGFGsw1VGTwVt8yte95PJAEfiP46rvKj8iUn
	SPYew2aAlbwhHFSYQOgwvgvVgrqEIbDIFh3PkRMcSihH6LW18XksyDQ6zChCNRtZ83Xt2cmh3xw
	s2eUaptDQaThZAV6nFSaNsNisM4JPuzl5F3oiqEgLWGuMs1fH4GDfa5BSHe+Aah1CRXcnOLuGDp
	wYsEOH7k8fecYuyRTdddRdcS4+7rPRH3CD3uM2ao804w0VFoHHzU3hvSpwNH+h4sjwzbwcetPTs
	XQ9PIGbb7Bryk1kZnxpyHQqMI+Lb4kpYYP7m4uJUvGfzopDT6m3UDaVulNxPS+4u2C8Hw0BLCge
	abl23veWdJIxnSLgU3D81K4tRL9gytoG+ErS5Zw5Q7noelgZNPUakKM30Mk52LNYomo=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id 5b1f17b1804b1-4bdcce21d0dmr157789905e9.1.1798117620423;
        Thu, 24 Dec 2026 05:07:00 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:00 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:46 +0400
Subject: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add
 supplies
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
Message-Id: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1827; i=alchark@flipper.net;
 h=from:subject:message-id; bh=PRtOLUds8f+0KMTfQkSnEGkmgdszyI1pUUxCTRzZ1HI=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrxm5/a/8OHDcf0Upe7jTNkd52qiX3DwCwbt3s4ks
 PGt8PPejoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY68yXDX/EtSS/Zv+6NEKj4oB6jKlfZEJostajtwYaMHoZXJk/UzRn+cGxTEjT
 gic/m8DezXvPrfYdVWKyGG4/qd9WlXqJtZ4w4AQ==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HDMI/eDP TX PHY on RK3588 and RK3576 has two supply domains: a 0.75V
one feeding its digital and analog parts, and a 1.8V one feeding its
common and I/O parts. Boards typically power them from switchable PMIC
regulators, so they can be controlled at runtime.

Describe both supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 .../devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
index 7a307f45cdec..70233e923d1d 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
@@ -46,6 +46,17 @@ properties:
     minItems: 4
     maxItems: 7
 
+  avdd-0v75-supply:
+    description:
+      Supply for the 0.75V digital and analog power pins of the PHY, i.e.
+      VDD_0V75 and AVDD_0V75 on RK3588, AVDDD0V75 and AVDDC0V75 on RK3576.
+
+  vddio-1v8-supply:
+    description:
+      Supply for the 1.8V common and I/O power pins of the PHY, i.e.
+      VDD_CMN_1V8 and VDD_IO_1V8 on RK3588, AVDDCMN1V8 and AVDDIO1V8 on
+      RK3576.
+
   rockchip,grf:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: Some PHY related data is accessed through GRF regs.
@@ -115,6 +126,8 @@ examples:
                  <&cru SRST_HDPTX0_LANE>, <&cru SRST_HDPTX0_ROPLL>,
                  <&cru SRST_HDPTX0_LCPLL>;
         reset-names = "phy", "apb", "init", "cmn", "lane", "ropll", "lcpll";
+        avdd-0v75-supply = <&avdd_0v75_s0>;
+        vddio-1v8-supply = <&avcc_1v8_s0>;
         rockchip,grf = <&hdptxphy_grf>;
       };
     };

-- 
2.56.1

