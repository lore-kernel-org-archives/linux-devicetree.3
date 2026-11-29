Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952261;
	b=dDA5PO09yL3NNDw3Qdg+Q0dDWYiCaxL/YuYcgFybcLQu7cNR8zdm0AnsINnm/1TzCuDu
	 V9TMMukKvtirB47vrH+Px3Dx70kQDqSAlyZb8jYPAzHxILeYAijmKDPhICzPXS8sN82/J
	 nRy5aUTVB354e7zRGQA+jyDMQ1bDwJyFmOzUQLsXcl2hsJ7IsxnaWgISJb4T8BfyWEucx
	 FAQOal1Xlr1RkHEytGOSiBWQ9i4Feu7ws5kT/vWKsaS4iyEG5n01imGhBPNGPAUrLRw4Y
	 0W/DMhtbuYD1p3h797jhcuf1lt/1Y8RAYnciIm7KQxZ6Y94iy00+IkADhqV+1u2hqlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
	b=BbW118T+Kp9vFpsJwyGUM680r8IE7tPLc8PIEodDhbydaGxVknrQ+d3MtW1/gQkVpvBo
	 p/PACacjMx3mp4L2zOrevfxblKvb7WHZvadMrSuAZiUIOoBv/2PeFV7hnTvsNbNHPlhaG
	 BhLpITkAkLHpTgu5E/w2lN6MMIwI4tcQklG5jlEQ42WGtr3L3hE8NB7K7D96SWxBtZL3W
	 HjhiTKklMbCqxNZzEnsrnmyiHHvwiJOJWDQ/8X1tWBXmJp+YI7Stwm3wdl342CHeCbzJl
	 Z7CKTAhF+RQcoVCHm2fIursf/9xYAv1BoN+k0eU5OPXDaH93RW/phNxM2333VJ0vomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFDC606A6B4
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFDC606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5171994f8f.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=oFeDmLI8mznGXOQH/gGfc8VVEZhuo0GTsiYBcU0ONxSw+dqmJm4+7LarCaQvE4frnj
         ZFunqRY+n2Dcd0JruWzxtRfLt43EBHcRGt5eBddkcchDFghNbqXHIhUqq16GdXjvlJuN
         elRYtTQwii2HbUhrHp8/WBuEhlMQ+CObJjotFoY5JjRq3fqj479rt3AmZ6fbNeDzlgqQ
         1oEcyjW15fX7HTrKWOlf4ivC5AjbAg6wXOtBJqdI1gaYXlW/Oir3N59LoStf1wOvqC1x
         qTP+4PrPD3nq5nHikqrgh+PXxMm7h0gohneL5nKFubSiyJ8W9L92a4pZKp2nFxLR2RjI
         pD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=W012Pi7cC67Y5pwTq2+PgekQgipLNrQdb8HyL3aTbiYwxtTFXlpVo5gGQVoCD+Nd17
         wpQqYqwo+02c4slX+An73TkuWqmmTNoHHzwbjFoPm4eK6nQ+X/Q+5qw3PFl44geHsKMz
         MbxPslbZA4bVkmKVOKqQUupYpVj0wU3zed9RE8wMqgLhBK/V9+uZq9rwK7EJU3Kmbk3x
         0ilZGCeGBcPib8Sl+ffKfhN7bdGgna1iAVoEy5+bcVmiohm6fD6dTBkY4jMrPh+HzkJG
         a8FWHSIWOlnKWv5/LLZlMFMcWnTV2VThV2wRScICOZVWzf9rUYDmgVmnkChwGlfpWuJM
         olsQ==
X-Forwarded-Encrypted: i=1; AL+hErGlpMPZB09xYkkcJt1d3IOdcWIXUARrk+aA7xMT+Y+DxzqCzKRYx70CKQIyY+L8x2ANNuLv5R0pxHBO@vger.kernel.org
X-Gm-Message-State: APuU4Z+fIyHwDlUEWMdrzD0/WzV4hp7tPSDvgUwQCMAjmwyOBSnp3eT8
	HumrCWHOL8JqMcZXTAwabb9sgam+qpT7OYZ9+wbP3VwG8qi17fB97lLGiMIAmmV6m7Y=
X-Gm-Gg: AZFdTZcAknCuWcmqN+UWK4n2hiXb1av76MhOcrg5QZgznjwbVOnRrGHvCRvyg9S/IBu
	+MECMl9A6hh8Gv/YmadtDZI2SEZUUwSNsBeuQTlujs07y9yQ6wCMr167a7VDq/0LOKAdeo9dVNM
	3wQA7BMtOVnQadaFG10Cs/Y7vTAXW+lyh6Yo3rC83dDyREKGUmUm7qBqvKxcTRyDC53d3SanNpG
	wA4VRlIL6mFE7vfF3pEdNm+9YJ6IlR1ZyTP0gnTTwvbZAlZ4Mhx2hwofiRfwBeQtwgdxQit639x
	mw0euPtPQCKxFuJnC/IENoxT3CK4Y2npMSjQIR8/iOpiRIt1UucQh5UNt145ThqaIg6gEA+D4ms
	OXbx3FVgGxCm1uL4zEs0avjTBhBMGGkG0IQtCQESSYvc8uMEfVhBye7xVEf5CUUegAaQspZpxca
	tW9vlahqefVZehL+LfGRjUAyPcZvlrco2pAMj77GlmzXhDOPoinfhNkup2zONWMpac0gk0o59HF
	ZyBo9hk1KbAndpHVA4mfp91O+yZOXWddZ+eOIukf/hEbQl8EZOpcucAaQpysmM7xO9w1flfq6Uo
	EwsX2+OdF8p4kYtw1wWaw7VFC/eT+Q//raN+CLVwdCmJaQaQyjLuv0tio+xLkRUW+PkB2GZxErW
	ghy5vdcWuvbp9TbfuqGZGSJcdG7dgXCfg6xTppE1q9cA9yvxFLA==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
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
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0

