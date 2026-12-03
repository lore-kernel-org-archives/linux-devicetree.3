Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309364;
	b=XU4xzpbV8pyrXSdSVPU0L5vg54MoqEjX3+ZnuLz0UnYT0I9ors7rSUbBTkubpKPvHVhA
	 7mpZr0rh2xunP4msXI+FPDpvb61LKEkJWNdPxPSMMx5RGQ2pXyzMO3O6N+P2d8MRGc3Eu
	 XtXwS4F45reTYpNpeEa2oBb4VNIrvpPuKJKc7CYA1UriZ8shvJLfFZeyygzgMQAcZYuhx
	 qebN/iHLgXbYCZPRZybiT0KhEL4qbmioiuCWSnNuuUnAjUbxqsRlcjGFZFY/YPQxqdgRG
	 2adCW+bjG61+ZerDXzjvJxNts2PZwpbkewx8oTBjukk+OU8CdV/JWrkzEagG35xmzeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
	b=tziDH2RMgsMbIb1eqALOq1qfnEu/9raZY0lHP6rkNURU1h0pvPF4G4I6qdoligmZMZ8O
	 CpC09IkSomyoNp/m27gCOA17KsDP8f+t3W9PEdMa2bkaFr4Xe9DEE5tbjot/7MPtOAcxl
	 Q2AwDbgMnRyRF1Zo0DlkYFDiRaVKIE8bSvtf8VOxuhJf3EjyebYE7e6UaxkceDZCDKGeH
	 gOBr5z7EtaVDWljMfIOsfW520OZLRbnKn5uuORosXUe0m3/lSET8m+M+4bEaP8MKaYFpH
	 7rnULrrhs/zHf1WAnw9Zx00rgMU6S74BSAxxRW6bDB0PANapGjGAej0QHArGYFOrSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUzDNy5m;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA638606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA638606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EUzDNy5m
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso628436f8f.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309362; x=1796914162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=EUzDNy5mR1kgTMmqIb4t/cuXrtZ63GUzE2O3BiAEEVvYO4BGBUOQ7iGYf+jr30hUA6
         jhLFJUrlR6X6MqzB73pG/NATkubb7NpJ9UajZdvWjemMi38q6TIAroR5YQytoc/LD7vc
         TaCwGzuuYnvv9wWpmc/3op8RE+7b3Y6YYpHHA3uu5PssgGnnUAQ7oI0Z8Rr9zn4+HFSG
         zNFMgwDQvxuThh5zCN7Zr6gldqP05nvBwnKj3/VrAnTL2So6gtmd8fR/Pr3ktv9kKBqK
         mi5O+s4STyV6VuS2GBKLP+PAScqg3wj8bZkdbFRteCZQwjS6h0goXOM8G7YTSH3xYOYT
         1giA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309362; x=1796914162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jeDPQY4SKKF5inyzFCzjnpykXP3zc9dwP/4D2+XCn/k=;
        b=F3jGkrtdpdFHAf2LhcVYQUFC3BSnbkiwi0CbXtqoXvefgOB5+C5zl3vF9IwolZaNoJ
         O4A13zPkefK+XGxdUlR+mpy/gSNJTwIcMZF66CtNv3mMiLIJSM+q+vlMSi3319UEKS4u
         tOliW8Y2CNHGGSS1WfaRND27xUNVFJsP71PSvKk3sUR6Ah0DfUwO0GTG4N9gjqlJEtdL
         SdUrJVarSj689t4Iyuacm/Sobd41mQgwkebcqJ0uZtmFABrTuPdHYP7q+PU/iuAPhvoM
         W0N8VB+sX/kNJVwQkCnzoBDLvPfGi/3qj+qqIaklMv3v3XjOgTVc06t/Nci+xV2NIIK2
         oi6Q==
