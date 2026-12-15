Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354266;
	b=vbxVbkNlQH0Q9jkj19y0cLzXKlIWqV46PMYJtoNcMt48oBaqttU9qPM+K0mALZJrXUij
	 onP2rUwKGinTdT4/52HnyZtTvQwFMzAuQ3bjcz5lmrYlpZ53BE96/luS0j9af7L9U9jz/
	 u91LKI0AG0SuoIgDwReXA8gQBvJIaYB8aFzN08X3GZ8pqgYrr2MLcKwIysw+JEI4huv/7
	 8dZLL9FNOqG8EnH5JdmSKJkqoOe3CJBg/kw90biUpQkBg/2qDC99rCHfl8PbxLqOzcUiD
	 sFLafVVxBCEGoIXOCZGjUxC4ziQsvYMSYsRt9UJ4WQwCYh+mZjf64/+Qt2eR1vPCxKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
	b=004vpGSKTrAVDxpJI8VOG05ylTomDqtMtBEUO+lbAP+KsUPZpRm8wAaIvPCd9LS7Q562
	 pZvuekR8MeyhzdCl/WeLQSzD9gagsLe/tAm5qbJntQUeWio1uRiYSMejc2aOxxamUXD1d
	 QLlae5RS9VuKrwl7hrXNrllssE7AvLmj96yqUaxATiDRBcJEbMrZgsNWQXMJ32yd/5YYo
	 6tXXvZBUddPNAv3BuvzmgvFmzJghw2GB8CmJ0mnh3hQyazJK0m/ULKbkpGLlLlP2G3wM1
	 SuR64oxwlLX9eT1Bab4y0bBgaOAP2p6/oRhSRkSiVE2G30tGyqymQIFO/TylrE//3cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n9/0eiuG";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7444606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7444606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9/0eiuG
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1544241eec.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354265; x=1797959065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=n9/0eiuGvmMF5yEw9N6mIzBet8/hBwCyLcYlJ4m17+pL749U2AcrgvIfo4u/7q5VoC
         nIzTXVqTQXcW22EvIavGzy5YOJTrZy18myO9JsonxeTn+akMAK5Ij+UWq5j5fXOyKTvO
         Bvz9VJLO8kf50yfLj4dLsv/LKzrVUXgrqcLU4xRBhV1eKFW4LzpkyaeQwQHyxeePV7uT
         9OUd429QLskU/l0qhuHgFwIqCBepXeD+RlknXILbkrk4Ks6hVHFk7O7EaH9FcLFhvSFB
         Ll+kKVFYUU5Bw6YSLj7HmBZOfd2onGOqcPX7ego9bgoT/lvemi6FMwGuxjBT1kGnDdVp
         STqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354265; x=1797959065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=1q8xunh6hFuFLhSJd1xdi2q82wgnrkX4nFJbBQzq0sWzxALvjDaAA3OIa9bMQRrYja
         IbtPE/S2SxOLuTXxcZjxcAZWDGbzY+3klsHGUKBURtsjjTvE26zcSSAfeZcw485cIspg
         jaClF9lAFHpTC4Jqv8pJ09HeOA9jt+GFyAXnC27CRugnbfTvPbZ2f1V/wz2XgpV41rj7
         KKcj5ONG6z1kUw8oAriSl0v0IRnTOj1bdXgJd5bnjk/viD2Uqz7UZZag11eva7uucWSV
         fEwkJDxHqY4cKkb5m1ROIZfqogOeg4Aavd/LstL5D+g+iAMq7++k0KeDmZ/EvYxlrsOO
         fvwg==
X-Forwarded-Encrypted: i=1; AL+hErGPg/gVKpDxrBxFMCOFq8dQjDx9v4Hy7Lv0egmh++NEnWswopIV569BUeRe/I6VXGXpmxo6g/xWuxtM@vger.kernel.org
X-Gm-Message-State: AB4q+uEa/OxKjt9gHuMQixKii8GrljuR44kkZwWTnN+z4Mb6ctsT0HLK
	Ch0ZtRJd9F1PANYE6AJ1paWwWRxvV3IFcvQi2IcMzyv6YBke+YnWKy53
X-Gm-Gg: AZFdTZfnTsO5x721bJ6BpfhSk1XgO6QDi4g4CkZV44T1XEEk8CCDLLxwvjgib2pWZ3P
	3g33cCHNZIeKd1OYIQbv2yEIaStVINgT3W1q8PjGhS84isGNmV034s1GUakgxbbDqAmwsho4sXb
	cySfBzsJPfBGfCrw3Yv+FUyyjYcE06lyZvfkclvrEzHeUbLc5+eOvRfuHVgTthbLHcwrgibh0FX
	DVjT6nZMZECJJRXzM+SJxy3TMSWrkO4iKdGgRAEJ+EeKMsRyQts7D0G/DvNf+7O3CVsiJoPsxTV
	3tGem61uWpCfcLAJbxwlTA7gDVwO6zGUjYkOyQExKrgqhkYA6Ma6SXZLJ3wWqAN9h7JBACOPxsL
	dQ81bZSYkP2a5N00+DDU/XizhBH60Kq3XwOi+C6Z4h2tiK0eYxMu6r4RggERbdKhTbeXRM7PnOQ
	prLapDtIAuo8+dayMoDW+kWpMqt94FOIKcvepzZLIK/vaoXxNyvDklVa0Y1ZRQkltv7i1rPYgFa
	1Zt1Y1LJhpu5/EFDEfuVR8HXEhnqINRfXqEasA7Gd7dA7KLm5jIE9eoQhGFVyxndNMDLTG5jh3W
	rJ0MqbGUygIrSRLBl1TQeE0+KLeAxjgjCLcG1Bb8DetIii+G473+7VtJnhl25zkuwZfRAEvcL/O
	QWp6wx1iKuEIElcI6CjXR
X-Received: by 2002:a05:7300:b599:b0:387:474a:c46c with SMTP id 5a478bee46e88-389fc92dc25mr12616651eec.12.1797354264756;
        Tue, 15 Dec 2026 09:04:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm2430984eec.24.2026.12.15.09.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:04:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 17:04:03 +0000
Message-ID: <20261215170405.2073856-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com> <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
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

On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> +	if (option3 & SC8886_OTG_RANGE_LOW)
> +		return field * SC8886_OTG_VOLT_STEP_UV;
> +
> +	return SC8886_OTG_VOLT_OFFSET_UV +
> +	       field * SC8886_OTG_VOLT_STEP_UV;

Hi Jun,

On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
never used), with nothing in Linux writing the OTG registers, OTG_VOLT
(0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
microvolts reads 1.28 V (1280000).

That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
minimum. What does the datasheet say the output is for OTG_VOLT values
below the selected range's minimum? If it clamps, the getter could
report that; if not, probe may want to program a valid value. I haven't
enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
constraints.

Thanks,
Weihong
