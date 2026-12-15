Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374362;
	b=ZyWrTftowAcborO0Gt1MlplF6eywSsycD1xZx6hASKo1bRIODFM7bqvgnboUf+zYaZ6e
	 rfu6tPkyWYlY5HO3B+LJ4KSdbKvxZtyRjySpYIoROXK0dZMPDgP9QejjtV9KBCMrH6gZA
	 3xDG8++RX1pf9JVIbklprb6en4fnWkl7DHW9opTAzVfrBYrBztnrMJ+ofYyB55uqS532I
	 2WJ+iZCMH7eBF1Mly/AEWdntsiN9l2ygGHBcwOx/bZBPIXZbI8ry6AW9d3GCnpB6iFCeg
	 DmX7vQ37DV1H8KdAlqU885xqQHcNmAd7Ty2JQQIhz0lTnRtjqil6OsV/NS50MWOKe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
	b=Dahe2kYgrvVch1SNOIgaWCU9TrbbbGoAluW/GrLVB1Hwna1EGh7USYUpY102aFh+XxJ6
	 XR7ZYX5R4b64W937TvqER/SLjolCMu6SCqzank2Em5lWba4yj5kF7cAJveQlPynZ+p8ma
	 o/vCES+27DZnJP8iwl0IKraPeUdBpveIFYRZRz3ePDxT3HydEX/p5xr485iC4T8VgZsBe
	 U8WiWyM1mIhMEvOnQ0ITy2EyOoFeLOPFeeyN0g0mDZK8RGeOewH6TxhpPNb7KTdZLacpr
	 lZj4Kl7Gu0+vkjVtdiXM23AD4C7UmVYZK86s/wpTVdK0uAIY0KMmglsE7vpr1+R4Jvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkBA+tTM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A79060A261E
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A79060A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkBA+tTM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso11912495e9.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374359; x=1797979159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
        b=DkBA+tTM1CgYMWVjtwz1FerTl48DJxvuNA0CuBQxOGkCx/l3itKIWNX69ORGNEIna4
         bBPS/iD0hR2XvIY35eILvd77kxNAAsyGmAgH5HA7+OQIRVG9my3tMS7JZYBSPviPvMY3
         20cdZWiCIqqc/KyaZkY1LHudFoQOuaHGIYTWpxodNRZoCcwHEr2OVvfMI04St+sJpA9g
         6IHe7icAc47JWnIhA8y/b3J4fkf0w8rPMmonsEVev6l4fn8intaNv5sK8EMKY/cu+Sva
         Ilk+OJdGOrZ6AWf0rhZ8Oyut3Uhv3M4TymvteYB0LwQa6UorG0S8WFsiWSWDyvzr/5vX
         TV9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374359; x=1797979159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
        b=gVUzA3OEGpELf5/c0lOq425SiRbrzb1zLodINgn0x8RWY0JpTKtuISD48phvqhSnU7
         vgEMU+LRaLGz/Oasx+pta3QXc7FLRe7ODhiqrhWJPuz/dkh2hf+Rsq+Lw7HcSb1G3spc
         xwQM3jjQJgA2q021EU4/vtcIrpgTQaPTuHR0do5FVf8SbPStjPfrjh/c8FNQIH2kWWH0
         jYOAOWesYde6+Lhv4hzlx+RswOAss/q0AVB8BDPXxNaoIHfT7c4uPbomjtzUPpyoMQuq
         SpnfvC5vvp4LGhYobj+5aCXsNlFtLjcgYe+0He1dW9Bv6u2wvJHfek1GP0G2yPp/NN3i
         D9jg==
X-Forwarded-Encrypted: i=1; AL+hErEUOsfJ3PxTwmqhdkJ+cLdJDTjfM4GBFx2mdLWzf1XgWw+gBLRdIsHAbhtuzb5JtCq1WU+QkM6ZrPSt@vger.kernel.org
X-Gm-Message-State: AB4q+uGKg3LDUdOn/yEgK837zRMKSQbz68Py94siJYg2os23F17r99dT
	zYgyQcLH7WzAbmxRwDD1RBr1t5cBfyy1lDL4RrExosWTBq6lcrtPngfj
X-Gm-Gg: AZFdTZfqmuZOnR8M2bOCPwcZYLx0DCQqB9Cw8cgun/89AJNUsVlIsCLwZHpxxwTlpVL
	9Pkg9pNlCFRacCskj7HhWzix28bIphHZ/Si4xYKLQMoi7r0yiU8SjRcXvdPF1IeO7cO9nQ5cJeR
	v7KHihf0PcYYj3jAY0nB8Sl2czIRiTDkOPxOfIb/W+mRc+lNWp2t6kxFsL+6vRBn/xc/52V3C8N
	gG7qKDFktvYv6wW8ASffPM8oG5jgnJBPF9eEc2aQywYz7+Cmf6GLylcKQoQt2N1F3TQswHf90e+
	ocRwBA/F4duXgInx+MFdAbtB1Lo1bncxPNMjri6DlvyJ9FnODHM4gQJs9nYX9mhwDuudLMC9wj9
	AYHWBnpad0WUKTTmddaQ85HqJq51VcEnr2X0Jx+KGsbwSgooStrHqs6Lt+CZi2o8uAbgMudpgUT
	zxRyF+pj7NNOW2OjgY8YyskfPGJnsoTwCiYvUGu3pvgknJFLsz5Hx/om6GoS4A7yq0zJfp4fBV+
	9HqVySjiIBfz0cPqn6JW/ySD7bFdkjUtEZXggmuWWJvGFLtXMJpf6NUO5Zz4Ekc+GzgHoblgFn2
	QDF1QHf1+kgZOhgF7XOja0GckZk=
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr9899355e9.26.1797374359532;
        Tue, 15 Dec 2026 14:39:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm134150475e9.4.2026.12.15.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 07/10] bcma: Add BCM63178 chip ID
Date: Tue, 15 Dec 2026 23:39:04 +0100
Message-ID: <20261215223908.177979-8-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index d29950e06b0a..a119578f3b8a 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