X-Forwarded-Encrypted: i=1; AL+hErG87aR22eYNtQp+lZdE4s17pr/EkvYPAaHMbWkTsjV8iSuIVijUzmXkZltPJR3dTGrQXo11VfK4vEAv@vger.kernel.org
X-Gm-Message-State: APuU4Z8u2hJ79nEATUv9zVhQ63dMTO9G9RCKZc2Zh80nPKKp0hRoynDe
	rAqRokDhLeZkxMWMoSv5oZ7tl7Us8ngPlB9aKOONfE8TZAZYupxaAY4=
X-Gm-Gg: AZFdTZdQk7V9tplhLjMu6n48gI3FGFppRXHbHmKuHUK3r/KbJHjrdD73zwfVtiw644g
	KCWcsqmx/7dvTVbyJ1szHm2pH1+QgWEYgXs4No3bO/gvlOzcvZOwOpSxx1l04UgEIv2knfuRV22
	Zcss0EmbYa5qD5Q5h1EXjgOUzevIVZNFnBWYiE3gC6PWfJ4fvwBPUBqfVtZfvINHK7eDwOqirMT
	1R/omVL727NKDaiHGpmRGw1oXygq/1xnBKddSuYEAU408EAwHLU6dYqTdfydsoS1Gb+iCbmQWrs
	jjxbcPuPNsImu67PiC/0s5V/A/jLiQE48fRmgVVICoh1UIUSWD8ei+zxvyOebq0jDXex3Qygyf5
	qoJAw97wK6i/oTdHxrWLGbLLC7Nepo4XRKXhjjmBgo9aivQCK6Dr/gCBmf2wTzbcqzxSyKdV7Wp
	WF/XFaQgXPPmX39SvBIK2EgWwvkClLy3WVlC8f2okSIBME9YXkAly/T6TaX4g4SS99nJUlQYjk3
	SxbUBhsJml0plTd8keC/0ccws9e6cZwM4fhpFwvtBXJmN4Cz78KehW6+DsvvroKEGVcu2J72bRs
	cN/Q6JgNKlU1g7D1Qw8gijN93ULQQKo/nwrHFcaNVnsbXoBDWqY7VIuuUdb5QsLOkAKT4bW7m+/
	2oTmOOLXFERi2ztfRZTMrjHFBEA==
X-Received: by 2002:a05:6000:25ca:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4abb831077amr86250543f8f.53.1796309362291;
        Thu, 03 Dec 2026 06:49:22 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm71927084f8f.19.2026.12.03.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:49:21 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: u.kleine-koenig@baylibre.com
Cc: Laurent.pinchart@ideasonboard.com,
	airlied@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	gianfranco.mariotti94@gmail.com,
	heiko@sntech.de,
	jernej.skrabec@gmail.com,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	luca.ceresoli@bootlin.com,
	lumag@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	robh@kernel.org,
	simona@ffwll.ch,
	tzimmermann@suse.de
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver
Date: Thu,  3 Dec 2026 15:49:09 +0100
Message-Id: <20261203144909.22899-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <axEqRBm9EJc4PtVe@monoceros>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com> <20261203013324.30650-3-gianfranco.mariotti94@gmail.com> <axEqRBm9EJc4PtVe@monoceros>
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

Hi Uwe,

On Thu, Dec 03, 2026 at 09:39:42AM +0100, Uwe Kleine-König wrote:
> On Thu, Dec 03, 2026 at 02:33:24AM +0100, Gianfranco Mariotti wrote:
> > +#include <linux/i2c.h>
> > [...]
> > +#include <linux/mod_devicetable.h>
>
> <linux/i2c.h> already provides i2c_device_id and of_device_id and does
> that more effectively than <linux/mod_devicetable.h> which ships all
> *_device_id structs and thus introduces a bunch of unneeded build
> dependencies.
>
> Please drop the latter, also because I work on removing that header.

Thanks for pointing this out, I will drop <linux/mod_devicetable.h> in
v2.

Best regards,
Gianfranco
