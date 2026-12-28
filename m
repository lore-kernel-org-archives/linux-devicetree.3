Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479028;
	b=tUIG80ykJ0089kJvFr8LV//MrwHb4Z2gphaFLBD1XJBtVAmiovQyMxCHP+dakL3kOh7g
	 x/TntSpX10gJ6jLYMLFZ5nq4HRdY8jhOHPZb3aaUlALTVg1R9hrr245dHeSKWTrbBNFtA
	 DB43LE6VhkZofWOw0ZFCWrTn0bji06Vz3/HVOZpbvS9W4NQ0ofQHmQ21vyBoKuMrqhPga
	 tCLKMHnhtaabmI5chF2PCwxIO9q89V8je6Xkas//3CtH5rT/UkJ0Qr32SNgXQgwUo6NSx
	 jQxSUeamZxucwzXuINiyHW3npz0LneXSoqnqloBb3L+ie6RTXuPw71jFO14C+Rn7Icw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
	b=J/+oFrQXK9zY0X1/Opm84VoJjt86xu07z0zLnTFnyhu6Mz+G3BcZOWCJJLxVTOH6c0zA
	 hvd3Rs1UkHmULRcDIEghMShOH6odZz7yoAtxMmgqOuGbW3OLhLYLmFL4PPsjpwPgWyKHe
	 PK1+4mx0qbP6C29h97D5NcIkFtEJvAWg2PlKwiHcX0mthrW8yDl2X7ckNsPRtr+wSvFAl
	 fTRGA+xqizgQcDMD6t2y0Nd+zpJWBXxi4MikKIg/hR73ggpMZ01VlTIgG87B+8YiYgEbI
	 7k6j0QlLdieH2iRQ4QsHEc1wok26TIkqcqa3Pk4Z46dDr1EM6jVO0bC4Ze99JjPANBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2C3606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2C3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so744006f8f.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479027; x=1799083827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=n0r3AQIRosPQLjolq8FXa7qcFBwQ0AQS9eSr+1dPIZ5baPWTNTscRcFnvv1WMtHK1Y
         F/bonnaT9ftU6ZSOC1zt0fs9+eFlXL+hsvdZsXI5fuI3F4d+T75IvI6ljiu4wMLsr0ne
         ugs51U2KmKNzkCsk9lIl/p6ld1/XDTD6rHtJ1oBCXxceCf5dU23UeCtWirRT7H9oKq8l
         t2AjAcu8JuPAY1K62P6MDvC7H/ewhb+9frywOWargapjVKL572mUKI+huSKuW0XhPiAv
         Lm1AErcogV0FhxkYKG72ICZ64AUTqvAEQztvzpZelD90OOibF9gbhiJQGnvnMsaVHfAK
         X+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479027; x=1799083827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=qtOMkRiNYE05TXla/zUAZUprt/+PlAb2MNZi6LgxGalp/0hAtO63cLP0NscBTU2jSf
         ryaOqlaGiJWOwNzaxO+ixS2JDNSULnwegRH6X8oXB8vA2wS1tlnXtvLBx8k4M4chQrcZ
         tfAuBzztXh8ZSzUxrhZzXTZMLBpRAp/5tz86S7gE0+fshsOh3XXKwHuGX2CmnfFTrUSw
         Z3A5Fzn9o7zekI1YUrRELsvu1nm/879pGFVXw4cHCiH/9G10Cjedcs058QE4WHv7ixhp
         WOugKqUxv97HSYrw0XjhmDdM9hrsr1kJx+9h42LGST+Xthw3KG/V+11ZaZTCYJGB9MC2
         fccQ==
X-Forwarded-Encrypted: i=1; AL+hErGYEzK1IqsuBYcyHyxeZdbeNNwo9M3sRdr2S9ZrpWpnbJePyxgdqLTQWAcM5zhPQSSRfTx5EMQXhqCn@vger.kernel.org
X-Gm-Message-State: AB4q+uHiMTVgoR5MB8xb8liqCp2PY0YQplWmPEtiar/rRKEQGbbyXxCp
	JbIzeqVMqe5gXXxVtxFadJEUJY/s4pdiaQulSlqSqDlmLih7NmrIUSbr
X-Gm-Gg: AZFdTZcb62YOtHKhFpi0qai+nIuvWfckao8Xvkm1M1XA2VYFvcsSALIJjq3ESzjb8Ms
	gwcDq1O1SH4r15kkx4tAhY6T58ZQAVx3RAI6kAMyzfPJ6wP2z4pGJI3JyZmIW6EDIYfDu47bBbO
	tB6/wHH/5xxMw6J4RiK2Tb7FwueElxuPQYf9vEnntnbtB7Iyh4zpz7ExtXnVvtUJQK4VsDPg8b8
	NZND2s24pwMDt2PS+RrZV6ASjUlpCySINhX4DfA9Z4YoseG8Qmkm+EJ30BxbLQ+3AM+vykBqIzo
	xAeBrBy44wpvQxyRgm7X77A1pjVSVg6uO9x46rQXfRN8sth2JxxcEZepvZr2fWz2kvvapdHa73n
	YLptiC8pyXh44tLCIq0eaGsVovrFAvJCyz4W53FOSLj9pUb7eV/vgjoyhYKYADj1/FbAvlPZb27
	naBjLFgKjb4bOp8HwlQos9h6/RqjA0STKRoYCnBx5s+1k6AQMMh+JvyrEl0lh6SrjLHcNw007fM
	ihPaW4JMZGE4DSk+WqwsynqQYPUyezUsLhTaPZvs5ur0qJNJAdSNJQWhtyWeMfjI/TicTy64Vs4
	OlATp/rgdpSzhO3FvFHacQNQ4QOAWS00M8rtnGRQf/3iJ9ElL7lrkXVVDl5LNpQ6W71kheoDdD2
	DjggxNZuZRSV/82ocOsA1EfL5fB9CmQFOrIVRTjmYjEBcckYsXpQ3remlaIAvJ/hlQoF9RBuGxz
	YBaOBX0reHE/q1mCuqLayCyWnY
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr31445787f8f.28.1798479026299;
        Mon, 28 Dec 2026 09:30:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm45977857f8f.47.2026.12.28.09.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:30:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703 backlight
Date: Mon, 28 Dec 2026 18:30:21 +0100
Message-ID: <20261228173021.55758-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205105528.33771db4@kemnade.info>
References: <20261205105528.33771db4@kemnade.info>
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

On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
>> +  awinic,pwm-input:
>> +    description:
>> +      The PWM input pin is connected and its duty cycle is combined with the
>> +      brightness set over I2C.
>> +    type: boolean
>> +
> Hmm, shouln't this be a type object and a phandle for a pwm intput.
> But no idea what is a sane way to translate brightness input into pwm
> duty cycle and brightness register setting.
> The driver can just ignore that for now.

Neither the Nexphone nor the Kobo uses the PWM input, so
for v3 I can drop the property and the driver will keep the PWM input
disabled, if you prefer that? If a board needs it later, it can be added as a proper
"pwms" phandle together with a way to split the brightness between the
two.

Thanks,
Luka
