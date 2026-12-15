Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340757;
	b=4iQLjLBm2H7koVuRA4NE7DlSXXvP9Y+eYasO6h2vGul0Mmd0u7fyOj3PAxOlgEQkMGfC
	 0lX74NmafOo8ztWLg/jy1xjAOQ4eCXlDhP0wcGrt5s7paueDhoikmqIaxhZLcwlOSZIbC
	 gEY2UmNNTiQAJTcYyvNWzuYet5Gfnmu7KDG1RjGTUS3bboYTfSMr3LPVLWWmd7wXVxPF6
	 ZjEiFiMeBHxGjhYkal3PzumUXcMXwQTd+tx5rweQYfBEFEpaQHTq9QsdAKlrP32nr5Gsb
	 MeFtJC3dBJetdN0FsLol4rFM0XYx6zFqzTbtlbgJ1P8g6DYcK6v5oPcSVugA0gwFOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
	b=A22Ldfysp3TEzTDdq5VMIjWeyURPGe7kAX0VWQ+Rnzpqw8HtHFKgHWXOeUHSdOLl5zR0
	 m8wfFfsMfHjObKWp+BBv1PFwaUac0K7cK6p4AB8sunUFEVNExeUHyxpexNhAZt8+ya0Ck
	 9NSsQF9ZKTwVagEPC7omebULN1pLftrIgImXLY+2k079xybA9Hy7fprI6b1Eutcva0j53
	 Wrank2EHEKBN1djVEg/l9pgU9TaFQ8jQQdvcBQxkHQjfo/Gd1uUeWlaMy5AL6JpAYkM0R
	 itZrgZs0J9EWycwIR1jMMjL4h9iicq/l7hN3XFjVCNH+Vyr12wereY3uc72aH8LhGgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AC0606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55abbe80d3so142908966b.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340755; x=1797945555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=zS06TX3odpz7jrvpI905ndLgmadd0xhgpH1HyASSKmJ3J3vs6nOqhL+sWU7nhb0wjy
         S7kLZzK31UZt68SknhThm3TYj6hKk7J3nTUo3/VbSlnA1uo+FX6iADJYuhG4EN3Tn7Nb
         KYiQb/JfyjincnqO+S0pC7YIkOGvkGcZcF8U+wiu7dukwjtaQLOm9/c0Vuj7DbhGw4J7
         z3A6YESBh6ksntr6/M5JBwLH/nub76Ut4IYTEmheVRqreSIHLp2L30TV7cBvZcahxT8p
         colZ5NRFqCPmAnY2BFS7nVknoQrm+P/ksDEdSeP0Ji2QdKcPFSOX3MyfmdF86snw32E4
         febw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340755; x=1797945555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=jASTmQ0cyxUN09PBLl2Tk81QADoqGUAWU57yGkxxvQyxPxfIuULRtbhZYjsr7fJixo
         deEIGAWQ3zJgb2en48QmJtnMettsheYlBZqt8TtT9Ei+IQKKjEv22c6e4+95ARxwP2r0
         rCNP9zUb7szwXv9Uo4XD7j7XprPnkcAJ5JN7A308QHFO/30WIwp1rjAiEWZVr57j7DHb
         BCwH8OeXIAyhZHW17v+WaH89NHIm4ewhgiJ/cfCGy5hP3p1Hiu5WUg5vhzd6US/5Rcr8
         I35SRdUC3jTTeKAi11nJv5+qasZTAnJtvLAXEiGH1RnG3tkffd+U0PsUVAX6hQ2mG7zn
         RYjg==
X-Forwarded-Encrypted: i=1; AL+hErEatY5GVvmCZnaCkjkfb2TFIUTYaWYt8ej4DRvVOf5KnuR+FmOhx2+5YMeOQ1ACss6SfnTj+0WjDq/N@vger.kernel.org
X-Gm-Message-State: AB4q+uGjY41K8ghHSy2tuMnY+Ql1sOQWhVLWvAGsv8d03FLzA+YBe2Lo
	J56+s5qjKPphf8fihK7ooOoDlTqVUDHTRi7vGGQkaJmoOyVI1kZfwIoxGtUN3B+PwTo=
X-Gm-Gg: AZFdTZcpCKYg2rEVyVJ0m+VXgHlD8MbeqazOF6/qnkEi0L7pf7VfVFmK6F6kmSoRFqH
	AQKgN1FdrJ5C9OZzdf6zi9rf6v6g6wVJWkSMz4Pwj/t+6WD0SIq2kDKB1Zl3SfWKNB5PZ3Q6jZB
	mgR8xR/gAzBimMOJAEdFmc43yw0iA+IsIKhvDqIBhLbzTx5W/qI8aATwuBU9HJIeKSFjyY1Yw+N
	BVXINsrtC0CoWN/2eAq/v39a2XdM51rYeIBUYDl2DSxd9Va5KZ4jWuZka8aYk+q33eHhVQapQ4N
	DYwRj81Vy8QHTvgFWBe1RVsQCWpcMDcyK0x/dcA1J7h2hPgbbMD9onBVaZ/hDLFx8GaWvN+UQP2
	Y5H6ppLv70cuL+XM783uCLe6aGN29qvhGzsTiHlGUyBZOl2vitBWQc2ACHGA2g2PuzMhLSPC5Vm
	3AhilrUSwdLO9YZdD/3X9m+Bw7qRJy8zydpt6y/4Q9v6Bj3pyCXeypQaiFHtjDhTwMlyKYoDgSk
	uuk2qFIsSZ1VrdKvK77fvpY1zvtm3ULvYOAoBqU0WB00NjdZhRn8coJKQCiW/Pva1mFzhWGD7kD
	S7FfteHwJ3kz/HZv4FVqmnVxj4YYZrl9K5V0sfk=
X-Received: by 2002:a17:906:f51d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c564b2a4bf9mr194353266b.24.1797340755292;
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fdf5sm3776142f8f.3.2026.12.15.05.19.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Message-ID: <aa3757dd-5c23-4da5-b30c-154218c9115c@linaro.org>
Date: Tue, 15 Dec 2026 15:19:13 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The patch shall go via the Samsung tree:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

