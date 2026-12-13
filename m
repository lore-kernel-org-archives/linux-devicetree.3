Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156269;
	b=o6hixuCRWmEnwfEN+TEjGNwoB38n1Kvv2mCCF5bCH9NzWt3sT/qRUjdEg13ztkJFlZ76
	 V9T5/WwnC8cvyxLoKY6r01lEr329DpEUgXmIZhTCfuR+LFICxxDRJJSVCe9my+1kvH/lJ
	 24sOXr8LtMiagx5dwZevbux0c605Wa6IsSeBEzpwnXEIWYKK/UeQdoiWl/rrmBrM57CmD
	 3xuUSNKAzHQviFeBNsJPRY2VkC7HfbT7AjeR3ANJat2kZp4wVLbbEwSf8ydomxhsx3q7B
	 ak1CsE81Th68iF4VgNetd4fy7k+Zp9P5ditVMzAn8MxiMffbWWgIKcwF5hVTiCYHQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156269;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
	b=oOmbhl3Jk6y3t8n6pvKOe433YLbGb5yfyfAAtrpGKi6M06yD9mjp1b2RxO+ty7VUbd1V
	 +wYV8+ANgWZRhcfBrZzm1oZPa5emJRkM5YrZh9R+SaTTzCWwS3SmqXJxSpjQCQZaYhwQW
	 sznj1lA7jiSdZINu8lHQuuNL27oH4XQOQgTz7HclZdszRLuK+wTiKBIVSk+isVkS5KDWc
	 b1va/dxVWW8jIn+OtWfYgycyvCyni6lD5dhm7216mIowazyfLwtPeKRaX6ZEuzwpk5gDQ
	 +L28CwHTKSTso50B0qAtSztVSsK786wQccPNz3frocluHPfz9xHBlpzSwiPmECYLN0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44970606A697
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44970606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10028245e9.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=AsQEb6sgr3QqfGMOsfbzyb3GVTjax/YNwtfL1NzrrxeycyhNbscjktNFFf324JOCpD
         lOl41rrqpJ8oV5Dnc7m1ATNXC3reg3S5xwFFrU9zzNrd+vC2NGDxe7ZYkEYZynq48iEq
         5yYSwDkmZOfsE+7Nc217ZNmkxSkEapcf12IaZhoG4VTzvCXh8iCcLzNV2nGFOhl9keVK
         ykunnjkoS+rjqhmhgPmBY5f5AJLi6zItkZ2uF6gbzsPgkgc1u/lV4osLu7E5Jcyxv+cm
         Rn5Qhg8DxcNsZFN1HB8NuE0hnsjg4VKV+MmQHtKOB/RTd+ui04waHtZnqawLBBDN4PjU
         pZVw==
X-Forwarded-Encrypted: i=1; AL+hErFmFai2djPRkOGOEDxa0P55qavW2b2LpaQsg3P0gRNcqiZ5WdNgSVE7Nvd3/vN5UACbQPmfg7hvykzc@vger.kernel.org
X-Gm-Message-State: APuU4Z/T4J6RChdbylrozt0tGR/rTdAleeWjoYsoe0DvTrfcOFyfVK6N
	o9+tWows2i5XvMrA4YBDM12YGA82PzsdP+DgIbvzI7IJhUholBVhIDuQ
X-Gm-Gg: AZFdTZf45cJX5KuqSw9GYVaoK//CL/ef4QeeAmwlrO8SpImlh4jLpbc/7TlBpOq/IW8
	Tfxmxr/2J+v1T/N4s+CMIlg58XU8M3tGLEoZ0bRTTVZQ6geUvAdKBcM23PDunHa5+OhfQNX+w0m
	co/OJ/fNKlZZLlMsvtcH0UcZSSEs60JLCdQkZIXRspYRftZSqcdNU1bOR9Dk9iOhIqlUCwKFnYk
	unvv97HC5nA2ojYoRXcNZyUt5ukPxrFnaErDucBJcyk3KQFIVN1GrFpv89mwlDdoet/fkTnLwza
	RVYQDci6LefeWFgIbC2/FKNVsKCo/LkFk0n8/dbAo2fI/EjIVp2LspyUfX4PWak5bzu/k7jIHhz
	P6rFpIe+p2K64D7jNRUa9aNk7ocQRRRjf5XosQeXr236MPMn4zOKhOXc09wnIIVUdOrvB2qXwKb
	3Ae9y9KEupO14f1KFoxEBRCzrwUi1KUnpw/zkuVDjmsHmIj5Fp0ewfWopm29xYB6uw5aJrjlmw/
	mA8xGpaoQdq38lt/rxBeg6yJ2FuFyM/CemLNWZUusejPWFNjCpbYWsRBkeVa7cM6WVLvMYwkz9b
	xEa0vn2R3Wnfn1zOQffQdhco1wlM7fSbrHGdnlbTCpcPL/zYMak4skQKv1B45QgaxKC/hWf/nYx
	9YrDjI8ieJ49mJgem0+5UeGM9nVJNXCybwZHijBRDVT8zUQ==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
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
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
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

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1

