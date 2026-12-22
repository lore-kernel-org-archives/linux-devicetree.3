Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955784;
	b=njbu57krak1mN04RXGjz4+yo00GW6GCgtBONWolNqxw62LLoi+jTQcum8RTIztmaUBOs
	 SgXZJcgZUSlzk/0lssnO23BOG5sZXXqBAJnUf7BP2Wpw+csBMm2vXtVxrT8mzbMlhizlh
	 S9PTDGq/Ndui2yCRvLn43dzqgAMMWwRQEATAohjRq1CXbLstCiLSZs0PgMJNNhLSD2WCj
	 QSyYqNeeWw9/B/3577vUvDspr7RxheLZikTpWbhkPUAeaQzfnB7VlFlOE7NKqPvNGdE5Z
	 n5rOTaSsDeJBwy6hhPHWprrTXA3wPLlVwc9/fFPSbgWqX8qGMYo2OfWXsujnOsfENHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
	b=VlBZ5vVRAjz4ck+4Vgw1n5JmtFwoOkTtzP/8SFxzqMrFk7fgiuR9eVFuyR5aIv+E6HrX
	 QJdq7hr+tLkolt8ZOdLRTDhrHNkr9lc+J9zYMVuqr7UKw1I/Wf2SAGNyO2hFEkfAysEsu
	 WabhRxHOM+F309PKeQU6cwsck69wzqLw5dhyXKqMSAFa95KG+V3yWGgKjFRZfkDtisxv6
	 mA5knIAmr0JvJ9s8Bg3q0zU+hBhk0qGlEurVIJJr/ED1D2WE5JIBa67GdKqounQPAgoFr
	 aud5g6TwUKB9xTngsvEuVRpLeZn2ZoqJa02J3Akz66EMDOk9P5Puy6ybb9JQrWwBbIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E30606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E30606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-731e4b96d43so309673eaf.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955783; cv=none;
        d=google.com; s=arc-20260327;
        b=o4ULmMiLjOKO5HrbO8lUXBAFfU/3vYsRoCkt59V9iOPLSga6GYwCe1RZWD2Kvwy7o3
         WWYWy8lzcqwcDxvgdniSrXSFw7mSPAapQ7HLIfV2R2hj2B9on+a5axEAbIcVxP6TQyhS
         +UOBBmDaRHG+yrKq4S/3FJVwiOYRyvmt2dROGz1jYeLbK6DZFLqvONYBpVKqdgp61Ntf
         HMQFnpiDpb+a2J/d9Y7UrDrddNoighbMTaqAe1QNE0Ht+R5lQISCV6PyxWuuuq7MMEYC
         e5ejHhndwtylV1U0JS5UYsSWmpifFtJET4+HZMQjZRZFN+Svs1d9zuzLdQW5dfhYz/50
         Pa7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        fh=mFzM05pG+3WEt1Rtig+jAIUBAFCRmvD9djzDu2CEQok=;
        b=rEV7Og97YSl6aqppvh/jKIMSTLnVq1/YL9jeFln56e7mpoCWwEcFQOf3N2JEzSfUJF
         xdo75ReWgERtNfHRugDHostid4AlV8XA5a3CI7JYQOA1jH31qRSfspoFNgGwE6kY859L
         ZAGGsnLAsgzQv8IcNRsEPpF5n2GeXGZNjn5LYmXouCpGYGndLpOmT13u7lj4lzt/iSg/
         IAH7BsVAXDbgrqZuLexLqXYLi+D/tLyRi1NNMjkBkpstSSjglws1Z+LLmJTO+Pwu2tiN
         p01y+yMiqe7R4mz3tgSdehVz5KzMD4w51jKXZ/qDVS4Ai48bY2pdD0sqc/hJva4RHLy1
         Kz0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955783; x=1798560583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=cEYxgO3yvEH5YTA8qDNGPM/k6zf2v+LMYItQXnlNDvin52Bk1pQhyg01HJ/gLb2LMd
         ERFcYsG3upRdhzdugt7snRsX7KDT/qYdOViYkcvxfuWmt4sgQXNhxRBXeBhsyu/3aTg+
         tv1va1L5wxOdvTgEZxL+s+WPYlLSw8aNxXSm4ORieVYTFzW/DD0CHgZ3DecFJXFjKw0i
         Ya5O3OuRwBo8BCjzVAzV+14MqnuCaFOVONM+WpaSIa2QGYxmo/okWDMEWSPLbZeU+lvL
         sK0uOfgnzf2fVYe+tCqstTtiRtoWb/ncfgp5XPnA0K1Bg4neOiUzAtfQlwGht9LOBXkr
         XZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955783; x=1798560583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=UYEq394ymW2yWEqvidB1Cdsy+j4iCROBkHHOZfYMqhTgza3bfSCdX4fiiwBeFh9Jr9
         Cu2Y5lDXbSFvWOF7LJFCBEOREzoba6L+3q4TCtACZ3X/uS3aaaxJqSwEZLqJlMuqfKO7
         Y1dtAy74kUUMnTbjg8b6SnAB7YvdNVHzIEck9693nbMQ8bCVmgiIcxaQpnsIYXkIzhgb
         7ZYwt4kcC7VSot/O8/NUefofiOaBpmTEaVtjBWQaE0SuKXTvMr42cjJ5bhql494FWuNZ
         rf9+gGxvNn/+QmjYFhqHL1si56hqwTZvZK9RtJGOxrqjONo5cDG2rjX7q0H3DB7KH6/z
         TA9g==
