Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920510;
	b=wCgi/mcqdoltTVJ8qeN0yYpvjuyymnvrv3TxvQc4Ubz+VIRGRbLW62aMrVySkg0+uTmg
	 Fp9+z4IMe2TttQfbKArUkGTSBGMWreEtFTqD3jlgGlJyB2W3WARFE6nqhwA9bZpBULWqQ
	 4K9+F4GPtyQpcF58xkM7KZNHNRkWe2YYFrZU3cwFjAe3JoVRCrlDFTqvNooMPlS7/n2Xk
	 qosJKIwnjDQx6gcXNdfxmabD0wsGJ/ZXFfsCtAIUkAvfc7n2WMkLeWYL9XjwahFti4HP/
	 /1dom/SPj2nSciEEOTMVqqGATV7Qy0TTPkWwuiAdkUr91trFu0o/pDunESsZaTkyTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
	b=oBv25TydnWpElKrmx8zH46mCe3PFSCBUEgusLkburWDMlwhoC6DXKcydHRNz7KEEtOXc
	 Y7IYQpL/bF9Zkfxs83dsIKcaM01wkH4fF2KEv9COH/4hayXM+uAzGmw9PBGxp8z7/iRgn
	 TZIFeXeA/N6SsKIAkVpsT9ceehPt48fcXSoIbvYhNxNBkj2+6nVZkOjcF+moUfRBf7zWF
	 7KpTB3EPkULb6nSghmJQf8T+PyxJnr3UYNwC7A39PmBf80rltFYAqqP28/s8HSsNcrHmr
	 o7N+hKkhbfFBg7U6RoW8qodO12QjfmXjwvgdiHC9h30XQVSuiLqWSJ+1i1Z4SDjOosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60A6606A339
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60A6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso3150672eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920509; x=1797525309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=sBJjbYK6cwiYusid251aWpdyzccSQPXUG6EgTtkZ3wNcsMQhnvuZIQxw+X6p/UVO1N
         IvZFf1ek6LWkuXvf0yV5bbyCh2FiFdfk+U1K0kym7FeEqa+joyvgrmSBtJXmom/86BNz
         HGzkydkvkHi8BMTXC6QXjrC6+Sw8xUg8AAHZU977NUmtEfj3yrs1H/EqdUaLTEWdqBmo
         W1dX8fG3Ab7fqMaIQv7Pog1wwfQ3s47FtaCtXilYYYquchEUtU9B7n3PxlbFIgy9FLLB
         JZaqQnjAY3gdwgEhPaQx0pCFyxxZOFdVluyten0xY9IzWpS3OkkMsRco5MBMkhy7lS4+
         T5bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920509; x=1797525309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=VxAAgmORp8a4BnMvqW76eNeFsl6uzuitlFT4mqiTZAEDbu1/WLrJzPygUrhZdIE8Nd
         sMS1leN5kCeRoqa0VM03C9tW6Fd5SHAVwQURZSN+LB0AC1GcokUVmraWu4U1EpEaZk6T
         bZgcvngKOyiCqHR2FcRf5Azgd3bv3c7WbSKBOx+Qt1zQFDwREoNcfSFVCMAqfSu4vdXv
         x20VNY8VYrx1GQvRPFss3iZaIn5zBaZlspEbNcEHrMa14YEZ/pJhu9Qo3qb3hlaHOsRq
         8Jp0l8AUKCKXZ1+fKNZgBLOi7Fo4IFUoWlzuHI4RxZSitGqEe8EuNNiQvcutl6xJOItQ
         B1JA==
X-Forwarded-Encrypted: i=1; AL+hErFVdBhacKhT1PzM4TmhgWJrHrFAVx0kYzlIuRlEyiGNkns4dcQqi1x72LxYC740Kmb3q7cOOX+cpBR6@vger.kernel.org
X-Gm-Message-State: AB4q+uFRnEfrMkoIrocWGYsZD7tubgrewjgtAUDkzDrgA284v4OWpkV4
	fKa/VLyfO5yH9Cm7j5OAAYfGEdb8ZgSl7rbAtFXWrJ0/cMZXG18Cihg+
X-Gm-Gg: AZFdTZfi34EO84wuarlda//1J8iW7r0Xa+QPuL88ReG01PzytHg4rLiz8v5t0pP/gzB
	U/Ew4+khC+PrhW5JQbvwNv18f/i+89DGSLA3FlcNq42ECe7pXRfGakR7OEXUCiltuMryakCbncc
	AvF7akiHIOkgwRYScNG6UsJwKiYQH0kA/Hd9Z3YCNquiT9KPQ+z8R6WLlUnGyU0CsmkVIE0dqCm
	0bbnVWNUq7U0EXMmkr3bC7gF0G/1xL7MRvSukQVQ73+JgVvLwEJoxolyHc/iGVv2zMd2m9rVRid
	cUWH6pspLinQjg8B6mnJlW77vehs2XKqBrKF0qtDjx2ZVjkIP0xjtm1l2pY+fwDUEa69J4vnnCJ
	Uf3ZfZAahUfzUT8vJze+I2G34qi9BvymFaO/aZP2AviCg78kjiuVUp07MhDwYrXNszl5nkkqMHl
	y4xdK4uXz8WVeQGzoAi7cGKrAl6GgYmoDirIWv6dFV6N1Ecc1ckk0SItVtAItYV+ifnIvi7/J+X
	P7sAmr2fMiPhzNXwWTOaXs2SyjptCMqYAL569pAvHMk3sCkgkSqhsVdPdMk4Hjksf+9TcHN9MM3
	B5L2mM0bEAmfqpvtE9SHupn/wKffYA37gh3JEtjzzlj6e9Y0nk8N3ijqIap8Ik6bdiu/UksrIWQ
	=
X-Received: by 2002:a05:7300:b08f:b0:387:4b48:637c with SMTP id 5a478bee46e88-389bc5ab929mr6375682eec.8.1796920508852;
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 16:34:48 +0000
Message-ID: <20261210163450.1573095-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-8-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-8-jerrysteve1101@gmail.com>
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

On Thursday, 10 December 2026, Jun Yan wrote:
> Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.

Tested on an RK3588 laptop whose charger is described as "ti,bq25703a"
(an SC8886, per its vendor device tree), on 7.4-rc6 with this series
and CONFIG_CHARGER_BQ257XX=m: the charger module loads by itself
through the platform:bq257xx-charger modalias, with nothing in
modules-load.d, and reports what it did before
(constant_charge_voltage_max 8688000, constant_charge_current_max
2496000, input_current_limit 3000000, charging). We had carried a
MODULE_ALIAS() patch for the same thing, as the module didn't load
without it; it is reverted for this test.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

8/8 isn't covered: CONFIG_REGULATOR_BQ257XX is not set in this config.

Thanks,
Weihong
