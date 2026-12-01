Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160964;
	b=JlaaDRQWM0FrZJ//kGBXVQTZNel+1YaIArdHLTRL68cAqA09m8fdHcoqIZrfkQuqMva2
	 0JcQdff+IO1sOMz0byYNYrJo4aF96V9m7etyn3NiNpubQGNy63qUxRkUQM5jcA6LMucC9
	 I7dXrzPQ0j9yAb6WoB5/FSp79KP4qjWu5iKjqKV1ShAZbD+vtA/bZkmkcDBIkKBvLHk65
	 51ASJoA5ioNREZVDf5M/P6kf+FmjoN3mYKFXdH7q3rkF1hBx2D7ISeVspd6VzeJzgOEta
	 08vH9c3VB1S1m76F9bpK5K7FCjzfNvyxk5CWhclknfLXiUx69V/WG3PuTq+T0IQqrPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
	b=NN1ZCzZxlQVmoHKqnhXSBq48hb5AG5291hzvwwC7nlW9pbN5KbcL6T0YkzIgIt4o532V
	 Wp6d8xVMLcQ5+FyfjSHvw+9lHf6eh4+0oVuV3GOq/qStIkSnD6ZV8sTTVoX/1pVrBVfC+
	 gmnkOVq9VF5ZPoRKNBpYpgCKcFbVO2ryd+axxIyHGLPhcDa2CzmU08E86Kejmw0P6CZET
	 HblWtXwq6TDUUYULMybs7y672GjecpcxcaDavaEjfItcjBtOyDmX4AczVbhBGG23ZMEtV
	 yeMMNA8TRPrJEyDkPPZR2fReEMX3Yqn7gsgt8LlrrBfb/2rG9Qn5I0+oK0BQyjuAGAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8qCtlns;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1695F606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1695F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8qCtlns
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4bd734cf350so7138241fac.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160963; x=1796765763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=D8qCtlnsK6ggC3081EcRDep6inoDipH+1EgsBdunBw11rkcTpLa3IKkptYwIoHN2IT
         A/J6krLRd30ydZzBuCSw4BEw8QUVWGnWlDQTgW5dZmpPpQAuItEkcGGFzgWIsBRXrRre
         Jee3aB57/uNnro31gEruh54iUotztQUVTbzNvY+siGHRD+SfJyA1fpHDYn2elMeG+n2k
         tT1k/T73Pns0j+8qVeGPpydB0nc0s8EbETNjg56IykK+xZFCwZdRPlFV7hk33rs7yJay
         res7AUMNywm19J2VZO9d3PUM5kGxiWP0g2Z6y5HKqzkUsgBh5kdalClyCniaEFGy3weq
         3E1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160963; x=1796765763;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=GpDJ7lTN4CPSD5hkHTKKEhmIMqIKXx8ZG4+ULOx7Kr1ZuFPCsozZa520THCjvx9jv0
         zgSpUjZ1TwYNuG01qaGiY2wvkFq9DjNIS+ccBi5slTqROeeo2g0d2/h1MnVFjONBaK/i
         oLd3izYiFdT0qCweUnkXVKWond08VRmyUDukR0FGksUJG+2ti3duKe726dYa53qf4UGY
         cJ3k2NbnWHb1XEk8Jg8UwIqmryDEJXaNpbD9q47ub+38HY4/XhuG3tRVqU2HmyNQkrjY
         2Nq8Vs2uJ6zh3fKCqQxdfAIsuSg4Z17P/aMhL5q1R8omM/cwWZlluxrsMssYYsKTM/Kc
         6kZQ==
X-Forwarded-Encrypted: i=1; AL+hErF/ip9is/wG/7hc1JfKE7ykj5LajhymI3eJ02MCxIZW6oZ4zkqoNwkAb8tgEt/SULGBjmLg6NHyMj7X@vger.kernel.org
X-Gm-Message-State: APuU4Z8x5wVZQZeetzho/TQycw97oGwU7Hg0oJX+pf4vQpfL8IfKCd4I
	7CSe5P/Ok6dT3weyrZr1ENEEe9RozU2ASl2aOpibz+15Qx9fzyUQWE6X
X-Gm-Gg: AZFdTZcRT+NjGFHwjc3VfNaSw4MNYoPPB9Mmh4CsRPTskVD5kFXqd5LjYCi9y7lOxZl
	z4jakR62fGb1zTMkZ1/fGzSSRQSp4Hy+KS1dqoCbO7/eY1WFIZ7mi0jbyc54jcQWrmuiFvO6OPV
	lkth84B0lGlM4bJQdMp46VN/42Sgue+I1ILwgPQC3Ja6bbeiD679WqTf3yskKF4B0CfmjIukeyT
	mc7SZ9A9BAyvtkawMRi6QCmV7wcOtW0tPJKuGJO7i6tQFsEjXVNfE6BSXsKuuzKGnrlKHGeS1ZX
	KRJ4LBNGtWjM+mEHGaVVv1efr1fmPAa8ATXH6NQDRtEV+hd9L42U2I7XlJ6bo4cAkSIh3kBiedm
	Y2MFJP729KOFypvNbW6/vlfCULpUvQBCICXIrDV6/R27ygNROVcwadOTmW0pdlNqfJxSZbPf0qR
	UtiUYQSOhjG84lkRVlTBLJeHmm20Xztruj5MUIyrM+/GsQz6AUgZ5grpV8mkWNqoKPRD9v2BiKz
	X1r9E0L/YZEDemRL6ZstGl9Ozh3UrAZG2eCmnQICuQMNny92EzaqCrv8S0JCb1/W7JPB6aSd0S6
	SEjdueZiHexRBwApE/0SG+b+5fX0kG9jkKcex1NimEoc3sC72rBdWuIq/aThPq/SCRLAuae/anU
	R+ez8
X-Received: by 2002:a05:6870:6784:b0:491:8db3:58bf with SMTP id 586e51a60fabf-4bc7d669954mr33297800fac.8.1796160963025;
        Tue, 01 Dec 2026 13:36:03 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5edc52aasm35468258fac.4.2026.12.01.13.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:36:02 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Tue,  1 Dec 2026 16:35:59 -0500
Message-ID: <20261201-a733-dt-v6-09-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-5@gmail.com> <1jik1ild9n.fsf@starbuckisacylon.baylibre.com> <4c9ea902-24fd-4065-82b7-41d6df43b082@arm.com> <20261127-a733-dt-v6-04-reply@gmail.com> <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> While you are at it, can you also adjust the LPDDR5 VDD2L voltage
> range, to match what we discussed on the A7S board?
> So ELDO1 should range from 0.87V to 1.12V, to accommodate the possible
> LPDDR5 VDD2L range.

Yes, v7 sets the A7A ELDO1 (vdd2l) range to 0.87 V - 1.12 V in 5/5,
matching the A7S.

Enzo
