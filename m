Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223888;
	b=FnfzTInBzaGa6MFdABxGpeGAIu4Xep6UbKLbEUiZR/gSYJcMay/RaasJiShVM/R2+aGv
	 c1yxVzwdenvbYW8B0ztrGCX19jkkyX0hRbCYzHLI0n3BTlZgp6H7+ooGru+znRpQsWl3f
	 iG9HiUz4wnWt1QspGoB6NhywvotMwUTZ9/Fg16dADCE8gHG+stOnEzyTrbeq1XsZhW1ZY
	 dhvl1Kn0hauLqAf3q8+S8KhOBVH+17tO3C0CyquMorRBZaVrIrCJb0bWkesp/z1/ka2O4
	 56MLkOtjiqZi3aToV4ECVFZ1d7uNKRARPbGaArwGlSBvmad0XNyyKrXdnJ1ZF4E0RjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
	b=twuiijqX+ayYh3PAlJF+xgnCzRTDjC+EWL+gQYryhF1BRZeFudhtn8KGi5yMBnW9aLjN
	 4P6TUNwlOjB66zG6pLWGqh6Ysv0nhlzOH7Q+6vwVCEwEM0uFv9cUF6pq6RkJDTACiYGdm
	 UfNw7xTYH92aqVz4ARDodjfDkHM06iCmdaGxPpKsXuI8h5K5hpn9KK54YRAwYcmJXLYHH
	 /iqRR4DsSvYIhhCG8BhhAbSlLYsIUwkrmiuXM+y57SVfv98AS3gJ8EV30EdpQmXc5UtWf
	 Scfivg8JnUQBNMk3KyDmusk3sXa1Yds2j7jtMobvjepfCswzt1gZKCzJ72R3CehBt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=rKg8Al0n;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFFB606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=rKg8Al0n
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso5740663a91.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223886; x=1796828686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=rKg8Al0nO28Q8ELbUjxmKDGV67Mk4XPOYuNk8O6QnjRMN7QW7pSylGqX6yJVKlw75r
         +GoOcC9Q6kzcVvNj21ZL0jBzqvcE8hoGYWaVq3YHsgqBnIl5H+fXgH6PHe27sayqRC5D
         zqcAm0MhoVV068C7tYAtRUukx8EJFj7izavzD30X7hJHe2rxvobPbUuvDuDgV6RjHu3x
         UubmaFPsjKP9lCe2sjR+4kfkf/TVdxTPUKfCzsVnKYN/hP3VAdELGaKE0gtwmEYIi5Mb
         59q9FTJIGHCQalx06VDUsHzXiqkRbtfocNO+Cjrd5MJpRzWe1yaLeaxji5mSwEYseAp1
         EY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223886; x=1796828686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=P4bABTyx5unYVq6ZfKPY5P96gFuro2WOoOn+h6DaGJkV/MHk+g07owm/WFj5h0PihW
         OI1tn+tWe/AA8HyA8VFhn50f1FBZ2quhcWumKjNdjPxIRMK2C+U1m97K/ke3yOpKG8SL
         C51LgvbTGzGaVStDL589TN9EdByGhD6nfKmK25p88V/spqDZxkM8tUjE1LAkB/wa2iHd
         QkjOfvi5xr9IJme2N15w0WOhrR/MtgOhnGMHaqAkRl1HjYUwbWUngXA1cS7vEftlU/9T
         O8am/fdPKlC4LpwEtBhxiPhSZdAHhcJuyxO7AbEM6w+yO7mXCVizQOAn3m+Q9MxfYo/0
         J6Ug==
X-Forwarded-Encrypted: i=1; AL+hErGl3ai7zH8MCcQKyWIn/uhmPnXSWGxipOW0yzM9KziQkMT2peu5B9teUwF6hts2XhtRkoM79jqgcDy4@vger.kernel.org
X-Gm-Message-State: APuU4Z8/nzJfSqQo7LxWRI8akbYmgOloYruBQwoi0ejdp3ZGpNWER9qu
	L7DLthi58D1hePvz36fbE+eWH87vbjYjISg0v2LWWwSO3sGEA94Q4AvnTIewRxxI2zT7
X-Gm-Gg: AZFdTZfQJBsRFwdfv+utOs8SeIRjZcJEXIU9fQUYdZnuBqdb2mefsdRZ4wQjU07Vr2R
	TyNpbiRoiseJzawBk1VaOYO1gnKWbdQE5sEENJ4kViqqEo3vecjHQCUS4PYU79xzJO++j1os9r2
	yB56oGmRQHIV+MMazBzEeQNE3zm5ClaZ0hGtQQF7hIIAF+94S/lRAPDWLGGNNJTAO4yCO81iUvF
	x8dVVKhBHEg+nnai4o4kCgWu3YwbsTVDj/7mAjjPLczwIIS+FPUiy8Ovtfgkfw/EZP9QBAQfPzQ
	gijO3x7DadNLrKs6h5aCCw+YUCJkhxPdieQ8zxfrNShMURsN5FQ+ObAnRlqA37Azl4H7B8l18l5
	+wrrc+B/F42XNAKCSfS/WPhcXnydS5NapbTaAtat5bQhSjrMYt/aFb6/uKO7RFliSdx28ETLWeL
	1uEpv4g5HvLDkqKoZGzAl2jYH9TWtIXUoneq7+Qq+mIiJTH/0QWOejSVGQAmeIOWdOMiULZgfki
	snrPLTWeZ6geNLtKYTW3wfPlW0y8hxzPfCajEkZZDLCRTTfGrODLsf75KpPfnieSrDYpQUGOZhg
	qPg2XI7mLa1FpEXbGHAtyXiNX0uaL/E3q1I+K+k=
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41838261a91.7.1796223885784;
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm29653786a91.2.2026.12.02.07.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: media: sunxi-ir: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:38 +0700
Message-Id: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 main and always-on IR receivers use the register interface
already supported by the A31 driver. Add the A733 identifier with the
A31 fallback so future SoC nodes can describe these receivers.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
index 18b28feac..a93c54ea8 100644
--- a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
+++ b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
@@ -29,6 +29,7 @@ properties:
               - allwinner,sun50i-h6-ir
               - allwinner,sun50i-h616-ir
               - allwinner,sun55i-a523-ir
+              - allwinner,sun60i-a733-ir
           - const: allwinner,sun6i-a31-ir
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

