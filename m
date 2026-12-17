Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547084;
	b=AT9cs0NsqyyfAHTCzg6WnIGRi8eaoRSxL8KyIYmrbFdFfp7pg9ARLFj+w3I3HzEr/hKd
	 ZvadPL+G9l1DN8JX/GGVumG3IjL3tczj88djtLgFKSXKTqsGTAnpC2PhoB6nGSgxG4uTi
	 8K4jJawlFwtaYt/PiAqAt8cf/h43vqwd6RN3Cfo2NoB3NONI5K2mUuDVf68FCxrHTkEI9
	 Z3ufC/6KC+rU2yisw5hO7J8a5+PdQmIcRSSWPP8YI1DmObKf1wCb4SQ/24mPGMcMwQmqD
	 HjSnms1JpCtPp6L+YRIPd4kyjCrmnlsi9B41IVjJBLLSCVYK5YdPuOw/w+QQA2C0Thg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
	b=5pfHAjK4V01UGfyE0Jj5r3lZhjxo0pTLiNZQqb3QSKxThyebhpz1ZoqoPUn7ZOnlxaTh
	 4LGlVa9Z9tZopH+sBuTpfzFzbqNVbaPBpoi/QE1RWb4Fyrp5aoItK1HojWSbh5Wbymxha
	 eRlmP/xPrN6u6ZFfg+CwU63TTR6CAJvlocEj4HwRjAS75vokXl8C0Bz5qxYgRmBdOdT/0
	 GlBosqEVb/K5slj9pS6OqyruEj8MfZ0Vz49O7oUtRBnM88rK9LuOs1JnZ6UTITgWaKmtM
	 Y64sqRdDThmDT2fTdrSBCqhrBksJ8IClaz+5FwMK/PEL5DC16y9wH2Vb72SbX13en0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IXL3r1Xp;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DFA606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IXL3r1Xp
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so1621411a12.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547082; x=1798151882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=IXL3r1XpzjDdOU3fNRC1bvIe5HUGGUvBy/FoPyTWQRHztsE8hJ4y9C6CvLKzMk6GOM
         qdw9FVOICNrWPunf1suC8dEaEYZQt0MeJoVSh7lFGkRWoiDaKMys/S/BYGqm0GCuxXnT
         kuaKX6y9ORQmY4GhCYK7kFO3RPkq1o5ug4/IA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547082; x=1798151882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=nH2qNh9X2FEegPOZOY9DivbsSv7IsBjxQHw2xX2I04/ythL4AdQ5hLIhpvMOcMviDg
         ObMIcboY8tTfN4Uvm3rXcllzK7JWFYxO08GKVhV/4bRiNECak1zdyD1+h0vSWcIOi5J4
         JhhQ25lD5EKMZxNU4uEJFE8hznYXMwifa4ZljP/bTLupV4V3FJ/AAjUXwTq0zVxwnAFM
         Wi53LWLvL8ggbbbtZG5YbneYU+1c/ntH5H2qMHiCkXXo0jqcq+SqlVT723gYs0dF6wwh
         8kRrS9s4V44y/wBm7EQFpZgITVL1dQCAiAyozXimklf+vvd3lOFd4dOCp4YBeZBZoxct
         jCPA==
X-Forwarded-Encrypted: i=1; AL+hErEG3DdwcIpCCnQtmQX1WZT/j05BZhmCDaqfa7PJdXIyU+lebnKw876hS0s/u0sbeHr6NpORxQGGhtRP@vger.kernel.org
X-Gm-Message-State: AB4q+uEmWrycTrX/dceUa99hYGTHDYyxzKLwvwl9N8G8Ws7RIgHyvb7Z
	d+suq9nc9DAV5elfOX3EYJGXZtFn2diInG3CvsB7BTL0PYpbBmKRxuSI60hjpBzEHQz2tkpQpb1
	Ns9SH9g==
