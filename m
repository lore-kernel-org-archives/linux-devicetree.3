Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431902;
	b=wmJ6qIeCZk0/1ZT0lJKjQbUQ2eV/WbqO46MTOLF30t3DwlOQwKipBBkhTjS73oDyMSCS
	 rd4rOMOScM4+hVl4l+69qssBXqC+fP2Em1o/1/+YCw6/6GoywdZm6o9VvaJK9iGlHEteH
	 /XLavQ4VjktXBqXV0rtnMQs5XvQbMuDXEVY5Wjulzva5qtzxJbfkLjWLUH/3EGcZx/1eC
	 RCMD3tx4sZpJoA7yKpZfBrVF6UNGFzYCG909L5idQ7jpXntyXBYywMKDlgr5L0fgaWDiS
	 9rHzepI90N8mCqkKc7JhRt33oiuDm/zMZnThPPIDL5Miwm0I60PQd4hlkMdZ7kpW08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
	b=oqWQLEoTS5hBcw8kwA59+JkKeSYTAEAc2fETwrVnpRNchM4ngZPZnzZIZgmNBlExEW88
	 zG3Mrqr7WttozdN62bvvIBAEchLAzIvvV+CNHbiurEv2MRGyn6wm2vAMt0kqAP/nN/yIJ
	 Z4aWg4yZVyOe7X1gFXaUqS/NLx5xT/0WGOXVRv10YwvbT5ElaRCkEgc0fSE3CUxFW+fzW
	 6FlhOM3Czd0oUKA2Hr2d+ifbKForO7Ao12E7G0V1wk7wF8vbhqMUWcxUs2CqBS4fv11tN
	 O8bIjrDCk/QNnu9POwHq6ocm4tpxueoSgPhG9BDN5YU6kng1AjlSH76PLEdLaXC5QzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OiQxr/18";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E9A606A32C
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 00:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E9A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiQxr/18
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1298651f8f.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 16:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431901; x=1797036701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=OiQxr/18mMrxOFnJb7cmdC+dsDuXcvZiMt4/zXsA5tmh+S6makJAxvXdQ5AC7NQwbB
         RwhH/YK85d1W4QYS+jSDyUMeIuZYoYxHrIMWDTaLFCk5kXYKCl+3jiiAyGVZjW+ynnxS
         9pHxJR3QvWWBHCmWgx5Kf4mdiDUsboN8AisQp4HSLCn5aaeVPPmVE6wdG1Myda1R26G/
         pcb9RwqcA0DAHQFsvqrofYpLx+yU5P7ocLumQ8gJBjndk7OG5hy0mVyjZcjlVXsWsaDu
         ZXr+3C8HjqPodGX7/XpSBqIIjFaaGXmcCTzP+q+PGGXrbAx49eYUaE6+PKlJB9m8HrB0
         cu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431901; x=1797036701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJ/asylHft8qeI8dYGDEeBJx4HVC2uh5t5gXtYr3C5k=;
        b=YZsZTaSy2tupMVMGeaifT4VY2RxQ2mHp10o3ivRdhP8ocKKNgFIahPaCRKH1y+WWfZ
         IVXhUPFwy6jD4HNYFUFmKC6j5g9GeHrPsqncc3zH2oc+D9PMugW8ANaOvX+bOTVndzaN
         /QBcgxP8Rwefr2AKgoL5peU6x+ALwBZmgKBGtbtmQ/cTApanJ7g7YDPe+vMMETLBtiRF
         EAWcCijRSO8c4iRv+hBF1whQBmFE1uMSrLlbLSciMY3xy+L8AF2FAUlUO282YhGSqH8B
         tjKjsPkQlNaCnCoW5HvrZPP5sxUwwWl9ltM1fcK6JPPVTXGS67rMzplxAFPd1v56DwmU
         T02A==
