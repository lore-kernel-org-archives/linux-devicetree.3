Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830617;
	b=ZrmeUWGHMpUzCT4d2hBE9ualgJ++57Pq8hYlwW5EBcyII7A8yJEXi6Y3EXWKxh3ayaSM
	 Lkx/Az/+JSoEVpM1NUhCLc/yLz+KdaGPir33eIZLU/gkcMfBDPfoCkNho6OilcZFggAXb
	 BbnODOFbWJ9Z2go+qhOnSAqapfcbMi7fLapZajrhWYIMxxCJrulLr1gsuhAxTobseyNk3
	 ob49VRWFYHLIQoEwZO44snGg0FQRtBH3ehepkb1kLbNzvnMtsnf6c+DK1tL5zuv4wiQoG
	 9mUHWXHQ2UkIKjms7JM5HMEBBamIrzBrZ8kwbhY+7xvDlduEPN7nGJ2SeX1p6eHmcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bJ+eRPvXdVS9JqEeTj6kO17yjmeFeS+fR0QB4iZ/g64=;
	b=EEPlWYQU16x0SsGW+f4ItJdZUQ9J8y45Wd6IQihijs/s5N+nvOT+g8/QDvgpyjcewRxf
	 BYNOefeV2SpKcuyjngORywTxgspuclEdgZmFA/iepgKQI4PvxhUj/WbtJRlBko3Dq737G
	 cxT3zHgE9PDWqwBh/0RhNfRXbVJlma0xBFWU3rgi9TkvHqfDDhwZSnLDHoFT152/+aEUb
	 uHL3HW3DFONnSCCJG34XQZpNi2ZsSdm7BO8zKTSYvsyRD8Nx8k9emV6eEDEcDzJcytGs/
	 3DH8zojQuei64moqDATUJEFARA7i3qoX1YtNkR+0ew3r7NyXC3vAyRmkYFvIeu7/VFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ch+SIWI5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8E5606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8E5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ch+SIWI5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so10242985e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830615; x=1797435415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJ+eRPvXdVS9JqEeTj6kO17yjmeFeS+fR0QB4iZ/g64=;
        b=Ch+SIWI5XjHDX+U5K9z1me21TL4zztnGFiDCKt7aF97FJDarkqEeNFm8YYZwQJrWRK
         pS1F+2IjNGwGP/DFPFKYLVrBjE8gkhQ4Uznokskabbsf4fV38dr1t2y5R7zP6lTzTtIA
         tK161I1HFgR327oIclLld9iqW6mBWE9YIPQ8IQSsTe8+1iuUfWhaKeWPnhnv9Vog617+
         j6McRHpWrpxp45BSLCEkSMOzDh0ku8GFC0nzj1a1YfflUgx4m2ABSii4pC0CA969C8mo
         guvaFN+TKwiLmvLdpaLzM9J3pxocXCUTDv2vl3xTPTkrm4h1Bfz2umJHlai8/dvzLxIc
         HrzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830615; x=1797435415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bJ+eRPvXdVS9JqEeTj6kO17yjmeFeS+fR0QB4iZ/g64=;
        b=bq0fwx8nDX//hXbUhpCwlqVLQ77euhHt5yxSB+aD1dftw4QnTSkHNop+kv1f9iA6D0
         u2FUhSwVidc6NFPFnCo8n4vv9KdEtAhZPojBRGBZRXsx3cy1DxQq+Kx0s6mV0MzRimEb
         8TU2ZiHJ7mNkhsVjkRqA2fiFqRpSy3sAoFc8BAiAxvhSwLFZXMZAI57kbt3qlrSStlL/
         RDnoHYkreVhKlr4miG8Qje0GYWOVVBaEWaRhL3j8vwiH3mRbkhVpUHCxzpNe1HPCtmET
         VCk87mFY1//a6Zbd5MsvNFtL6ENu6y6aj5hjYv4qEKBlrDWL+nlx096D5LNcRQmR9xn/
         H1zA==
X-Forwarded-Encrypted: i=1; AL+hErFR3jSeQoTK6nihNEcw7y8uRho7XI/0nmET3sLT5CiteTl/nZFeFsHIe4P9gFC29Tx0JMTuwi1fZ1Vi@vger.kernel.org
X-Gm-Message-State: APuU4Z9nnefStqrAVIiJbhNAvpnUEEGZSiAFLV2pZwTTJXwFDLOyoSNW
	beiIiXaea8Jv7YLB7vt3tcPi4KxCNPDusGAlwHcs20a2EJ7VV/+IPzYz
X-Gm-Gg: AZFdTZea3lajygzHVraztJqnYNN8MQWISHrHDq6Zm5jOjyfbc7w2gtTN4YvEaCPyMVO
	2bPR5jUYYqXVPsgamdrTWD/aOuhz7APhSmn65XpXh1iPYb6acAE7kcqhCQhnhk0k0xC+RmVFTb3
	bHQ4BK+3XcR1hVkXk2vUDlaiwneTowc7aQF+Jvo53qNRB3UsZ/3rcYaMM/JldLyGBkxsqCE3sXJ
	FrOmq6iyfR7UvuKz8h6Kjw1N8CowtmNyxrK1oalsMKUXdQa2IyWYI/ANUnz+4S2892ddoCXj1gZ
	KSFpR7hfKPTscHsOguTT3Rxk2DdbiikSfRqVGY6P+WUB9FLHSs78oG1e9CeuKgmVemlTBCtPMsS
	pPIOGQWXIyDOhaPmjShtbaflto8MqiN4kvDqGhBgrQl2Zoqv+LsSQxJ/9cnlUk8Cap2owpuxUB+
	bF/0cdjJ240Ac1em0ijCMVipl5uhnHxKgqk1V1bY4DX08KQNSJxHwOfPnV4kXCKom1RC/+wVWVj
	ykItUI77LB3GGP4ExcKFWQsUmNihUH84kgVPDd2fl3xEnhh5Zget45P53jaFM31XYMveprv9S3s
	MgATjVZBSB9IKFZrta+vgEaoRxqK/ZC3Osuy6o6cKl0Mtuq6OGhwvEwiZc3guq3TBDTMZOmxvhX
	heQSlwHefeXqZNmh0Cw0lBXFlVakyHpZ8oVevK+Zj2IIbqPXqPsYypdLy8PmCXJ6dL/cwDh8WHz
	aEy5X45rpAd18N
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr60173625e9.26.1796830615283;
        Wed, 09 Dec 2026 07:36:55 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:54 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 6/7] t-bindings: arm: bcm2835: Document the Raspberry Pi 500
Date: Wed,  9 Dec 2026 15:36:26 +0000
Message-ID: <20261209153639.727669-7-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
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

The Raspberry Pi 500 is a Raspberry Pi 5 built into a keyboard. It uses
the D0 stepping of the BCM2712.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
index 7ad6583f7fae0..45b635d915bc0 100644
--- a/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/bcm2835.yaml
@@ -33,6 +33,7 @@ properties:
         items:
           - enum:
               - raspberrypi,5-model-b-d0
+              - raspberrypi,500
           - const: brcm,bcm2712-d0
 
       - description: BCM2835 based Boards
-- 
2.56.1