X-Gm-Gg: AZFdTZejx/JD/4G4R+NlpqWyZheKDxnBy24XLPfwdJ3KpYOrUP961mW6Eq8ioVhRZmO
	Nbx6m9bxtH5mUtjKHg7R2fn+h/epndQ0DxhaLK6l0oo8EzhhZTHiqanSCna1BC3bIYKd/1mFRSR
	+KPj5REcITcWY/u99vxkTGK/GDVMu85G/+1lbdNO1+GbPhOJoRiPbZoU9RSGqJ7Y5H7WCQgabAS
	1tsnG66eG7bt64YcKrWuPbQ3Gbj89vcgfskxxtwZRa0i1Fqd3NDV7wpAefeaYjDr/ja0Eg/Goi6
	iwfRjZoT+lqokagGduWiI7nUfenhvcjju08yKPDQsUfPIaNTU1lGqDx/1sJTybfkn3C9dWh0+FG
	od8brPNKEjzgbfmfSkHdgiuhP5kOLzp7vUmtDfA/+kfkjaf/4RRDJf+W1h7D5Dv2HBC1wWILjrs
	006ARYDdACjzx1+2f6ul7HjFjwrE5fP/jzJOK5mR5RT1dWv2F19yviONzOEzKGzqjDmaDcNLe1i
	qk0Es5aCy6mCw46Yf92l6YAiYMaDoucncMQVG9FBtohIOzbG90PD6L8x/Lfm8dcQX6BF4S2hBAK
	hm6pN9+pPWTT8Ixiv6/RkRWrB00iMwH7d5jnznXEAAS9kMpq+9PWLFhFThGiEBnJRjQJSRL888B
	zizf8tyfzYcID5Q==
X-Received: by 2002:a05:6402:4285:b0:6c9:883d:bc57 with SMTP id 4fb4d7f45d1cf-6cb3557d564mr1982152a12.42.1797547081887;
        Thu, 17 Dec 2026 14:38:01 -0800 (PST)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com. [209.85.221.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm2704569a12.10.2026.12.17.14.38.01
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:38:01 -0800 (PST)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2361c706so754119f8f.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:38:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzecE/xUgJlOxjQmPvdRtndScxqjuGA+EcSNAB5exNC1VmrpdE91551B1tpUOtoLnmXqxqRdpkPCeo@vger.kernel.org
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4ec1a8836c8mr5980530f8f.2.1797547080586; Thu, 17 Dec 2026
 14:38:00 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com> <179749153113.21796.693056214841981390.b4-reply@b4>
In-Reply-To: <179749153113.21796.693056214841981390.b4-reply@b4>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:48 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qvzEtlfeUO8Zq8eWEzN-WHJjOeNJ05YmfwbbJxsxsXSAio_oCwknzp9-4
Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vamshi Gajjela <vamshigajjela@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> > Document the device tree bindings for the SmartDV Technologies MIPI SPM=
I
> > master controller integrated in Google Tensor SoCs starting with the G5
> > generation (codename: laguna, canonically written as "lga").
> >
> > Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> > ---
> > Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> > - Make "resets" optional (not required): Tensor G5 has two instances of
> >   this controller IP: one exposes a reset line to the AP, while the
> >   other has its reset managed internally by firmware. In v2 I had focus=
ed
> >   on the AP-reset-exposed instance when marking "resets" required.
> > - Add optional "interrupts" and "power-domains" properties.
>
> Please send complete bindings, not partial ones which receive review
> being later dropped.

FWIW, I think that's what he's already done here in v3. When I
reviewed v2 I noticed that the bindings _weren't_ completely
describing the hardware, which is why I requested that Vamshi add the
extra bits to v3. In response to v2 [1], I already mentioned to Vamshi
that "the DT should describe the hardware."

I assume your comment is to ensure Vamshi keeps this in mind for
future bindings, not that you noticed anything specific wrong with
this binding.

As far as I can tell, v3 looks good. Thus, I'm OK with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>


[1] https://lore.kernel.org/r/CAD=3DFV=3DVLjPe1U_6LOtxZO=3DZkc0sRHH+28PgYVq=
yCGckEJ=3DnAtQ@mail.gmail.com/
