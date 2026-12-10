Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906878;
	b=zohnzXFK+dhsRSxHNn1fnsdE0T2H94Ka3OV2k/JFGN51PHJ0POpEkNyIM6jcrwg4XI02
	 vQt0v7/9PSf2o9Rj6YkHEWmAy1I3MyooRg1ZNHtchWlT9raVkZP+OYYjVX1c1nVtTOhSU
	 axLUy+JQ2PEn2T9zHW+WvyJKFL0Os4ZeD+BnBn9irVhv13frqb1SMvkLIgl69ZOV99cCY
	 VEpplEn4giPRWYfbvzPsIW0jy3LLz3bFTCt+fTddbMFuXlr39woOdYbLE/dKVrAWR2adE
	 XIAK9t9ldV8ky9hvwGo0DeV7xQW6J5wRkjOfJT4WRxPYAuZHgJYUVK99671Gznx963Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	b=RZthZytdZ60X8gieXBezq8T/jVbsrSnaqkOQlb1BFKNL0BAAxftjGBCSy4ieA+bSlS1+
	 z4me4ymtH5QS/e7rhubM8yIpk0l2o4HINmB5vw1ps518zVMR/xClClwccEQETP6wU5NlV
	 7B4fUQ0rccXkyLttimrXG6zF5SNFuBx7yvSMWdR3QVXeW17hNGt2RlNNjP/I7805sIJ28
	 Q4hftCNJeseITJJ2ODsh/c1WR42E4ipD6SSlGLdHmYLAOuUdVos4emexxvT8Bnk1EB/bg
	 OMSmLG3VIK+b1kjWuxioKZ4I3NHbjBmmedtz97cgpGcEXHX20qqUaVdCLPNmNXLMP5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIA8pOT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995B1606A33E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIA8pOT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E937F1F00A15
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906877;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mIA8pOT4eLkLEV/IOLLjsmVyi0pm7gugRlAtkAl0Iy6rR0DsTjafKlw/h6R0SFS5u
	 fIC+z991zddbeRju6DTh8l01KesUjUw5+45KcmYFoQxjUFsp2tNGs/ozqOoAhr1sQX
	 gpyibORetuywMO6a4Lk13T1fMlPhy2OEF/NTJYUo8FD9Fi9scz9zWNQhOMoUWdeu3f
	 3b9poMBkMCx6Ri4mhAr1FB0HWeyZVftmSqMnWlCE1A9tELJqxvIn5+JI0VQkuNl4Vk
	 iMjmMYmVgmoECjHN9v8PrjjXXG8la4dgGCYY66xfebXUeivlPq4oG2Bvpk9bZmD/E8
	 k3SXJsFwtejiA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1469154e87.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6unXJB8aw1ZOwnLt07mdbiuflipoIb9KWI7VKJLTRvPGZQJZYYhW+Pjyj0W0MW2/QvF2mbA9R+HQ0@vger.kernel.org
X-Gm-Message-State: AB4q+uE7LbZZRpoxBpI0c3L50oNP9bQK3nFdBVhPkZjYSaonYDfDRcf0
	0A1z7qhB2ZCfwWubNwGeXAHfMBXUygulvzvzKCLi/kciDDyMkXKtvwh2Ub6ut0AdyoDo+7Ktmxw
	pGTCnwnYu9BHpsI4Xk0DJPQPoGrmL5+c=
X-Received: by 2002:a05:6512:31cf:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c3b4ca7eabmr1345612e87.62.1796906876708; Thu, 10 Dec 2026
 04:47:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-3-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-3-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:47:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
X-Gm-Features: Aa3M54q0NZJtIHDXPkOvyFaJgS4zjwKgxPxev42xsR5PmjktEqIQQLIe3Zn9HGU
Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
Subject: Re: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> The u8 may not be enough for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Patch applied to the pinctrl tree.

Yours,
Linus Walleij
