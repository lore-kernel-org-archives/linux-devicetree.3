Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099357;
	b=Ip6mK7041UgsIlJ73KUszMSZ1FpD6hu2locpRMT6KYNahn8GKuPHzTEDlVkqF3vKvgVO
	 GEj3Iomc8INXO1yaVJmlKrfspZQNgN2bzoNbrI6kRAQfS2L8Lqf408kHt3c1NLkLlM0t8
	 UJPgFuxQnjG8NfXsFnE+uzU7dYFQHf/6VzpM2RWy/qA0fF4PZwDfLhr+lJ8+BblOk8r4u
	 q73LhCNC3RmxMXhIaz7oRvehFTolHz/5st+qeFHhDIix9TSAa3VhW5mucjIpU461JAD8u
	 mBlj65zNFDZb0jrAg2JtV09JYpZppUlPXi6v09sRMAYghQy6Q/vW82t+1WLVyqWDtqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
	b=CwxP/bjXv45D9tdNyREm4zv5oDEfggcISWk2+DOaYW0Xli6k8s/BTBAtO7de57vCUkCe
	 9y5iNSKWVJvs4ULA7OZiqts4JU5TjYuBeZmV4g3Yh4cUlAxUVnQZ9yPFOlii8xMPi3H21
	 TnwoIL5tWZuvXcryEQfi64z/6/9bLaP7Vyz5mUoB5htDG8ygk14wGFJ5p/W4oaPgJMFJ7
	 S7Tfj/viLqTF/Co5TCxcEJPL7bOZLcgMk8mboO9BGQvM3wnn/b7kPdb3uZSF5u99/wqZO
	 ZJnPeCH0TQuJJmwqFTwNriBlApgg50Af1QKl62OUbEtcP9v5lXN006PTBUTa7RMuQmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTAMHA21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73017606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73017606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTAMHA21
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1ffcso413779a12.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 00:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099356; cv=none;
        d=google.com; s=arc-20260327;
        b=HFeQae6qAhqgZ7l3029tst7piDcb1VW5fd7Jl9I2jV1Var+qjDqkqQ4fOBoRFGkTfq
         zN+p4JFw3NUSgbdH/ADea8nEKGosmfwhgD9cemhAm3SSsFyKU31F7vus0EZyQ9xh275j
         0GU184D8gwrBAvo8c781qFu43451OTZICxKTOhXv0Xmlt4ME/u6EyHWREwOn1NkSAgHO
         +E9cG6yA+mt5Laai/yvcmk7tRq66OWn7MOUwZ/lrLqwQvjSeh/dxv3nfGCc4bOodyyMc
         HqMFvvSoQHlj6H/ULSbU/KkYeTHTuofMmyFO7oSAXbBJkXrGRMAdcUD8ZrutkkxnIZy0
         zoZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        fh=gBE9NmpCsnha7B8IrufTn/b27O9JSnmuN8+IonAkxTI=;
        b=m2UCYliUOubnX8aSicV/R5WAQyGrNVPp+CCB5ShpaVH8gzFdG/u21PBJj4ijE/Dwuo
         fPiTVN2m9cVjM1UIgILkOXGsNTEy0vFF+tmFXsvQG4nUBwTZeSTcsa5BNPpFHMB9v2qa
         kNcZ1dvFbQz4kEXwAz00+7ExBdD0bLnnyUUlJ7EQliC4DVM6qK4DmDAwjIwMizAf8oYX
         i41nED6qgfwEian6+J55q9dNQ6XwlZ41LQpxBa+YVOtlxoGVZwQq/zPlr9LEjhVWQfO+
         zajjfTbnxR/yo8VRavT8yrmq4dIJuBnl64FwptEmae+gmScSECqQQ+fcpMTwIWPG669K
         r8jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099356; x=1798704156; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=fTAMHA21CV2KkvZY746wDQ3eiAboqGmLcIvxop0gyjLQVSY1PFtBriObKkZHez1+dQ
         A7x27ftbwhRXwOjOCPJuAToTjlhLf58WZTcBmuZqdCjka7MGPE2hrIDMdiS1e/YBvWqd
         4OYiXHCPRgPhIrmAdQgRyp3gO0nrusH+xk8v6hvcDacB/gG2z6Oevn8br/ow3mRRSQGS
         rU3jWiRE4gNKmz+IU0HMoZl3oCIhQN3RUzyI3ciRSurlp4eFzQ11VOTeaN6t1CiNdoxC
         ohOP7roVpvzBdrPNtLsW0z7tpbt5H70D6F2wR+d8yF1xymQun7suWubp0AbndvuXCsm3
         NCmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099356; x=1798704156;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yeD1ya4jhxJtluyMZJOjqW2E7MslxPb1uBJmt6Dboks=;
        b=iMJln5zIZ8PLnjZrkWiFbpi9Yt8LaCRcPgzUobXD7E1xotx4+w4W3TRSb6vkkCaM/N
         yWsZwtSs13cnEtMqsI9miGjhCGBdjZXWnqgXUuG2prJcjTq8IheLuuBIDXsZQHatb+Un
         5oZ4NzP9kvsQ19aGk3tDf06YgJCGM8+Ql2u2kp8qFCThyzujMLdL3LOBZ/W3dUcaw7tt
         OE10iMcU3Yql7XOikwjkL1shtXdI3H2NpGPhFrhf1pvawXoY0tm1YhLGyRzAU7udF9rC
         huW8jdvrldFz1jYtJMAi35TCfLHvgyIEXc8IP43LKzmj0rc+dRsAxL5hFMb/yuXRhu6H
         55SA==
