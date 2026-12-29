Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575991;
	b=QPg3Ei1OB7Nkwuo2TZqWrRDKV14qvo08xJGCCyalPRgFZEPkoEH+mT2NnMmWBvwxlVB/
	 dog8U6M6gmq6XZSybZZ0Ii2sSNQ4DLUuCZHAKdLilSzW676u3raVtAYjuNJ1nMEvY3Y8m
	 FsyQ659w1prl8YV9WDRCAen/HEvUS4CiIjbRNUaZdDL2XA2TMs6v++GmqxSwqxsrKTO4N
	 HWHReCSd/0xE4VE0f9vp8s/WwZVlN/UO06wM17asl8b2vliroVYnoHmBirBmCakIN+WGv
	 N2Ez6g6tzZ/zajxh/SBySlaR/ogIbMK2M2ikf5m4aEHNEvIrtLASS/4MhT9XTnZSEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
	b=j7hj9FdRsvasqmZ/Pa70gGh46LFUa3Fd4Bi356JfSlU+agpcGWukGx+5WLs+ivAjle2x
	 Y1faZRx4kHo6aG3lreapfveuepgGw7N582Pr7YqOzjARsyJd1Vid+iYp1DEJRUZIpYGdN
	 fgKi1MhHWTji2oZIIbMR0Di4W72JaantfxPBhynCqa3KYKlHpXdMhrHhlX0MtsOfvnyvz
	 /lByNNjqDbv7mooG6Bq4g2ZjoHRBKuniDQBU6LeQvLmVhyf+CDPUpOd9GFWS0tfTzI1jr
	 PKRtbwJl/AAVz5CQVhtnJcDMthTRLhMydtlXzI8T4ydVHJ3Ctc1WrJTAnYtRjLHx1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60338606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60338606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN83N8zG
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952a565e2b2so449917585a.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575990; x=1799180790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=KN83N8zGqO8luoOrd4DTUisl+KAHRv5BX8roXlHMRnsmX+J+Eie39YjyEh4ncm2K4P
         dQb5x4P63y6GYVROFlhZ2QziZZAhpysNdmb9gAVrjSWPLWrlhXrFhC2G9EOEdBqkSTYj
         s+Jjh/hh94EL3FrcdZeXlKTjuVgcO0YSruxIxzW23niXeJYsXztfcMWqQGrl9S3n0Bq1
         98fkGzdSY42q4OHiMHxWCFY9GLMk/TS04lTj4yqrerly7dyu8CHyXoHPprHoKOePBpJd
         a12oXUox5x4EAvCCZJV3v/SfGepCYzbhK4hb5NAG0dEZj0UeH9oEcKtji4quOKutapDo
         I7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575990; x=1799180790;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsfgXvh9e2+CuCyilqicBSXIR83muAnINM/bvjKFBsI=;
        b=zgKO+88mp4Wo0S6XSB17+BGeBjmWA8nnrShT3Sfanbc5Z5HDVmLQxFGAAjqGumGEC1
         I1tlH/hP9Htfdv+o4vsEVQCYJFsraaAVuHSDIFMu9cfmuiVnNMWr4m0DTqRM6vgyhsro
         clYWQPzi3EA0KWJ9ZGl70bPXpr3P/T+zNqETpVp29w5OptlDeFkT9ctxAnY72im3xptu
         +D9MstESWA1n0BFxvaqb37UHZB9hGQdQ8+4V+GeOs+EgqdJiIYrZyMJ79idxSB8DdrgV
         UMktoq8+wW+IUKn7oeoK5HnMDH8jxHIaZIjKRKBA+XkpFw5baUyA7o04lzaDxUEj9Dce
         y9Cw==
