Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231692;
	b=Ex6eljxVNmkFvvSAzO56bvzeMYPrf0NATzDPCUsltKwKOOQQBcp6N27m5re6tjmnd5hK
	 Y8+1+7WnYbYN7aswITL8a3hwrZ7hUzqVSFhU/yfIMQHxI3Uzgu3f9JcqWn57cwPM3xbeb
	 OplARrZyCLhZLELwEek1EDBM+HozRKjqtIMi2J5SGRIBfsR6ZDheE/Ugz8JeQAbiWIRzS
	 fWmXcLR31iB0Pt+3gpUhN6NFkrNmZ7oVJaugHFNbj8ZMy6PLtqp7hWS8sZtCD6jtB5d7N
	 xynMf6k+/gmiNlQxEf93HxPvFrSYk8Xa7egVg292ifza2wEdnRnGsYdhTuUPgxxm1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
	b=CvMCu4v5LbOJ7CKeh4I6YmtD1eqgvbMYEW5kcZU4ZmokXDFUDSKKtERn4tskQcVO0Mc2
	 8yvkflI8wfhjuUMqGgK5XOCSeYZS9m8EkcX6iU2KCjKWizg9oe5obRUBch9gEFZvrtoLA
	 XeKqMlJ9DbtKvsrU8cD5wUa46gxSTaRgCYI/6wFuPN6t1/W34LUcWkMQUtQmR+Ax3ngD+
	 jsz/0h61hGtN14y+isTJTo2LKTm9TyHAzBfkW6O6utDn4KiafU5BvgOmEk/jurThO8euA
	 MWiDNbroNiiDgphNIyVsMJcxa+gVxFCf9B6vTsCUXST6l2hQnl4o9NPF1Hh+bNyeRaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpRY+VJk;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42499606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42499606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpRY+VJk
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3256903a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 23:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231691; x=1797836491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
        b=vpRY+VJkj61TEtQxH6Ko2HIs2Lizlg+bk9T+mnPuLTvXdSMWA0RIrTg2BzRI057K6/
         1Iw9KgXlKVPoRnR8QF43K+5u6p3Ar7UdjgbDf1XpIObLY2ziY6Y+teipHeH15ExZIKb7
         SoaLKBvhrn+loLM13Rwb/HO1FwUtEDKcqJ9M08dIe+Kuzx9w+TuF20dK82A1AndZXu8i
         C75bYhMF+dNGYkQQHW9Sc9W512pf/Hx+adrV3kkOOuoRxwYkzXHRbCtuyunXJcdTPDtu
         9ZjZUzx0CGjGnOZ5veB4lwwnEnJ74mZIYdP3drDtk7gILdrFiqzDp8wJA2pvGlzchOzc
         FO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231691; x=1797836491;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
        b=LyMhnpM4TwOVHziL+0gogkVSdwtm2XEYyB2tBBy//NiqqIXQSwpLvsVpjJ6BmdAvZ7
         OuLQnHaEKKnnELNuKXalO63YjL8+JimZ4M8ifiYx6+KuSn+IjnIQdmP9NHdnpIfDKuSr
         feAlHLa0ceLbDYYEU9ltsXq367Z4WjYz4/wRIPPga3M++v5EHmdd/4OF6LBgbrnfyuku
         FU+mA0Il0Ek//wWmMdvwSw6y6PAIDZO5ia93ugtcjB3MyQikPx7ZelqrHfNXihwDnfPj
         aQxl30ERZ5uw/IHIAenEfduXFbTeuXWpQuxZuGeBB3LBr59lnZ7QpJjwa7KdJiKndV8/
         p9ng==
X-Forwarded-Encrypted: i=1; AL+hErH1e3d67az6/SAstZGlkOe9oM6odNUZ2ManqTwVrTcsfwJRO1Htl7m9iLCYHbvYwPD5B6Is7nwq+8/7@vger.kernel.org
X-Gm-Message-State: AB4q+uEkNL3vLGRU1HcAxQ4azvslShaKRty8PRwI0PZnP97x6OcuvwrK
	7FnaKgPQeOhpJFYKjjYbDM0RZ+HxVpbJkVYUovWwPqED46Q05kp7yqve
X-Gm-Gg: AZFdTZfXfRVwg/3pat5Q37SPTro29QNU62o9Yp98AH/NukEcfByKxMg04p9M0U2ouwb
	Gmn12gA0lfp6YwzzyX9c78LBpDwNxJxrkMjpRhwZ0fLHEEyN4cRhjU/PM6Ci140DBHYsowjQbh/
	kHPLO4B/gDAYk2kD1o1ZNx5Zm643ECtttTyoL8xN7Ebvohpb6fHNW3sESwpp1PwRvOhq1ddJN8F
	4OZZUF57tGNKPVQTSA0JZNFzKtSx8guLbbmmJPLmlFLbc0LCMHSh7vN7YZgr5H9/9ScqQNQFN74
	FdP6o3JMXGvNskiKO2elwTlX7p4CEraSA3KKB4xLuYgNfghTp4CfCMGD8PQhGJCBDvdgvhVTslO
	ccvvxK5sBv4va8H4wu/Oq5aR8fuurwYk+N/nFhLT9TQCg/y8I8AaX4cUcbffaxCC5ym/y9Yx4DW
	qbTlqU65gTWXAVq8aEMtYwGlPZqaUZ98FFD+xOT+baijI5yLy66+PRliNvMmWcuqzNSBAVyF+6w
	QlzE7/xGS71yatkfHiy/2qyC4+8+qMr7unkjZdciqTj4cP6ahSxIEgLS4PltwjUsMAV4LcoHfJs
	JFcVo7nXLpyA107YVRrFXCVWh4396NmReISetPDNTIc3+qux5H0b/g4AviWzGInudw==
X-Received: by 2002:a05:6402:cd91:b0:6c4:cc13:7f33 with SMTP id 4fb4d7f45d1cf-6c4cc13814amr1010402a12.24.1797231690543;
        Sun, 13 Dec 2026 23:01:30 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97c4sm7467983f8f.29.2026.12.13.23.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:29 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel
Date: Mon, 14 Dec 2026 10:01:27 +0300
Message-ID: <20261214070127.1263971-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
References: <20261214-nt36525-v6-1-3f77e955d590@gmail.com> <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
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

On 12/14/26 02:04, Alexey Minnekhanov wrote:
> Isn't it a bit strange to drop "port" from common "required:" section,
> and leave it required only for nt36672a fammily?

It is a little awkward, agreed. The reason is backward compatibility:
the existing binding made "port" required for every panel it describes,
and I didn't want to relax that for the NT36672A-family panels already
here - that would change their schema for no reason.

The NT36525 on the XCover5 has no OF graph: it's only a child node of
the DSI host, whose binding doesn't require an output port, so it can't
carry a "port". Hence the conditional - keep "port" required for the
existing novatek,nt36672a compatibles, don't require it for the new one.

If the maintainers would rather it be uniform, the alternative is to
drop "port" from the common required: list for the whole family and lean
on panel-common / the DSI host binding, at the cost of loosening the
requirement for the existing panels. Happy to go whichever way
Krzysztof / Rob prefer.

Regards,
Adil
