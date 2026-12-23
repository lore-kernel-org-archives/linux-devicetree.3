Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004598;
	b=yeQPd9R2N6ptNsVzK1BTYWDjV1/E6yyclcrhVa1JFYjyOWpt84ozT8qndIS+DPv1INOh
	 3kiPthaSFTwMrjo9KvGQae2yZu3H/0fXtJZpDGGrNIfEPipAArJ5nSL97bKD5c0FtK9SO
	 pNe0Q5U56xMcsNtoDYKB6zWK/WKzl4s2Lykq0fzxaxjJhlQ334AxMHFHfi6gdE/cEAHlL
	 /n5wGBm916fLdcX93UevS4orPInnPhueTt/PW55yH8J0Icdbp34Sg6OJY7lT5s5S+Ag7j
	 wrgRmkfwq+bL+oA+XVuSRM/NGM4sK6GSbl2exj90uIPlowBrrxz44+2Dn0fF4gvn8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
	b=YU2yxWvuCGbq8swxmpk+gUHEqJycEZodqrS6kp2l1lEq5uVFBqu0ZqrynTyJLM8uGWdj
	 sm9fODmpTB/BTaY19BGeunLuxQkWOkKPH3OtqD3jk8A3OuR1DTIxrgeeVBuRNqtPt1r8y
	 RaYtrHT9BDOsFBGvBD+uSzMB1zezo5yNI3M5RrmYGEFA7xDYLsDR/iMiK/QSbBeMfcbsC
	 R6YPjQU46W4PgKR8HLFJcdcj0jmszd7z8lsHIVhnjSy/D36q6LDAVImeESY6TBK6SgJZK
	 ZDlnbPk9qF4iLcU5PW9FwAs8Ya7BQ/G3S281NFZKX7yhZASjkVGMnfV3KcUHfI9lfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYysJ1ZD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA429606A33C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA429606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GYysJ1ZD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab327ff1bso943337eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004597; x=1798609397; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
        b=GYysJ1ZDJtIZBp3ciIouhP7xaf4eRAbuwLmVpSMalns0nvBBibKMQloCA6Pos9HaFA
         TPPzTBQx38oygd+hAFzNTi0TREK23nP9chz3o3beLd92kc9S3P4nDXkvA2lNva1NK7H8
         oONpJD4L/bN7N21v8mFKkUWHCjXiDHsSDPGHlkPZkK7HSIPyewuc6RhFLmHdntd334m5
         VeXRMjsIb1UEx++OytuUL4hUZQ32S9Ore4nAYx6QPGr9HLwYNXsEdrNkPbLmMswTwH+S
         xGYD023xoNj49Zi9zlQ8yuxddn6q2FoctLyhjlJ+N5o3K1zPPgU5cIDXy0f4LU7fLauz
         TKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004597; x=1798609397;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sdz2seN73uLvpzvGaOSM2AhvWXIFjSS//23yMKwa8i0=;
        b=irE19fQVbxA5m5Omlk3cFyVuc+aVNBo5kpoCpEazqlhVX0MADqn0bFQ+qyY0GzgGc4
         OmVFix99PzdRj9LVbKGRlwp4ikSdiGWrKUNoUv7QGhCgfKdj2SYFwTKTJ6iAcsT6JZg/
         92+ueyjuQNTJuKt5tZPDvA21rjDqmbdB9PJ+FlekajqSMiKs32iPnzPs1c9TOSCinBl3
         OoQC7VXp5uRFg7WdovWN24mRLzzAn+tHOqbYO9W2DbKZE1ekjjt1S/5cKqmQewwtWTsi
         YgyWIuaJIQxlzAbOOp9Kb/EtQ33l3mibRKMa37JotohgxBPbaUZRV3B5iMcjeG8yAUpp
         cnVQ==
