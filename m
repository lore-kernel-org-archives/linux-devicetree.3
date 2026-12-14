Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797222688;
	b=uLBnemtWKWCA864lhw/4EOBHWlnyZdSQJpRzh1zQb+WWLkOeSXakty6s8FC2nBGqf3Xv
	 llgCK7pyErxIsB7UzjNn+MqQ5qia3V++6VHVeekmO3emFpGFc2VLTvCA4pcOuVqY7SH1L
	 Oz9wnhOu4eUOGBeCLvZlmF40HWsYA3gGUBqoSWbKpCuqQO3mWxXEGzGrPUf/+JZ3kKe8L
	 I10W0KgnSyFTK5/xZHoRyRTsukmJA5gAcA4YM0+TKUozsyGgEbvGvXG2chzqjvl4x9p3x
	 j5TQswyNotZ6m9ICL9Ig9H1p7ccjTtzx0LEPiD86hzY+H7xXue0j7DgZ2PdQjr4++DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
	b=In6rHgBAgO8h49OyFeCZw+jEAwVj/UzPmQBx/4W0fLk8KsJfMQC5YXW8rY5IC04IWMxv
	 q0XBcKW1GGY5w/WHvvR5vIQdk+eujcnatK2rRXMzMjRWQSYDBU7/GlwySx3KWVpiw81eZ
	 vKiFOi97rhkQbM6k3ygjjoiIopFsTUz+qtbrgJZCkslc1hYmxuJg5zmxcpjSw71kiJ2sA
	 3rMLYzrXPjec1JecRuprAl/kCyBo2R49i/TA3BGkp95UAM2GsCrN9F8unLmKzJhEFCeHL
	 ZY0Upy1bhSKPk/GgtINB+wY40WU2gyqGF0NqvYj4mTBaF2TqRCbVv9cYOYuYcXD+CuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE87606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE87606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3471255a12.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 20:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222687; cv=none;
        d=google.com; s=arc-20260327;
        b=H3aDD7ioUnOQ7zlOKYJhlSWM/XSVlOdgXiVP36FBFtO4AKPEjiKsjDB7eOpUZ2PUCd
         TFM7HTRlA5o5lKJGdlzCU8qCuJBNHvNcLzksVKaxpNQ5DMnAa0Ge4+O9wvkQmoQI8vlt
         MBx/MK419TzLU7OUr0jFVVRJZWZmuI2STY6m3b4FW6UwOdqC6HH+UPa1bnLBTTGSTmv4
         7JYyFETB9MV8kpo0pZVeAUI/+FsHfZJCUCzxuDYdOiJE+Y65Km0mwsds/vqhMKQQng8v
         L5op4EQnZz9ueR3pd7bACOF0Df4qpUHu7J8A+dsOLGZyPO4ujZ5ZrgI82pZsYdVdSzKH
         oM3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        fh=jG+oeBuiSE+ndI0F82vqZ942odeQ1VuUQfgj8AHD5aU=;
        b=F77u+OHxlKGOIoAg+TJRyjY/eVY4kHZp3Ye+jkMju2vB0f+wiy8i6VSd1PAx4lyDA0
         lJhcveLlHvR9yeWfLN5GEM8oQLuJvFlB1CVPMPGyO9QW4IGwqtmKWPtb4skPk2Zrk6JV
         rrcbW19kI+FND/GY47CI0BqbLY3XuQVYCIoN53TFaspLhO/9ZjtsJUQr6Qp1tLhKtteh
         DpAcu0h+kZJVbtaRmV/mmnaK+olC+qQpzvD3+d5TLwKOPaCKMjV3zlWyMusW40PefJuF
         RIuyjXJFqm3LxqPMeMYs04Klg7OwPwgXk33wo/PIvIGrc3wYHZBhUWvSBDSCa+WgJawg
         9R9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222687; x=1797827487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=IyM9LeVBFr+xq11i86T1q5JvaBF+49YlS3MpCx1M8PQIGZXOjYQEu11vNAgXW6syu2
         tOgYk25ivztYt3H5JEHrOPhP5ruSBEFB3/bgA/uhwiXE5+yXBreO1hH9m08yVnD7Mm7Q
         kd/tSU/eGKDGvctk5JZ3aa+jl6lxDTr2cYGqCTamiXe6iX38l0B/VRodqwix4LaaO8UZ
         dQZ1iBp18AjZj8mMeZl8i/ISDsnrU7kdZ78B9Hu8A0IcxeTQ8ChHt7TbRB55g8Sd/nH+
         e5aw+97NiyrH13tK6NSNZk5a7Z5BKMWuZymEKFopnwX1CewGKYSHmEwB7+MfGL8Sl6S6
         dq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222687; x=1797827487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=2xPg3BJ0a16Gd09+fqOPU4tCUqJvNnlrZpIaCe9nKECET6EKpuAxWpkmz3gOyolBfJ
         BfHf3dhHxMRzpeA84ft/Z1bAdiEz4wP15OdRuUpG5KGbDN9aMCvIvg1Ji8rQhNqtsKeC
         hGhmslHP7RRUhSluVAj9bYEvD8uXbJU549h2YaaMQeVTHOy3XzrNjXKFOraxqMQDheFQ
         tJWnevXyWjvioxhBIA/F+/z0rtcK/3QBuP5Xcjne2ZZiEKYBMFeMxps13mbjUOtu/fBd
         GWcjwe0/3/hxHLL3WLJBeDu6hAaXtR0uLNfFnMeCTrzwF7ZewM4gjc+rlXR8bE5MTz4p
         Nvvw==
