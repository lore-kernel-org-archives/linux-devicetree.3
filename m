Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330979;
	b=TVtOEbCeT2BD0/2M22HvtteRUMWt1Ujb7QVy6z3Xuy3zaiSqlP8ssQ1Kb/0GyZQLePDh
	 VJmMGW12QeKffVe6CMA60SvuS9+Kz9Mwd83DrAf+9p3vahbmkpEY0CFrsAPBI6KIMWNp9
	 T80Uxz11LFu14HOYgP/JAwI48RsPiUv6kciJkFHH4fAkxoh3bo7cfx+fU4r1QCkFciSNY
	 XDJGrE1YAG8iMeGpIgXCMGoklQz95UGWlDbJEzhIxlcKN/gV9ZSj342sI4yEE2mYhyg8v
	 tr8rlvYJ0W8/bCAseT0/uX2EM48xygutR8z53XQTTCMR2HhBNNuVFV2EfWxtSPgVl4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330979;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
	b=T4dm7LclLNSJH8blUv9LlS+OnJF1wOZ/WFqjrech1KsvwdUQOLRsl7zcR22unA4naEuR
	 sodbuN2GVy36aSJW1OVJXbAdRpa7bwhGqYrtCwb15MSromCe1jJyVJ3g41KM3E+fFn9ML
	 mZBiV5AMDWk1Sp2yCrT5Inpq/iVKnP15SudRXAeEUfqh+4nG2K+rlDnqGEJaHM6/VnaVD
	 wv+D1n41bfwvVijIa87gACPtffjNQE4NQBi6WiOV15HJ3tDtEHV2urRf3piOLCWZxNXsz
	 pYYY4nLYu4Qdnn/42yHdG5M/DN7MqVdIfVnyZv9jAB20o4PYTFu2VSVKezbb3mtmk3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1350606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1350606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so312234f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330977; x=1797935777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
        b=vP56/rlwI+xE6aWlp8P8jNa/BT5wUlFIamiElodSPuy2vg+rXNWXNeSvvpNzD2oH+d
         eXSawPnixC5MF8kzLqVni95rSxxZVM+vxe2PdVXifsCtEPkuk4aIturVLU3PrYsXGt9C
         XJlMp42jD5Q/UdawY5/QJraPI+dbohFmumLGWMt55gO3paEeq0/aYWonkN/pso7XIJiN
         Lvk6YJ1dU2mhe4bELUX++R0VEHIr+iMzf3Y6eBqruI7sJr7DKm6HXOB2BQgzr2Gz8Nd1
         YZvmbswj/HGCaQZEAfsFjKSCufDx2yHYDRyJrXIqH2QXYZYA+qeJ6nzw3xP5Kfrwpwh/
         beMg==
X-Forwarded-Encrypted: i=1; AL+hErElMhNECRZZNaStL8WPLOe70EuCcnYdrN8b8bLh6BIEaBCEKivSclU/BzLg1fWIaS8WVS1LFYGSqqS3@vger.kernel.org
X-Gm-Message-State: AB4q+uG9mGz0hEaMHXA1EC93bddpWta90comuClPgkNoOFb/h4FK+qOp
	mKm802Rd9IQkoygM6r+vSV8D9Dil1X4Hl23IiXTw/uv8SGSvkc28q0Lg
X-Gm-Gg: AZFdTZeoOuu2z1E0atSK7WZntUWvLGLLOztWeMSmLSNWJlRotbq1+g6WMLpx71Hbnuq
	IYZgvEmm6cJpd4+anb2+9BWdXscG4EQ+QYHtOWq8GhtoyhA05HFLuHZ7c0olZaq3ef7qqmkEBXN
	SFWdTbK2AnFz4Iyrjj5XDD9OX5fvJrfj7vYdbKO17ajbAEnUoUZb9ZgedKhCbOwxPx2VBSdS5Ts
	zZTpb72Ze7qYnUYKeXyNBjmC2OlFqfRBpniJScwXlIWzUEWDxS2KatlmU69ygXz7IwwQOzeC5OK
	k5oOO8Ro9zJf6JMx8f3J6NqP6k+dBnY8Otp+exUmn/bpgZ3uGRIQQdlEVSGEap/GzqpzGj39riL
	yF2PsEjxlg86JyTQ5U4UuUiobq5Xy4mF1cKcSKKH/S6gJVjrIoaT2rX4zIMSNnXkrIAKAInxlfg
	XeQEY37Eokbk7IblXzQCRRlpZgMceyjqcu2rQ8Eg9c4nOzuGvJYz4TR46rmU48LvALipn6F83rA
	GqOdhJROVz6Zt2KmSpKdj5S5qMVPYf5/LA9+vEPHa1kP3LEntYP3znFsL+UUkYyaAThYHTKR5zO
	XoGBQ9p9YtaxDyesq0Ng1Wb5PVIIwzrIorG2bQ4snJsKrGuh8GDlN9stPrtXPyg19DSke8ZATEn
	00fqCX7O5QYZ6WXlmhft5IEdf
X-Received: by 2002:a05:6000:3c7:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4e92496ecd0mr3034441f8f.28.1797330977207;
        Tue, 15 Dec 2026 02:36:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:16 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Tue, 15 Dec 2026 10:36:11 +0000
Message-ID: <20261215103611.49320-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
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
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1

