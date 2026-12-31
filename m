Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687114;
	b=l7Tjdmk9kS3iidaX0nrWYSmnAnG1zybXfg78WiTgXNqhf3KNanrSOQ5e1pofHo6YoZwy
	 nYXBrOGbs1WktJubrRKrP1sCVAHEKyi1IbeIMcV1VXSJ1w6hOUtDTcItx1bnT7L1lviTv
	 Jj++Y4nzx7V6IXAYzSFVVEQcHweJrF/vnOdpYmK1SO0XDE8dBt2wpHXI4wSLPQmlSa4iK
	 A5qyK/aZbHz3gaA1i7LrmfA/T9HE4r9TddokgGUrE48haw4WG6tPHJsJqyGHU47SWii15
	 E2l2Hk7bOIPaYFQEufj3eW52IBLrhtcdmAQWtcMXQ9288ogD1oTrrJ5gpvKg8N9AYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
	b=AyEDWvZeZQLcd78wtwyoCQz9N92M4FtlyYBgWyOrgjp4k9q/Noovj9M14kM5tvy52P9I
	 x2vL8E1HBKzthOegUMVER8Gl+7CYv8Zj5fK3FKo8TP5U4LoAIOEQ8C4yrNNsVNZb4znzN
	 uGkRgeKNfk7b19Spz0DxW4iwKQBSbIXnHLb8NWUa7esJsrT2KWbSCNhRZ+y/9CKFSij92
	 XTE3H7xMDKuGCY6lEVdwEBDgnrW0kCO8N/GxT4UR9eTmUgatGukedUXRTvmW7p4yyRmn9
	 g6+GiYrXzkz7E+Ck56FeRCEpGNiGDS6wQ7eT1ICH+2vyAWlwtKwzwAttUJFr0X24UHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoxqdEqe;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC212606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC212606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoxqdEqe
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso5286823b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687113; x=1799291913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=UoxqdEqeffW/f+wxXIE3vOf23usz6vbkvuu2/cHMDiAhVgHiK8in6Cmx5/5fjyIsci
         ctKlzWvILZonPKrNpW4wXv+2TAPs4QsoXIvyubJZzOFD8VoyaOqs6wemcRWnUbrBMA/O
         82tjmdxcYJhXlK5Uny/zyJbrrbwJ1gbQI8k8zZ15i3yNQUTmdSp40sYyUMeHPuHKITle
         Rl6/jPTeAHeGFNaHsQkSpPqtakVkD4iZocTnK/E7gkazQnQRU0h4BJ4KyWhmaHtZSOWG
         GwfYHg/jRQ4FcLNIhjMBRip8GFftAdYRB9VAYwDM38L2r5TXnYCL6l23REkydL1l6SYC
         oOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687113; x=1799291913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=MYE73GouvRY4vyzV+3eeQnWpkpXYEiJoz4aaDXA5EM5VgAua7UJJ94FscYH8lbkmio
         JMYqpE029NCS1BUPLg4MtVaP8QO+0qlN3lDrV9jEFRm4bCGk6HNt315GszlYrfJpBPm0
         RXIt0j3AZh7HROZutgTXKNwo165aqqY9Gy3jHziQ2PuCo5/PkSTM1EtoB2nae++SsgEw
         MoBrmRz5bRDOIZciQNttkhWOKFgumy3pddK8JTemK3P39IVFx3G0C84FSA7hV07UftM2
         Wv1xxysz8zvyvjbCBdJxBi13pg2zbNAnWG4s9lKDLWX7hbbGRJSPDx+UU5DyoQNC7RGt
         p5qg==
X-Forwarded-Encrypted: i=1; AL+hErEPG3AZ5t5+WliyEJZsnkiPVJeHWz/mRhjurob92A5jcNFjcOpbmSZDOHnv49SOOkeBI+zc9Nkt0JRv@vger.kernel.org
X-Gm-Message-State: AB4q+uFBUb8DrlciSZwUm7pq5ijp2Lf85eRJ4neV5dH9p+XGz40CjIsj
	zywBpkdxhxuw0XTc9FTkk9ilbtMoFa5Vx/MQvqmU3HddcHD2Vf2k/9VJ
X-Gm-Gg: AZFdTZdY8Y0+UzEESNUmuUNE4FzbORduAhW7vckHqnbDEuoMy65VyIblNdTr58UZeF2
	mUkH0S6fosikibVfUID7t/klXTzOQqB4cubLiKQsfmHXEr80y9KcxhzKKWDSi2WX3CQ1m85VfEV
	WrYxeQSt/1hr5VwYS/1y+UmjSK6+Tfu8MwBmz/FcrloUBtOY3nm+Dwc3/YZg/dhU4i+OYTWmU42
	PS6aWTD7iJfviD2CoVKT7y4anbIc8KwHvQvAGDGlJP9TDZwYOo9GH7U0AxaGDk3FxiorUTav9/l
	dJmdAnjrAj8xiINNpfKODQB9mSf1rjh7k9J6kE0MdygjIFotTC0Ig/WI4+DnBNArCQeQ33ZjAK2
	1kSLm9kUkyOTEvd5pPuO4r9F4Zc/RPTKAsyHXvuH8D4vO1/xCCPpupPPrxeQr8mr3Eb+hhuYj/1
	Hgk1mH1OmF0IgMIzPkgGq70AdyExrCocxi2Ss2zOFmUHeHM/pGGn8zU3ZLu2xg1Acad6Iq2ci1F
	RSwA32zU92xAwZSSTXPvYeGeNwoAta1Fmr0TleQY8RAjzQ8WOd0UEX6EmDxWZ/h1Vbh2tso0ifU
	YxdAed3GPcEx8D4cEPpQsmMwJqzJKMdceijTrbnlwpv1iZy4uA+ujmEh/RvbXIyp7yekAIrlgZa
	wWYWNZ678RWcNnUl+YU43bG14JucIC45Qf2+xX/g2VvIVjeimkbQYZb5fTlsnfzSZUc30Zv1H4I
	BzAQ5CdVkJvmM=
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr21460621a91.66.1798687113014;
        Wed, 30 Dec 2026 19:18:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:32 -0800 (PST)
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
Subject: [PATCH v2 2/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Thu, 31 Dec 2026 10:17:05 +0700
Message-ID: <20261231031705.261930-3-phucduc.bui@gmail.com>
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

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0

