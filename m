Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667414;
	b=ED9JLpv3DvWSnAKMUCO/nlWoMRhdwJiRu1HV4n4aa7rgvz9CZL4Mr0ZJAddyUKehLUy6
	 kd6QwVmvI7wxWYeBNDwGf9B2Y30Y9SJs/QyLUaSLaSNlYH/+tFZ0621u2EOpZNRuduIGP
	 n2bxjWmoM8C9oFU15bAAlGFI71oyRsPgLu6Mg/tSjec0rFhQz/lM7Ee27KD7BsUQNjTbr
	 GQ1W/Gb9YYivcGr/kaydL84ZuJTROur3MCpm0uDSDo0W3wNQaU+Kyv25Rob5RRyj4xieG
	 jAJoPD8yw8vIR1ZonwhR0IxCg4zAQqOj5dxq/EsBf0lQCaGRqDLYBAGzw/XzIw1i3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667414;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
	b=qPh3hVJWHPRKeJpZuntg0GJGmKdXU8GhEPepK0GrECZSTayJzXG70bBSStnQrZaxyXzg
	 ONskNz6VDpYPxNxhDO0PqLW+aGRi1/EHH+OWhNT2u1SVEGX0D9DNQCCqncU8KVcPeIdJ6
	 CwdoS1uYRisZtjH7Gk0pfGTAOxW7CEL0nhe+X/REUXkNrIT4MCL0OQZexLUvJMAhfZJhT
	 BIOjr1gxBaCmHQBDyYlLh2WFb/gXkHx/ep4FCbf3g+QVpu/s4QqFj5cRpZo6drooQXbho
	 r3vQ/YXgp1B3vbJKpmmxgCfmmt87iZBDHR8Ha1E27wmxdqLjolba1bhZNbbVCQwWG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TSrsvC8B;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C68606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C68606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TSrsvC8B
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso2257436a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:16:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667413; x=1797272213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
        b=Pad+4cYjtSJnDmUJ7eZQGbrFYp0gz7RCJxzDtWn/hHLS9LigBKas9q2Eg8ZOIM/6QS
         BGSScJHK1r2DgHNEYdNwZJ0ewQ9uFVtJAmcZulLIsyWsXLy6pSB8ZPq8mVwGKV8EAMRJ
         PPZE2Mp7gcsCaJuPT+bfz8DRJNOy6hDuY3T/Ur0XWeJL36qGOD2KS4sR4eSkTw73ZMl5
         4VBbep6b5EbzQ9bKNJE24yrwfboGT/TMQZ6tKlO8/k61iWOdkf2VbNBhogC1S3o5Y73g
         hymEBQE3KwPGUh7ERWJS6e9u29/2diVHCIXQiRPc8yw1uCsuyliavxMOvMyo7Mgxwbfp
         u7Lg==
X-Forwarded-Encrypted: i=1; AL+hErFkT2rPFG24ppAxJtNl+ZllLwkkwVJOBzpVo2eUoCP6p0lLkOVXrssIZx+zVQ245Za8UAMslJzW6YPB@vger.kernel.org
X-Gm-Message-State: AB4q+uGg1QoPfE3NIgcXEndnfmaVXFuQ2IpnDJnH5IPXofM+wkSVI89R
	JQ31yDJk2wW7XGFzOi1/WrUX4sFRhDangxpec2dsXpVe1JkzFNYD4lA8/46+gDZiPG9d6GCkHmB
	oN7gDPoVnpcNOrsW/VAxxDBU40pnigedffRoH5WT60nuLTg1vG+58QSKsN661IyWO8c3uonBhIF
	R4T4PcA5cpCXlf8Vm+wtDzpJcbw1Go5oT6mzvpwhxbQvzLCRmp6ISXHTlRfwTxPu7ExxYAtODjs
	9mr1mA+rX5rUbJ3DqAUtA==
X-Gm-Gg: AZFdTZfEPgXNriG6AbWeU/arrnYPogxtaJOSdcNcKHWV9bScVqZHDkWEs9TTC6eYnZn
	X5EvpRfh4sXd3hth1SFveCSbnC1Yl09mYZOzQRIJyD5jHPXdJwrA9r/Z6kak+PRBWJY5F7hNYSQ
	xM6xyuBK23/jNVbFeG0GAhbv5tXWdJhujV3f8ogtigm1E0vDL90unfQqkyHUk92zkK2ZNxABUB+
	BYyLg889EbazSqQFHnIycV1ZbiLPQVGRzmpMYbShVxrQ+bPsKOzNdT/ClaBxgnlB7yy+5IdyJ6x
	Jkrd04unYfj0d1qFcQL+iRhhGqS7a6GwhPxXQBdI4aN9xveo2nz8sXWhON1gdn9UeLgqFZun+cS
	sx078mc/Mo4Y6HOS1m319/Mqv9SSJ96SeyXoZ9/KCxQIdH81neA8TlOcC8XzxNDhd55vOgNSaMW
	JUs0pTBxxLP9dHYZ4/ehAM41aHwP2zjF1lRdHgpRw1SV8=
X-Received: by 2002:a17:90b:2d4c:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b5e06c1dc6mr10752783a91.66.1796667413128;
        Mon, 07 Dec 2026 10:16:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd56ca9sm158261a91.6.2026.12.07.10.16.52
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:16:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5417771a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667411; x=1797272211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
        b=TSrsvC8BT84sNmWn6myOjeXc0UvTIvvmZiZbuegPHWWAd0Xi+S5QdQeQQr143LWes5
         rx5qTXKCY3aaSQoWl+DiFKmZPt4c7GQfxEhqcJOwunUjDKMZSBzENoMk9I7KwD5DbcxM
         bv8jQ21tcddOjdRscyijegNLP5FGYKJVNeaEc=
X-Forwarded-Encrypted: i=1; AL+hErHFTcqt8XM9iwetc73mPRXZP0ti8afXOwCfUCsCYP7YNfa1UoK3sPtBdFyW3vJ+6Zy9XGPcMYJwBZaI@vger.kernel.org
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11227351a91.25.1796667411225;
        Mon, 07 Dec 2026 10:16:51 -0800 (PST)
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11227321a91.25.1796667410754;
        Mon, 07 Dec 2026 10:16:50 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm372988a91.3.2026.12.07.10.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:50 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?iso-8859-2?b?TWF0b3W5IEj9Ymw=?= <hyblmatous@gmail.com>,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= <cleverline1mc@gmail.com>
Subject: Re: [PATCH 1/4] spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names
Date: Mon,  7 Dec 2026 10:16:48 -0800
Message-ID: <20261207181648.768692-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 27 Nov 2026 16:21:06 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> The driver requests optional "tx" and "rx" DMA channels, and
> bcm2835-common.dtsi has set them on the SPI node since commit
> cbbe88333062 ("ARM: bcm283x: Enable DMA support for SPI controller"),
> but the schema from the conversion to dtschema does not allow them.
> dtbs_check is silent only because no in-tree board enables the node;
> with spi0 enabled on a BCM2837 board it reports:
> 
>   spi@7e204000 (brcm,bcm2835-spi): Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)
> 
> Document both properties.
> 
> Fixes: 85ce0dc28ffd ("spi: dt-bindings: brcm,bcm2835-spi: convert to dtschema")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian
