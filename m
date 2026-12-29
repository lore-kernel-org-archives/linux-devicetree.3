Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525122;
	b=DmzYURVRUb2rDjzwLodAarP89lJjcrXrbeyYzrJM7MUw7NOZIf71ijIx95MzFOsq5Rgy
	 cmh0KIbSLpVAinBQ0wi6rX4EDuoYydAfnmXurttNo9MbooEmvXyqt37OoR3/MXn+kl9RV
	 EOEd0vqC3mVgWTOWbzSDxqytZLgxl9uD3H/aU0RRtrYbOVxUOwV5pC1yWNjHJ9V6cuvxv
	 snZAAKtlgC/yPZynGHnboxddV9+JDhOcGE8pfilzTd0dgbEKgVcAxxagzDAl+Xw7jZNFF
	 F/rigzOhGLq1nCpOMa+4KK8Jo9Mv05F8hEyj11G0fdXw9mmHM6TfvN3GXEHUJ2/EyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
	b=SQphjZ3Z6WfuOyHJAaO/oxMa7sQoolHLKSyWOS5v7w/2SOQbV8jaXiZAISa3iVC6yWxY
	 JTtdFjM6qoSTPhgXlvhTfU1A78FljJO3q2kv8yhSfY9MwjTY5t7fjrEFIVn++/AOUv+5a
	 vYTlkcXObLVvfAlpo3W3GNMgTmFbt43b+Ui21gw9L1gYBQ5j8wrhyP9Z/Zv63zopFuZVv
	 IljdHjfvlyT/3QjiY1rr4hKNoz7FHqIPixv10eLl1BHWZ7BQMDlOtUQiy16A6M/uVlnsD
	 OTbnoYC/8npY+QlCTselZYzdV+Z0/ysxHqz0tENoxgx6yaQDAJf0B3yJJrNLTiPLR2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J7JX/1//";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A610606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 06:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A610606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7JX/1//
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab8092b33so9201149eec.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525121; x=1799129921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=J7JX/1//35r0qX2AwuXPXHOCLlx7d90srmUFmhD1EK+SAM8YJa+YZZt2nT3nLPxFyk
         uTCZFnHmQ8vPQF8QSyeHzZZG90ZczjZofIyKikrFbZ3VYK27SJneA5U1ML2gqSCFD7/1
         oZmtKV4MCNt4kI8hdl4LDu4fG2fytcQkUdz9zfVeEULTBpbZUW6wds8rPQNyst62G2Pu
         UAbpc+8F+90YJEtooUKg8RsIFRWjymSuNAtp6+SRF1X9Wo+X5F823VpdkveXz9GY+sCe
         ttpgFDwIzHAhBKj2cbCE+lOupdZQfRcMC8lCrxr43q7nkrS5r+E16ppBWO65acIa54r9
         gQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525121; x=1799129921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=Np6bBtKMS/WK562dZcJWjIRRfqeGO57fkigYfe/nFanqWmKSGs9Urv3+LbQQd1eAaF
         fGBsfn3rXSX228wH0EqBEMHze4q4PuQivQNSpi4Mt2fFu0WwUyynbrzDaAh2LyRCFKax
         OyYb2odsVFfF6B8czvfkK08YgBOto1HnRw4pLlaNMWQfeG4v9a9xcChJSMCYq3sVSuv2
         L7RtFmyi0IzY2luSJDyXNR8a1pBryZL57AckkngYw31EXYX/IkW1uUPpUPtB6IxUoUEo
         8Ji8x/QSDT0WMKROhRxlTIC6DuhOVgzjG+EzfjpQGF60ZyOPBI71Tbe1vYhtNOdb2nIx
         bAHQ==
X-Forwarded-Encrypted: i=1; AL+hErEqHGoz1Lgw7ipXBtSTNtZVuZZ4HqhJSDX4N2zI9dF6LvdXxJ2V+sPuSEStFOdkr4jQMZaMT6hJljaC@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Od19cYIGy6CHa7dWc8SxTsr1QE1EzuBbWiO3k4LshfFdR2lC
	hfOnLAlSTAZkO8v2fH2AaYcAEYJDrE3jN3XTLEVYj0OLx0nE/wB11cib
X-Gm-Gg: AZFdTZciRLlc/+kQNE/yM7DETF9dp9HRx/sd/tLCQx0eDvJ2qTpJsuKHFLdqHwQtsY+
	LpMZi7dezf6/kV3+ZaspuQjkGKR9g8sbsprbU4+D4KXOHZ2JHP8bAfTymzK31uPOOa1XODTYaZl
	CUu23JVbF/4R5mazz9m5gb8BnwWTrcoe43LwH5Aay6en/jICBCsVVvuc+Hn55pQCy47C1ehCxGH
	mPvc1RokDH6LNPsRb5H2qfGKOlyz/+UjeAvh/BtT54o8NZBaC1Ucm+q3ImhnQM3u8MgexCnXCA5
	kBfrD0U1pJMCoJPeelI10oSgoXxjTvezpPRoOyresGmIFa/oVsPkro7KdyKdUWm6cfFLgzQTWhX
	R9FTpFc1JLb7r6XMlLvGlrdzCE+k7WRzPFaMsGTZS3JMv+0spnaMl/5xba8KwJgfjz63dhUy0hj
	EHlIp425Sfztr6bUVXbWxh3fR3qwaK5Rndam6tZ2xzH7MMuUEQUc8cURL7uA/AeOyIWMrRqc4HW
	1a0BhQIXjVbT1HdOBPqlkNLCr+6go+IRpO3ex+RR60wDu9cDBPQ5Fzk8FuHket9tGnhGbLFdQ1W
	IcsJxIc586E66mJ2JOhugngg0fZZoEffdhnmGNs1Ds1CTSK1ilotPwLPgcC+oRYNyx0=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr23062696eec.23.1798525121017;
        Mon, 28 Dec 2026 22:18:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm59535806eec.12.2026.12.28.22.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:18:40 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kever Yang <kever.yang@rock-chips.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage selector on rk3399-firefly
Date: Tue, 29 Dec 2026 14:18:25 +0800
Message-ID: <20261229061827.354-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
References: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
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

Hi Kevin,

Could you clarify how you checked GPIO1_C2 and whether it was already
low before Linux probed regulator@40?

I ask because Heiko dropped the same selector change in 2018 after a
KernelCI Firefly stopped booting [1]. He later reported a pull-up
on CPU_B_SLEEP_H and proposed explicitly selecting the pull-down [2].

I checked the live DT on my working Firefly with Armbian 6.18.45.
The SYR827 at 0x40 has selector 1, and its default pinctrl state
selects GPIO1_C2 as GPIO with bias-pull-down. The fan53555 driver is
bound. With your patch applied to ec4bfec84a86, the compiled DTB has
selector 1 but no pinctrl-0 on that regulator. The vsel1_pin group is
defined but unused there. The U-Boot v2026.10 DTB I built with
firefly-rk3399_defconfig has no pinctrl-0 on it either.

I haven't measured the pin or booted the selector-only change on my
board. Could the fix depend on the state left by earlier firmware?
Heiko mentioned SPL and rkloader as a possible difference [3]. It
would be useful to know if the board revision or first-stage loader
matters before this goes to stable.

[1] https://lore.kernel.org/all/10782218.jfpm9omiT7@phil/
[2] https://lore.kernel.org/all/20181204124653.3872-1-heiko@sntech.de/
[3] https://lore.kernel.org/all/5740207.Zs2D9gmsc0@phil/

OpenAI Codex assisted with the archive search, DT checks and drafting.

Thanks,
Yaozhong
