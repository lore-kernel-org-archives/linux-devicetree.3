Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696377;
	b=5U5bCvL/S5Kh7qD9n/PAj7AjdTa6NmZIclg6t0FVUuqZxoD+eC8DVlzj1RJZczebMDsP
	 0GNCtfdYytgVtEJNcTCfrow2c4U1zsniACspvUDm0P+vgB939NK3WHVsAZcCNocxfOYgJ
	 VftPI4AEHgQaiyrY7eY0wDCkaByxrYj0nOmhJldf9infFQuyda7ZwPBGQEBLAAscJcWOj
	 7sMmRLMpWCrNoseL+txX3W0XMCkFit90jN9yawW5zcBbffWYTIP7JDEA5N8jDZXuFWrJw
	 cfFzDyCQeCW3qdMkKQfZJ/zl1YpbJ54jxSlQBJA4KmEO4+AAFQyg/KYKQa+laIbeSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
	b=2BDOkHkoUH60+nk71EekaGBMepRmVxMVlxSHse6WG36RziD9UYInzpoRi7MXvocoEFqZ
	 zznl8wlsjCzcdzHDOskg51w52yAI0mlH9Uab9ka58XD+0x93lKlIM6HM9BPjnzzBJKZDE
	 rqlJ/PK1KfOrlupx8GEqDKkk9AfZoYqL90A/mTUH689i/fTgjfmLX123eQQoCyXdsYpuP
	 bgf55GJZLo8qM8LoWEPpE8sUi5IY5kN6hbaa9DyYd/+Vry6YmSRjPu71tdtwwxwDv/Zi/
	 5L91x2/fQeUALhwIEaBamO9x2mizKDCAHAvJDqQ8CUcZU9OyJn39x+Cgu34VXzWgyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySWVvBLh;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A42B606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A42B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySWVvBLh
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso325284eec.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696376; x=1798301176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=ySWVvBLhf51FgQNgQfNbkWblSmtig6KI0atmmeRFjKyXyIfFomrPzlnq9mCm9uNDRV
         6/K5wbUA+QV+WapdqbSV7tABhJ0rVfmYXhg+7q5WrX85A9d4SV46pW4F8uBFjhHSfUEd
         iuIOZ6+3hNRcwBhknwbJTg8o1AfMO3RJN1PB2kWumqkk310lyEf2e+OHzmR8FaD4pWt5
         O2GUGnQG/Y3gEKhChkaZg1s+6oRWPsN9Yxp3w4qc2L9PpEFMdP1RO3NlVG/DHwf0eZOo
         dRVHSXO1bZ+b3JHRKxgYyQa8Nfi1OZ+BNYisjXd2cU0PNByPOrCfOqIVaarmC+HFIVud
         B9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696376; x=1798301176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=YaSJleQuVXNOQTvifDSWkio2KVAPWrwiJEejKiZAkj4jiCipp7kYfvcn1ypj3GDp23
         qnTWR+00DkBln6k2R0IdWmjhifXC3QpK4kkzP0WSg2Qb+qBnv/CVxtL5MWY74dEqAi4J
         IkJYzFBmueZPj4IH1mpL7df8D0EdBm0DyJvt5BK0qcE7+RecDYMF3ubuGllHtNeKVdgA
         KjgfaHmGbWRgDxORB4LhNOchi8kjvmGa1k4sdp7flP3+lKSz9eqxQ5oiLBlmtHqwAgjU
         xQ/On143gK1qqMyxCU4SWtMG6vsG8de3fzVttvkSICK5CogXTlvq2rIAwyFMwi7dQDVh
         Q/oA==
X-Forwarded-Encrypted: i=1; AL+hErFp5vQ5peX1zNY1VFUForapDu7BGvZ60VRDHAi1btFUTyDhuCakpqQxTc4najPTx7Y1sxM51t0onqZc@vger.kernel.org
X-Gm-Message-State: AB4q+uGbR2BUBrClxCt2oPwxVB3E469PvcCKP90OnzkBvAYmtW6xBy7k
	5jP/RyM4MPyA9R705ogxRUCPX/P8IKghQ4hC3B4aQrUZSng4LyTV+1VZ
X-Gm-Gg: AZFdTZeqcSCzyUEJpmpI12/4WD7E344+l9+5RH+Vm9IG3JgQb7FPzpA23tqUeUNoJBx
	w/06s8GWRWemwq2aqTaPBL5Don6GajWm1GwoCHzXtwOQccCoBABk17k9cX8g5bvckYOqC/PEM5j
	vQGmSZJlgk178+7kY4/w46JPhAf5ZFP1mbfEhLG3ldDVBgXjBh9F3B2sdpfNgYR/kLjXXHsFSQs
	/Ay0OK7sdmw4R/2/1Gci0E1Y9JtHnlxtyk+uTbawD1aol7kliMAZc004V8cnIcPv6xh6I85tYUn
	UX8yoyllTq+790shrfr5+rTvTTTb6gKa48ADqZ6TwRR19aVPwjqxdRqfPo4GdBhCVHL4wuG1ZOa
	YrYLIYnlxv0vUB4AdBeQyBb7r2e2aPYuXQOKRG1hWUpYCZC0dxfiiFbmJhu1yIfGVWdZKsknMft
	ERFU233ZW8I/ytMlk3WX64BvXIPY8Fcs92fQTlhOGML1BajtN4D4P7tTX76q1rKB+QI82aaNymq
	uca6MEYl4aTKVHm8VvomgOxg02bHCBYsHpf461b+C9ggFtDpLbi4nyttu97uQ2TshZW+GYGedNi
	dSVFEeUbUc1qqNoM8w8qLWPJ4DrIbC6zqR3YX8H0eXISGihr0hQzXXrsPvauMbRcHzydFWBRCjD
	61KQ81lhBrhSSFc67WRoP
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr2840175eec.25.1797696375889;
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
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
Subject: Re: [PATCH 2/4] mfd: rk8xx-core: keep the PMIC interrupt disabled during system suspend
Date: Sat, 19 Dec 2026 16:05:46 +0000
Message-ID: <20261219160550.2496966-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Disable the interrupt at the end of rk8xx_suspend() and re-enable it at
> the start of rk8xx_resume().

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
