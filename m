Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079767;
	b=WYuULWAQGTB1fUmyAb7Yzwvk7WrUI8J6Hibs3Oc/Y0Ky5purD3yFhXO/ccJepqrWn68J
	 6ByDyV+yHPXHRRT6jCg5oay9GkY8sRHOV3peLqDGftwLnUWmTUAcRakUa5Koa5kITr7hJ
	 kINmj/M7e71DOxE8tFc+aAiM7RX6kZRJ1vj/+2g8rYB9abT0PtDHetla/YI7D8LLik4Lz
	 Xj+ZXXteviDc/1myNLAWHpyIKcVlMvZGzhvwW6BTPUSmcwFb2o+oFfC8bjxMcM4UNzUAk
	 gTAmpgSd5T4A409IcaKdplr0rvYaxAlzeaeVAS+Gm2hHQnX1vfKN0EsUVYlulHkvd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
	b=ldVnW12MLv0DMUW6l19Fl4oDkX4f6T9AjnTfcDi3jZsEETgJwXFPeaUPinon7WKMgb3k
	 XgUpmLYx6supg7KdNwLcmPK3X9XcV212UVs76xl0YswZ/tWC+lvNKGdDeXhdtCSI/Ie0R
	 o6GVt9iup+nhCAxu6aIzLbiGCAgbTNpj5yAp5dgOnmSzaCYva/Usr4Oyz6uUJ88yNpzeB
	 X8q4jy7xkAelViCx7Rx7YHbgz//GIhrDn/Nw9fd+Df2RWZ88WVymwB+ICPyMfponmJcU0
	 314bhYSuohc0jftCoptT+QZU4tMurhDTFfSxpkgipZwAG11+avSQuG+u7HexLHDHM3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmg+Zdgq;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DA3606A329
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DA3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmg+Zdgq
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5336a723adso230128666b.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079766; x=1797684566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
        b=Kmg+ZdgqNl9x7z1XJlvB+1Up0W6wElscc5e3Umrbf+04CGYhVyg8vPFIJk7EUJ1wR+
         7K5t6Rag7YFoWct9NmAWTH/FMibWQztZXl7dILgCbsTtbKmAJrDZ7Jf6nUwuuu1H+Hop
         6HxY0HrkNtwVxgfTSqB0ay0JhYPo0p3RncWDlnF7jE8vdYoTDYKAt/38rNGOt+U/KHj+
         DI59LXU67+Yy7h94VsFCrmuvrKli5ffgWgrB53ARon8gxlbs38/vDYLQ/wsoRQATViq0
         Qq3sZVgEJsiP3pXtKGd56ZLaB7YuMAH5SKuoBJGwfI5qnDFajZZgN1eh2Ol5Ot9gswt3
         BFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079766; x=1797684566;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
        b=o0y/iXgNRYBzq78LlOnnuIVYxyN1zGYI4qjBna/fd0DbUXN02+ATS+tV68BQTIfEDh
         AVVVCvn12LKHqy8csZ4N9+joCqfOcvPU/GGBjAvKLGNbn7YJYAjXTopLZI+hLTYg+APB
         y0/9X26P1inlXIuK55ooUVhSFdCEVfOsWnSCy7KukLtsdzptCx95TCmXo14sehxcPO/n
         R8g7ymfBfXnW7n2bGyvGbHDsOtI7cvQXx9ok2ifWGG+eDOXv6nDHtgCCHkCHBxyz5+mj
         5ADhX1F+/KoUpL82i6F1iWgbDuPGfFmX3I41qWWWJorZkI38kHNd8NvNwVVqkWF8iMV5
         ADiQ==
X-Forwarded-Encrypted: i=1; AL+hErFyGH2pKGrwTr4m2lMXuhtu3lpWGq3Srdjv6EcBcEB0UJ/vqNYeitrRXnj8dg0m7ET/kgjcsznLPRjf@vger.kernel.org
X-Gm-Message-State: APuU4Z93T8aVTSSSLL4rVkVJzRt/spbRBvzPlxnhuAjfyPVpePk5ZCMz
	0056xdaoLELIyPXG3r5UpgjpGqkkz1Rkb9iV+iY+9DZDTIU3EwW12/Os
X-Gm-Gg: AZFdTZcqLqLc91xuIzZhqi3IZ3+ArLPd9tDqFYrIxJX90y2BWL8XnI3omlf/+NZ/Yoa
	EZjKT5z6IKtEavc6zxoXlhvCAbVr5rgDxH44Ycr9qvbtmv6nI2jJeBGo7b+xEMKg+2WhYalHrmU
	JITnm1ck8+AoPSuUruOhV8Zr4m39e5nDcTpob+9Y3Ov4HjkdU10CGO4S1s6b9BBTYx96AP8je84
	X7W5cHGLeCc5DPoha2sbbnb6gMTIrJEjYq8qHwdjtL/QPAX+ZZKrG1EvmfPJBlfbecZM+WZqsyg
	mhyHAgOwbBdz1Co0hfOiFAx52Z3fqLuqYtucFYf6sW9aycqWIX6x9zH2V2FnspveurcerKG6TpT
	rAZW7yhEfhOk7/ALrvlhBfMBggEbMFoQmf6xUUyRJVNWPwdgsyATpKAcHho67VgER4YrRKEeauG
	r7OPUluBNGwL/nIwLZJo3q19BWzXEgwr0bbx7r8TFXxbED84N+OrpNFNiPl/55UFwVz4PMKgeoi
	7AsFv/ZULTGViFUgY8G9NmG5mikdzTL39RxbV4wq0pg0BK8eCadXgAZwAnKpFhRUR2gzrTvrPq7
	MRjhMirK9wH4MD5Ld0BptAw8kA==
X-Received: by 2002:a17:907:3f0e:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c55ede209d3mr106438066b.48.1797079765510;
        Sat, 12 Dec 2026 04:49:25 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf0423sm189278466b.85.2026.12.12.04.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Sat, 12 Dec 2026 13:49:21 +0100
Message-ID: <20261212124923.1492638-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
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

Hi Florian,

On Wed, Dec 09, 2026 at 03:21:35PM -0800, Florian Fainelli wrote:
> Not a huge fan of running the detection twice, once here, and once again
> in b53_switch_register(), maybe it would be acceptable to move
> b53_serdes_init() to b53_switch_register()?

The detection runs only once. b53_switch_register() does

	if (!dev->chip_id && b53_switch_detect(dev))
		return -EINVAL;

so it skips it when chip_id is already set, like for pdata users.

I did not move b53_serdes_init() into b53_common, because B53_SERDES can
be a module while B53 is built-in, then b53_common cannot call it. This
is also why srab calls it from its own probe. And the lane map (53134
IMP port only) is in the MDIO driver.

If you still prefer it in b53_switch_register(), I could add an
optional callback in b53_io_ops for it. What do you think?

Thanks,
Wadim
