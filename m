Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585531;
	b=uGA2j1Cjceh8GGyPTM6Q+H4ixF43pvUbfND8XulTdG2WZBEMig7b+stfyII0PP8KAmLo
	 U/X3Zc6mnErbStDPkpNzLyvzcoH26wnPKz55aUJqNY4/16gdLJ/aYtjIwlvIgOpOvdmbQ
	 GFslY7h8w+euRwlaO74HHDk0FRgdbuzThEf64/MM6b0kiOl9WIcjMueqzraRXO8HHkKok
	 xmcWMW7gor2EcZPiVW5djHV/vkxoy1uXdqGw6AS7jowjekFXzjmiBVbDXfimF0zuXHwyB
	 y7Wg/mEXkrP9MlAdaixiLnWjACIU2aFMq0MAnlzBL6270CJm3jhjzpO5d4flCXdlAFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4r8oTiczfqsD3Uzt41ekGODWsmKEdQpvexvBm1S0Z8Q=;
	b=Y8U7n08CxEWKgx6YWKcsF5SWRBlZWrz9MRE7M4LZQsR84j2f40ua+a+3lxzvVZ2gEzJi
	 fHSQGGzkjuGCqwZiAfD35bA1vDBcK9OPgbWNkwKvsyHEJd8su4lhsarTzP18d5IuozLTg
	 yzY38wESYxY5ex2PfvKS7DU+pvOzyXUfon0b5hKobK3rd0IE0orDTGrA6oqDYn4wGAI1S
	 a1SNwf6KbccMqBw30nw6RbyJgLYBCo6VCfk6TRWS0mC5YPo3zdgfpFK5bk3uj4B4uJbSu
	 rlJ4RFnFu5d8HoUNAKLBdYv9KgrcbalGnU8m6mfkZhAW5LMwcn9idlGEW164emqI6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUF6kS45;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A69606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUF6kS45
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1665990f8f.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585530; x=1797190330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4r8oTiczfqsD3Uzt41ekGODWsmKEdQpvexvBm1S0Z8Q=;
        b=ZUF6kS45X2uaRijoRXwvApvDfWQC5190ATp8Lhwdz+1uwH9kx62QwZIMoU/II7saAk
         HvwN+Ktz8WVQhde7Wdr+QnaXdImeLr6f1Io4IE5+ymXN48EVWo5MLt5cE+37EvjolpCi
         5gZvj1o0XibmsCt6HdhsG6fDK3ji8xJoZutNC9ZQssrJK003cCtowyWIRr1E7SNCbMTi
         gmUtl1UokLHpAqQU5NdY4FjZViFzEXNy/f3rLZLKnwXiA4Y9kcvUv0Bmt75de4TSZPE/
         bLm9dt8jmRSQcK5o42lNPlMz2LGUVb6qvJq1K+Xz4SWZfrFECgpBCs4qerwWReLSLxcy
         WQ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585530; x=1797190330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4r8oTiczfqsD3Uzt41ekGODWsmKEdQpvexvBm1S0Z8Q=;
        b=reQ2Y5quZLnmwTiiYBAo/wMFlyrxCwkPnMhoTOa6RWy7TyYssghoy1TEPQjyo8vZYN
         rjlJcjCJ0/Tw4/hJhbU4jWRparq67hRa8ThlJEQviYPd3xoIGB/UmOSKIEcRgfaoFfwg
         nvWEeuE6LKqvjAkXrmhcYEqCaIj5KwIKoxi4+r8asBJ/5UEJe8l84auD8Qfrc8rlgVJ+
         VrMaTlnUixHx0jEizs2TG5jT7pEUtgsKLZZJaViVlZ0MhQUEzCuk0bszVZyLQMOcT7U1
         7Ru1YA2Em5FXM6S022XYT113SjEPPjaSTtEw2BXF6Cl4o7W7fOsS2s9IDoxTDLV8iGHZ
         CLhA==
X-Forwarded-Encrypted: i=1; AL+hErG/lpa0NLMie8HZeZBnAwOqdHwFy4iM74ehWDzI3M88BBBqffVI2VRY7/dTpciM9iNqdnt2BuGAxGu2@vger.kernel.org
X-Gm-Message-State: APuU4Z+rG9wWhqug67BRbp894mjqshc+D4olVIo7dc22QkXJkR1W3ir4
	apODXUv6WoVuLHWmma/j1Uxg6IQ+8HwHmdym8ihk2h8Ki6epaytpJr+U
X-Gm-Gg: AZFdTZeDGC9FVmy0hFe6Ah29E81VvAhACW4GEI2bewbqCDrHBExHOuFy/nn4SS3eoMW
	CU0JfPhw/F3IEMV4L0/AZkUX+jtwTzG+v5L01xsJw1dq749B+vTtk97hRM4Sx/atRuv9IrjnKMf
	TmVg/QfKJ1+jMi5iR7kKeDA60ZL+4vTRVBTHlfbLGEupy+EUkzEnCrbH12IzRsnkQhWdN1V1yoq
	4Uxc8KSHEQVKg9PX5ukuxWMn+Lq/H8RYqFdUaSBsMO4+PKpt8pa2IEWmcsOct6DztORFCuNRexV
	KXrR1ExC7yaCrcYPPFDSHN0T7cZmeGJctKi+UVuR1O4SG3tE+1DmVbnd+vSUA0GYEydz21cCdWC
	byDGHYbq/JOHby0GTaMfxThoQKiOljCrxo6u/EHwbCombOr6G6+r9XfdrpxklkL2u+xlG5cKWJf
	tn6tZ4qQuTsMUxK5e+yx5XQamlhLeYaPvaLYlqfARj9pZgotcXvMRc3vH0K/VKWZcNuNL6z22PZ
	lRk7A28zRyC0Q/FpVPJUWu32m1ufoDpGm7PqwcB0lhEX0VPwe0osPhAkJlrejsbXx12lo6DdJh8
	K8d+nS4O2aOttzfRcO5jln7YxFoltJGqBlSav5rsNYleank=
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bbfb24c6dcmr30202955e9.11.1796585529603;
        Sun, 06 Dec 2026 11:32:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18961906f8f.22.2026.12.06.11.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:32:09 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp secondaries
Date: Sun,  6 Dec 2026 20:31:56 +0100
Message-ID: <20261206193203.136205-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205080738.1477219-1-hjf3108@gmail.com>
References: <20261205080738.1477219-1-hjf3108@gmail.com>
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

On Sat, 5 Dec 2026 at 16:07, Ho Jie Feng <hjf3108@gmail.com> wrote:
> On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
> on the same mailbox. Extend the brcm,bca-smp schema requirement so
> cpu-release-addr is required on all secondary CPUs, not just CPU1.

dtbs_check is clean for ASUS RT-AX56U (BCM6755) with cpu-release-addr
on all three secondary CPUs.

Tested-by: Wadim Mueller <wafgo01@gmail.com>
