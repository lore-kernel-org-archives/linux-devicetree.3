Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762770;
	b=eGwfqLEa0xUHz+0oNwKldXwC57xv3JWXjTFBH/1pPRtLNcavaCUJ1Yds7cZd8WciEUS1
	 XCI/oe3SQfqcerjejCD/5sjj1/5AOU5v3rDJsJCw8ZYXJI9Bqr82t3x9yN171R+Qk/FEL
	 Epyq1jpL8d2/0TlXOiQseiIoVwrhhwUT+/6gJQUwvW6p+awtGR9tBFQf0kmowlgaG0dDU
	 AqQkvxpOso8jptNkYC6JNWf42W9+q1oYa5zSFpbeUXLiE01aG6aVcLoUINPKBTlkz5biN
	 99hnJnsNkaBAwkQTslse4mNYUn2lF0qjvUeJ7G1O//lp2IujTOeuIe+zSkjsy+/yZ7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
	b=eU3SwW+50BZYjGsmZvHFcjOjeJ72CtV86egVxn3IFJRlmeMrIDtVJuIQmTDAssAssmee
	 GEmWjWWIb/Z8W+uBLHbwoIPfy9wE5PGAgyFPJcQED37oehrYLH280tq3rwJZMuPi6zzDh
	 m+a27ol4twygHTZMB7iB8XuOLc5o/U1SG24xReQCxswwWOOT47RA05a9SdeMV/H+09AaC
	 UdiGxvFH1Zz5DsqUFUNFQTHLx8xtkBCIs7BjVpZSDR/OOfCIGCBc18sY51bYuoGuDPnsp
	 KuXCj8BWNH9yFZpj/i02ppKg7PzTV3eLZgSaSOQZC6XMb8TxeLhSOJEUcTawgzTYdzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fvjiXDdz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EE3606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fvjiXDdz
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso44029a12.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 12:46:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796762768; cv=none;
        d=google.com; s=arc-20260327;
        b=asH8tFiocDYGiKJ/B2YuY/AGB9i6gjrsVbddKzXQfsD1TBaJBZ8u6ptBaYk0jlsA0z
         bcKpDhPxIBnJW18ZObDnx3yN/V/0V3jkymlvcpdlpBgVS2cPaOIM8EkHEJeJp1WHfZYH
         xNVugQSKNdV/urlaPcJWX+Oih4tJv0unk57hf8W53X+hrrgVY/HU6FCVCAChDrh/WrrA
         S4eCGLBxzYyyVGj264SyEo4HWx96ApGfvI24fNqBYNPvi7iihAHiXkDj5AWc2/+OmlcK
         5mbwdAFa6fbKpNRZ+nhle/yzNrONspG1HvXU6Cb0ddd5Ogjp0x0ATJIenVxFpKTgaOs8
         pyyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        fh=cOfW53DtNcB4xjurBVAEzKOXS6rCyz3+bcB83ymVrl8=;
        b=EBFqezWTeIWJi7yeQG/sPcEbK6md2qdP2kR5U0FL2rSHVvR0x54ZHUwW6o9W4+czAe
         fM5neCfVVKbk14Bv7x1muC2m425I/WnCo2A6oqpnbtoiDztcCgqzeEMui7bSxgqcXq0c
         w9B5nWRYjcdBdwQPE0ogIrbUVCNSmWATnSfN/khBiJK8Ynhs20ND7/aFugtZouCzUmIr
         NQ3YTXlPWQ99mR7PJGx1hcPoAP46/uutWAqpo1GhTrTe+Db5FRWwm3DXiE9pm2+2w6eK
         uu1y3+js3v9AlnQFES5KLkyZ+ff3QvEitWjaznZBkyAsyVIS/Eg/nxuu7sMh7e2mMeqM
         Ysaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796762768; x=1797367568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        b=fvjiXDdzNxYZREIDMGQ/M1T5yUCCUMn9BBE6Uj+DcPl3eMVu1tTr25U0PbtsGsWCAf
         Vkey0P04lYgsc/RGjUnnDi2r4raf/gyLp5EOxat03odvGgXqU8ebklegqvcsiiCSFwy8
         Oj1feoPLsoag+/TAMfESedEOnoN6QG9wO9ZJk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762768; x=1797367568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        b=t4VZ4QJCLuZoxar3RBPP116FtBE0PHv2y+sOhTtYaGYlQGMXxtP1W/vqPwvRt+pAHO
         lc8oUhSZ7BQOFQZST0AE93rBOQMkPgUi450wgJYoPyDYjaLMAdwQ481n9K662NSht+WO
         DR8x9F86/uzeOPvThjB9JTNoElsCv9bXKpo28xzw+qWoIJcjEQYrPowiKyMP0HGBcXA5
         DrMYTkii3a7bZMy3BgaMCXiy1/FD7dBrterP9+EcNslx0x0PN9Dsj9yF6Efb0pFsHch5
         bnC73Ud+ZhqD58qG9sjrGJmSEyFIgYo+Jvb34ix2LlYiFb40FHzNY/s5xr0cBA6aqIA3
         vOmw==
X-Forwarded-Encrypted: i=1; AL+hErELBGRyOd6PgWxsJzidUmU5IVGnvRep1urD5B6tpqt+cyfcPWAtnj4rvIjPRbAU5IAeIhFJ5pAKnL9u@vger.kernel.org
X-Gm-Message-State: AB4q+uEdfnEjLSoxS4+SdvpSnesP523ThVjZfP6DmXkuy8N2gGzDTZty
	BQeNjM+u3ssWEXiLb1L1W8ledrjh8EdMrI0aTGUFRCJxETTMbIMU3FLMB9HTuoqc/ibSRF5/+VU
	6qywv1tCirkL0q8mj4sMIBQzniZbBWQ6O9uiDGIur
X-Gm-Gg: AZFdTZcByzTWRkwMmQYxaSmT3V1wgFCOaS02bYoIM19+AyomyoOtMzoUTKatA1BAmRR
	Bma86JdSPY172yRkh5OEf6YvMkOs2g2N/cpdFvZH8SzviwDni2gRW5Rx6XmNlW2RKBHEZRe918B
	JkRpDxYFmoqyR0QU+SzuLJjrVS3KpaJSyVLEz/+JvljnydHzlLvCIfeC/8CRbuIuhNq1Kn/ioAr
	uyg5LYa+BWFhFJWkOSt0SGH8fIbkC8VbC9yIS/KUNGTCXC+KrrDyDy7hrdgDUEnydjAja1qVr0T
	Kok/7jWLV2od05x9qtcfHysd2cxF2fNy5ogNLX4fMTvoBWxG4AJa/AHXSiB3q4FuLG/LV7DX+PK
	GKmqu6yBSDu4g/mGxzTi7SSv/driu8Wgeul1Tb8myy/hz8T+wX3ee2Rcm1l5Ns2Ix1hT+a75LfE
	6N
X-Received: by 2002:a05:6402:5007:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6be65f76890mr211016a12.27.1796762767935; Tue, 08 Dec 2026
 12:46:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com>
 <20261208133033.2212023-1-angelo.compagnucci@gmail.com> <20261208170348.1280760-1-weihong.guan@gmail.com>
In-Reply-To: <20261208170348.1280760-1-weihong.guan@gmail.com>
From: Simon Glass <sjg@chromium.org>
Date: Wed, 9 Dec 2026 09:45:54 +1300
X-Gm-Features: Aa3M54qqATlCYYxxNdFzXpL_MXTRy1LQ69cJBNiT_fQ3025dzFcMTh1pgHzN08I
Message-ID: <CAFLszTjPsMfz4F9xH6vZT1v8xaaVA3aWmuYEyuWK3AQKgsw5fA@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	Jonas Karlman <jonas@kwiboo.se>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Weihong,

On Wed, 9 Dec 2026 at 06:03, Weihong Guan <weihong.guan@gmail.com> wrote:
>
> Hi Angelo,
>
> Thanks, that helps a lot. v4 is out:
>
> https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
>
> I tested it on a Mini B from RAM with the root on the microSD card, so
> booting from the SPI NAND and the Mini A setup are the two cases I
> haven't covered; your Tested-by on those would be very welcome. Note
> the NAND partitions in the Mini B dts are those of Simon's U-Boot
> series, which matches your setup.
>
> For the timer: with v4 the kernel should say "arch_timer: cp15 timer
> running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
> clock (date, clock_gettime()) can then drift away from the kernel's
> when the firmware leaves CNTVOFF nonzero.
>
> Looking forward to the Mini A patches.
>

Thanks for picking this up. I still have a board in my lab but haven't
made time to do another spin.

Regards,
Simon
