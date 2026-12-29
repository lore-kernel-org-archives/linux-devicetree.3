Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798562152;
	b=XnASyfzrQcXWT8L2K+HLkZeg76ODQ/pNjboCBQubQsrE6suqYjCuGNh3BAqpQqST99Nm
	 +rvbuea/PxYXiEPvsLsJU9VNcjb0Kbyf7etntZAXSj58H0/BQmyANRJQJfQBTqjEnc1ND
	 DRyD16CXTdxOEx6+BOv/BSEXVixp6F+xiKSUMte65LElSYap5ZsWzRmEs4Fy0fWNT4MvX
	 2YSf0sVi9Wh5DBTLAB5TdzMe5TnxTeJS0EhS6DT29B3TPMdAxQbSnvPIaQabda6axh2Oa
	 fTuPgxQcWKlw6jzuHz4zxZAn1sUahdH0hsYtv05rHbU9yPdbJmkM4LrzfpqeppAhr6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
	b=Ppz6jFu+3BIgfWFmutbAfR5uTWvuQEvxcRCIEczqX4wMwHKulcT/ha4bN1qQ1JAoCkaH
	 3HHtS5vD16dQP+mqUhzoyWIux5Z/IFcPsOWneFYih+uHxj1GaorednLuPGA6okNmANA7x
	 rMpA3a8Tmyhg5UJaHnZh4RyfXzc+TZPdhdvz7hgK+bSbehtlJZSKqQsa92vR2iFekMsd8
	 WJJZEK4VvkVwEX1O9RvwythOzCtTT7H5BrVFqmzPRbaOv1LOKoAgA24yIp25ckVWiYic2
	 g0BHf8nuvBJjbB9M+6aYdjDftxjqXCoV1TCUcEy7CZc7i2IZZvvMofZ1BqdYWh7iMSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=gaarai.com;
	spf=none smtp.mailfrom=gaarai.com;
	dkim=pass header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QJj+LX++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A397A606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A397A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gaarai.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=gaarai.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gaarai-com.20260707.gappssmtp.com header.i=@gaarai-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QJj+LX++
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5602618c178so76033421cf.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:35:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798562150; cv=none;
        d=google.com; s=arc-20260327;
        b=HUQvfUDElTkp9nH7PnzdjM4+AJLTZlz5aNODvsTv5d/xVLGglJ20EyyHTRw7JwUlnK
         t2qK2ofQaNHiYzLDyohnHWq2Bkv5V610RTTUsvG9mPp7PyJRQw5zZc9YyllMryfrCpCM
         oXOSzjvx7NW2mzNJ7YMuugU4RPb2VfJXtEPnlLfUsW9nf42bKsyH424Sqe5GZIOKW2Za
         P7B4f5dXy55/E7Cr0sakzaiVXzTxtfHa/W2uf3vmrCzgB4oHBDZW6yUlZFpotjxJ1S67
         kOk+9AGum99GGHO9KhrqgACdd6d5ADmWXFOwaR5pIB2k9yyhbj6KuKI9SYYSGT7DE/0A
         lqbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        fh=RIi20foyN/b7UTFGaVEDKx/TdKYHJo9HESeeQt5utWQ=;
        b=KXXdcIT0ODXG/n1179U7IUda1JeCuyNUxoRLlWuAHrZU58dLBR25kNyyvOSGBtMgUk
         FnBcv1eh+RFC/y4KtMN322dQH5PgPm+iviKYSDcvn336WRWQx37NB3ZBjxezt5skzfrZ
         DD/hvf3ktefSpap32MQv0CXPNMNrWURRAfDSyDruygbUUgLZlsz4uuS8MYPAjZEiUHwN
         lmISruFnuqZQhAx35YTnJoQXhvdcVI7ya1vlnUsEGfVqCYg4wvhbbZ6fc0nSjLQX0lK5
         mpxCGddFbbAKaXPBDasyxU0DoiGOVfjgPmpLpnKJgSvE6+FE13k8zPCAsNx8tYrmNcA3
         4ZgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gaarai-com.20260707.gappssmtp.com; s=20260707; t=1798562150; x=1799166950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        b=QJj+LX++vmKBXc9AC7VQzDy5HDnKzxv2ihejfYYQQ7GGEqcK4w3iCvn30STs0ZbE+A
         JxY+UBQKafmG7vRPYJAtF1ftgHTCTaCX1SpHGU4wyCcJlDEzUXkQrWUal3BRgks3AMaw
         j+zzSTKrtAap5qtJYzQOvv2PHRHLLkgxLc1OXgATvXV9a/K9VNYk3bnun1JzGhm+mIKD
         RlWEEQR8l795AUPLEV8R7Ne8o+M+JfYwuaP5KUVtu5Q3JaY2o/7PEQJ+H/9aNs09/Nc5
         KxBv/MMfOZsIPvXS3jQ8EQEywfq1zeCJn+U6v+yUBj0PCQoEZzgBoBJ3KmlwdpARDABU
         1uFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562150; x=1799166950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x82Qg2t3GlmVSQPQH7ssUvNZcAGtrYHH02bf60ppCQ0=;
        b=wD3lCqFcJafx+N59IlAkZ2cMINuBigCbuckqmeFwwNBjZYrOZr+U816I6vcrCpwmEL
         toJD4qq8ajJmTyCxtpdx86ZLKqnJuG7sAWPdeqxIkaDgIfckXIOZ1vOi/QWnp+dBlLkI
         aPo4NTcIHp2lj8xyVVlUA6IWJ0QgT4QxfDuMCTynb4vH5/eAX7kf0Rv0HptaJYt0G9h+
         IbBcIyXYmHL3rnNMxdv1fsPRo1EsaEPMJOpIr8ty/yrhryWk7ZW9qRb5V58MYSmNhmr8
         QFPx8C58tkA8zu+3UmGLfS+NlMivDQ3u29oclcuW7LHgDwzUslkEavkUeI+XBuaX6GzN
         ECyA==
