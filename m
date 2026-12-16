Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457627;
	b=Du+zQmCOsMmUQyNo8WxZ4ReIzp5S+ytvTZ7oIRtoo3gj6w+/xZSSDohCrew+tDO7jodF
	 xSBEp9AYZ693vuZbwRm2woIqtuTmS5wZySYTF+Xt2b7GdrSmK52Mlk7MqyfOftSVFR6Kj
	 LGuvexuDa9w2O0yy7JaRtBUbJxgEFl/+wXWBEYZDKR1182eS7hraGE3MXrVn7Hndhr9rN
	 szb4LtSOGAL06tZCDiP2q4bS3SaMOYjqJfLhmBZbe8iztf+UuX/U5nHzvQ/MFEGI24M4X
	 eCnpTq+7W2bPWtPgqeOtnJGIH7xILR0czo1c7lKKK6UFf3fK5EHHtF3213Qeih/sGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457627;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=;
	b=U2qxOfYGI3b9D7yjgbKrqGoNWfPuT+1v3lggX2ok6VdSNBAuUXElKqN4S7nx6RMKAry+
	 DjyGzlH5k7aLmv8a6+86zuXHs0yo1ZXgulMWM24hIDiu+LTHK9Ag5Z9swrydLJ/mqc06z
	 a73RDoltMTsi4xCcoe/Miz+j3jgZmjzv+X/F/oGpQKDwjNUkmbsq0bRnDWnfEYtqtDGuq
	 2Iu6AkLFAFxTEuYEIed9yr7Uxd5soQ/MOLrMFZNCyvdIqBq/PmgsrdbrUhMJdB5PCDttZ
	 AtH2tYpzPz1bHHHu72rJhQ4XjDBJimZJo2bTyDCiKM6z7nWKgNDfpyOzfvr1DK3HDig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D2E606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 21:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D2E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso1067695e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:47:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457625; x=1798062425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=;
        b=hLbxSiw4aRe2EUhf+uVRquv2zBAgv0p2BpkljgZETelGLH4/QM6ZCYOMaWGd4ryWjh
         sr0WEdYsIFo+ER3Mffqa6pnLdILYHdU8QusvkZtSJZDOZlGnuTY53NufIiMdgP2Y7Tch
         aVmIzwuRDux/bePCPb1/xC91ywZCLaidzXrpOO8sQhWwcpP/vqT5jbuPxJ+xZgFvsyIB
         IkYnA0ETQq+k/yeH2ZcxJ9eZEC5hXRxeLLIhSliavMUqD6fpoWReVmGzsHcX8wPxhMGt
         cPD0sXDhnn3hjqA8I1bNMDqHwRYui5EIeav1tvCYVM0DUXD839KS7bju5G+hfI5h2ng7
         4GTw==
X-Forwarded-Encrypted: i=1; AL+hErE43BHbQI+2lmWDeUUpZdwDyW3NSFwcoyNh3eMoUBS9PACGsxR+uFQ6bPxN6rtrqzpe6h/hWU5MW7eO@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BQ2Y3sf8bqnydn/RbIr56PGsup/dcTy5uS0pVzjNyVC5dRDt
	QDaTyQ9KP25Ib1H9VsFWPFfxQx3dqxEwpKeNzrsrepTpfS8GE5PcDdqQ
X-Gm-Gg: AZFdTZfbTijBHfDlxIXg2TlDp4ai/+Ae6c8dQN1Tt84zGnyW0ulJ1yNJguD9hbmX4Tn
	aoWCNExSOBZZPEcj5ysrTMN6v/yV1J2DxoNgeXxn+YGDBiSwQRM7s90jMaJrLdkA09R1MdtbxXU
	He9jAkjayGGmsRfEdRexZxzvuJixNMlT1jDB6bzWIAIv9OjjfLZ9K3uEw4dbSWGQr05NPIfIZfE
	TSevU6bb1qIjJy3g7OtxxUoDhqUJV+UYA+EaDylt/shK494IVrSbxRZneFsqv2KJVDcMuYmeQhs
	w6Njw8CTwC5EA/y6cruDa0Siuj5N7ctWOAOBSONFIZfCFEtc2hEdlDvX+JWVCIbmWSS5CHEAt7L
	d16/P55m3BtmZUTInxK6RO5HXh/nbE22OLn/aOLrwLNVl/WcTa+9V3B0PtJ7hPEJSDa2bHjCCPx
	+EcFJRt1qts7/CNd2sPUJcgyth5HSxIozDluI/ZTMezpGovjNTX+5zDWYiW07tIV6E+BJWiGEU0
	QyS99tU6vOTXeezIN1goRdA0bHYUBwgvTZTCj5cZRClIuWw64rG2HUAvFbVkTvjDLKGf+yr65OD
	drLuvt82d/oleGo0mpgDsq/8NvAVrUM1M7/ZVyP7BiHWNLXnuV+ZV2HqKKkTES8cEF8oh8Xutfn
	dFFwOt5SUYdikBYJv7qtszvyHqJI/tH9RnjnCG0jDUCxiBA==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr66132235e9.25.1797457625044;
        Wed, 16 Dec 2026 13:47:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm8493886f8f.53.2026.12.16.13.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:47:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 0/3] Add T7 PWM bus clock support
Date: Wed, 16 Dec 2026 21:47:02 +0000
Message-ID: <20261216214702.1919282-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ronald,

On 14/12/26 20:59, Ronald Claveau wrote:
> The PWM controllers on the Amlogic S4 SoC have a system clock that
> controls access to the controller, in addition to the two input
> clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
> this third clock too.

Tested on the Khadas VIM4 (T7), on next-20261215, without
clk_ignore_unused.

Without this series, the PWM A/B bus clock is switched off as unused at
boot, the 32 kHz pwm-clock for the WiFi module (BCM43752 on SDIO) stops,
and brcmfmac fails with "brcmf_sdio_htclk: HT Avail timeout". With it,
the firmware loads, and WiFi scans, connects (WPA2) and gets an address.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas
