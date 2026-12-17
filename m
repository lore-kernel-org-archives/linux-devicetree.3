Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528256;
	b=rtbHYduaTmkqTMUy0HdQwwllXe9nLxpvkmHdYEPKEjYL03i5iWRYzPkPEzg+VJSSIsxn
	 eH/yxObdpC/uCGq2ynMcQVJod5h7/c/eunvNqCijj9+9vTyYDZ17riPr0HLnFBo8LdFMn
	 STOJl6NL50k4+7JqpEBK57m4hdIWuQdjxEcmI3VCMvpENig6+f+g0wAwngpR3RrvHgWjs
	 qkA6RomL8Co/EzOWoCue/1Fupe0qRnNkyaPELLt00S5luCvM5aa7Y4P40ZRwHqAlV+JoY
	 kBNiItG1iOdz0BvjushrjHeJ4RRVrr9pvFcCMYtF3PlRn2O1m5CDBGlHv/yZCRpQm2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
	b=QBw0WiYY6OlDffFtoIMQbqyAfxEkWop5fAGXwrZgn7xo+SPkXyet3woc39gx/qfU9PpB
	 8rWedjBI2+nyuSNuX9CH9MzgPhH6xGJbiTsTK0ehqIhUREec49vyOeqkyLId9yvV4aLa1
	 CD0tBhRdqN6ZxF+OPEmbbNIPVbXQe/fp8Y4Z4RhNqdmshtL63I9AJqc0pvMrk5dDWAMJM
	 bFBZC2k5ia1j5a45rj2GF/AM14U97Q5xsS4j/SxKx6mdhQRpqUFM5i74HYB1bLM77KmjI
	 tXV7sVgEcP7yqKUzRLaZQ5IETfFREOPLCUKLPt/MtA2WdUJ51AAyfUug5U580BQ5Ukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=YfKPMAhZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9459E606A6A7
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9459E606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=YfKPMAhZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8412035e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528254; x=1798133054; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
        b=YfKPMAhZSh5j/2e7QkTYi0cl/s9bgClUG0K5xKKNY1Sq1eV/rh+sNW1qOCeoB4w+NM
         /wPo+rj/N79+6rnTpSdL1/oujUN1xrM2nAbrM4mxTOi1eHZnGXYcepZR81PQ0QqIwl/d
         qXnUfpRmG8lZNlbUKhFnvF4fCwXjynoVYnOte68zTLvb7cArzl+f+oeR8OIMZT6eeLnY
         TFPizLPdymOltoPxqr1mjBFAJCRjNeQvTmes+fEWh0opaoXND0BDbVH6TEhupVFHcvEK
         L7iQEsNTQWYtu+q6A/C7bqNH+RYOrKbG1cgmGk2uiealz7A3IYvSQUPLnMWJr+gbl/+5
         3clw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528254; x=1798133054;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AtXBQRL+pLzV4c1zy3tJ37M8yVkm+nXGWzAokHNjGQE=;
        b=burXIGzcY+ukLHwp1M5OIs45Xe8u1luaHDQQcPx9w9XA4QkJOVli8iLpC789hWn4dB
         PNTfhbegGkY6xgqBCEau5StqLvlrsA0jjczz/d6YlYeGBPElYAfRztGIzHp74Eenda1v
         3ITJ1ZFZ4RjkzZ/M2y69T0OM86NJ4hoLGYd71rXXIoHxzfMi6vcx7nuh8Mhdv7IpYJ2z
         1QGnwhiCfEWOaF4rUGn5MUAN6ERH08gYkA3X7Aw/ap2WNc+0gCAsVb/bnCgjsYkneUWY
         ws6/RohrKhAGQ/nwa8jjpVTOv+EXO977+qMvK7Tp/rrg1IDsSje+fomKwj5qoYw85hte
         tYfw==
X-Forwarded-Encrypted: i=1; AL+hErE/vLF5tzVZLB7pwpVGtZknnjrFWWH9yMM1ijVmCkbFf9Pi5moHODsAfHpcpX5lro3n2yDRehII9/Q4@vger.kernel.org
X-Gm-Message-State: AB4q+uHiyGTR3C2rVN6s8b6Cv2AKiy6Un3a3oXMCTrhKqQCwbVH1agSf
	hcVS+ym1XsPyMfMNxvwdEdCdLVC5WTBuE6fEIfjNqz6Vu1OPMLQPSPiznMKjhc9mGA==
