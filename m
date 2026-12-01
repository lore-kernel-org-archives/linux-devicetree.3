Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114161;
	b=IQZAmwXUu2wYelN9Hou5OBg/3yH+5ATPu7xgLjXc0NVT7fPmRGt43oS81iGRZAIwU9N5
	 KbRtTzL4S4mUgkWZF2lJFm9t/CZJQM5Vi3/p5SYCmZFAEHOYAw5z/PtOXY8XuiYPzRb1T
	 nSbJDTIspz9jzbQuXYz1apHONYyqLSw8w4IIvO+XFr2O2GrgBILMlWzYY7ePVegDhSM6/
	 Qq0cNjd2NiveQ9faJJTsTX61qWb3XWCKO9Icik6EnsI4kwwM+0CuvkUax8PzlOLSm9qtV
	 Xq4a59KYNSFap26qqw7a5clZKSemUcyq7PSSUfI3UDZxZhkBnKNlnf5jNWCkQwDWqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
	b=tgO/EtUIsKsZI82URggAvxcQ8za3DAgAemOyOUGLqbz/thuWT3yohW7PDCsD9bh0njdi
	 BZYx4z0o7WxwYW5KukMg+to35lD8m6ekCUQTyhcyANZxvtrZU4BwsdPpY4We+UCHkln4u
	 bTKEoWygNoenDRsCagxBLSPSvvYwSlEGClb1Mk8YCSWfeijd+Q1LiQtJicjgjFhW9Zff6
	 pCRa0dWFieqs40z1Qd8mx2ILjr3NMnqftBKVhvfDNJhC2/234wAHByLznYyrv5vK6Cuwh
	 hLiW5F/wDPJe6fRe44MHWDwD5bEROZgXy/2w9NKGi1LExdnXyUYZga95QEDWoKPQ/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wgrA+zwD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97C2606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wgrA+zwD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so110865465e9.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796114159; x=1796718959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=wgrA+zwDMIU4xjAhzos+QDZWDhv1J/J5TX9evW0/fgTwiOnMJQPyUVN6QaL/kZaSIr
         Mf5NYXujD166oiGt6E4/TjJ2/tAHCtU+lzYz0dpZfd0jDjvpknLgeQiI31jqQOomY3jf
         ApsNgQZhSVSAiTvRq+6/9bBhJkce51+oLCRJafKXG52lEOuic5Y1bukd2xehyXxSMudM
         Zpy+iYK6QwpV69rnEWi8ZI/ExcGaQiOglAUbLlbGHukYKZp8aeV46+ppZHyKS3T5V0eY
         XBEzhDyprF7U6YTAizR5IMLnCxWtZqY4Xs5w+bB2FdNe+safTLdpOs7pKOkEKYQu4RtI
         gUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114159; x=1796718959;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=l9+1SVgZZ9HdJxg7yfKhJfiAK+qTbZwBbAq+ExbMggZvS40yD2IjTv7lXF9mq5qlaM
         YcqpFhZZKyr5QgQpaOSWtvxpGU2ppVLW7GUtHy7ncWb8Cf/cjaHch/pgFFklJpeCm8TE
         iVaAf4dLASG7itDKcES3/ASkP68Q4tEBC+tL/sKpmE6XlNFW/H2pa4nRnbqo4F4yWg31
         ECrHCCggQ6DJNaqgznr3yitZZ9ond0Zpt4Tr711fj58QP6tgvFWF95ehmfsGn29TLH5R
         9hX2JYUWAhBEUhwjRWKw/MGGTUJLezaVVnRVuq/L9OGqPCX6BwL4+lr0GZp34czvNLF/
         2Elw==
X-Gm-Message-State: APuU4Z9YE6JZZ8KX+laZQ/Y2J7seZXHkuPXnJjoT5yWWg+cJy4PI+H6V
	7SPR4HA/CdwC6S05Etza64XI8JOL0xNeE+nbGdNlU5m/JI3AqYYQOIOkPpeSfZm31N0=
X-Gm-Gg: AZFdTZclwCORTXX26mXasEAAVRqC70HX5/BZcV8DlSQLTRcJ846d7E6Fk+oM0Ocy/5N
	cIf5WS9DmdKRZLzEEP5x1/0e+xvAMlVtyKtwq6BeYVtfNuUSK7chol+ZSIgOYhaNuxvPSN8bGDT
	FaUjmTrOKk6OOYTyKVxK9qXDjYKMBbvyYi3b6JcYBFJMAr7EMtedmSjxaNR6xZTXAGVWQVXJgFh
	+A0xdHk5XGPYHI8M9Z+7g+iNm2YLuw6ak/8EPOFb1x2GQHgCDl855D4SwSVeiGhYcq/Ax/hmMDW
	seUMtl9A4OiTheh6XJZVV/jmfuWOoDN+xzAeD+SLFSXNrizKR7Ofv2x4Uj7SzlafWg1qL3n9BEv
	yfD7RijMlACkA3NRE7GKpRRdg5DYeYgib/pILkda2fzo5Xo5RagDoNYZ6XycE4LZ7792n+NT72q
	PdbHbTbp5R1jMikIRygODcHdLyDLUL7O3jh1Bk2LUvgI6M2ecPVteb9bybwAyx381iR4EDJ2ngd
	zhXLxnH1LhK02QMtNTBwV0LhNWwaRdOno7P/GV0+t5oDIpT4NPe+va1PQm+o+lT3c0WEbLU7kBl
	lq2pMbRnQi/qSxzxMxFSkEJB1I2t876grHfqw/IRRF4mqkiNcxk=
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id 5b1f17b1804b1-4bb88824a5bmr700864045e9.13.1796114159099;
        Tue, 01 Dec 2026 00:35:59 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm71431161f8f.16.2026.12.01.00.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:35:58 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Igor Velkov <iav@iav.lv>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
References: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
Subject: Re: [PATCH] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the
 RTC alarm interrupt
Message-Id: <179611415847.3268139.9661846038823876647.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:35:58 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 19 Oct 2026 21:52:01 +0000, Igor Velkov wrote:
> The PCF8563 on the OLED/RTC add-on board drives its interrupt output
> to GPIOX_5, pin 4 of the P1 header, but the rtc node does not describe
> it. The alarm interrupt is therefore never delivered and cannot wake
> the board.
> 
> Describe the line as a level-low interrupt of the GPIO interrupt
> controller.
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt
      https://git.kernel.org/amlogic/c/49db8ad2807a09ca535c26eaac1b4dfe13b8db9f

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

