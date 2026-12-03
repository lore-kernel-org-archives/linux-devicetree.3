Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326611;
	b=3HMJwaJIeNTKYjLpAioM3doSYB1qFBkBv5XuX+BVlV+7PlhgZV4+VSEnLWDfwXfr72h0
	 yt32VOdMLCWX7lAzrx89Dy2YeDjjWIxbGmTQyTwDpFcWrpW3cvrT6tvkcYs4JkOjdWlkp
	 cskeoInwznw8V7Y1TI+UablkXnz1YIC6gD6+wNpNR1tfXe7N5BAQzITklgW2ux1ULu/EB
	 4YrlBjw9bN0pW0j9mRIlnbb1A+XhJSp5kiQVfwQ4Pq5MhvV1WDuXtaXJ25TFPy43XoObk
	 XYTJeBxesp+fXBefcMnw3ARJe1y7Di9++iIIVURyghHpcs8+Xs3c82FPo5v7GctpMzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
	b=jctVncoNiOMW7qhkI/+aCE+1ZeS73WjCepcU83zCN+ydZYueVlPGBP9CO/eAFigMYonP
	 c28Uk/IhkKcdCL+TwIifhOtN4DlqqJvchztdNV88bGAZprGUiGuHlE/OJ/W7FuVXTy2Wy
	 d0KdyhX595+u94k7rasKtwaUZC5uBj8RGv5gdV4SqKUNnvNBXSAWPrwUuXl8Ld7LfybTV
	 3/6Cv+w/oONYFqc/YeRKcYKHf+p/7SD0DECAAk3XqYu9KmhlEyX91hFoaYAwExr7FubCN
	 FMDm/OB3oUYd6Z6SRsg9c4A8i/ibJ/lKxsSO0QgNzhTm2NFNFO18+mvkM/51OoZUCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AcHPcKjB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7973F60A2611
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7973F60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AcHPcKjB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so985565e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326610; x=1796931410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
        b=AcHPcKjBVry9jxKyK4HzNBUXZuZ0RRazIy8ogoIY+1O/GlvG5kqAJua9GxkAsntI02
         84eeAR7X/9s8s5lUaCo+hHzTkHF4RBUTnWJY9euN1QuNF2e90Zy8gjjcSbqTu3OIvre6
         fPnFQ5BFMhnLd48k4Z96+jm53/9WCSTYLvFSTnJhHwFCb5ASCweQUiHvyySezhtm3wI2
         957gS+TwFX6Ql81osv27yokhVNXQkuok4Ps7usewLSV9QNkHqNFv+LhGbMjLJ4TImgTp
         We2s06MKH5+wokcZQdwcqBtXp17gReRGAtzqIE9kCseu1sJAjws9SuBYuUvZR2ZZlo8w
         CN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326610; x=1796931410;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
        b=Q2u7JMPX5MNAlrAm36hHyR+MgtOFJDp54NiHuSUPgIK+ogvcHxob4P6ICHZvpMWVrz
         RxAlK59mkfNMXB7LsuOobJXuq0OvtsfzKsk2Ywvi1LyQjZsUcblKjIONm/tvRRhHTzko
         cZWQoMpQEPnA6rD6WtXlMB7HiZjdoBc0Lh1/7LQH0HpcfmzooAGrRybezIXbQLkb9c+6
         a8vJHvvvdWIWQ8wWYG4uwXE163OaeZyVa2imvsahL9tp0GDQr88ipP6oo2h79fs8iWCY
         nsnG5hC2c6ZZI057RxnRahFe6glXXr2cFwUdjBgh41bRHfnNWH2wursVfw2VCAlDw9hm
         IIsQ==
X-Gm-Message-State: APuU4Z9NEfmCYxj/6PWM/tKi8cIh9MHz31xL8du3E2lO05gpcNsvDImG
	ubeMULd8GNYdVy9JJM4JyotK+DJPFZWgl3rNNTkd0GbTdCjrzFU0bskmHBCoumwgfaA=
X-Gm-Gg: AZFdTZd9qCuchwvZMazlV5UeSa2z5ALAKeCG0mA0ZoxdUKAHw8OtmVbVBQu4LZWIp/6
	KCMSTji90lQCIrjdzdFYTlBJeNqLWNGHMhhsVhMFRgGNNQHzJEUM9e7UBjO+4ZPUnJer3dqp5fo
	CLU/Ac1ShVJDuzXe/kAnaJv+z/8wgFM2CN3sSriZ/WfaB+FoGlIAkcjh9A8XNz+f8FWbCCqyPNZ
	9n/2xpPa2yfdG0SEDsIGtTXpn1D6JKBRjPVadBRU6RYrMf3Hn0e2FG7CAbqCE4StaLYKcFBoBPq
	5HpEv3MuTJ5UDMeVylEd2nm1teDu4QaD+xY9fMpa2kuKgLpL06euNOWa+E9jVsRgzync/1uzEuJ
	C1iH6fKjSOAeUPLosDfddZcTfr16ebOrSGZ6mThussU44XOpBlbTtFLtjKqfSDc/14V7pO5+I10
	dOPsBHVfGJJPDnUPy76XUkyagGGhNTToXcP3aMDkllzcqsRqNdo3u54DdWN6kiUXBN0JMaaC1DA
	R2MBT0G0zvLpms6jWtxnNiEqpX52EIw6jSpwlWqVsOvk+RkcLo48jqEYr+Av02uAtmkxKrMGtRE
	tyTWs68FeSx8ahznVBlQEyhKkE7UJjJ3re2bgmd8gaGrr3xWzg==
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr928317125e9.9.1796326609855;
        Thu, 03 Dec 2026 11:36:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Nizat Mikayilli <nacht@dxdmail.cc>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
References: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
Subject: Re: [PATCH v2 0/3] drm/panel: Add Anapass ANA38407 DDIC
Message-Id: <179632660915.1541542.15287340253369873833.b4-ty@b4>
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

On Thu, 19 Nov 2026 20:01:11 +0100, Nizat Mikayilli wrote:
> This series adds a driver for the Samsung AMSA10FA01, the 2560x1600
> AMOLED panel of the Samsung Galaxy Tab S9 Wi-Fi (SM8550). It is a
> command mode DSI panel with DSC, driven by an Anapass ANA38407 DDIC.
> The binding and driver are named after the DDIC.
> 
> Only the 120 Hz mode of panel revision D is supported. The init
> sequence comes from the vendor panel data, without the
> brightness-dependent gamma, HBM and ELVSS writes. A fixed delay
> replaces the vendor's wait on the TCON_RDY pin.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: vendor-prefixes: Add Anapass
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e958fa197d5a5c60ace67aa0aa5cd5cae8d709b1
[2/3] dt-bindings: display: panel: Document Anapass ANA38407 DDIC
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/175aac4cfd7755679732b78975e196ba1ed1b63a
[3/3] drm/panel: Add driver for Anapass ANA38407 DDIC
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/ca92eaa7e716b907be6d989a8c4d4e67db04b1f3

-- 
Neil

