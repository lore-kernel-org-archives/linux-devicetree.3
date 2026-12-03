Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326612;
	b=2kaUkb0Nmlj+NpnTCmmZ7C436qbTyYJ8OpMMjY+L1jzU+vR64Yn+0MkOXvE9UjZHSh9g
	 MUu8WSXSrFxUyDbpdtrxITMkkRrkmD5hXxJhDUGYTygnzlGBwbDF7AKYQTuUPlf+gex4d
	 awXIo8Y0eGbL9pb5dzI38N5z9+WeOREGYL7/ZQg708fpx0PlQeAM2dAxaA9QWxBTSL/g4
	 qnTSoFPW182e71C2dEbMOw08cQAckt/bnHOiFl7im+gGhV2Fw/9Q+gZzEbSuJrjLAJs0P
	 VJxmEkbY4JgD2Sv3E198D15Dtsixibp7sd7uidrAOBbIloAqVBd5ua7RIM1KRFKuYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
	b=Z1ZilYX6OWIluzvVEcDGzAKDQiEv5BScE91Jca2AcrAkrM6wWhk4pYMYMkgW44qMXpBb
	 EUrhJMh06CxEGIYcxcvZ6ruA+5cIfGyFBQjQdzrM5mYgqqSLE6Su91+LucMaYaEuWc383
	 xjVvxxFh6ypMmqdBFBugeMYdGGVbSyZN8hzhEiVQgx3tWS1qXbQB9ruy92p0NJiDdZ6MW
	 DMxmmh14a+8xZccDebEZlepNPZD70xF213JEKvnXmApqXuw/x/8qr/D35xrPkGOC2feBW
	 gEyQTZIKX9EyQbFJUVMuh8EktK2IjsnxGgWOhC9LqsR5oArwhqs8XjBITXX6HIYHBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=exTprx2Q;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA5A60A2624
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA5A60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=exTprx2Q
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so205628f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326611; x=1796931411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
        b=exTprx2Q11LK7GGlTZ7O+rYSPgmbhFKxxiEHbQYmlfmHTPJhTi8nQ1h/LYnLH6/aG3
         +dO0KF2Y7nzgGJMlAUSvN0wPrA9pyKoI3FPooui9Mr6aLNioK/X+kE141wkeLh6CX2eZ
         AMVxlYTvfjnr8HQMI9a+16TQZ+Sb9+dgNfnyHa9DEfquHQbANlCR3oFOmWkgRYeq8rAg
         Sm6wfOy0YZTXNGvqogeBPNUomozI1eX+pqj4zy/OJFFczRl9oYkux/DDj2VlpHG528Aa
         gC4NQMTjg06oEpVupA9pO3HXM6Bc0MEQT+T10W/aImk1ahe5L33McWvWymDUcyLrOvCH
         5BPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326611; x=1796931411;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tA07IC8OB2afDi9BhpR+BPuDqy0a5jR9kMPeR1BoTiY=;
        b=FHvvya10/Xwp4PAGLjF+TzTAsXiDZ94gLcMYOOUi7rzHSPWuwhlG6X+0At7hAYb8DT
         Pg2+I0oC0c3PkLu0rorV0nxx/4hkvbUINkwEYmShZZwkp4ZIDui7xYPuMHPSQxHJwV5X
         kQigU4lMwUBeQ0HnsD6Wmg8oNaEjtqTnj0nWI0bDdPoT5Me8I2hIJ8CrxwUx00KX5vik
         hdVXIWr8gmKOQxRvsAbvEov6fPMjiofScXl5ag583wA3Jr8XlsMD2DxRAcicA7ezfZqZ
         M4cn3V1T1uy0FPawpxN28UGTV09PEtMhDa62Q9cQiT6y27A9KtwXlKiQyu/lOdwpG/kq
         LLYw==
X-Forwarded-Encrypted: i=1; AL+hErGF1JxWfkMz8R/6e+/Isoza3z3P/KPhFqORTwRFFcV4tK8TF5eU1WMjcOH1eq3HJV/En+McTLBQfIfo@vger.kernel.org
X-Gm-Message-State: APuU4Z+9XuwLUeB+hGkxbUwDRhrsMyBxnQHk7zQAX9/DrlGKtHA0lrNe
	rM/a4FBrrduoU3rf2uaOPJcavsn5SeurRiokFxnE8VFIKmErl1fS318cyOkNz5ggAVc=
X-Gm-Gg: AZFdTZfjmUbNimdxhrVCg/1sbu65BZncYyIijdjW6tkRY90IR6iGNeho8YCuyzzAp2X
	lq0PfTnZ4pN7UwUN4FG002ywq10f37PCtGSYc5fuo6UQZVVPwPVMeUjCTGf76PaUm297Ne0T3DI
	845z/5qk4s+f+KRURVJ41P5i3MyjNXmBH9ReM/wSDSzdLnziCW/ViiUR5cmkdhM97ZVtN9+t/Fh
	zM92efB7GX/9/ZOq6+t4GwvI8+6c2lq/xhNpY6aywkwWrDJSGUtT15pBM0dVA6Ky5wP+gqkK6hC
	pRwZlPe6808WYScju/drDsQoluS5EgWK4sYpOeThIRejMD8uKUlTNkvEImrDxc7ruLI5wIazCwH
	k3AmP/GMth57niLEF+7lC8g63FNfZ3PKZrScxG/mgkIol9kyHv+QcsPHtct/eQK7LrIBEFJZJ4b
	fgKVEeVtHIhSZsqUTnwUTzZplrsSOH5S9BSLTEGbt7Ww5R+MAhzcgqvyoqMmrYsLSphMcjmq63U
	l2x1twfXIRN+5CGkvJqidTt8z/7FiUNfDFR9MufbUML+TAwcYz+q7TkSiEBSmFai+YK9Kw9GIx9
	D6pWZ14MxhXrJ9kdsb2xzZwkCr2DQvfnJigkLm+8H5XhAR31Bg==
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr919847495e9.3.1796326610851;
        Thu, 03 Dec 2026 11:36:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
References: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
Subject: Re: [PATCH v4 0/2] Add support for the BOE ILI97680A AMOLED panel
 of the Motorola Signature
Message-Id: <179632660999.1541542.11754613581696231926.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:49 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 23 Nov 2026 00:38:33 +0530, Venkat Yadlapati wrote:
> The Motorola Signature uses a 1264x2780 BOE AMOLED panel driven by an
> Ilitek ILI97680A. It is a MIPI DSI command mode panel with DSC 1.2
> compression on four lanes. This series adds the devicetree binding and a
> driver for it.
> 
> Two things are specific to this panel. The DSC picture parameter set is
> written to a vendor register on command page 7 instead of being sent as a
> standard PPS packet, and the brightness range is 0 to 16180 over DCS.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] dt-bindings: display: panel: Add Ilitek ILI97680A
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/188876601fd211ea57c8507634410bdfaec7cb0d
[2/2] drm/panel: Add Ilitek ILI97680A DSC command mode panel driver
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a5646fb87c1c70c9da9f2f173029d5b6cd4773cf

-- 
Neil

