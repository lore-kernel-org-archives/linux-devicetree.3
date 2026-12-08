Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720012;
	b=1jLIx9NOPMR8+zjSsidiDnNCfanJ4EXEq6IjqBfjdsbLc2pupXUl5sPN9mRo1QntQuZm
	 j/1ZNCyThH3N05Yh0bvK0/+hpkJgqq6wZJc67RafzYT2EikKFMm4uJSY4X4Ashengy4iP
	 qPAvjLx2U8pAG7Y/8xQnUIU+KpWqIHetpCzObsCAFsG338ZSX8NjGDMedmpxy5pAUHgi0
	 aGdJqtnD+H+SbTQbZ1foSORH9XAAkWCzVuk1u0LFHpwwHChnLeFC/Kxx8Uiu/W4Gb+VwJ
	 +Z6yiWrII4kKiriiTxUflSpkXWlPaFP0F01y/E52F5Fe/Cg8U5w5QRRaLQd/XkmOSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=idz/OvGXOi9XF+AhsgZ17CPY0mUM29dPbxwnEyo4NXo=;
	b=HUBiP77OwV4OLSsldWMcJIzPGgvzgn7sqieIZ13Iq+xSsygB87MGCi4+Z4MHjCpGTLw5
	 60HPmCom4BgqGDq6EwoftAw5erLjUoznPFgZLqgwQodNfP/Jmh5Wnt2SzHHm/6q18GLLw
	 8YmMOYpc4Fb8IXznHVE/ApNjxTYBgJNxfDu6pempmKx1cD7a9wE49fWF4gBBe049IDOoc
	 QD6DDYI/uq5Mqj2ExtbkcWxz+DvzMIOaJUkmYY/OkpKlNfcz4BYwvAkSd1tv8eiABdDqk
	 b7JK5yDA0V9Z940x0zimOT6E3vB99BJSMsXnEueKTd3ljIuz04WW9+F0g0YKu+hBHOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z+/igB/a";
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE52606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 08:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+/igB/a
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so1215665e87.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 00:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720010; x=1797324810; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=idz/OvGXOi9XF+AhsgZ17CPY0mUM29dPbxwnEyo4NXo=;
        b=z+/igB/aI8mfg7VhPC33EilMX0cKhUvxHjcgU5hZwHQPsJoS/s7hD0NeaEhmcQ2Bkk
         TNF0MibVbx+TbmVijXkgNsg+8UL+tM2LlwDSiDw43mG4biCR9qS89OcThgtbBE+ysPcQ
         5TwgP41EKgSUe1c8aCJShjvdoRUY5WNArvNIwT4vLfY3xyMqMslKKKAHT4Am7zjexOhJ
         bVOa/zc/aiJofpJCl4Eii0juoWkxxfK5w2X4b5P35U7S//m9IOG2eCLEAotZJBFr+YUG
         5svkBt9/NV3LNyiN82EUWF+58/c/9UcPI/0cwkWTJOilh4QGuEdpdWoh2OSKkKL5fdJP
         TvCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720010; x=1797324810;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=idz/OvGXOi9XF+AhsgZ17CPY0mUM29dPbxwnEyo4NXo=;
        b=I4fbBM1WSloZHJl29zKs/Ux4AIx/J0cm+aPlZ6rCI6zsSbpKsv3RKOAzrfs0EB3mJg
         4YaP7wUZLKjbxCFh/jR+cyjMGGH59hMVg4mM1f/f0Fv15thm1SUUEruS/BGET2qtzdv0
         hsioF06tW9fzybqWLN9RJksr1xc8omfR1nZzwCF4xGQTIdzsdGTGD/2UN0/ZfHOQWmt6
         2wwpAnLmykjppgxdrGIHlTwF3NflCeErdJD2uXtvoT0noSnDd5e0MNCeKfMKuaBkcwHQ
         YKQHLwFyEov8gCWAIt/jGI6VOp/6HQEaO+XeZTE11bULNyML0j9lV8iMbWATLyYEC5cD
         heiw==
X-Forwarded-Encrypted: i=1; AL+hErGuuzEjkI82eI68UicyxUAIciUx4BcIpVuv1dkq3y7u3+sIlaF68u5QA5BzmpAEIzW2YKYwlxbi9ilO@vger.kernel.org
X-Gm-Message-State: AB4q+uE78TSmAZCKUt+YGMUZRXHb/Kw3twCDdFnpL+qlfczq/Oe3937F
	8rcgOFu8y8MBDCzZP/XcrnupJfGz6OKqQqAC3n0q0c7QtEiYjbZ82BJzka8ztgIs0FaLCg==
X-Gm-Gg: AZFdTZen5od7EHL4cgcIMgEdZcZA08hb+p93h1C8HEyRPkD+ro++mBgXpJUWZKnYYO+
	6bkvuLyfAlT+tefD76ci/GwXpMn9sKSGLKRumiCE9WZpiVmZZ8x2inmRa9LK3/wiJMgKoYCboW/
	rxKW80/TKdeW7xqel3wVh6huMV+niDFFW0R62x/P5pZxMVbsC5dTXhdqmsNVwZXtGU614L96iy3
	bCOxGQUoVWJTjWTZNhz76UNXjEfLzSQ1+CjdZXDUe+XNdpzUZVwk2CuTlJzGTjGCE4mUpcCAjcl
	GaVeeT8dGmmVIiyqSHx0yaRa/AqCiOU32xEBawhqg9S9SW8jvi0cpNBxug4WHE0iU/Mkiz+NUdr
	91ZlbfjzZb8BoDqo26qogrXANgRyMMgdRnivei6O1TjF4Y2n6lP5nuEeiZPmQNPJC6om5z8aCHd
	nEC6imFkPgnqpC9O1gonHLoI53BxERs6BnT4AXycQ9KAO8qFC+ejThnsSxuDjkgkKsgk14LDkQC
	Zk+KIEq2zYU4aCirpwPJKhXnd/Fh0mTGD4XEBA/2mLZphqXiNNTyTGIwZ1imCx4hQ28RBCaoMZ0
	FDPH7AMvQqV7Cm+i+cQtdKz2wExVaTaS3LdJC0w2YmpE+rdAxnFORdc=
X-Received: by 2002:a05:6512:12cb:b0:5c3:9cdc:eddc with SMTP id 2adb3069b0e04-5c39cdcefdfmr1653853e87.43.1796720009651;
        Tue, 08 Dec 2026 00:53:29 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39b76554bsm1614288e87.83.2026.12.08.00.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:53:29 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
In-Reply-To: <sashiko-outbox-255959@kernel.org>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
 <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
 <sashiko-outbox-255959@kernel.org>
Date: Tue, 08 Dec 2026 11:53:18 +0300
Message-ID: <179671999871.4.17637984059549984625.cs7542-mdio-clock-frequency-question@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Rob,

> Should clock-frequency really be forbidden here?

Would you prefer the binding to allow the optional clock-frequency
property now, or should we add it alongside driver support?

The controller has a programmable MDC prescaler. The driver preserves
the firmware setting, and we haven't verified the divider formula yet.
The Almond+ DT leaves the property unset.

Thanks,
Fil
