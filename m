Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802847;
	b=qogAg5UZcsm2N5fzMIdIxd+FwygtG5t2NaoSp8hifQ3838+jiy+HGeORrBwz8C6+eAG+
	 HkbXAM+0O/uM4RbH4CUU9WZR/yW0UI7WrqjaIWuim3JoyhRr1pvkocb/CogkI89NeMOPa
	 U29TyCJncECl64fagMWvrYuAynnuAHrePiJgkuzJZL5BJqNiusLK0Aiy1jRQVaBpK0Ock
	 aTIy9eNh6ReanfAI/3Lb4KH6BFYc4oDeo5OdVR4P913MPJ7HSbLqji8QYk0x9tdSyUFDF
	 HQirM/t/UHe7FFW+2P1PlSgi8XSrGbJlpWOVMVu9JBMu/hGQhflj1KKPKOOQm46NNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
	b=Y3WXAbEcDym3/ITuavpQepR30DBLA3ulCZO8sXKq5Jawq9jX3fOXtBC8EbKMzv1mG98F
	 G0+gCpsw+/i7GBHmsu/XVT0x2AJbRd3HIb7hmmnwF0b9AwP0X0dcTZJE9vvEq9ADpSyTh
	 CpJAE5HHtIslwdFWf1rO3Jivov8pu75blDMNvSTuevrgBcyCPxD4lORuWv9x5qIoo30A+
	 KtjDiWm24WQCtaVhdvRsG8zhBOFGgY8HlfgBAJuZ6Mg8ipajA+Nxv9v2YIjFTtNjriN7j
	 wJEQUbAT6w/j9UIobLUQi9kelvEZTXSyfOg+PeNB8xh6bP6XwjPCnQUb5ab9HnV3+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMiensC1;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A146606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A146606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMiensC1
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so434720c88.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802846; x=1797407646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=NMiensC11KjhbD4TmGx/Ixgp/d44aMM8Lc8uDWc2J6zBloNEyxxWqhmg8w+us387Bn
         7cm1EzO0awNVkxQFvCFZYUvboulFL0Kt2s0P0ROyU+iU4AKTkYmqKtvrmR8zmaOXz3Ui
         8IQXD84eHCnAUB8dZFblE8WyXOxiqR6B4GboRJXTIRCdJSlPd/Gqc+p9Ta5gYfVeY21c
         IN1T/q06WXR87cPaE+RDdy3U0QCRCgqPI3oZF9Ub/jdUM6yjL31aca49py3283VrHktV
         N2RsqaLLrVwhuMr7GRoHQtZMVVeDCO82B/Ngt06bDGHzBby2cRpPwb/YMWbX2lKwX3cA
         wV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802846; x=1797407646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fZ7/YkZFJAOrydeVv+OWqpIdRCrN6n2gevjKV76/G8I=;
        b=Q4wfqFNseAVe1pQrozWsrdkbpejVBaT0ix9ngfKUoiECVH6lP/O9OOxUCnJX1PM96C
         /IdpRCBPnP++HabUH3qops8GjFmNgizjQP5Bm6QUfeZRJSWtgMPWmpNi5vsuhEbDZN7x
         RjT/bi0Ep0DgZ346cW28CZDso5r/1ChBC5gmlwitPXg9PuzQ1+gexs981SwlCWKohJpn
         bohYtvObZmdZw2WDIb+L009l71juq+aUhgtsV3XtX2wET8zH8bvVK64OHoW3XziRxsnZ
         HenUUWF1sXfRzlvEb/DjEcepIwd9/pmrmQvi7bDZTK1TxY54+yA0EfHyfIhGfiXV4W7Z
         nEyQ==
X-Forwarded-Encrypted: i=1; AL+hErGByUkMyYp4jgphkHTMQcYe/u2QGmPsuqbfMmBnD0oa75KpK0aAXpudCHX0biGuzoiXVT3MbqpKq6+l@vger.kernel.org
X-Gm-Message-State: APuU4Z+2IgSCmds6ri9sQHGoIaCkH8VaYQMtalXDMgrSfTIJMLgOIGXo
	3MdrDpshx8hNKRHGFuuZJVp/4WToZ6PCTyR5UxKQktbReIydHuVIZgaH
X-Gm-Gg: AZFdTZe3nmnEV2bLxh191s3oQORKrSrnt1Dyc3qaQpQSessQ5x+WMZXKIm7roj2fS9A
	BzTcQjz6e5gBc1eNblC1nthriSF1rnlTzGfCB5TG3V5EG/TD9Z9Vnyw4eRaIHgS8bvuOWRUKAC8
	JJhkQ5WTO3k0AW7YTvVrk9WL9qnyrHct1G7bQg4jkGQxpetPu7w1vJ/tD49GbbunrXyzyz4ewbL
	Y1LAkz3Lz2ZzkNEp6Ll52otXu1pQmC3xKyj4uwyNMmRGfbyLtQTprEOuPmrMi1F/+PzbThUdIcD
	9gXC/mn4P3jQIyGRH3IykjFPrndwq8Qa7sDBHZZ4zUekBym+YqseEWesmlqL8mH0j8axLPIoRL5
	lBLOCRHSqeN3TNi+T+U2H2T4fha44YWwNprkmHHybN3mjf1YmxVcVb9ND/oJ3T8L7wtYAsfG8hH
	m2+tTmu1EbWmD22wmnUnoBONvG31rx/M1lu9S7oEw4xMfOPTJAD5/0DSa0dX7jeKs3Qj/yCIXZa
	WN0xYF/aePzO6GRVYdQ1UmpNjcVqQ4+Ss3OsWO05ioE4uD5egPBrIGTizgJGN/kxieACZZ8Tv8i
	qL09muJRXDRCWxkOYw0HM3M3aLR1XpNLzgRxocxP9HnhY4sqBNRAcTcIirNQXcOY6lzPDpHHNQk
	=
X-Received: by 2002:a05:7022:3f0e:b0:1b5:f27a:da42 with SMTP id a92af1059eb24-1b5fe8350a3mr1705447c88.14.1796802846222;
        Tue, 08 Dec 2026 23:54:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm5136082c88.9.2026.12.08.23.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:54:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Wed,  9 Dec 2026 07:53:44 +0000
Message-ID: <20261209075347.1336619-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-2-weihong.guan@gmail.com> <c649bd74-06eb-43bf-a704-1d5f23bd3bee@kernel.org> <921eb4d5-d625-4fb2-815b-b50f0d63a8a5@kernel.org>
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

On 09/12/2026 07:55, Krzysztof Kozlowski wrote:
> On 09/12/2026 07:54, Krzysztof Kozlowski wrote:
>> Please drop the tag, this did not happen. In the future, please add only
>> applicable tags.
>
> And to clarify - this was completely fake stuff:
> https://lore.kernel.org/all/20260804083856.11447-1-vlad@zlab.su/

Sorry, my mistake: I carried it over from v3 without checking it. It
will be gone in v5.

Thanks,
Weihong
