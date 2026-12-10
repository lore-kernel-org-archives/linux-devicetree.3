Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905798;
	b=ZAwdLcnOSzi6nESD9yiMeB9+AHDn/L/xjXXpRfLtIqp7JPWt5FpeDtr2WLcQmKA0Mbgr
	 quI2+SUCsm8hV1iSJ7OLk0S0fchM/IMAlqeZ/8TjNoVoDJnrZ1biKYjJBTLiyujZnkA03
	 4Ka/6sukacCAVQK5A0NcapEJk/fu4Pb9lxTt3PCZ4xSF2yMIR+lpTntOOs0cpzmgpZI0W
	 PoObn2hvzN+T3mhfSv92eNEmjaRRyD8Zy6B5SjZFHcMTVGbslWB//bQ/XwF6IioBydbP3
	 cYuB/MAGglGjPAlu27+9nelchZv8Q3+FOinU9U2rffe/iqiz1I6BHZhqefcRPsahtFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905798;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	b=Z5mJN/vxZIMcaUiGXVvDWxsEqLdNKhL5/hqgbBkxlplA+qhCyA7GnHx0pSS7PTbtzdas
	 rj46bM7IMDJiGtmwEq8OKTxBGo6VlnDn7CnavPoS0cIp4Yoheivf+W+m109Lec0c8QH3X
	 rsqm1+4mxS0nZFpv7wPZtqTiZbQsK0dv9IulUw9PAaIYcWeu6ZFbZqwmt8HRUGpj+huMN
	 aDL+RfLOTvv3YPV1aUAAYlwhfltuhYTKd07lJkQJ8UKh5nmMDjYeeDYWQtEygtrC195x2
	 1IsK55V2ahxOfV289hp0mX8u7eGQ6oaPGioRQsMIbkuaTs6YThS1mUYqmNU702PbIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44972606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLtqAbp7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183DD1F00A2D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905798;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CLtqAbp7HxSDLfMdQepW64xdtCf/xOO+uDbohRZkcFpzzk4fzxCgPDCELnnwBiL0d
	 tTR+xmppy7/yJtCTYQePwHH4yIKaZqjqgWSkoiPMKKyCjTcJADBoz5xZ0S75Po3ylz
	 R7RblrsduywVK5a5t52Hbfmf2tm5atuvDOxOFAitXBbx3J1tTUWinCO1g+SojfI5K/
	 ih/dKDijx2qSnNaZTFxfon3UzBJJpG5mYTTC6JDJ51lysOmsPKi+Z4MIn0XvPYEDSW
	 O+Xd2npgKPNVhNKIRDNUHvrm0xPqgjsmHozKj2Dq85t/5QJIcbrBoFWfdEJGFni2Ij
	 NzGMKKrXgS+eg==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso421214e87.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:29:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFI5H0znjGuzgWfdG+6WZ5M/c1z+1to/UXQMfWBIhPCqlJ2dr13cghqxNR7UoyTsyfGyjfsBVSgT3Uf@vger.kernel.org
X-Gm-Message-State: AB4q+uFwH0x7WUzN3F0vnXLTYU0GMYSlivZM+ZrW0478PDKOelF6JtXX
	cw8/5OzCPz2oB+I3jWjOiLSjStObk0SeTTm82MdzMLN3EZ4+memfrxKLisKaVPecdSJYmIKAPQw
	a1ePb6HX2HNnc3JbHD6IDGy7TcMKK8iI=
X-Received: by 2002:a05:6512:b9b:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c3b4bfc43cmr1637578e87.54.1796905796754; Thu, 10 Dec 2026
 04:29:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <179683320689.90236.9542022765678895560.b4-ty@b4> <20261209162359.GP12361@kernel.org>
In-Reply-To: <20261209162359.GP12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:29:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
X-Gm-Features: Aa3M54p4Uqhh2dzKSvITJuTwVkAf42dms_B7jy_1-flzKTjuoVCMa9EZoISAA4c
Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:24=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> > Applied, thanks!
(...)
> Sent for build testing.  When all is clear, I'll send out the PR.

Thanks a lot Lee, really appreciated!

Yours,
Linus Walleij
