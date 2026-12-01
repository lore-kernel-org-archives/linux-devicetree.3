Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165678;
	b=m+W0+evK/nNb0ilaxKDS2ihSZNh/6k/hhjhajJZrREnXBq4Yzro05/2ZDFQj9gvQNqsm
	 zI5WFB6CB91tXXXjOK2fULZRAFhZ1vDd5lWWFSXLW0SPkHVYNvctlw8ffvP/4wo/tY3kV
	 VmFUMBewplxu7UEq97OWtCcVRvkP2fzkF+JeM7Ekzrnp9w70HQgdDjTSMLTy32V4UYXsY
	 WvAubOvX4E96yMONM8CV+oI2rK9JNcKVdHvUI3NhSfgCii3TzJYndNg1K22zFTkiAbS6K
	 AcC7Gyo1RSCDk6FSV23tmpc46cENXps7MPwve0ltHUmhz6awLufR+WO4czBLuPg5O8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
	b=QGmu0kj9g8WavDUNyJW7FutVmBF/idCjLNU3OoGY4FhHKjxR2fvqGohHaDoBjOeCl/b2
	 OqOidWYqoRgV3NM7agfqo28lEi2fBZ68hctxYHd7RAPcnG9Al5vgm5rXiaOM6PqISgfqb
	 FTwnsteuvfeomjSSRdyihjyrYiEE7JN+nZhCPEar6Feix5gIyQno1kmVy81Qvg4e8PDK8
	 Ia6zXKX1Czp9eFwkmXupepep/Iq0WZht8Qg4zVxY1jKFyL8LDXR5ekz4UpkQkZZpckslC
	 gRo1mrIsiyYK9ZFbbcNumAlCzChzGX0NlKVgFhBwsvzKYdBwm8qSqXDtjnyTOnHOUMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ3QH4QK;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 221CC606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 22:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ3QH4QK
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so20173916c88.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 14:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165677; x=1796770477; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=gJ3QH4QKELB0+DsXDzZaJ6C3O+RFp8qsubH5kcjxduWdQYTQccVC6Va0Xza7ltwBOf
         jzlogx2Xn9pDijK2e9ch2Uiod3OX685R6L4CD5rLYJG7vNv+Eap3eL9MoWfXkDGeSvEg
         Q7xa8d5g2dXvfTSp94Vm33Hn+VFR5QAovxJDfIASVVkF1s4W97696xWGKj0D7/ftSGUS
         bPbHsYch3SVuOkfprXFBmBUiA7U08ATcz6rmVbMqOI49qZUnpeS/zOti1ggdWs7kwSfj
         5OJGf1vLx29NtCa8TSdMlKc6mQ0T2Teu8zmSYjLZRn+BQswshFWy74x5iEraU4zUbH8E
         q3qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165677; x=1796770477;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=EL89cRJDRFw+fPFcsaZ3+aMElwB+5cFuuUwZ2u7N+wpzCvjkxMfc8mEhNbvJFRwTrO
         a0o47bE/jOvySK6yEiEURFfbhjMyN/8+Fdg8GNICPXJRR4f41mrCbXAnjDPfL7EhoCia
         w6CWUVACI5TdDUhu+0YecD0FMMxNc9We7Wi0+YVLgGHpX3e/SPE9JfHJ5jEmFbdSJBPc
         RwkrqpNbbiYk61FnoELVpjJa7OxI4rs9jN5Etu/h3aJRtl8osvFQ/cdD1jqJFuqwJ1nz
         U7UpdRwJUN2DKFzSCW+hgeKT3ly+ym9Tu46wuOOjqjQL9W4wYjvt70SYfMUEi4lC1k8I
         Y5HA==
X-Forwarded-Encrypted: i=1; AL+hErGrrU8JbcYpl2WnZIAMCiXEqKbYKtHiZHsCtAqPn/JZasuvI2pUOsETW17M57ZruYs1EfL2sBKejFc6@vger.kernel.org
X-Gm-Message-State: APuU4Z9TmMXOWCoQylYyJ0EOa3+lcY1cDX6V4rw+csngM1Lluc3n6Aw4
	utM34N1/PKe0hjnDNhws2kL+no6TQSaS2KltQwUA1dNlj5KgE68DP0ctm5FtPA==
