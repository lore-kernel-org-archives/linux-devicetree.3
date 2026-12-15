Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374866;
	b=4fAptdl2SyLSENKZnYuOYybmHUgCY0zcg4GcSvzWe2qQsMd75GUScTiNuRUe/UpkO2nF
	 ygOFTtwaXFhyYMB0YhFpstdY4e9bw9B/joQhOPnSrDUV+OkuQaW5hjYaXYpvYCooePZAd
	 T6PAtRYKfAXyIMlskXplDA+1Hkl/DxK2ypVYMntjlVhOwvYQ2WfFmLa/EVcbyhCCtxmY0
	 F+xoWHrMDaMkexLu7n+BSiSopFCv2rb9i8/dZP5GItyy3sMzY1kO6Kx5jXCXh+ZVxtbLu
	 qV6LV7Le/cmpJAmGsEkIEtNqXMhagaT548paKqEonyGv2v7SOGQlAStvF5jBe9Pt9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
	b=f36wjnPKP0+OoDp1zPFlS9UiSP1lbOA5xAcRmPiOmnMGsFib7cTBJeeaQEFWQ8lHUr73
	 M3xXhx+KKGvzVf59afWDgW9W8LwU7CDzwAD5n0b2W6E1JMoHphFZvKF7nGGyXJ0dJDagp
	 D4QX/xOcszvyP9IyfxFHOY7W2bvbScQkZDWT5etqw5wn4mFdSZuw9ccsQL7PxLqIznn4S
	 /mTXrPD+pcVFRzdoMKSjaeotgDMllQzDEmcsdifYY/tusSx81XlbTaj/hNMSzhHXX+ojF
	 w3hTmDjdRewqhEo6gCh7UeJLH/2q7Q3qsbZGIiOtWisX5TopBARRKKURWgWvwPD40kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVq+jNUS;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6216606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6216606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVq+jNUS
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2127225e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374864; x=1797979664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
        b=yVq+jNUSxJWeAHI6uNpCyjgf3/L1lhTuhsnHenc8OaVX4wZbmsNKXxigcmYNH+HoiX
         FejRaAutugJWrE5DdF/N1MzbIal4WJpi5x4mZDkSvhgN7sd6Ns1nQ//AZf4gqLnmB4fs
         9GFBQLKQDkgo1MjEaJxKbLB2alRe5rXFT3S11bId8LCATx133PIR7JVnvyvSdR0A+N/A
         83O+FFmwGOfi0Qo1sy0USmW8KdponKoSkIz/svBUozf7Z9bH/dEFc2Zfm5RpiDw1YxbE
         gfuudAK+i2Hrst8C/fOoJma3QcgtcMru+E8i0wbJbYS8vHxlLotJxV1BcEYpymD/K5N/
         FFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374864; x=1797979664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFTwnksXfddA1EAefR9pEhi2v9GKXlx8eALvqdPEiwQ=;
        b=pb/JxJ8i2ge/20dpyvnaUJJO7YXKVNxhJc2RWlKkMHjYNn2OGoiRyZOU9qmv7OLmhR
         RpDDZvHCP44ZZFW+FlWsT+oeYo4oMtJzwnhJZdDVlC56X0WzkLt+P6MRjsohzvLGFDyX
         nhkcG/RUTeMAsbv1Jp25J7uKRKdTP7rqbuqh4gmnV9KllJt8eo4siwDyqKhum4EDIZ7a
         3gsbG3Jcw5/7CQCHKZ8rrlC4YEpgOLC+2AOzN6fIlyTP1hK3alseJT+Jn50XknsUWyY4
         7tTc7CXpawdkPCnbFVvjnt4WUyoGVZ6mkCdsf5W8H4akeMlUyx0jIILE9KYl1SkezeQd
         5RhA==
X-Forwarded-Encrypted: i=1; AL+hErGK0VTFteMwBmN4Ynt/611mnrTo5zeAEEU9sGabmLOx89/DNsX4yNpVC1edytVz9noBWzBt7NN8ZzT8@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ5UFexutOaNRsWW9aK2IHHsB9dmJzyJFuuQP69+Bb4l1sBD8S
	yu0XCN3amr+RjuaE1kxepVVL35vn2A+T6vjyjZGPzTuDOFlRTliaSYmQ
X-Gm-Gg: AZFdTZcJl/f0znpLXZpV+uTTF6fPLjUJiI2stUr2R6zN/WUm7KsVRec8wkj2Uoa3w4R
	QczyQkfBLPEQZrF4Qdf8iK3TjS+7kDkcI/DmAU0Qe+eXResniz6L1A1DtNrMzv1o4D+/jfApY4X
	/t0JpeLBj6h6opbYtVm28OOUgulQVVXLqaOIaZY43zRi5EfEMY/98puryw9GJTjvvw08hFr7W4T
	z2aQp3OEJVYjMZ6dbYQJif+jQ5gUQyuswZa1imNdeasG2MXJL63S0fvkHZv1Bb6HTAkYBvFhwpc
	B3fogpWaG0z9Wfaj6I8WTVgkAQANdOLKuVm3g6nRj5SwJOhSH5L4/Q7X5m6iKyzx0n8CLEyBFjS
	FRaSokkSpJfcYDpUMOzv/6fZon8TUkOn2srp7hZ1szxkbyaF5/ms+naejQTQUhAm0vCj6IQZBmr
	34kPGLY8MjcMv2S3/sclzFeMXOSji1KEltQsvmaG6wn2wwq6TUniFOKahW0kPm08MHQe/5F2t7c
	/iE+wOIU8kI2F47ixnslYeQpaIaOptfm09HEEUNiZMsgS4tuHEMco974jONAZ3MmDuMXeiFfgDK
	fmhOqaCZu/LGw7ogNK9kT9t6jes=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd92e5213fmr14019205e9.34.1797374864134;
        Tue, 15 Dec 2026 14:47:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm17961425e9.2.2026.12.15.14.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 1/3] dt-bindings: arm: bcmbca: Add BCM6755 and ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:36 +0100
Message-ID: <20261215224738.191955-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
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

BCM6755 is a SoC of the BCM47622 family. Add an own entry for BCM6755
based boards, like for the other BCMBCA SoCs, and add the ASUS RT-AX56U
to it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..54f248a5e845 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,13 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