X-Forwarded-Encrypted: i=1; AL+hErEpP+ILKLWfhSDmIVd2uJUghdiM9WR9wpYoEgveeUXt68DTRLgY6XVeNuCGe8Fg3SNXnshTAmPjTEhv@vger.kernel.org
X-Gm-Message-State: AB4q+uFxxDyb/x6KJahcQKgARJ2R5EF/pPwXzxd1R2M6cK0YA9bZXjql
	xGM946TBuKMe0rHfiOplquPDmc96IHHQy9SeB2ZJwyIR463Qytr9ywcmGwZGKWOXIfUWrq1x63E
	ie37BLwH776Y7uHa5zhEfyHaKCbY6huI=
X-Gm-Gg: AZFdTZcLRGNbwavrA+VGolHtmHrrOjxHupIQND5KdkqHajz74PztAEeZ9p7wmOAWECQ
	d+8FG5WeQ0uDeWuHAykaHEuusp/BNzmAjDtbi1OTqm1ziVtIWSbQwpgVC52He+bSQJ+iaMU/qnG
	f42RxfOlUApw7JM7NLXCS5mPH3tY8FcOIZ30Jg2Ix5bxV/MjaaKtEslZCyn/YkPwDJnYn7Ybw5I
	BwG8G5v/LdofrQAm1eDmHOIIpIzF/uf5f93jnesLVjqiX2Di4AKV8j3Di8QddYJGP3JWB1DOGVP
	EGHwJWPkPKAoDyKydYvyp1Vqdrale9WJTVW8oqsIfHePEFr3WSm8jFVxj1JgTsO2wk/sJRvu3da
	8jgNoPRf+cqtBFJUUuLwE6oxYjyucZDZmL6qCCKLdz0CJrrkFp5AKmZdfvYRLmbuZOBx4ikW7fq
	O4got9fy3ldmLveu9VpVKRqRTMNQw=
X-Received: by 2002:a05:6402:2b91:b0:6ba:b340:4d1 with SMTP id
 4fb4d7f45d1cf-6c3c7510a2fmr2476112a12.21.1797222686629; Sun, 13 Dec 2026
 20:31:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722005695.1366814.4337619772375882019.b4-ty@b4>
In-Reply-To: <179722005695.1366814.4337619772375882019.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:01:13 +0530
X-Gm-Features: Aa3M54oBJJaYiPZZPIb3B6oREGBJtamEHLWGGaTmOBcq6fHhxW7GRaBnvR6cLhM
Message-ID: <CAA-+ukJoeKbr8sphqCtRCmf5R+0SGGEcWZg6L3UwanhTzTvGeA@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 09:18, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm=
 SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featurin=
g an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cort=
ex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
>
> [1/8] dt-bindings: clock: Add SM7250 global clock controller             =
                                                                           =
                  =E2=96=95
>       commit: e0c8b7ba8cdac9cfd28a96139d2061d70c28726b
> [2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
>       commit: ed1e900a76e022c96be0cbd9254bec998db1fdd3
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