X-Forwarded-Encrypted: i=1; AL+hErE5Dso2M9MCone+XdQ+GWdrcJtcdU9Sf6r/OpmW9BNe9PUFS1XuCl6oBr4IetxDfQptZ7b4e/PKG99K@vger.kernel.org
X-Gm-Message-State: AB4q+uGeXr00ZC/Rz+ivwmIHmskVm9UAOPN0ZgbatccoxWaP2hALFwhZ
	zC+lSx1L1ns9njexkcw7L5NS9u2k3a9T91WN81ZJgCYc2pYmQkRYFV4+
X-Gm-Gg: AZFdTZd2IIrN8y/F916g1RX+8RisNanA+N7Sur0qj6i1ej+dFZxrgfZfvhdFztTI/3m
	cBI8E3OIET07V4Heog6z3QsnzMz8MpJqEfgBj1/NVI+DzQXm2Cgt6sAIiJUIj1xPWc+FTbCmD00
	svYJqUJnMCMAFvgJMbAOVVqbwXZ/zT+2qFpZeCsPnK+jN/dmhrUIPP699B9mGuUXl1xJMhtYDs9
	QxhfQgjtaTQ7vbPJBFtscUtP31wKujp0qydfuqpKjUCmJ+8Is3fSJzWppW/J1BfvaaMMEkblWFn
	ZFjfkHmCYmY07oSZ9ClbwF+6fGflFefnpSPehdp8oa+/LTZUPMYqCgbai65PD83kP/wcx+/pLQe
	Keoa9LaftPDTXUkubN7iyKw37pwhuGPbm5GIcjII9Expm5NZ00HC0L9btQm4lVfBeL6LpY5wK0T
	PJA8xPGzjLG8Qx6/bXK777uswWI4jo9A2pwT1wdS2KECuQzEjA7+kO/bxizS3WEM9EyLc68gdec
	RqUJIebBUvufXvxgapfhb4aWdCGvay+t5YmJxSnU6HIQfVyuD31bq+01VxKCj3pBTHpQRzjhosW
	vY/FGDSobZJzJWYRRCdcpxXvRxWevtZD1+VjLqu1Yl4JLO0jxX1I1nJ7K+ZpesyBKY54nVb6pEu
	Cg3GplZXnE/daHQe0cwv6Ydw4BRnXwaBC1B/Wbh7G54BnXDeX4rbJikrC1a5Uf4VAgIjJhx8nSD
	74V10=
X-Received: by 2002:adf:ffd0:0:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4d1eb8cc6eemr5795933f8f.45.1796431900718;
        Fri, 04 Dec 2026 16:51:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:39 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp property
Date: Sat,  5 Dec 2026 01:51:17 +0100
Message-ID: <20261205005118.884885-6-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 drivers/video/backlight/aw99706.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index db12ee1c979d..5e0f8ccd3c88 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -77,6 +77,7 @@ static const u32 aw99706_ulvo_thres_tbl[] = {
 
 struct aw99706_dt_prop {
 	const char * const name;
+	const char * const legacy_name;
 	int (*lookup)(const struct aw99706_dt_prop *prop, u32 dt_val, u8 *val);
 	const u32 * const lookup_tbl;
 	u8 tbl_size;
@@ -147,7 +148,8 @@ static const struct aw99706_dt_prop aw99706_dt_props[] = {
 		.def_val = 3000000,
 	},
 	{
-		.name = "awinic,iled-max-microamp",
+		.name = "led-max-microamp",
+		.legacy_name = "awinic,iled-max-microamp",
 		.lookup = aw99706_dt_property_range,
 		.min = 5000, .max = 50000, .step = 500,
 		.reg = AW99706_CFG2_REG, .mask = AW99706_ILED_MAX_MASK,
@@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *aw,
 	for (i = 0; i < chip->num_dt_props; i++) {
 		prop = &chip->dt_props[i];
 		ret = device_property_read_u32(aw->dev, prop->name, &dt_val);
+		if (ret < 0 && prop->legacy_name)
+			ret = device_property_read_u32(aw->dev,
+						       prop->legacy_name,
+						       &dt_val);
 		if (ret < 0)
 			dt_val = prop->def_val;
 
-- 
2.55.0

