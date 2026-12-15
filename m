Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351061;
	b=UGpCRaGmfH/f0lXSIB6FdEzr8vK9Yhe/dDcBN0wguiIXngzRi6VMdfozUaWeMludTssC
	 xm0+bsbMERSc323AXy50NkYDyTPaDyCT7li3GAuzeHV62yOberGFvDEHaFtwprwB/lWjR
	 oRkqW7FsmNEon6RkOJMlLldLVnhZNRtKHAZNNH8ksLgHsJDtU2Eus8ogKmH9X4LQPqD4F
	 AJrypzNaN7Ijwn7eOOcOxK1nGYOdWJOtxMVOhYO/nyPSue0WAYL2Tc2tYrd3YmVqPVMb2
	 YDeFDhlTAZ6y+sk2mJcCyGUhRFfOB7bIGWfviYx8ZYn4If5pxv8Q1UJRBsuyPgEAKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
	b=rU/53kpXir4v6ZPLrT7fxPKRtnCZTokm3LGZ5+enuVYGzn35knG/aX+UgKJNadFA5/DG
	 Hy1Hk0Yrngk+YstbszCVzI/E3Rd0T+wYtHg4lF36f5tvEj8fGT3U6dLeVZXBhASEa8Lbn
	 0EiFOWGjercSZHYLOQGGcRIdKdQpDBiJ8FL1DEVKST85VLlAyWxoz+5QdtXbFEBE4Zi2B
	 SFmvNFo/9xSg85wkt7qeNqDPMnQoJ+057gmqVef5pbbZM13fSpRyrk8L0SQYHxmCsm5c3
	 kftvLjqHAUgzLM4N6IklkvJ1ybNyEyJgtNV45oAP/GmfMf7M0UsllsrZOgAez+v7oiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfq2Z+kJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5A7606A338
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5A7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfq2Z+kJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so1306429eec.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351060; x=1797955860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=Mfq2Z+kJxtDcd7ZFZU74RFCje5YvHcRiGAaZ2MasQVWD/XwlIphiRTvEt5XvB1l7Pb
         qO1umdTDWMfSmRLKg1OTroouFHNxspfoN744FXrm1D3oUzt94ZT+ECdQR7Mx0jmPQC3X
         8z6KrJzcYafEBg5mZSbFqfzyS7JJ4ikTN/9C+3h4InO8Di5n4IOqQu9k4v/XMTVmlBpe
         9Hd3uFPsIgWa0gsjOxswMjZ1eAJqWG6l5J6qJY3ccTxOaxwv0VgsDU40W6jiwyWu/nfA
         wRWiur37W/jLIrHDfXXdx8aMgvt4PHHQQPbaFZuAr+20ofSLAQRl1NEVvrlRCSkOX6pd
         X/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351060; x=1797955860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=v2V3vnnnUYHZDE8Ar0KX3739UBNNukTO3XcULJtLHAHqR/cMT8Rp4kQzi0tqfJi8Eq
         v18zKmEjzl7HcP+Ob0IG52R1qVLB6EK1SyFwzEXOGbXEYtDzRiy1TMNwuYxKBtmKV08E
         w/HFWqMgbKPS3q1GLlh9yMdVYfdE2h18tQ1a/M/LS129SYQFkb/Yb/5FfTfEQFAW7xQY
         dZ2G90RBS06XUT5eZCb6cR7JF0RmXgLhzQmpaAhhuHaRyHI7GQs96XfAqt052Flf3C1g
         iWMyCL5+46VU6DvuxyxLgg92LNqB4tS+TjW26DQbWRFqG0wk4Nv2dBHG0leBHlzKyaPZ
         GdhA==
X-Forwarded-Encrypted: i=1; AL+hErF7CVSb3kT+OdMa6wr7+yOXW5i3ON2ywKyGfdIxzJKorclMmqwFMAqj2BLBX+s/hLeaHPQtF/ynTNQ5@vger.kernel.org
X-Gm-Message-State: AB4q+uF6VQ/xv1a/K4sKdkBTX+uf5tooJdv2tX19N/QVR+GDN/AQ3lxv
	0+sHajzZwnk9aigXsoZc8H2HkR9NJszyPe0alN4iXY2f0sp+lowI7q4B
X-Gm-Gg: AZFdTZfeYRSlv8yXqYzxbXQB29egIFZXa7jsCoYSnSdGIkA0FtTYrTovsoWCJQyg0W0
	h9mqQrlPH1IbbDSiwh+/p6qvyYytDx+Pl/fKPGyA3XkakByriQgJELJNtEMLO23IY4YD9ie/3wx
	QzhrIENLvTGeeR+p99pu4hViF2ihIukOWn7N5hdEN07grwoWf0np4XB/tEhWV0UCvzqVUxBc9Mj
	UcfwAAiEv1WxO5fGLEkal63PO6WXK5fU3V7ZChG/iGshcEqTZOW+3eMHamxuQaHslBd76R9R3iS
	X5FFLkEw4kKrqfI+SEjba6AqXrASGXZ8p7xhptFzfTjONBwmj0+9ERA+RzQ2J1/AhbHBJh7dm03
	pVOc7GYAwdJJH7YM3sSbF5k5D8oN+N6rTBkfxxWjF+kFNJK99BWR1kU13dZ3T3vMzq/NxxzkLmY
	l61oAefNt2e8M5vjQylRBZ8L6eSFuMqegN+SC4qFR2UWlXD//nan10ue00zJeCJYfbRXD4sK1ID
	iP24rRE2SQF8fnttiBDwbduxL+4jjJpsdZyD7wotup4yJnRC89fCrJxgcx1C6VsurpmmvZXpZQO
	gNs79zKXF/pyZl1hvJVm1WBtoVQif/gzLJ7D2i8R94I1gTmqL3UDjqn0oePdWKmlesIVXDHYcB8
	=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr14019120eec.21.1797351060483;
        Tue, 15 Dec 2026 08:11:00 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:57 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 16:10:18 +0000
Message-ID: <20261215161023.2055073-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-7-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-7-jerrysteve1101@gmail.com>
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

Hi Jun,

Tested v3 on the RK3588 laptop with the SC8886 (manufacturer ID 0x01,
device ID 0x66), on 7.4-rc6 plus the laptop's own patches. 6/8 needed
its context fixed by hand: 7.4-rc6 still has positional i2c_device_id
entries and {} terminators in both tables, where your base has
designated initializers and { }. Your + lines applied unchanged.
Our own module-alias patch for bq257xx_charger, which 7/8 replaces, was
reverted. REGULATOR_BQ257XX built as a module; the devicetree has no
regulators node.

With "southchip,sc8886":
- The new ID check passes (0x01/0x66), bq257xx binds, and the charger
  reports "Southchip Semiconductor".
- Charging works as before. Power came from a 5 V USB-C port (no PD
  contract) with the DC jack unplugged: online, Charging, 0.19-0.26 A
  into the battery. The limits read as before (2.496 A charge, 3 A
  input), but charging at those currents was not tried.
- The charge voltage register went from 0x21f0 to 0x21f8: 8696 mV,
  the nearest step below the battery's 8.70 V, where the bq25703a
  layout stopped at 8688 mV.
- The charger and regulator modules autoload.

With "ti,bq25703a" the charger reads the same values as before the
series (Texas Instruments, 8688 mV).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