X-Forwarded-Encrypted: i=1; AL+hErG0XgK5EwOuztqqnc3jQe73l89ACEGXhP5cMMbb/KSujkzcV+rPM/NxuZ+AUcgIRhCHvGvHxm7BCkoB@vger.kernel.org
X-Gm-Message-State: AB4q+uG5WKsPgKIqCGUdxFy1+MsSxQzLe530Y1eBKi0+R5iRRKlPD3Zu
	Fw+5YKyXUvObCZ+xVhjhLoOCHDNNkhMW61DdX8xmsvQtbkO10eBIe4vRvnEcRPeNC2XI1lFS3+G
	bbkOP6IwpayzqAQGwc2ZR+eWSGi/PKvc=
X-Gm-Gg: AZFdTZebh81N5E5Ep12ri9nrUi03W/H2y5xO6dcJs4MOSZqM1Prj9HtYIXfJv0aByX8
	XEdVUjPCxTK6pFGi8glBTMgOm/wlklVrJsJ1f1ep3/zJG3EK0w4ddzGkkojT5RUe6mbu+voj2Sn
	tDUzh3hLJ16MA3y9yH0I9X2JrX0YwwAFk6aGSdPXwVFZehZmZN+a4U2/DXd8TmGEL9colNICluz
	k5LOoqX3dCUvuzww0SFkjUzoEbr0VBbBhYw0D2yoyFHArh0meG9FzhLwPLXxmBhLHGjSZuhq1mT
	hJl0esnHTU6dN2QhXTq5xZo4WTk4RCzPvWx5YH0unyWBBwWS1eo87aHpwd73X3RP6CttT4qL7FZ
	VINkRSUf/bnurqKo2+wr4/QYH11si9LhAkXri+kMCZ9JFJjX8B9/VV78AkmZBK+vwdvu66dX95x
	CdxakOTdkNpxOppYpt
X-Received: by 2002:a05:6402:c4c1:20b0:6b7:c8fb:53cc with SMTP id
 4fb4d7f45d1cf-6d2fcc6013bmr5091221a12.1.1798099355142; Thu, 24 Dec 2026
 00:02:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com> <ayv7V6zJ4fMbToWq@debian>
 <CAPwA33+ejvFMgDmzwk3+4hZELTry6SxqTePT=4GWQeYn_if15g@mail.gmail.com> <ayzJz1ROTuDeNhDG@debian>
In-Reply-To: <ayzJz1ROTuDeNhDG@debian>
From: =?UTF-8?B?5qWK5pm65oiQ?= <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 16:02:23 +0800
X-Gm-Features: Aa3M54qf-7lb1QlVXuVi7hrnysQ4vXGM0NMh9vdmAvZ3plYk-4YBXp0x4ag33Do
Message-ID: <CAPwA33Lvf=1S_5r6J0fa5XBi6oZDsbcxmUd8REcJnMk_2Wt12w@mail.gmail.com>
Subject: Re: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Quentin Schulz <quentin.schulz@cherry.de>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mani,

On Thu, Dec 24, 2026 at 01:00:44PM +0530, Manivannan Sadhasivam wrote:
> 'legacy' doesn't give context about 'legacy DT'. So use 'legacy_dt_phy_type'
> maybe?

But the flag is only set when the legacy cell does not match phy-type.
The existing DTs with the legacy cell PHY_TYPE_DPHY do not set it, so
"mismatch" seems worth keeping?

Thanks,
Jason
