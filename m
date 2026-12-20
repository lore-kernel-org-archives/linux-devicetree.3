Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781276;
	b=thVEUxi+/7IDivvwqTp46KrGMF9xHwWTChqClDTyFmu0PCRye5wsBf7op9GCF2NjaWR3
	 el9B5Cysj5AuiQNio2DeEYVa884cH8yB3VJl+f6Hl/ccnDlMKSTgWbgjLnbk0nygGBMEH
	 ibmqh/cQUDR2o12PhJeOsEPBIhiXBzut9/mIrOagGYTJGVzVwg8CQrVpreSLJumcTczAe
	 hypNtVDnVNFrV4JkgsApSWN06Pq/XSNzyu+0Pfy0yekrsOG4RzrO5e9ntZC7sIdz4So5V
	 RwJ1Rim6YsyrPbCTFApwPHIvtCZ6yh9DAQQ6SoJ6rprz44i0ysXjdgD4lHD1jXHNTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
	b=BXf7aF/Q7F17WymfKV6wq+O/yqA/yHF+z2UPZcmDHP+8hyT8Lh4gomY7lWLfE5s3jN1k
	 nsmZ6xGuUqGvvAagwHQzUKs33053v4xnHkpYcsW9RaJNd3L+5fPbUxsV5DLW3ml56q35B
	 8GHaxBRHueof15m1TW8nItCk4AuNNCIM7b+cbUZ2fhZLQvZ4JovYk55rNlnVWUN0d1ixT
	 YJ4j8U+aWv8I4azHZa6juANk2Z2FSqSs1kYRADO+7y8frK4NkJasSuXVms23OhbDrGoKv
	 232oYgh9UmmIX3ncnl61HEU5VzS2KsVMW3g+jnM0hIKPxZpXF3nGfsHS4ysSAHWW/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suIHsi7A;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDE2606A335
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDE2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suIHsi7A
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1250259eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 07:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781275; x=1798386075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=suIHsi7Aun8pHKWx9rBty5TufsbOleXjhvVFK57onlo4IHk4K76LbVNnFeAwWIt0yr
         Cn6ekVWA7HP6KiFClGO0hjaqKLxOm+R0TFcSMLrXSxeS6t0kDm1M9JrD5snMzglYL0iR
         ad9vayk5BQj/H56Oiw69xB3Fs3krYVJWFK0pfX9Wqhzy/rL5OUxneACrT49zohWPhpl2
         H4qFpNQQELkRgodfQ+k85spNCiHJBuKudfYfeAUSKEYKtrrjQmHmKb/ogVk73Eet5Mdp
         gJ6OlOIj/HwZFszuIoDvQjHT7m72umOrRM5ilUD9EWNs7NBm9jOHh9lttspqxVpsZZ8S
         Elbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781275; x=1798386075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBZ03IkAplKOoBPMSDRPec06VvJu2Dk0prxJQty34Z0=;
        b=AyEpAegSOwTTzHosf/VGSpWHX7oJ9/6QakmFw2ICesgkMz6B72+tViM+mWMjVR01kB
         GZC1aSGm/BQi0cGP64EG8faxMxVaiy1y3IdTs3wqRu2kEaKXPOJmpF8BMR3DknNCyyql
         N49iua/2NLCe5igR4f3PpjyhEka3CuCpb9bqSH2UgF+Jev6Fk8OvfwKlljUjR3mpGgqL
         QNMXxK4aM+XS42BJZm6l3AB3xCRoZbk/InqJQ4mlMk0Q/JzqZ91wpFAV8o151FMlEAMW
         ZyWEPijOhU8uendwB1wWblRhfyoL8YGdJ235nnmKx1Fr++nmqdzUeBGIkKlAHsMFcqGw
         Jjog==
X-Forwarded-Encrypted: i=1; AL+hErEwO8LvoyrPF10vULQ0HaS0jjAfaCl8BJaSHvUP8g4W+DtufpsmxzRnCqsOEzHG9r7FVBPYhR2EijHx@vger.kernel.org
X-Gm-Message-State: AB4q+uFt5OceMO3KbUqKtY7qpSCP6lSbWX13w57lcU6faohzbk/dRA55
	rVbsEMrJDCFcrun2pEaw7kVhPHuoZHjsNtRWYu0wz4RdnRcbXZeu/2LD
X-Gm-Gg: AZFdTZeqSuOAFjXtUVOLVHlzTaGbIc8lDY1Ei0FuKjSmcENM339GmtUB9jfgOBINUcZ
	rVnFJbe+MiJxma1GDDURsruNJEx1rg59vIqXPJeFDSfPZYdXeDwGTpyaVlBEpW1WQ/aB4jYAy1b
	kpBK5HNkSQ0Ow5FgFiIUdrCxhxw2b/p3HsOnwyo7X2Us/8U78xDF4VUTCW1+DwGZ/GQhU5UN1sx
	mOjl04U57ZmKoYbqF9n0SbUs8S6BI916PzmDJL08ncmDTwq/ywLQi14324iiuV0crX4XDDT5uUf
	iUXWe0GmsEQP3alxGULWHorY0EdvoYHfbCHOtyS0MneWzPWDkFjMuJyA7ulNCL2ULrcUpx4ztYl
	G9dA7j7vpo04XJlr6ajM8zUVNIV6y9hGsjOuYJy7cZgxnGq/myaIZ7jkzsfmTVqgkb67qbSXv4L
	d5YC4uf64bYNWid7jk7e09wmPa+YMetz5Zp+xz6y8ybi+Q9k7fEbLoEY/aAV1ZXZuVFFV30wKQM
	1hBQhJO8Cpn7OGHeOcBqZI5S0oSKSmJBdBpnr8MBykuSspebpDyKPmdhDACXZCYEIuo37DR9LmY
	noFH2MZCR/f9to3nEQGOWWh9hDD59Xp99bkLm73GV59KMSqgg6YRSqKq/lPOPIj9082kPnC9ulY
	BIeci89C+hb0y18AZaHy3
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr6423200eec.10.1797781275166;
        Sun, 20 Dec 2026 07:41:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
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
Subject: [PATCH v5 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Sun, 20 Dec 2026 15:40:52 +0000
Message-ID: <20261220154055.2545623-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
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
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- Drop Vladislav's Tested-by, which was not given for this patch
  (Krzysztof)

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