X-Gm-Gg: AZFdTZcq4t0nfcHTFf8LN1q8gPsWlIgS6ghB4kyVDxBeLwI97tuIWc9X1zFmfchNsE6
	6FjZZHcD5JUmvt3M9EpAz8R/1KO+vsK6fUL+MU9WVydqrJK0UpLWpL1sVjUkH/7oIwqqVPpcU12
	BhIgiz1s8j0aJNYhHxPejcVCjeXwh/47ToT3qCQrNzDCXCpMgESJ7v+DUoXN4wdUrYpswtjS1BT
	gNGoZWmAUseTQ+7Y6maXrmeQNqXvJQwJJKL2Qb4ir2BJ+/14Z2Mlke1uTR9HKwprX18X28r4TXn
	wGXumIrUJ0Fq1Ej7I6OiNM+sLBfrzKqYGdl+ehTNHBnGXk8iBPOFdKW7RU6APtHr/xEqjdFGV+Z
	q9n+1oNLDT+II9xk4XQBgPIGuGfReo5wkbjuiB0+AV6uAPIeUXk1xTQxWxpg0iykg5gEf+Dm/BU
	vEZNRomaHjmpAhKKLF5x8jPLsRaRSRTjWvxMVI+ltsYmT0Z5fFGIwK2JDwdhZebj0s5Am2EwvJD
	Xd29Bl7HS1GmGsEIp9QSwEjFAxVlzklZnj/vKwHgGqneZKSuJGEshgWaTsl9UDgx0Ewm93gHSLq
	qNWPoYo8AIr3vWeVjOl2aT2C9CQqUJARmGvbwceN8CDhlZqky9UTpDgVVk4+c3LIyjFy
X-Received: by 2002:a05:701b:4502:10b0:1b5:3616:5968 with SMTP id a92af1059eb24-1b556898b59mr37877893c88.14.1796165677256;
        Tue, 01 Dec 2026 14:54:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm90659595c88.10.2026.12.01.14.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:54:36 -0800 (PST)
Date: Tue, 01 Dec 2026 14:54:35 -0800
Message-ID: <4649eef33d3524e43cf5ad871653f593@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Michał Kopeć <michal@nozomi.space>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	allencl_lin@hotmail.com,
	tylor_yang@himax.corp-partner.google.com,
	felix@kaechele.ca,
	dianders@chromium.org
Subject: Re: [PATCH v6 1/3] dt-bindings: input: Add Himax HX83102J touchscreen
In-Reply-To: <20261011181633.1778969-2-michal@nozomi.space>
References: <20261011181633.1778969-1-michal@nozomi.space> <20261011181633.1778969-2-michal@nozomi.space>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Michał,

On Sun, Oct 11, 2026 at 08:16:31PM +0200, Michał Kopeć wrote:
> Add the binding for the touch function of the Himax HX83102J, a touch
> and display driver integrated (TDDI) controller. The touch function is
> connected over SPI and shares the analog supplies and the reset of the
> display function, so it is powered and reset together with the panel
> and has to follow it.
>
> Co-developed-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Michał Kopeć <michal@nozomi.space>

There was also a patch posted earlier to support HX83102J over I2C with
Himax's custom non-HID firmware in himax_hx83112b:

https://lore.kernel.org/r/20250220130749.2019419-1-mastichi@gmail.com

That is the same silicon, just running different firmware and using a
much simpler binding like the other HX831xx parts in trivial-touch.yaml,
so taking bare "himax,hx83102j" here will cause a conflict in schema
checks.

Should we use a separate compatible for the SPI HID variant, similar to
"goodix,gt7986u-spifw" vs "goodix,gt7986u"?

https://lore.kernel.org/r/20241018020815.3098263-2-charles.goodix@gmail.com

Maybe "himax,hx83102j-spifw" or "himax,hx83102j-hid", depending on what
the DT maintainers prefer.

Thanks.

-- 
Dmitry
