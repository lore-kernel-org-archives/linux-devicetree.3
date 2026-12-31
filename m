Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728134;
	b=roLCDDEiEtIQq0iqRNiFYiDMSfu8EMiaSl89MkwSqHOmXWelCqKJGbmRwGTNFLM7Voq0
	 WLLRgriZ+pDEaiZXjOfC1w5/+yUjygclptOZ/mBxrSoxfd02jhAJpx4eNowXrweoRFATa
	 baKJspWDh7PLWFRWFlrkHnRtQKSIFQIFMYx5PCGPIHqUWQL8M1usyQ84Cq1ChWXEpoE9x
	 8iTa+RF99/23pemGpcd4OaIcVePU0aCDXSmMdw89b0qelaZqwQ4+bcFH1KHbIjUzS49rj
	 Yu3x+iGiE68Mr7tAFc+lVYoLydxbRUYlq3OElGm+6FVq0JLzEgFSmTsnjbVdBt45juA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
	b=YrKfM43VVXQ+pJOBb0lBzWXCAEVSoSsvPy6DEtsfQRKGVz/zIVrB9fw0QNmcGj12MUYN
	 TsKC5U+bD6lVJsU6CiQPZxUmtJfCp3IhBASnL8S4HgXkwBfxEZlLaU9+R8zNoY7FWPjfB
	 K7niLqPfefspF7/mam1Oy3JgJJYD23EcfpVCwkNbCFNjyxkyT2A+CBvkwC0p/kba2cbAn
	 t9GnOc4OibvSuh1O8F7uZ7m16YQloRzB1QVyItzNYS49OgWOIFKzCz9eC2dUdvb6ab361
	 nVZueEEDLS9Aa3qEA5+S4TRBpZ2GX8eVeuRZ5Q19BbX5bJOdmhkMw8o/fyWlPk9hE+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Voq4SLzW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF085606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF085606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Voq4SLzW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so57629505e9.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728132; x=1799332932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=Voq4SLzWw4u6N/jAhIGArotFB7ptPcePrLcd/mjULTPOiwMUBkVNGzfMHjLApBw2iC
         Z+dHeMEyNeq3PR8LghzlWRaeL3sIyxR9f/gBtgT65QmJWpqCK3gEnFXrnZuTJLR4iBox
         uoaH/iqWesWXIWmUWsC26JTpfyk9xtP46tcX21obKArub5UGra2CSUJwJ+m3FVGD/91I
         17+soqm32eJJP8q8stpqjHVIvMwViKCkStrryMORQIb8mSV8+QDlwIvYdJdwO9HYTaWJ
         zTNNN6InHgvR1NVDNMPgsXPwWj+xea5pMPHac9Q481w2EqA4L9ZTIJIleQPixowCTVFA
         X+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728132; x=1799332932;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=ERCP6Zc8dwxT7Cp3v4zpmGZZK0E8X9inyeB7qPI7T+TgYjeJTATg0ODceetm84dcqa
         KexVLYI6cPc8uajyps9LjaDJVVJrwfioiqWxakTUMm/dEyowhyIYmnpibMS79gL4LmGI
         22qCu6kEGOOdxO2wCuCGmT2eEeKypOKwN7QianJPpps60SaerBTLLo3QwnUKyLHHj0U0
         OS5s3BclssgrRbguitcNPxRC8lB07jeSoHNV2jugMmWeuOUNEtYGOJOvhc8/eB6OlAj9
         feMe/nQ6mmX7qfnGXy9XGp9PjjB1Qi5dqrFyIDOTOfWgybfvbck08zNWOemUO1w4/E4F
         bnvA==
X-Forwarded-Encrypted: i=1; AL+hErHrt0wjtl1xp9Zwjf3HCV8OXEiGCCxXipvq3FvwnnbP1ZkRNJ41380h2KRZ2LWEFM/qiWr/ZwkuM1DW@vger.kernel.org
X-Gm-Message-State: AB4q+uEwwufCbfW9jEr28K+60dEZO/LTFNb58hXN7VmnLyHFtTkGn7x/
	NRtNqrT6q7/TBYuVzm4gix/K0fwrXIzbvrL5SIV77A5w6aeGePA2zaay
X-Gm-Gg: AZFdTZe8IT21uB5teaJO2hgl5GIqXhreJjWyHEZnbp4IxpdGy+f2ebpkmI+faJsUcpI
	Bf36o7PheH8xsGqCv0kXOEapohwfVoMTYul4OGWIP/OLc8ePmCygTcYTpQ2EIJmKQ+u7+mk1Hl4
	6tITSMbgTH2U5ASosDYct0tiu7XfNuLfLj2kaoeofndyiYSw0j6R0B36mXRfHhNQtcKYLaVCM6C
	C7n8sJv6WPP7C9urWRwjUTGEkErf103k2dKd6v4v5sSRBBQ661uVhdkvzirBdKvU9BNrQS3pBzz
	abrUQ3EJl7a4JJ4zW+u92BXb5qYcHvlA8F3ZuU2ZwgB4NalYoCoaCnyOBD9HcAyWoXikql1owp1
	jnupRxGrfRaMY1/XyWzA2SgaFPiluHk+XUxGG+GfgsSMYDyBQmi9Lo7wLPJG1ocBWERBBwQSFEa
	qG7vy06HP+Ubv575ePn2gj1/4dzHwuLhRrVVCVNTsmBrwaCitRZeDqLEuUud02sLvUngr1gE8Kr
	+Dj5RYieBzdPhtwf9agtd5hjJJr45bd4yUCBhrnT4IN24tS/XgS3sbScD95VDZNIrKAmoGnhjTE
	J5wrFEY9PIJFknSGAaCocaWYqA3ghzVNO4Xd8d08puOw6ooRo9gAUPj2yb2TpE1nr/q/Z1p8BF2
	phl2Mzb+Jy5A55P8VSFC0fVb3D5HfbZqltpnXHaGfpn3vRJ2M0DXzdg==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr468289495e9.7.1798728132168;
        Thu, 31 Dec 2026 06:42:12 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm606882935e9.2.2026.12.31.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:42:11 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 7/9] tee: optee: execute yielding RPMI calls
Date: Thu, 31 Dec 2026 14:42:02 +0000
Message-ID: <T8-RPMI-review-p7-b778e68696d3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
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

Hi Amirreza,

> +		if (rc)
> +			goto done;

rpmi_tee_op_call() in transport v2 allocates its buffers for every
exchange, resumes too. If that fails on a resume, the loop ends here and
the token is lost. What should happen to the suspended call then?

I only read the code, I haven't built or run anything.

Thanks,
João