X-Forwarded-Encrypted: i=1; AL+hErHPKih04NE+sKHU7lzlnj627q60u3etoH1zdAyoy64/I3p+X64Dm0BBOwtPORtNYTI26+qlVpBBw+fI@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRsgp2Moj8Tje/4aYqlarmGNEyNWQZ3Ji6YmJ+3uz+sFLAqXL
	Fcu9Bg2d9b5HeiGQBpkknASLe+95txxwn+uoMjSJRC/uZXLcaqrUMYLh44wKUgWTeWMMSIBz4od
	q7DNhKQ0i0YPzz5ApbTrJIBrg7sLj+7I8SNijcv2Q
X-Gm-Gg: AZFdTZdtNVFsbdHgBoq5smddShNDQo1UfMDoDSxElC04tnSKkvhK8thcYROyxVk7+c2
	hrkhp5lm4PlZaieC8Sev1gITmGiId2FQjixedLA8sSEpjq4nyLU0S/IonuRusPSXahZZm+L17BJ
	VwRtL+PUUut69TlSlp3jakafAkpcQjELoMvtR13+UK0gO7JmiuwMdQTRgv+44NnQHEtiNzVO0OK
	Wv32vHDJZaAu4vg+mWCaDr0LlVhXCIv8TANZR7AVzYmEoRbJsF1ikLUcMJYoV2ydNn/ztob5xDP
	fCO9djNbYD3L76y7fc6yYutDM77rj/lmMa0jlrxf0ov9/dhIFZGVj45gw7uTOExqHgTKJ168nkk
	xJ86LA+8waH+bLP2HTwGLSoLcP2KjIfjpeX3VMSEpCcBTYtwdNtkz1SGte8i5EveCv7LNh8gFIu
	C/lhK9inqT/V7CdKk=
X-Received: by 2002:a05:620a:4556:b0:955:5da4:5ecf with SMTP id
 af79cd13be357-9562a6c6051mr4258820785a.26.1798562150481; Tue, 29 Dec 2026
 08:35:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com> <179846223331.103090.6686467249933278709.b4-reply@b4>
In-Reply-To: <179846223331.103090.6686467249933278709.b4-reply@b4>
From: Chris Jean <gaarai@gaarai.com>
Date: Tue, 29 Dec 2026 10:35:38 -0600
X-Gm-Features: Aa3M54ozT8eCS9tlHspi7wtgYwSb2Qi74vrOwIGucezDFO93nusScGUaZw37qG4
Message-ID: <CALNFm-AD64sjExD-GPwJAdmsQhHULo41SmvgysEWaO3c=rwHOw@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900:
 Add Aislpc R36Max panel
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 6:50=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
> You should not trust your LLM in such case.

Understood, that line goes below the --- in v2 as well. If you also
see a problem with the binding change itself, please let me know and
I will fix it in v2.

Chris
