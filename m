Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453235;
	b=ssBq/BU7arlaedlBGSgckmbOpjR1iwOULqA3BtiWXWTv8l74NiKvnqyg7SneM8PnqN0C
	 N0BszcBpahGxfZzbavtXdWaObv331EtJfEw76FoR0G6Noh8D67xA0TvCA7LaNO+qp7xeT
	 TRMptr+QIgErrqXE4NB9CgQri8So9E/bIPdzUDEd7wODFfbeasnN+ZSkxm/Rlr4uBT4UH
	 2QCvmb4LjszHmsHto5gd0IvcDPlPGto8adgeRlfa7/JdOUDJ5sgxAVQbIzBnbsvorucuA
	 2j4Bu/Ag7CL3yInjnYy0GL/mCH0ww7YSZnCKm559LQZp3cH4POp4UwQjS3vHM+pE6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rv7U4XUVl/CUFLZaFkInHocdvTM5UjC0BFWZqPiCSOo=;
	b=kdh2ulOQSnUk1JsKvfK0o3o0JhEsRRwcvibnImUt82f3CuFNrCRu+Uu1ZY3Ms5kc+yqS
	 N6njC9zBi6+9IRuUziuumX2rtm1Qiv8JXJcEELI09ja92cCAo6ZL4hBo9fpT8qNVH3feW
	 eTJUOgL3/5cp/CN9EapfmyLsNnRd7Ru+v+er65PEzgv6uauhUQ7atAGJMtQf6efJkTEkg
	 tl4wBf/LbZNZJPvFQsC8s00RIM1epfLOpBA0s6ojxHvhRtG7Ey9KZt9NkwpxcxSS1yC5d
	 OEHOABhsoGwz1afmKS83a3jDW/CEdeSqrL/egCfTvjO1CfuXrhFhR2hEqOSOuqHgy0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cmFd0Kcu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22088606A693
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22088606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cmFd0Kcu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1649114f8f.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453233; x=1799058033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rv7U4XUVl/CUFLZaFkInHocdvTM5UjC0BFWZqPiCSOo=;
        b=cmFd0Kcu/tfKKgG5GI1D7iCGC3wP/7BOnsjt7OwLAc0By4JUSRzE1o2cptyLLX7+k/
         uBNC1QfbaUe/iay3h9mQIjbGW7TRoH0Dgi8g84QRZtwyFgQyf0rpsTNmA40KO76mJ9yw
         rxNsi9ZVY8GkmoRg/6rGKZnv5Y/o0MyBcyH7/pWX6mhopm8duSPZby3u5Gibc/QHHnjy
         nUIJtZoPFK/omBFYgeiboZrr5rEVxTusKp4wEjPSp4I6cCI2yoLPeCpAP5YThLJisTqa
         woEsBScebKunbOAmnNchR0kvC8SHI9yM5WR4bLuijUGaLPGY3cLrYEJ9bbNigTAR4lcU
         Zqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453233; x=1799058033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv7U4XUVl/CUFLZaFkInHocdvTM5UjC0BFWZqPiCSOo=;
        b=JLbYyrplZN6YGB9lI9kD7Pzldg3GsL8PaSjf1rPYWDZ+a5g9cctDjEYVJUIO9yw/hK
         TdXmptb4w+CPgU+6mio8nAAGZc8D22smdIG5W6yM9ZQ0jk65c003TtjftFzgYK0iAaFs
         EVReNczjKo45GEgkJl2vPV4YPUqsg68tosWeBLOdDgX/P2EII9axxiAw2pmZQEI/Kxkj
         rG9lLcUtap5OY9ZU1ODHWlmzIWuOw+TlrFguo+jpSpTg4WoGBxhtljKqNWqV1vwavsy5
         yjRLios8Cmj+IqRIMkeuoY8apCgzzVU360bPAOIvK99liw2JeAuKyTGOJGKCvW8qUTAH
         PStw==
X-Forwarded-Encrypted: i=1; AL+hErHz7brXlc50FZFTJy+B+tChXy1icdEAY7uF0vCHsQQbBfJgDvZAXUObn2cceGjZKn/SwoIVUlsADfm/@vger.kernel.org
X-Gm-Message-State: AB4q+uFzZkygmwv/D6LH2z7avHKagEOcGKa/sGZ3IX/NyuwUCpZAYxm0
	PmcPpvR/0c0YmJETjNx5RQB0rur2kiJbdlJmlwor1PVVUoimJc0MDuBf+xfoLeFk77A=
X-Gm-Gg: AZFdTZf/8ByoMy9A25aMC0Lz/o3WTMdlZYQJGYsjkhkcBWrt/+9+0bCK4lyicKyZmBg
	xctCfz0Q0fxn6o+aKsEgrouIaLYxKyB8uxgQEXM5h7akFBMnZSrxfNevhpIHPlol/Xk2xFj0R06
	QwXi/Y6Wrxs48YPo0B2DpPl7gpYDDnOv6GuAMCLcw7qxcip1MenzwmniA2vW5TwN+0GYmgqtyef
	rTtxt0buMlkvgr5HeGkkv1NGC3XealfklHRjZ0XvxWZmaMATWNqWl6IFa9+NkJVNnIz9SQFrcUq
	AQaLPRYtxNSIaGzXSkDAVvkVIXj2u89+ZzTPw3N9FrzHPBay0awhZrw54VubCr+Pd5MEftp0V8R
	HnALaE93qHL9uHvmoJofqz9AtuO13Zt6NJLDoYgMNxA6GlDqgGdgK+S5DZDcQOgzfjjGo21jxHX
	zY6K5fVyUYvGqmdVZbYFiIFgRLYlNW7sddNH4AkRlU8NH7idRcrukafZ21lNlLgbPQ4uUZVtoZP
	Pt19rtNGYcCrZ5nUYQzm3X5nd+JYiwoOnIztBWwCBj5/Z2EQKMXXANR04OqXKJZngXEIevpJq3b
	GKOVnwjCskMWAQH5K0jdx4DB0UZRhmmWP8k0PR7cSYr2fy/QDy4/FMP48otP
X-Received: by 2002:a05:6000:420c:b0:4ef:f467:901d with SMTP id ffacd0b85a97d-4f00e1d5d63mr29185636f8f.53.1798453233561;
        Mon, 28 Dec 2026 02:20:33 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:33 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 11:19:44 +0100
Subject: [PATCH 7/9] pinctrl: qcom: spmi-mpp: Allow ABUS4 as AMUX route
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
Message-Id: <20261228-spmi-mpp-fixes-v1-7-6892b3a73c69@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
In-Reply-To: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

PMIC_MPP_AMUX_ROUTE_ABUS4 (7) is the last valid value of
"qcom,amux-route", both in the binding and in the register. The range
check rejects it, so it cannot be selected. Only reject values above it.

Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 7cb83dc79742..9236026430f7 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -479,7 +479,7 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 			pad->drive_strength = arg / PMIC_MPP_SINK_STEP_MA - 1;
 			break;
 		case PMIC_MPP_CONF_AMUX_ROUTE:
-			if (arg >= PMIC_MPP_AMUX_ROUTE_ABUS4)
+			if (arg > PMIC_MPP_AMUX_ROUTE_ABUS4)
 				return -EINVAL;
 			pad->amux_input = arg;
 			break;

-- 
2.56.1

