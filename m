Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749195;
	b=N5KnKq0rc0oxn9e4Wv15D/xcgnXJHaBIA+kssWS568jxmqvCA+OHSpOwyTT5u0PkHrFf
	 b2wPShcIPS9YeGOqhVTEmh+8BAq9JxwJeTgR1eDw3cutxIp9YDUBLBi3BbCT0uvmIYxkE
	 jA5/XWNyp6g57CgNIFZOcjHFTUNQ+FNluNq64fH4Ju2U6n5PK0+GGDPGMyP+Vvdl/G//G
	 iWTEwV89FxJZnGrkVKAbyMnquMul3GrozmIG9AqlY8nIovM6uJXlo4X/BYbl9vrY4QLn9
	 6WaUznorZ3wO9A4Q9TJqsTjz6Ewd25wg7uRjUyTNJjPfIMir8GbVC4kkqwQDwd1KV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
	b=shWiBqngTI45PHFYiIuXnY/Iisv9AEjbsPwjbOtqIyETuE7sceyTdzV8mO8w4wAaRA3p
	 Z8lvtd6F+QydkPF/x+1pVrkpNqvyY1VU7ltxU/eUfZRf8vP38KDYYJeWnqyD9gU9DI30H
	 M8VikgZBYeHq/TYA336K5Qa146BW5Sw2bkH2+cU632xZrsITgaKZqCSc6QsUCx6y+z/gq
	 KYk/W5dBQ0tzuQqxsgHt4ZaBqz9H6Iugd8bFbLUVGDicxf4lqmDYQFrLx1fRGkzLMhpAc
	 Qt2plUlSnJl1NJ3CmPjAcC0y8DygBRH/9HbExnlZ9OKi02gHVPFvrOV/yuynjsmoLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y11UgohS;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADFB606A33E
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADFB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y11UgohS
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so9729929eec.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749194; x=1797353994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=Y11UgohSUtogNjfWy0SA11mmav6vHJ4gcmmaq3ynpw9bTJPZ3cck4TYpNUGmf9+rlZ
         CNSq4h3m4f3VFGjPoqvlmjem67HKCQRXpRJmBSRP6owZFECQJjmqYusOjbvotXFK7Yju
         +LkSXaKC/oUzWbZB+X/mseWSSOPvjjyN4ZUZ8HEESzEVTdjFrXCzA5Ucwdh6wm+vc+24
         6br6Ivm04Bho+qMisQNquAFiumE+9CsVDHAz3YrN3qvJWv16X7QzqaX7hbCUsrRng12Q
         UNKwx3SjiSqnmRaQMJBdqUiUhhn5eJ0ys6FltapftgnW/CAhd0ce6y1oOO/ghsAIGLKK
         RxBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749194; x=1797353994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=v9276aL39Eofihoq6M2T5kUNZBv1Ml7a5YFV+ti2/EKzkCN8sGFX/B77QOT4r0VaZT
         N4N7L0qfSdXqqUiIfB6NgkUxil3MZASuM7gRPrDwEYjEMippdJtUt+h1qeGi0eDUD8Zl
         CzfZLUwsWXnX+0YKwPRyB5XpiFtLSsTvTzXDhrOylgRAjlmp0FF+nsIAmnKVhr4Zou6b
         Q/I94+pAkSOV81WM0qloavV7g0jddLFA3YnpUJaHbTDPWhU3ugbJAPQoOeW6ow4SB7Vd
         lm4et2xRm0ELj6ZLlYxR77y58am+BtpjSpCqvVCVFzr/DTr9uHLJ4nkjMuSvN3krfy4p
         Tstw==
X-Forwarded-Encrypted: i=1; AL+hErFEGD0FQN6Oy9nNn9hwOaFMo78i6/vLpJ9bKcmJtDz1YwE3rtmXndhkZcGEkOEybGTKU8HVM/kydKaH@vger.kernel.org
X-Gm-Message-State: AB4q+uHRWM/ernFAZBuRI1FOal1JFJZGNjLMVa9oKX7SuxokCjwG6Ftg
	kKjc2xJY/FDn8LOPRSk4lD47oPMFCRkbH05bppVIn3J/mVl/d8nHenll
X-Gm-Gg: AZFdTZfzaDeTgk1mjIR8KPH7wxSSNZvsVj2IOn7Smd7z2UoVWYSoLOaHy3SF20u7anG
	keCNUcISht7u95ChqN26oOtR6UaarcTuku2Vls6wuXlLDCibeVVBdRHGFlhAiTYCCpwqm4QjAv+
	n7iTxOmdirnpWhumPWu7UcjMKAPrp6bEtu0u2L9XYfyv9UFuvp8UffiXTSYjeLiq6wCl+v7yoVW
	KBVGaaZZdw/aKC4Wumu8XcagPjGL6HhX5J8sNmCYEq8N3PBXeaZQOs8k3pN6xCLa8QFha+J8crJ
	PqW0i/0b1lxOy73WskuXI+ZMYTbbt/LxkYXTMtxL/tNm4SbFURX9mHPzhXBAYCNqLiQ4PrsJMzF
	Njxs69jj1VJSMacjvtrXt805bY1qB2UepcX88nxyfjR+v3etx8iIBWDtQyhnmF5k3nyPV6GH34P
	sqiPt0wRumBXweoPqccC6k9waP8pVc8bShZj/CrSxKQ4kTOrYaCeMmSDxfyX2b9I/TyEKfsbdCh
	PAQOuAc4WJoDR+MNdQVzNwJp0yQY+l8aEb1KkPZF8QUNBcrLp9tggPtN218NwGczAxG7b5iyXf2
	EY3Ka0U61l0W6eVEdn0NX7h9q6zsbdHQzTBvrVPEhN1rqAhSLf5hR8BuRMzOc5r1UlYG1rGTu10
	=
X-Received: by 2002:a05:693c:8641:20b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389bc520f3amr96420eec.15.1796749193579;
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Tue,  8 Dec 2026 16:59:45 +0000
Message-ID: <20261208165948.1280063-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatibles for the general register files of the Rockchip
RV1106: the main GRF, and the per-bank GPIO IOC blocks used by the pin
controller.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Vladislav Leonov <vlad@zlab.su>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Use a separate compatible for each GPIO IOC block, since their
  register layouts differ

Changes in v2:
- Drop the grf-cru clock-controller child and use the syscon-only
  group for the main GRF, since the CRU now provides the MMC phase
  clocks
- Use a single gpio-ioc compatible for the per-bank IOC blocks in
  place of the ioc and pmuioc regions

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..e9009c219 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -65,6 +65,12 @@ properties:
               - rockchip,rk3588-vo1-grf
               - rockchip,rk3588-vop-grf
               - rockchip,rv1103b-ioc
+              - rockchip,rv1106-gpio0-ioc
+              - rockchip,rv1106-gpio1-ioc
+              - rockchip,rv1106-gpio2-ioc
+              - rockchip,rv1106-gpio3-ioc
+              - rockchip,rv1106-gpio4-ioc
+              - rockchip,rv1106-grf
               - rockchip,rv1108-usbgrf
           - const: syscon
       - items:
-- 
2.56.1