X-Forwarded-Encrypted: i=1; AL+hErFn/58V6EUFgLElss4J2CxFuva8MRPzYU+nBUhzG3gQnyIiVnVMOV72pTplz2Hz+47fHviCmaMA2DN1@vger.kernel.org
X-Gm-Message-State: AB4q+uE2NZi7f4dHlQjEDdnw4eX71uInRJrsUZPYKZ+US9FpXCSCfDkE
	b97sXDKqfJ105KNcZcFF7qTGqYJA131TtZK7DKpI13ZypoU9JjEwHLJU
X-Gm-Gg: AZFdTZdS/nOpiS7dtOtZ+eFNSgwRuxflMGUfR3pQiq9sbdnacceA+JvzZFULEeISbdQ
	1Ua/stsx1la+caEm75Y0RmywykVS4e6nTmf0Te5J7+uU4Tx4EiCUPWYv3KFQDpDlagCa/JnNJbG
	ndir8BDAPYhCjiwZn9p/GLYnqdGOmBd9ZYZAcE59behovt049ptsJ+gpvOi5qedRu/40xux8Wb4
	9x5U3d51c/p8SUr+R1gCM/VSyrmjnq8cVoX/MDGWKvx04D7LBb/wt5KT+hWUrcHLXMdtlBfbLWR
	kQeB1cyrMRKuG+K3Nrc3EMzYI/WfyPUC/Ypo0RScusoK2RVY9rIBWnRA5SoAKlIiHDWvSrrdtzD
	cbF/IH/6jyr2PQwCX6YFuMb61ye+qED6zAwsYdJflxH4VBPjeiY5hRTXvb+6iib3oKk1hj+TkWW
	24jdaa62ENXhEoJP0/4/YVgkwy1jdx0lMjBrYlJxXiHsAsrG2YUvSwefOu/249RNoS0citLLvzc
	9fmbxVT9BNeO0LC2eAWvE1QM+d4GdVlKTaR8uu5Ul75T/emZt0XgO69T94xYP/K8u/+2upivpZN
	2DT9iKsnBORHM6wif7aTkwpmmuMcqK/RJTgoC14LtFNYHAvWvJwbQKWGJY8+M/0SM+PrWPKJdCA
	JnpaqCqlMYmSSfDiBa05wBLPQ9X0VsWR/pcYrNjSWwFS0yp04k67jM1JsHcx1
X-Received: by 2002:a05:620a:471e:b0:94c:92fd:38c8 with SMTP id af79cd13be357-9562ec8fb0cmr4923313785a.82.1798575990484;
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:30 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/6] pinctrl: samsung: Add gs301 and gs401 SoC support
Date: Tue, 29 Dec 2026 15:26:21 -0500
Message-ID: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds the pin controllers of Google Tensor G3 (GS301) and G4
(GS401), which have the same banks. The three controllers in gs401.dtsi
need the PMU support in patch 9 of the SoC series [1] to probe.

Testing: booted on a Pixel 9 Pro XL together with [1]. With my development
tree, which has the same callbacks, suspend-to-idle and suspend-to-RAM both
work.

Based on for-next of the Samsung pin controller tree.

Changes in v2:
- Rename zuma and zumapro to gs301 and gs401 (Krzysztof).
- Make gs301 the fallback of gs401, not the other way around.
- Store the wakeup interrupt numbers of gs101 in the bank data too, and
  remove the counter.
- Move the system core callbacks to their own patch, and skip saving and
  restoring the banks in the device callbacks when they are used.

[1] https://lore.kernel.org/all/20261229201955.731569-1-trijalsaha2012@gmail.com/

v1: https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/

Trijal Saha (6):
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
  dt-bindings: pinctrl: samsung: Add gs301 and gs401 wakeup-eint
  pinctrl: samsung: Store the wakeup interrupt numbers in the bank data
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Support system sleep in the system core callbacks
  pinctrl: samsung: Add gs301 and gs401 SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 ++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 221 +++++++++++++++++-
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  34 ++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |   6 +-
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  57 ++++-
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  15 +-
 7 files changed, 352 insertions(+), 51 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

