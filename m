Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627693;
	b=ZPbt7mXVhCFxsk6v8xIAMMD3u82d1vtitXoZLGyE2th22yjBTI26TX90EgOJvgoXMncj
	 tZBMkFWQniTqwedi5MNio+jXdwvHL8SvJOdJvANNNIe/yHvMd8IOtIocQ5fmYRmtNLw3B
	 DwKzWjcKmKSnkUCiSOFTwtMgRu01kAlU5gXAl4/PkNXdA0uIOhRjF+wi38Qcrjk7+XTl7
	 LSCQYrZk2pUqvzrxnRa6ovAu69zZTpSprxCZfMNgetN5k+IFi9rD7ihoWhwiPu9umN10i
	 nv2/AL6Z4LxSor46ShIklVa9ykwD+CZIP22gkYc5gcZGYsUqJJnrbpDoDoOhFwmC+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
	b=NHFHd1gZzJabgyMX7TlE914ktgi0xl0zWetHhhuSErWgzSFp0o35mozYmjjlxN7zBhaM
	 Ua+AApourv3S4YFXKu2RCuzoB3ZyX0ZgmUboekc3CHHo6EMgWvXx9x47wHpICuLNq7UrG
	 eIa4NG6Eb9SCIKBSz6/m/9Bdo2mLaXj2PzwEpWVrCG9h8omK4deDLE4AmE88KXjOl82zB
	 mNMe93P8pvlO3OMlUuCcrXCQMRNuTyNOqa4LJtfB/j6S9JsV3sVtp8s+LddCiOeTQj4nX
	 Xlc7s3GSHFMGIyrd+STKHkqkk6dvE1CR/nVulwDqwevUz5tscP3EQe7TsXqgBpT0jVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlMxkGuP;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7C4606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7C4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlMxkGuP
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4299200c88.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627692; x=1799232492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=OlMxkGuPbUnz9XzHvuG/xTztTSCx4Iq2WorUJ50n8StMkHs7NGxsci7KMrgz3R+z+7
         Tqs7Thd26/QbYbD8YKLMIXQbfYQN6cLDi67foB913BbnXkVhXGONqBdfMhFS0vF84hiG
         9QYIOQOkmQCS6MkXbf+D0IrOgTYPZYODwYB9TfruS43SIfL4Nq2y0Jk0Ac0veU6HtLiW
         qjAteDqofIJa6pKDyMAvQcMY5CWSAuc75FARxglGDmSGte3RssQBpaOV4ohpqdYlcFF4
         hpW/X3FRfBtgq5EslutyuPG3RwCSal+QMTGTfUrAykCPtVnljY5WVqMk+1uwmVFPftB1
         uyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627692; x=1799232492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=qkW2nMsfdTrr2Y0wKbc9H+840giNI0H+gQvcPkO5NHB6NYBaZsiZtkEGqRQoSKfPtV
         UbxQbxg3Ls4ScdrzgZCPA8gHugdLNNf7uKh6N/MO9mOpokYyiMUjdDcXAwzPF4E3rq/Q
         96cE56b7Oo7Eb3Doh34ntBvLFlHCl/SJX9CmWcc130uLeTI4S/mpQ8x0aNiXbs1ssSS4
         NkSmit2WvyOdSOKg3bhZZQnRujG+ERdxmpU7LsASa+Xw/ZK8zeRz5YeJhSqosPVeRuRt
         favqjRGyTcYx3Z96DAnAynk32Ou116nlwNPe6wzn5XS5iIzf1tm/SG5UMsbk9zOpkins
         qTDg==
X-Forwarded-Encrypted: i=1; AL+hErEmldLt+xDEJwdNssFpTwTvw4yUg+2itVZpDz7musdAGlpfpgmqo+2S3ypT7OB1SfQSCPMye6I3ttqG@vger.kernel.org
X-Gm-Message-State: AB4q+uFqxqbmrnCwon0ewTlRWhVppi9c2pwJ1l95nOCig2MY4Vp+1UC9
	z89cHqWW+715FogjLQAbidiivg4ViOrR3s0Uv8KUitTs/3flqfGvgLgy
X-Gm-Gg: AZFdTZfQS2DjbAuV6yksQpCprC7GSETjefUIqF7O7KYsh156XhaooKEZqOGE+s7W7wZ
	L53fNxLY9lFzbvoOKjkHChww831GImhRv/Z+zRZEYG+ObNLNdhNF+gcMOyOQhzbW5hM4iV8Glr0
	AH2yies888uT0JIQH08J7w5ObQRLLOEjiLNlNDWSwGCnAliJL83Y3VsOzEYIsyivfQY3rA7i6Gc
	sbbhfzJeh4vY36y4qZIr1ViqP592it+3l2cUx3lsfHslaKn+1eWXpOb4DjYwSuLaK6vTsR4qhRY
	d/ddeO9FUvUQtXLTOWUH/GkmL/EvvJQpScqc1fK2x2brSUfkbfkDcjkvuGSYcZJyzvpA61S5baO
	RsHnmsK0rCoQTWolbWffbfh5Rt4Tsz381YbmPx0WjZwObobVCOCjc8KguwkHNAfxrWfknTJ2e/7
	fhyPGJv/FUGbC2J1kW93WA5RkuReuUFapfw/6nX2HuvlTa45M324/c/INehwHmEraIgsFZA9lpN
	1vOZ2PWeE/KScYLdQVsFLr88QAU7/XBy9eU1mFkndKN/EVi1RSokhA31Ued6wLy9AU7Ns03J24q
	JIvgemsNLNVBfQNd7Gmu/3U4zNXw2cDgC7Rs2m8/UGFfEQMqVqC/DP5pAMc7BaVBn2jfDbVx+/n
	YZAKBBodeBwJWNIO5
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr25453010c88.15.1798627691699;
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm97859539c88.7.2026.12.30.02.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jakob Unterwurzacher <jakobunt@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt during system suspend
Date: Wed, 30 Dec 2026 16:18:03 +0530
Message-ID: <20261230104757.11546e813e24-utsavbalar1231@gmail.com>
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de> <avUGEQhSKlko0Fm9@google.com> <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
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

Hi Jakob,

On Fri, Nov 20, 2026 at 02:42:57PM +0100, Jakob Unterwurzacher wrote:
> With this, rk805-pwrkey can use dev_pm_set_wake_irq with no issues
> (tested on RK3588-Tiger).

Same here with the RK806 on I2C (PamirAI Lapis One, RK3576, v7.4 plus
board patches). I use what Dmitry suggested:

	err = devm_pm_set_wake_irq(&pdev->dev, fall_irq);

Without it the power key does not wake the board from s2idle, with it
two of two presses did. I have not tried deep sleep.

My tree also has IRQF_NO_SUSPEND on the i2c-rk3x interrupt, and I did not
test without that.

If v2 of the key patch still uses devm_pm_set_wake_irq(), feel free to add

Tested-by: Utsav Balar <utsavbalar1231@gmail.com> # RK3576, RK806 on I2C

Please keep me on Cc.

Thanks,
Utsav
