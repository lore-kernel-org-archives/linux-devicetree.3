Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687106;
	b=xiIm9MdGBchHWW/BHiYmPVG8ctP4XiUbLmT516BRkj0nlnQ0yb4xTwhZClwBhkp+pmfV
	 3WaicVRGzjdSxzNR9xNsqvX8eWgGixMMUXUy/y4rGcBojmNg6SKgYGuuAEfFjzAuYhqoy
	 FtVCqYxb99vZSGl2TBDiFXhDiV7KSG/0WPy6GB9GBueQDaLBP3tHmQLQsOacMK3DlBmDc
	 iRTK9L1IEr0ZjXP9vQW3mjNBgF/9p3bHDkYw6YKKNJh4xZw/ufLjtS7Rgtyegbl2J+1Kg
	 qhC0DHaZz06U1duq+W2Kv3AnYNh3JRgzJb4bw6Euv7fE6QNfvFMBAx/djMjacfd739A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
	b=jgllhlEbawR+WMOaY03Dbq1l56ktm2xjf1CSD0Pkosnp2MYcS2c9NGXf+pGARlzD//UB
	 CCgNkeCe8rrB8AxOm5nWwWW3Bx0HCiCFVg/1LUYF1BnvHs3xc/9J008OLYGvcqYOjYTfp
	 xguCPbnCcLyhR5zw27QOZaBuiZ0hQrNcUj5b0Thrp3DCqCObt7bsOEhQq3Afy8Xnpso5d
	 BjLOl1HSWE9XmCAvJJfL3aSLdDkEb5VMm4bpwJgB0CoITmPIBvP39KWk5eeD/v8wIZ8EL
	 pcpCnuySs17VMBB+Y10PMB0418C2/K9YV2PHectegP+tWNxM1vHuk3pTSYguoZEgERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9hZBVpJ;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F219606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F219606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9hZBVpJ
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso3302035a91.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687106; x=1799291906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=e9hZBVpJJ8ZeSyMHPFu0tmOIobVPUW3qosJ1RS4a+Zcl6Z94/ZFDeBmx2WdKK4Jx6W
         stRYfF42KvP0SegMTbD1flx8IZBV3mYKfBlGWQFIadWPGU2AFBHx8Wv9qUkbEqx/IiMk
         IGWpsbrhs5lZtdygZ+Euz9Z6lOaWS7qXinN2jRg+LnDyjYVumYdGp3ph1WeKouFixIci
         kNxTV0BViHe6zYGWR//MMWyspJUARW1JvkHRt8UCA/8pc8elnhq5dAaLTaAeFi4rVa+m
         V0pRN2zYI2cbj3TTYOtP/JCwcUSsBkdTSqOPavjGdhnXo0mBdISWz1Kck/MjBXwL3THo
         kGtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687106; x=1799291906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=jeFEhrERdyYsHSFOdVWD6XMs/NYjEF6xZQbEoWtHfbLQTQ9ZJg87KtxxRmpyxV2ax6
         q6Y5DJiOIxtRW6foS0Sv9yKomEe9SxSm1w5RMiLsNzH2GvavOr5NSW5s/9JZst2DNMhr
         zcsFA/EyjB8teGkSYF4sHJMU7PYX0IpJECTd5diE58xaPbECh9kTefh3GD1KB/Ic8wPb
         1tdiw/oS1hu+7HKsTzFXKUukvs6/mIKTd8yAh/1dLsKEihHMt9StFn/lq4u/2grkMlM5
         5WI4F182rztHw7c4PNeU9Lq+rrgGdixsfckCAAXgrfdmHkbMGDyVz2B3EbgiAziGILKz
         cbWA==
X-Forwarded-Encrypted: i=1; AL+hErGRwiRvhBqxXdSU59NqeyPMMnHijFaGfRqNRRMWdj1UsZ2IahKox73ZQR4eardAFklJAkkElSEwvx2q@vger.kernel.org
X-Gm-Message-State: AB4q+uEjNdfczh/DHZx1uRMcROPNDv9IlTsO0KbMzHuVhn0+9dM3Ztbs
	6qexfvQogcYq0jJgOkKuIEimGliOtqLBWILWmwelRzAVYA7GszmDsNjX
X-Gm-Gg: AZFdTZc0QIcQmNiJrkQVOHDTkeqyDKG1BkXaOLKTLMLSEhbCqTo51I6XGh78f46GO51
	5DRe9918L6U1ESfN6Gl24ymwpoOAOCNq09UsoD21ufJzwi6Dnqgs5xhP+mqsWwlQV0MEYJrJVug
	pHB77RMxPuHUzmMc56l9xXtbrAorVAWA0qyi7jGKmMtNRLcyzwKOkI8qFF8zEpeXmLZ4/pUIEh0
	WaN3YhkGg6FA+2w7QW1ZBiqR+z8lPbMuyME5Q9Lbc8rbsEpUMP7oeFogWW5WmqCWgdv8zKr6F/p
	d+/809EgH3mYq8UW+6o8m++RWg+F6CtVBNq1+6nnYL261+qKxlIrUXw6PAp1Mq2xkH/oiQl2fpC
	usgY+1YLdETUtzzyqn1fTuCHSSfNLg+7QcdN9u+sbgTEgd9MZRmRZ8BkMy7o3DoMT5AMkojyLRX
	2QY1qDYsrpzw7YXD3Swrv4E/7ZSvWU6NKqWUamM3c8uw/9fE2wMoimF5+8TMckVHamA7FgSU0ev
	+t8jhiEKUCMoG4D6dtNENm+/mLoVgxJvsFLoBXQdn7QQ5nbeq8iq5zsmhRvA4rWL4IvpLSCx//7
	R5H+jy4Iotx1Tc75K7eV5j6SR0ECDdnqeXsHJF9hiVigjRfY7O47jyYBC3h6MQAWczv8b5NBJ6r
	0WCxf3M2ArBkt0x6ld0YZz8uE8j6ZqhvE8976+hOzdf2dJgAWQqvsm7wfmsWPgmdTNg==
X-Received: by 2002:a17:90b:1a8f:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3bbbb8e2a16mr21950626a91.56.1798687105870;
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Thu, 31 Dec 2026 10:17:04 +0700
Message-ID: <20261231031705.261930-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: ae884ae78a23 ("ASoC: es8328: Let device auto detect ratios in slave mode")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tag 

 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 554e0bd94d91..91d69750d910 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -586,7 +586,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0

