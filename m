Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839431;
	b=YhcVbRewCdF8v3RKSiiDVvPuLTAzBNq9/ZQnb3RxUnjEnFyC2s9NwkMJEqAmkykP1piC
	 v6K192skcj38O6MPLgG44yx/vWynRAUPUTI7GVJ4ACEzgGlPPiLErLqkzWgPd73smgbx7
	 5OQ+cBO6Fp9QhPedelSF4TA6/izYRa8YpJSqprlyUDV13kRW6tnru83w+BTFQceK6yoTq
	 oPEBpVSDZ+D4Fve5ZFCyXxiUX9iVsKnPihjCf7Bxzmma9YuoeKtCeIpZ5Sp49erE7FalS
	 DIcSSYfFkwBJqYXzcDoSham3cavhY/Ey2DffRgJ1Cw9WZ3mTWpUPItIvNLWf0D+lIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
	b=T7jXodh6RwaicjwW3b7is49zYes7Ms8l7S+QoB4RzTtyYDhaL45o1XIX91zvzjFDtTQn
	 ZF+j14BAHsF7OR5EXdU79s9y+1bhuRQmIwEm8r4xXtjLRDOAL8CDOzrheAQRD1JBCZMhy
	 mdKDIiwMCnIglCrRXlv1KcASJ0m3U1rfFBTRUotflkSu2GpUZdLhug8TNXktIJDRjdmle
	 5JBk8oPxLF6E6NdPve+8YIiRSrksbREGdGnRuTVO4y91F0CXAlsPvEaQdUvG5/kr3hO8z
	 76TiI3CzrhnRf3XRrnVl91MahO73U4TKihIYdiVso70Rx1I+ysRGH3EIuqzcQfNI51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8lBesX;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFFC606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFFC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg8lBesX
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso859824f8f.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839429; x=1797444229; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=bg8lBesX/UzyUKIfTZ4CHfT9tigvGUfpMs25doF5/6Kz0oUSQcaRwviXp+8U4STtHI
         vWg/f+eHxm8naNp71bb/wJUS8bZyi7nbhRGj2iHYvtxih6RG7mhV1UP7c1Af9/l33kQZ
         3M1dpO5qkJu0u5kn0y9RgjgAsHM5bMJghIPxKqTND04jCZO5Ad6ju8sF9BVTSNkNeVVa
         Bp4E4MzKGiUWn7yUQGhOxORSBS3ikYi64TBpBtlZKdnMVvtKR46uoMsxBdeKFByAY4IB
         UwA/O8krokPc8vtJ2m/HaAvjs/a5MydNwQgzojbBsWcOK0nTmweMpH9VrFZitnsZjp/m
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839429; x=1797444229;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=hd9xdqS1vB6kA+6K4+FlZ7oDrCcbndalICY12bAve1q4aXIfymJroSEyNsxAVLMGAF
         CLKPjYjOA6v0OPSNZLdWneX65ipmjxVMMnDEBngxg56+L69KhxBmpAdbebVwFeHLSpze
         1erPJ2G/eO+o5MXm8NzMswvOJddRUIRWFai2CSP7VmYtfEp1CDG5+22nfNBH/ZXINWRo
         VmLPqpk4FV2SFzf4bfneW4n+VVd6BbaOhfZR5/pgKw4pqB5OS7vmNa4xBGII2H2nG84L
         8fURDXmSHEGkWwH9n8hkF8xcaG3jISL9LtUT2KHb5tsEb87nIM9c6+YCX6zpfmqMfSRD
         gMJA==
X-Forwarded-Encrypted: i=1; AL+hErGJcOZkOfI8GupL/CaC03nrn8xlJwYVXfNFb7798U17Psij/aaVAqWqnjIW+/k1O3Wn7PeZSNZA03JT@vger.kernel.org
X-Gm-Message-State: AB4q+uHtwEasCtThGUMN3GG2+k9VUuEw3L9J38ZpQZMbNNTwKx7s7lfy
	npQUqLCxsGrwNgK6leWaxcBbejQ7g9RTGI1HaAaCxpOjbkwJ9PjuTvlG
X-Gm-Gg: AZFdTZfZ1QYo4W03YgC6+r4OAaBU6w8TsBJx8tHWOwmyqKvbD4v+Y6GbJD45aWyN8rO
	d9weA6xo3os6TTFWgRwNq+fL+yfWJWkfp/M6cSC/jL8/f3zPo92rMA2ZVOwMNAlkx3x52vSrsvV
	f6usPc/QDKmQ5tVBLvrCj9RXJdxu/KhL46hPO/0VkzoaLadNiLDny4yS/7u1FpufZmDuG08D5BP
	ovphokV1QT1ZpmQ2g3/MQ9qc/Y9rIvpNsa9ykXRaNZEwl5AZbsmyKnXLQizeaJO5jqM0DiUXWW0
	gp9K9t4aB7jq4hhyg7QklBR6ZrX+PohCzDTP6yfBwX1qtXhHARjg4DtD0rhKAFgilkcptYW4Vcb
	lpgKbBmi6iyqBydU99FulScu0ztYtS8wDFj76oFIPhXofOy7GO4IaHtpFTDlV9mqhSCmZqxGzZZ
	VoTVjdzQGcB50v/gtmZbhAlJC5hglAb+CK1hxG7CDCWu29ObICde680AA2RgLvCzbrPSDgp7UB2
	iObHviMaWEUi8ABbfL1BZsotCmeK8BROzHOrVmggzgxB/zxpdexow839Hbc0/+HIDnoK8/xedAI
	cxaKImCFzR0vs8CVH50gYm2QY76q7ulc+zZn3BZ3QOlIiFJrISiZ9c8w
X-Received: by 2002:a05:6000:4718:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4e048b6ec66mr6863310f8f.14.1796839428860;
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
Received: from localhost ([188.66.38.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm7783885f8f.4.2026.12.09.10.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 21:03:43 +0300
Message-Id: <DNGEEZNYTZ5P.3C3PUCBS9BGZW@gmail.com>
Cc: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Matthias Brugger"
 <matthias.bgg@gmail.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <linux-clk@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
To: "Roman Vivchar" <rva333@protonmail.com>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
 <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>

Hi Roman,

On Wed Dec 9, 2026, Roman wrote:
> Is tck_26m_mx9_ck a true clock or downstream leftover which can be
> replaced with clk26m?

It's a leftover, the vendor driver just defines it as clk26m with a 1:1
factor. I removed the other aliases like that but missed this one. Will
switch to clk26m in v2 and drop the ID.

> Where is ulposc provided?

Only in the SoC dtsi as a fixed-clock, and that isn't part of this
series. It's an internal oscillator, so I'll register it in topckgen
like MT8192 does and remove it from the dts.

> These look identical. Rename array to something like seninf_parents and
> simply use it for seninf1 and seninf2 (and other clocks too, where
> applicable).

Sure, will merge these and the other duplicates (camtg*, apll_i2s* and
so on).

Best regards,
Alexander