X-Gm-Gg: AZFdTZdigIunh1aSlTOKMJQi9meaclnDpUR5iogmcykBRbac+Eboiu2e4wCVFVmNM+h
	/EaInWjwMJIQoCaxgANUiM5lUmd1jIioHJ6j5mmTsOe15QD0phHcHKhonogKG0APmowQUo4wExf
	6W80l7C4BETGbnYADj6+6PJTCZc1tVR0+dWiMP/njLu1VXeVROVs0tYRMmqGl4CQgYoqFxtk65u
	domH1+K814v2+OcCd6tlytEEwHF1kJioGun5f5bQbRdZzHx54iK+bQdqhQ5eYfYYLzUHZNuSoO5
	KahiMMs4JiviaM+71T59IYhA1zbAji0/yeSsr6CViY0XP93ZX3ac06YB23JmhEIKPCnTRAxnv01
	PszUUNXgErIdxtJhdh98+I2HkngMhOOGxHMR00V3buP4IHaG6v2Q0aoQQgBo17mRayHz/z2399h
	I121oVDzRMpkPXD4Rb23+m4zbBD8swba4qSKwyXXgUQf+7v/Sjiw8v/PcjceUpcDWi7kvjcAnHC
	MEWE6gaXO9p6TruoNzVqK8Ag/M+8lC6a2K4kCEZpUk6Cc3jO8OfDPwj+yKWUhZ+MKxTQmrDRZuD
	/6YeRl4GXM3zh4fnFDhpiDbLhBkp3fjiTSxZIn92mV6vyhwng1M29dBddDno
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr48378975e9.8.1797528253965;
        Thu, 17 Dec 2026 09:24:13 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:13 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:41 +0100
Subject: [PATCH net-next v4 6/6] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261217-umac-v4-6-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=sMQkoFWZJpOX+kLFn+/TOsS7Xo8xu33+2Tf2vGa2jn8=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqtOUm3DkiWpNg14nK9ZRlFTwoHoHqASKz81
 Go8O5+ui1yJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQarQAKCRBimpLMgN6T
 y3OdD/49jZrpnk5OiXgSdv+jxLRLTDLzdEcDXxGJBNrfKNxxN31o+KobkrAqSDdEpZYrUrjNfGJ
 XYzK4bkY5p5b84mabSFW3MAIrmJ7xYLMARAXD7mQPSGG5boeRt+Jbgc2H7+jD2tCFhhtFRHR/BC
 vT1ZoIp51aG/1mycSrQska2HpxilX0zj7l6N4tOfWvobfX34e5FjS64/H62eYGD8haa0rtL80/r
 kr3I4fJDrTkgGpZlzMrmPuCSFa0Ijd227PCcDkRMHN6RTuG179wM2JhY5ci3Th41a8tguwESlPB
 TeVxQkafoDBEGOxf3JjbIts+QpPeKiS9XZY/SwKYvHxdux5OPH9nVlkxSAsP4NHA2WjqGVbIkm8
 mK2ufijG+xFgACMQ4qJBBaRj5UthHUUkFrhBKLjhlwH/1jgopUmB5iefeIcqq/F55/EHbNZ2zSU
 LbXqhd/upBZLug1uVJaTsDpcXN/Md213/SIOxN2Dq1hswFMiMNNP93v04qCvRj72IfeFCAF+BLp
 Rxe0kPnqcENZXVFA0JrWtN09akKBbpUiPNhf+TCY4Htza+76FHs6RE9iGmzHq/kVjU0Z8z3kGCy
 ARutTB9ZRxERqgyHz69E1xRWXDQRIUES4Qvwf8z+CWdMZULP1VhMIE+URZrpIVF+VqrexRAcyGC
 mjrmOUXkp18orCg==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index cdbc1350ce8c..46062862e37b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12290,6 +12290,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.1

