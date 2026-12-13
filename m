Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156290;
	b=srVsMtArMyLDyyPV30XPdkCV7nDUJR8uNXaU0CL62ylbI1wVJTHakC23z+a7RrerpiRY
	 vUzcjb1TW2lQyh15UNcq325/zElB58rre/6OJxBW744CNtLYkftNlbX2DjnagcMhpUd9T
	 cTkCpj/vgJ/dhsznqEPQoQy2NR6Rl3KB5fIIwHz77r6RDXR0rV+6gCPTkB1SYj7x7qUCQ
	 HmtCDnSKy1D83wagboIlnrURiXUawEeCJnR/Cka52pfUt6z6hSXJX+E2d+dHojiIZeLPW
	 gxcLqLE8xMZuqhAlsZfnb8rDnCzkkcsB/2YYXnqMlbHLHPBzQ8M4g3hyjm90XpvnPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156290;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
	b=eF4fdklZBZsTDfqm+FptJpixwna2mEmGV9jEfeEgjGIDPvRQVgDihXjn/xUnapJL7p5x
	 KP4ackgMkuoIadLlVlac0ujFQQdiHl5aoPOfrxPnOZJy2dJC7sl3lUKVviKA8KDvru7Yv
	 k+sF3OD3qkmd/DTR56aq+lfYJZ/Ipcmrd3Q/a3+P+GqApc4Pu9MQFSO8daxzUQeMHEWK+
	 Qtjsyc5uGRvVQrE9H3xbu8Muztapoiqj5dKUDZ4jca39U3OAKoc4dL1C2wteTaKcqaAxi
	 BjnmOhYRFkXNjIzMjjK3mIRwJiL2kMb76MzbAvI8NraeZgq+EQEJKR/vwkwji/UpayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C81606BF02
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C81606BF02
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18006575e9.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=AJsNDLZIpIxx7Q/lzZRKYwgBQ1V3f4+ZiMMAxze+yAO1VsmpDLpwpu56INhJzClzGR
         NOc4I4qEDQhbhiF9cL0LAqUxaXCEiaENxJNaFXUphqfajcklNxxOy6IbxIv4YLLatVIM
         hkREwHOwVmaGnhFjf8MJ9YSfRNOXfFboTjmApWprUCqxLMmTUsZZRXbJFmlQQrI+Y3cq
         qw4w9Hx+ygucvbZavACMOD/PU9dq8FPPLqUBo1ZqtGJQ5zCtgYVvNWKm8HaY2YCc7nnT
         wAar2HpktpNZePHmv41ocWvTXO34KqpWJhGHUaCqr5YjQIvc3t5Ss2ucBmk6HP+gLx8B
         8TpA==
X-Forwarded-Encrypted: i=1; AL+hErGbycTlmcHGtsiei/vz0aGIeht2cp1fZoElzKV7ALdrOixUSVFkLUEj9RU1Uy810YOdo8uJeDrj5pok@vger.kernel.org
X-Gm-Message-State: APuU4Z+WLHKLf9z6wFbE40xAWiYIPWY5biONamFEjNl5MpRET25B5hfO
	jUaa3mjPwzLvw3cFVhC8EAyJPK4LUho2/nmX+WGcRUWxVA2F9OZcpswfJMLcpP6I
X-Gm-Gg: AZFdTZdB5Q02ela3T05KZ4w0SFksEFrFZLYpmfj30RAA14K6Zu6t7S20ISXNbDoeLkl
	60ooUXPp5Vg/aPA5xpUx2cgJPKnq8x8ellkxe9dQ3wPFwdrF5k8N5SwU+ZuhRxt8bFemyn4RbMc
	BQN7m3tVvj2HPRgWg+gFVGEtKm2ssXcUh42c+wles+hQ2JRtZ7CevV+Tplw9AmARonIjPvY51Qn
	61a6H9iuoVlkIla7Ddpnx3SaAKHd/n3pcAGgaoutUOkgwpQZ0uJZhnNxgxvMwF1yjtmy7HXi9Is
	sN4ARRSvJLll1+lee12xJ3/sOGG6PQKsqlZGVWwjdD9mLnKzgffraU6Q25mMIyb3UzwGVjeBs59
	WqBS4gGEMhIutPJrM47aulpWBqiggbl+GwfCqwU/kJULkP/BtDCBK3oABfLDW5CNn2hHBUKMaJ+
	mlUTRSkCZkVKBpY5NjmkKcA6hqur/KqrChvsIGnsCm4s7pIlp7gNmIkYHwwoeMFaeLEwkdErV6G
	jmu2yJ5QOgtHcQ0gkJMWUgjIpYP5gkrxkiA6vF9i0RnRfCzW48otdjtCqWe/+0+yVRIjYKxbb/W
	ohDegHuHhphR1qP0PMKSb7ekOLOTOS01eTNA+kyxbZeCq5z1cb64JE0vmbpZsgM24gvFdcfTWze
	fgMJm6h53nSYkZVj8CxFSYqb98BbS+YPjSit7iAMuFRG2AA==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1