X-Forwarded-Encrypted: i=1; AL+hErHT0h9jsQuWXfojWoXsomTKdmJNHll7Gy0PcwTCCOcZalPykeCRVIoYfm/5A9CEJnjy2Wt8IATB9P/Y@vger.kernel.org
X-Gm-Message-State: AB4q+uF72P7yIPSDE0r2xtVPYLZ8J+h9/SI+uu15uJJSmfUQ07FeoR8s
	/iAxpJXfgJMP0LW5rhqG78rXHcw08ZZ45xqwzKlxJgrs4Ygn9Spcve/8Fd1xBzBUwHdju1mLKrC
	hKct2wJbmr94H2w57XAqRcjsCgdvykrw=
X-Gm-Gg: AZFdTZdejeJ5e9Q+R3VIy12mTMoPL7TXou+4+Jo0kWNfi9qa03/5P1ta7IoUTlnJO95
	plIFxAlRSUISVvSwW/DL0O5bvtDJq408K7rnGeFcrpVZsnmrX+tVTaE1ORUpxP9tOhsixNE0poW
	N77u5CfDHczy1eSITZROdK+AwLJhq6Nz+9+beWeoGzPZAdQtwvKYd0pFogoipPsXetaQd5iICMJ
	zVcC/uarQHknkOr5aawObrf3Bh5DJbxz8YSrYAo5jkHxLkOfd+x3itF3TVc/SWUXZTBhcFuoJAq
	pymDpVjUghAUJhjMvxhKy/aD8YFGWecW0iNjLPQlujAnug1rrdDEyLII/2lxptXBpNhB/dypJWP
	mzsljqWIBaSk9Em6HAkly+sYHnhnWTVIu1CjIAOcsgmabsQ2pUfLs2dYlGw==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id
 006d021491bc7-73ac505d851mr1859792eaf.40.1797955783090; Tue, 22 Dec 2026
 08:09:43 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:42 -0800
In-Reply-To: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:42 -0800
X-Gm-Features: Aa3M54qkL5kwtALx36kuS4hY1UOr1W_4jV9ofooh2WW6nFXJoYMffSPTf8INfsU
Message-ID: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

> are you sure you don't want interrupts?

The chip does have an interrupt. The Samsung driver maps one source,
IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
event. The binding describes the interrupt line, but the only child
I register in this series is the regulator.

I'd leave the line unrequested until there's a consumer for the LED
event. In particular, the parent shouldn't disable the line during
suspend when it hasn't registered an IRQ chip.

In my held local v5 draft INT1 (0x01) is marked precious in
s2mpb02_regmap_config so incidental reads don't clear pending status.
I haven't written INT1M (0x02) yet because its reset default and
interaction with the flash LED block haven't been tested on hardware;
would you prefer masking INT1M at probe until an LED child is added?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob=
/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/mfd/s2mpb02-irq.c#L41-L43

Best regards,
Jiang Tianyou
