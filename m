Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679518;
	b=S5QG92lNN4fkw+bLPhjELI4l3Wh/g3yAg/gFNBMXe99eSleDEKhqcQAOzKO7kgTxywfq
	 cdQyIbGTpEe0OhJqIjkuiEf7Edelj/w8FD8I6m8S4sulJ+PTg5tuKzSY3z3nFp+dZAStZ
	 A5KQbN587kbiSECawDJKGuO4q2rwQvc8V4IdFCsgBCDF6Ost7wv+7b7mAy1e+db4zJ72h
	 y+H1hJRZaXyIP6aRgPbozDQowrsXFgasaRhVI+I+CDiw/ldLfaHOKdVmWTsdnheV/H06A
	 WNC0vVHVuiC97tXdlO6z8mEw7WXhYQhyBAqGpEM/QoLHs0UE8OKarFpHPhlq+JTtL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
	b=xJXinjx2IBU/eZci9LWIqzkUlQBl4zV9vLmgZoRRqn058MbiD6iOOUh7zwgkVIB/pMLu
	 dfStEFqZTYVhgu/kXwOCKV7Hz6K/CgmOwK1CvOO4S/gFgztukWq/F9C6ZwJsTcjF85s6I
	 wnE6Bd+F9R9+DxdbPm+/6ZXKyLKp1js+Eo3Pm26aW0E2kIKot/E81Beh1+tgI253o1vis
	 nFx6Fxbt0Hn22TjoJiZ8xpmiRKORL1hgCibkA1wRwuMapdVZD2JunI1tha0/UH64zgquH
	 xTdAq/4zhsobqQuobDOg0JUmRwYJA1V/dKmV9qVpNV8BLivQXTAPQDK/yBFUjhoRVKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jwd/Jby1";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F37606A68E
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F37606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwd/Jby1
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2402793f8f.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679517; x=1797284317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
        b=jwd/Jby1s5VYzItvE1pakjlsXVb296SAyPpwgaF4A/w3ad1mCDHXnM7/X9++DWq3lS
         4o3x9BB178bGyciEOzCaiBrwG2MUmedMUpV+VtwNMZagLLyrfHeOH6061dH7VTcrgzqq
         Pv1vXjidp/T4sATo3eMCRUDF5CdYjpGMOeLJxmtc+0U9JH9QAidNXrrGMQDUtSc4/ILS
         HV9QdIV0e1ApjgkChubHgaA5jOGPOjCTIaSPHbA4hGDnPeCyMvi8TThqrkyzBF/K1kBd
         kVwtu11leaC5JiKGyCSljuKDV8wcEDoOO1/v3x4IfuZ9XL6yZPLEfGwMGBx0pdXi3aYp
         jCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679517; x=1797284317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
        b=F5Ke9Qh+VKvlO00Kom9lBP6JVIB/khoeRDtJ1JxT2DhvcprcXrzwWmnRLAD7cWckfY
         G9WeWjNsjJXYMmHaWEcGJ+nYuLlYMIca5AVNBKj5nlGo4vr6KT3/kLtmSHJSfDvhTk+L
         Ik+SpGp54tyEv2BXQvTNOxLDOdGJlTSrAiO/OwXEcYAF/TWmXFKhXm0fVFvNnepwuO6y
         1+3Uc7YNvwKELL08AyAPnNWZu7fz9cp1gxbvPIOVj7XCB3Bo1J0AL0YS1I0ECP4TZ66O
         CD4y1AxzOaqbuImFNjLPxEAO/QI4iec9VJQWGcGoeNMXsLpq4df4p8AVYIZqN76jDBT6
         uM8g==
X-Forwarded-Encrypted: i=1; AL+hErF6lSb553yzZP2jXpU8bCs4B4VO6mYwQ020d3u6GcICZlAVd6CMAtYWMhetl4FV3SHcnmAdri6HXVro@vger.kernel.org
X-Gm-Message-State: AB4q+uEFa1OvgkvhPo4CrXg4WOBHCYoGOxBaTR+0nkJpNSoGf3fIuMDW
	oCY8FAF+k4cgjQ4mkrudFpTv3Qie2cjouhzbQcO9eVed+j1xrl1eC/Wr
X-Gm-Gg: AZFdTZe0MzOSFJbomtFVPlOEzOyKZeqfe2skJjH7MEbOiBRDrVn3dhgvlHAsQGctgXA
	Yf5B8tYMGaIyU5NFYqSnDf7MGml/89PcU4YPPQeK/e835jQF5LamnyTvYDTcruscfVLTTvPdBk9
	1kfstA3e+kMgrMWSzK+P+u1s+IQDE1UqixQKXNf6bnOu1HB9MiRlaDuuBb6FNqZvqxaahGLj0d8
	pm9+xQCHBeC/GTMUAUE3N/s4AsPcyTQCEop7HXnDM5KMjc2Dh6hQtaRqSY+JQsMyUK1uO63pxZW
	se89HCKBVOVx0asIoGGtgd4/FX+sfhepdDVIWRhNb9IxLT7B8zdPR/NQhuI1hj/YN5X7rFQhG5U
	zsUBPBDuXtouyRYtUZ/vVhv/EjofsRoP1EjyRtFJmGuu4AkdQqL4r5PncL5ANwu8plbPzSP1OSX
	umBoWvbdJu0yeINHVQyzvNiT52SlceL5H8lwRJ3u7pVJ0ZnjmLtiopZB+ipavAWpIZzqZ6QrzjP
	my4xhwIOLaNLN3wSmsTC+j+V3c9Ys8sqTxLkN6hcs0ZS756aMsSEciD/dr2d9ZHjndSesHiRxbC
	53716XyZS/daw/gjZc0CkUc9nF0q/7aLS/I6a+7uI7X15fDl0+w4SIZYJ5kbRr2dWryFg3bydw=
	=
X-Received: by 2002:a05:6000:2c04:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4d1ea4b377emr24447341f8f.22.1796679516630;
        Mon, 07 Dec 2026 13:38:36 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm27663040f8f.36.2026.12.07.13.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:38:36 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Mon,  7 Dec 2026 22:38:27 +0100
Message-ID: <20261207213829.42977-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com> <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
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

Hi Conor,

On Mon, Dec 07, 2026 at 08:17:39PM +0000, Conor Dooley wrote:
> If only this device has the reboot, then the schema should conditionally
> only allow it for this device.

I will drop the reboot node in v3. Linus pointed out that the bcm7038
watchdog already does the restart, so the patch will only add the
compatible.

Thanks,
Wadim
