Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550384;
	b=SYKMeS+0Fm+uy/1zD2cO9Ex+g2PK8zkkoQL+ED5TelENICBtC8IcJnRA/cqBrbJpgagx
	 WpV2YSmLLIV5FhOJP78BMaxruLCQA5ZMs/CuOz8KMdlzZDLbhjBt05p5DBlbeB1eNH4V8
	 1Ckz4ibNMxVZ4fexjeKKc32bj/mcaMYwU9JOH6jHHC4lblYF6LgrkBn0zTgTOMkFbJSNB
	 9CvAVm9Cz5n6SaQO0nFEHbjaCqJK4+CTQp0M3EV22OSIu/5s8q/i04nPjyEL23U33v+jq
	 gzKpguPTeQLTIVJM+YX6SdB/cpTN40mANHuTOCxejh4u4/UsbfDICOpX/WAUw1LqK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
	b=sZeNW6yV78KMKOYl+f0WBaYv5NgqCUQfPMutM/fN2NsvBFT9P6ZDdpzxxVfiE6llOYvj
	 s5eTZBSNY/ZBd9/qhN05waHleYHdMovlR4hNF5gf70z/dfSiU9Q1BPzIrgrH+fJl6QMOV
	 BUKb0AC5fxt4YAEKPEG43siiRf5DYBHwX0bXrqDGIrsgtfiEnbGCH8Rl8M6G7/yguGKHR
	 w22L0+CH7sQ01RCheGA3jgf7kttFK7QZfCW8TyFAEa+2+VAOWmt0Pq6g+BjPN2z1Kud9V
	 MuoIVGtL+VwH4DVJFydDIYAQ9+hNIx2S7JlBrhSe+3OaT0GbWOt3O3dUQdmag5D8QFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZhyUSKbx;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265B7606A68B
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265B7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZhyUSKbx
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so4209250a12.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550382; x=1799155182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
        b=ZhyUSKbxdZOtsf9bXui7m8Smnpapbl/3vuW8dUWdEZMy79HDJmY5Sb4/7xuz3458Yk
         ou2LqdDok03Q+/gFwB6eeYVlOoSZt1uNCWrm87J93p81GearAJo7mcBy+IoXQgRmfytu
         Q7eM/2WVY0jfsiGuGDD1n06u3PmLZC2umwUpagj18aUC2SBpMOP6CoAn1vsndYuvFzjG
         523mXdoUBpbFvhdlV2ZSx1ysCn+ClFJqm9lFnW7C4v7SU6dDUfO8uyImCg/rOPE4N01P
         uE2CERhQQQqMGoR7GFurPvvmW/KMTCwr249H3UVsYIRs63lD4n7oLuNttzfuatDVN4Zd
         hOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550382; x=1799155182;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8odth2M4PViD/DnaJkwj5dGWzwm3kdpVLu3kvntIP0=;
        b=rlxbkaP1Wl7rYu+3fpq3MZ3hjbVG0xPUmIsIO8RW+q/oMG/5EQ8eBFfncb0mi/A4Ry
         4McWZeBdk3fNNoofCSGuK0dzOgkpDhWi0VZIk0+cfvxJV3xCbZW0f5K4tOEb9Zpbxw2v
         Hw0x529Og8zwJj/56AckwzGb5iiQ3Tqg0V4my3Vqdy7iYIQfwldzFSu1Az35kyUG9kqe
         9uzc+cosmsbgLatj3gWNIRSUiGlGYW2GYYWwbGBFAWhfJBhC796Y3gDOJWruLugvN48x
         QaHLsuKOdo2KHgraAF7WXTcU9NW4+Ld51psphTzOYQNl35veOfXxzjE35SaUc5JvhbfY
         YCCw==
X-Forwarded-Encrypted: i=1; AL+hErGWgENA+11L/lOG1LYfodbVgCh7UCdQg8ozQVSboVgXs07+t8kAgnb7kzxhY1hM+a9BtDtN6Do8UreA@vger.kernel.org
X-Gm-Message-State: AB4q+uGvYBywgoKCtyUEPhFykeNvBSlUQTeApXV3fdsDs7gb+QrBkh2Y
	Y6B1ZM6p1CTFhirGqtptrIHB29aZhbTcKThJou77M0AdJCIQ3TQAiX7Sv4RXxuSCxJwpAftgQN0
	ty/CjfaNT
X-Gm-Gg: AZFdTZdkb4E9fL1AkOet0MxyOMV1FfFJkPBlgXxh2TACEYuHEG8V8DZrYTL0pe2Ss/p
	thvYeZePsCb7lhYrdfJtJ7U5tOepWXfy7lj5lFtbA7Cu26L/THCzzLLKlXFltsDJ9Slijo9zgDl
	TFdslToBCD/GBp9JdpC8FCmEe/vCaqOgikjSsKVqrCZbe5cgKhBjdo234AYaE7b/AR4WyoLUsuR
	7exl7Lr4Uo902nNZskbc8C6WPKR1tJNdkj8mGiNo7+bv6Pj9JsSrBgeYsn2GGtLMbBX53ZUJ1lt
	SRoxvZVSr1flinyw5krnlJPbP7i23WLmjztJUD1BOz+RaEtLa93qd3j9fZ2QfvF17YSKnZMefTY
	4DLqAWE3ai93cCWtB8WvWACYdo1bBRQmpjGgqhCG24vvX5fZgs+ParH0qeS/h39tj/DFovNnQtx
	3CGFL+7SGdMn5B9WsH116RmzbFQl0NvzNC2B4jkxbsh3MDC5xHFooYhWvIpqpq4/Q7kly6DxBVx
	f/PsELbTksdsFUSeU30wyuxyFwlrpVOpekotP+BsSFDFzbmXA2sm9CeVVa1EAcsgWRt61btlN6b
	i7YQ2gkHmfw1CHnNo403+gwa19BS1Pp1N4QHRwJjligUyB3H9IyZelzKuXK9VRQNr6VWNI0Qy4x
	mxw7qTazsLNCYkpaEfUsVGpcq/RA/fRBOKfbc3Kl/Tz8XwMDm1OFwag9WGAvywFHuyTnlIFsv3G
	23q81cVt4mKX3yBdOW+6zeqjizbImqwYDxvNSe8vZTiEbee3AYMoWiUiZNb0zJRo71GlcSjceOn
	vtbJnUFSIfOr4JlE1fhMBaQGpaJxj9aAjsp3VJVYOeWcpN7AqhatzJP7pgqr8qYJZv0iZOTMbhc
	er3las0BkXOmwUTxVuZGGsLL3lN6tT0L54UAY96J+me1ggFPIl0Bd/5Z5vZP9Da5x9YsZMy7ZqF
	h1AC/29aS
X-Received: by 2002:a05:6402:c703:b0:6d6:b1e2:4b36 with SMTP id 4fb4d7f45d1cf-6d6b1e25c20mr5056853a12.32.1798550382398;
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d4981dd0e5sm5607867a12.26.2026.12.29.05.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linusw@kernel.org,
	luizluca@gmail.com,
	alvin.sipraga@analog.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio node on MDIO switches
Date: Tue, 29 Dec 2026 14:19:39 +0100
Message-ID: <20261229131939.6748-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
References: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de> <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:53:33 +0100, Krzysztof Kozlowski wrote:
> > I found this with dtbs_check on OpenWrt's boards with such a switch. With
> > the change dtbs_check of the E54C is clean and dt_binding_check passes.
>
> No, stop using downstream arguments for upstream changes.

I will drop that sentence in v2. The user is in mainline: the dtbs_check
error in the commit message is from
arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dts.

Julius
