Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532288;
	b=bXIS8MhsrhG/U/4WywVmEOezvOqTGzKsJRkQyCQzLax+4ZkzOf1S7bMbSVJEc0Vpa/td
	 PfEYi2cDzjCXhCI24iE6JmniHKXQZqZnMIYaHVgW4fLwQE4LK7ZmprW7ijjMHwY0Iwm/c
	 R6oZorKoe2gVlmfcYa+WMrQf4uWGzk3lJzkVztlODPhFapncK2HiS8KngRzfs2rBRxMZ9
	 xZa317AZS9pHPzmgf3o4KT/sZpiH82Iww4MWD5zuIXIJr8j2uALAipNDCOPSsx+cISwXp
	 zNGY2SAtUrKhyIN4ZRZPjBr2zR+gNpURcpuAxiQ4rOHIlwoPZYeqCzQXjYZT9amZR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
	b=XFuC9EkOoCCEWMys/zBGrxdal83ZwWDGYhxB0i/8ZqTvprYpD4F6LM1SWhGZZNaGTKK1
	 KbJAcgd2ZxCqMo4O+oUUsXAneyBqawbYsliH61KDS+7gUb1XLzZnfCD2Xl6FcP+VPxX2z
	 HuGnziiios7maxrFudJox40E+Qyi2rSKmwW04O0Wq2L/TuURYHkQH0eLsvWYtTiHXLDKi
	 40jcrM+QJ+u1UVPtfyk8H1icXxd5NRdFu1QKy3DPdTmjR38X3+7tVgGYe4aljR/ateS3L
	 ed71DZOEYRuBTKkXt3ZcXalfBoF6hPgom2MfS0sbQ8KkW3UFZ3/MmFmnipzaWW21wqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC0C606A332
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC0C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso3291219eec.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532287; x=1797137087; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=GzDavPbaXPZ+iBsSma0C5l/r/CBm7TQ/fF9VgUUSuNguBy5AB4k6WluweGarrhGZzk
         IbUAvTYJ+CEoayUyH3WB1ijvw9xdXTSQn6npKJKpy9bTnSWv5foktXfARFBpEWEAUq3X
         jznOWRtXNxwBjjWxnXgekKLH7+53W1618WhYD62WLTySUxStG9gibjRClB2cPez4mcTY
         J/k1mahtgNIg5zX6VAikaO3YQUqlcow2OVdJhYKhYSrKvgB/CE4YIu2VkV1x00EkRfGq
         3qHEZw3b3pJziPnRoGqZ03zejONwHZgQFd5BhxTsOGuH62p1yilzhIiUgZgH84CM4ahk
         PqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532287; x=1797137087;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=d6rgMj55LjOCHKubniAADjB5UYWnDJSO2Kz0GG8I69NKU0Xx1prowzdHYBxM9yYBNI
         6umcHDUIf1em71860P+cmGcuMg5CrJ4gktRVIbrBfVH53VqXfOUaWGEgAUYqV8HLoXjA
         zo48nYCxfd+5/6rmzrGIFuZvnEFYE0s6YhWigHFyUFm4pAJ+osXXfOtnXJzj/E3NxNrH
         AH8/yIGlgYgmGxKBehIBAe9cbXpMRa8xMBYS0DxPMrEG8d5G4JDcfwYLnQRP1ZM5Q8Pq
         0/3RBFcnLiYM6cgwcDtOtVVJ4QIud9P9FlNILKhPNX5OFVsFmVPjbBF06TDEdd5VivhJ
         n+8Q==
X-Forwarded-Encrypted: i=1; AL+hErEnKVlmZkbaahw7JkKx/nNuMgzhLm8Tk9QTvfJnIFibk3oHthe6LwdQtl0/rzpn34akpeWMU1z8oovg@vger.kernel.org
X-Gm-Message-State: AB4q+uFb1ygqhzOmTyGksUQRq009xsLGOJhldaGiPtV7J/rponYL0Sb4
	OKyAGhpVeKCLAGfvjvzIsVs0O2xuHrlM0JNffP+33jCTuLyjKpwNWQ1O
X-Gm-Gg: AZFdTZeFCv4jm8N8KAtAglkqGRD7eGaJ/KbeREfC+s4ZtX1B5BlgQL0wLpmUkXKi8u5
	Wps0uquNM3zNIsX1k6ImTR0tYJDNIEnIshMS/WDzfs+9qpnkHP2CffWg4e0jCZFEts8QNhnVZls
	a8vnbXcdjPotYUoCjXXnW36tHKxXUZyJfPpe3fnV224Lqy4dngmvbdS15XysP90sWEflvKy7jeP
	HBzpz2EbVDChZsf+sdeJUsRl230D9xEJ0Uk4O9n5TGfbFslX+CtkzpM6YF6YgkStpegVzxke4jZ
	31xQp37J5GinhjRPx0uZi0Y5g+L6Xu3eTKm+Wkq1gCFMijq5tl/vbPI9sXOfLfLS823tp3Zor13
	TuKymgeKA3PFenccNRWoy/r3iXK0DoGqzX2ngWe0cVPFQqWBQ6w5c0OZ2lry9kYh1cmWcy0CToB
	RL6JtdWn2Yn5Vr5ukp5PhAmnLVAhxsuaqPRBpnIZI2JY3SpZDQgwBmY7Eua1pPCM33xljUMrQo2
	5zxhj8h9Q5upe5g6SscV+qV8v4K9AygP+6X1r4Tkv1fdhdM5kry0ej4UbR5+a2Ja8SW4m3NKDlQ
	8r05JsYAwBgEkjREyZnaFhSC0LnJ0AWqLIYjvk3cRwIyglp/K/BSqHsE9jwCzWZkwuhvRw==
X-Received: by 2002:a05:7301:db83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-38752199254mr7383193eec.33.1796532286835;
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm26493058eec.13.2026.12.05.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Date: Sat, 5 Dec 2026 20:44:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
Message-ID: <axTnsH2GJSzR2I9C@google.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-8-0200fc77da53@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-axp192-v7-8-0200fc77da53@gmail.com>

On Sun, Dec 06, 2026 at 04:09:00AM +0100, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The AXP192 has no rising/falling edge interrupts for the power key.
> It only raises short-press and long-press events, after the key has
> been released. Add an axp192-pek variant that reports each of those as
> a complete press, so userspace sees a normal KEY_POWER press/release.
> 
> Set the variant info before the input device is registered, as the
> interrupt handler now uses it.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
> index a02cdabcf..739da57ca 100644
> --- a/drivers/input/misc/axp20x-pek.c
> +++ b/drivers/input/misc/axp20x-pek.c
> @@ -35,6 +35,11 @@ struct axp20x_info {
>  	unsigned int startup_mask;
>  	const struct axp20x_time *shutdown_time;
>  	unsigned int shutdown_mask;
> +	/*
> +	 * The PMIC only reports short and long presses after the button is
> +	 * released, not the edges, so each event is a complete press.
> +	 */
> +	bool press_events_only;

Does it still register 2 interrupts?

Thanks.

-- 
Dmitry
