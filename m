Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217786;
	b=MKYfQ8V+V+K+Kh7qy9+kt+Qs/D3b/YKwe994D7N9vkRrcxrmkvtdiuvRq2rt92EjYV6y
	 ZHH7bhqaox5I+BHR+f9+A/59lOBKtGXLarlzdtpKVvTaAKiAyPXyGraTo4Zf3+Hkm5Xuw
	 YLdcXs5ooSvuXrfAvGcGH0JcbT2T29t0RSzNgpjiu712Lba9WXFN1/tap8DeR/xbwcGFv
	 T3jjTyuI/IknuHQQ+woEbustfJWVVT/bixMHX7TPMAvOBljkTvfbBm5SZBtC5auE04pIn
	 CbK/k2U+BGyoVIbqCca988zgK8mqyMuafyaV1P/WKMZFoWfhF+ct+Joar2JsSzu3FUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
	b=TlRG4MDU4V7mYq+SZdBVPIswKU+jnu9WoqxiyxzgiE+DcMGryM0J8449Lcft3GYjeLSO
	 rD5dXaqDIVXGnjkLHjnkAeB2Mi6eLe9SwfSDDk9zOwMwA4yQC1crX/AVqJzX5sTla8aFn
	 xk6kkFHuL+59NDRd7/gmSyp29gSrmK/LTEIHO+FcogWDEALUc+lbGIiTlZreBesHbtrhn
	 RZ/cczpK3/t4nWXtXRiV+1qfygyYJ0dpxf6I0VcOUq98vTKjQ2jQIe4nWyic8h0NXfjMn
	 svg52geKlv7+ORsYMpUTSHGDLHcvULTZbdY22pOc4m86p2t3DJF8iK26nFzQCHBWtgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC948606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC948606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so134654325e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796217784; x=1796822584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=kOjXxovwWbCanvTydbwsdTvo02v2urlt94p1wslx8Ie2ZjUGIarTESMOmYKE0xTni7
         R8xkF+k3AlHHDVE1Q7RCUa8av0/XPCZmJu+3ddMO428R5Egkbb+7lPxVzcBNoEoBb33p
         TwJXBDbTVSM5PitPlppLhyulFvb+PseW2bOfPDw+YcWFaWjq8F4bK7XlPSQR/M/VGAer
         c6iUTbA0bb98NtxHeh29r/y/elcAoDF4AwtIB4qh2UyZI/HCaNqeNixzBl2ureV9VntL
         IUsTVYda94zSddN/KNoAsFQ4w7mw3yGsUHZNOMZ9R8VEZcacRL1yqdQq+7R2GT+zKbOx
         T0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217784; x=1796822584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=NSz3nTAJF8NtdaekT65nWWsBCSkfrK7yPYawu5zAB70/UgXR0WJS4LcElwuiuXrSE6
         TXfNZ/K6azsSqzdLzBQlNs6fVvIqsUGXBUjlEte/EtyEMHMFKAjs5FZWe+R0jaAUiudz
         Th3w0uTJcSvXm5r++3bjhXusI+d3YrIMmNJRsZ9M+ULPfNaSNFbE/6n5sC/PvTv0Frlk
         GuvtVKZwfcBPTQE1MlsHTf+UhJT/jl7cvxCunsXOf/EUcL3kgoKvrHDkQTKfm+FnHDS2
         /ib12COLeQ3SffuYwo14o3Ju4oDXLVT8uJNWmjV3CxhH8de65iyWSHngqswAvBhdZLUn
         zcqQ==
X-Forwarded-Encrypted: i=1; AL+hErGPlYqtSt8RuIB7Flh6dc/0d4TOLGaUU6uf0ib5q5rGn3uPHpnEYMrmMGwKaNbClrhYlgQ+EqMKu4Zi@vger.kernel.org
X-Gm-Message-State: APuU4Z9d2AAkN/rSjeRfyQc8qIFVYNsy3v4MUlE0Xntg1v6M2I0s3bAe
	FRV+RqYDPeXkSpUlGdXShMyaa7EyBegCtfzUJNIfmFR954RdChxnfs3LcQ/KZNQHlSI=
X-Gm-Gg: AZFdTZfEVsfaBY4hxVeMFNGA28hgY9PssosGfqKl5KILxSPg0SVLDw3fH5QB6awrEQA
	yegW0YymjPYaBtAqy2GB1Ln4mDZ2biVVD0sYO9bGmLDUN0KK9qJDyx0c2kQEyYz1eQ0sCNQkPXu
	5hnEzoazayJk6p3fMxG5FFPzv4qXqVHCzWwhC1AlK+VPsqcrAzgzYnkl3MlgmZfVgLFN8iyKNgC
	Fysw8/a3r7EeZPqpHmET+StOlTSpStgfX6w9mj8eTqnZ4sLRCgbpXt54RbwBJN55+3bNmMXXvAK
	er+yleq9unhC1XZFJpobvmiMnteXffr6fvoJEtYmUaDBZOc6vgRO8qQQNRj7WZcLt9uHOq+0IZN
	n2Om332KJUNjkxYOtK8TYZHQuQ+zceFMr9IImE17xAngqmOKJP9j5z5u00Y3GoPy18phtU7ZbBl
	rgR/Ge868DaC3XAG3M+QRQqITZPn5ikarvI5j8k7TcZcDZGNQ/+UrqCXKJ74i390i3aXSnPnaM/
	NV62qaKGhcm3Or+TJ2TD9+LsEPSqG8gc1HQpkYwOmR5YWIR4RQOVb+Xfn1+cgjBhJWbIkC+dvhD
	0qVD/218AG0Z2Q+WtDZbZwHMbkvXa4Hby08HBgJafjaBhgenWOvdwnQ67WhB18spTLQIYwPAGu+
	ONd/iMkf7187FmOuQXCu9S2BzAMz7M9DmMOJw8AnMYSG7iKvz/6YSVYd/DQypDi1AFPPijjOizP
	GKdsXnWVuNUOeTWCStxisVurwoiLBVodG5gPTX/dU7NTg7lQ/lmGN5gHiElImnc47Qig==
X-Received: by 2002:a05:600c:b8a:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bb88817772mr822192975e9.23.1796217783947;
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-147a-4cdd-576f-e487.ip6.access.telenet.be. [2a02:1810:b422:d400:147a:4cdd:576f:e487])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1145999725e9.14.2026.12.02.05.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed, 02 Dec 2026 14:22:55 +0100
Message-ID: <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202123225.45487-1-pmazzini@gmail.com>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
	<20261202123225.45487-1-pmazzini@gmail.com>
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

On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> The vendor firmware is what existing XR819 boards ship. My series
> "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> from Nov 2 runs it in station mode. Now that the open firmware has its
> own file names, could cw1200 also support the vendor firmware?

Hi Pablo,

As far as I know the vendor firmware isn't redistributable (at least
it's not in linux-firmware), and I'm not sure what the linux-wireless
policy is on adding driver workarounds for it — maybe the maintainers
can weigh in on that.

For what it's worth, the open firmware detects the host WSM dialect
from CONFIGURATION_REQ and works with both the upstream cw1200 and
the XR819 vendor firmware WSM dialects, so once it's in
linux-firmware it shouldn't need vendor-specific quirks in cw1200.

With the separate *_open.bin filenames in v3, nothing here gets in
the way of adding a fallback to the vendor firmware as a follow-up
patch on top if the maintainers are fine with carrying those quirks.

Thanks,
Arthur