X-Forwarded-Encrypted: i=1; AL+hErGalPZiTVKgbpXgmLRxhpNiUEW+T4qkoN5zXrCDT0vo0RWxlMeVs3vz9aoSYV7MOXGZ+YkSh3yd5agP@vger.kernel.org
X-Gm-Message-State: AB4q+uEnG0MrNDmtUgnroU+ns3mK8QvGF2S2iAGE/70qFqNzVUT4nPHV
	C0/rj4Ht8CV4W1wl2gooJxoP7p/RfuZwjStDFB+/xGPIYmqM9YofDL8od3DK8g==
X-Gm-Gg: AZFdTZdv9VqDaHHVOgfOisqoi2JV1uhnfhOvZCgJ7tL+/eMXHevHEoiT83OW0e+QgWd
	AVqPZwrXdScsdtu3dJQULsGGsehzBPSO0AA0Ll2m9+b+nrL+GQpeMKNDGb3T6AUOHLvm1pdqyiz
	1PvhPG0GHo1ofw0pF/2Y3gV+zGzyH4wSJq1kAbZk0i0Mb0ydhD7y3rxWRg8GsCAGo+9uzeBDEdQ
	kdaDHxExwhqqI5N+DpGlAZH5ZvTlImfU/Z2K7Ee3z9zN0ehhtFYJT27RNJ127kW+RCnTgdOV7f1
	gz8icGW63/tZzI358TpjBS16pATmOdF1naEDd0H5xAkewhgRCt+BY5eSkOnBsVmACuYxLZ9OYdq
	MyzAJmQNJRyJ213OPH+uY5XiPtSyXj+eGn752VUsJtA375NjZulId/j6Yp3zgV8eoxjrVCC6kEv
	MjrCRCTC6rI/JWNqqr6W7sXAw5v/t62csMcUEpvArK6kGleWwX+YOtXzAgx7XAP0EvWNLF/GNJB
	EoJxxjQcOtfgbr0zreOnbSm9QN3e4vhmI8THA3uOUf33Hxzln0ERVHqxpxZtdXABWEJ+4WM2bwJ
	0iSdW3fOpZunZg8FnqVg6FAvlm9Bxz/0YDaFrhmrtDnBy9bNEyau/NZkaTOu3nVwro6FX3t8UaP
	PuNKKYxdkIJ1BpQY=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr6821745eec.6.1798004596818;
        Tue, 22 Dec 2026 21:43:16 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm38946387eec.14.2026.12.22.21.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:16 -0800 (PST)
Date: Tue, 22 Dec 2026 21:43:15 -0800
Message-ID: <83d298ee0bafee27cfac2ba0d4d513cf@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Mizuno Miotsuki <founder@crepuse.com>
Cc: Icenowy Zheng <uwu@icenowy.me>,
	icenowy@aosc.io,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 RESEND 0/3] Add Nsiway NS2009 resistive touchscreen support
In-Reply-To: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
References: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Miotsuki,

On Wed, Dec 02, 2026 at 09:45:21PM +0000, Mizuno Miotsuki via B4 Relay wrote:
> TSC2007 reuse was investigated, but polling and raw-contact handling still
> need separate policy and TI hardware regression coverage is outstanding.

NS2009 speaks the same I2C protocol as TI TSC2007, so I would rather not
add a separate driver or binding for it.

Could you please extend drivers/input/touchscreen/tsc2007_core.c
instead? Chip match data for "nsiway,ns2009" can isolate NS2009
differences without disturbing existing TI hardware.

Polling when client->irq is absent, vdd/vref regulator support, and
standard touchscreen-x-plate-ohms or raw Z1 contact detection via
touchscreen-min-pressure also fit cleanly into tsc2007.

Please also add "nsiway,ns2009" to
Documentation/devicetree/bindings/input/touchscreen/ti,tsc2007.yaml
instead of introducing nsiway,ns2009.yaml, referencing touchscreen.yaml
so both chips share the common binding properties.

Thanks.

-- 
Dmitry
