Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690578;
	b=rP6q3zydTWs0Ihz4qi16NLLTyQirDHe01HSWP95bctEs+iombGJgqQXUGae/kdglPLab
	 laygarKywKtPuMJk2cZaBBU2cx/Nx7vkVkBarBrl32Xg0/lRIOpVh4HkcPpdu5HZjJO1W
	 uEX0UCdpfgRTt6gqMRfXlVj8x+gxEUDJdW3eH6fug3WePT4kv8OTurBd+y2bcRyngdKNg
	 023sjSlr0mYwwMKV7hk0waHU6Qepp7oEOB+ZXzzWojlM0vLTFrSLcss7IYIRBE5qjHcza
	 ATcTI5SMrNMc+jBqOfvAS0tgVntZA9hknLlU3UD7dgJVTjAz5IVD0QuWFd5kidtf0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:In-Reply-To:References:Cc:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
	b=sRj1ctZpdi1Jdf/cKYlq3ZuzNviGTFHi6a8sIXSpuf2Y4vnZFnDLvIf0O/d9rNkyGzY4
	 1CHF3NNuKMNtSQXWYb2WXmQIFwxGrV0j5xfT2XZHdOxS128woqcMMGLirKEqmyrxfeA4p
	 eoeaIzwT98xWFixJJ/FMjV6Cw7Ey++XykQbxDlmhmb37FTC9TytyxZG2jJCLIX0Gu1KXw
	 Hi5hfVSMRJrp4wdtytEeUARzxfhIg/YQxNojFEJi7VOfQfskLTVoNgVMGTpitgW1frhtS
	 SC9EYNuoYrQ4X2s3RTACxglvkXk8Ltwz2YvscL5H67Ky+QEuuoR+IFqQQzGWYDaAmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4AD606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso944167e87.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690576; x=1797295376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=uEbYLdx7ZUgq3rG+uMh3FPiBrqJXQ2Vba9gNjaMR2IvfIyN1lbu3zduMMjD3ng4nfc
         Ir/OPCEJen+9jCd4GZHuOqJHtnZM0gl7TgVDkf4oRqgVBu43kblcrj6rYzf39F6Rjsz1
         EjIB2une/T+BC/eCjjjMjET8tNQ0ggYmGkulEI2wF4OmPqTVEkV70OT2w7Sa2fV/8SZH
         e1KMLpjpbLgmyzdhN8Wf6GocSdymUx9YmlaIMu15i87TkuCCq2UVWO8yrCMllbxOgfkK
         UGKZkkTB4lsW6rfGEpKnbOESO/yRYn8IWi4r7lWlp6qKRXpJiE2I//xyuuKPnOhje00H
         iRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690576; x=1797295376;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=TjyVBdK80cjIyGshg62WxzCBnGgAm4VNs6d0UUqwypD6wJR/LWxc2wkq39J3LdWaN9
         Z0FkDirQfem/497jnQIPNmqKDNJCoP5Du6CtAUgC4tr1V3X67i3BHel36r0y0cwXoJTS
         YIOCKeMFSVqoDKt8UdIg5cpxftYFlhvcLzJNdNYoV5+JkQ0pHJNi8V0b1dNRN60mR6fc
         ZgSygWBfzV6sU/6WVrB4SUY7yjPCJzTCGdRi5NLJ/ZCFNa0yC/+A5rogL1dqIVJa37+8
         GgSzfYNngRiezy4yJZnvxXZ8rXsckO9NMzxuaOgmahhFxcV85XSEMUO282MtFFpcotvt
         OEfA==
X-Forwarded-Encrypted: i=1; AL+hErHvM/bc7OIRE4F4HeEqIlx1/d2y9tHUvLiKr01vOrAa43To+FFUxpJR/ZZgXkwdDjGl1gXLF6kSXAlm@vger.kernel.org
X-Gm-Message-State: AB4q+uGhPU45ujkmdzqraL7WtkdGV0PHC1JPkj7HPL8ASX4bCLxcSxr8
	hDYshGmqivObwjSjut+kZzhJgi0O0yPSVraKOM7/pOhu089Dqqr70l8i
X-Gm-Gg: AZFdTZfiyr9IAasZtmTEX6Drwd6B9qG31sama3FG70NfpzyVHSXCYKajA7XKiPmk5z9
	kaCKo0lnk8BoGejpt53WpStIVqoqKOyB8n5tfujoTbXV9/S6a4KQxgU8RassloBStu2mzAMAFmZ
	kZ3p2Y2Cg2Aazsfrstu7gjeM3uPXtrkIORn6tllsYnEJvWUmLiIqGlsKVgrZzo6IETASezSCSy+
	iSWA+/nxK3N19C1oOhh3fgFpLQTlEjFYCnhn6wn/ipabA0kmGSfRdMLsfpfAQvds5OXTzsM7Ur6
	n0z2b5ugPnbcyWQXsNBaCYvBqIJUeh1d6vBiBZnjC4MwO+VTDn3ldfdG5eaqGRr2ZMuelEfBx1a
	6AdTzhb17fxutrF/SDlYcw0bAzucCYKY38tiTlso7Xc+BcVV0tILHIK8XcexrvRXMvNmoM48TPb
	az3AFhTe6hDfDWWHSjeFwbjlndp5AwKgA/IzMQ6yhCmDlZasUY04XPiAoLZT/RRinAKdfUenqQF
	VHRAN/HN6kEdI9JhhWqJ0UPYlvabqBUhe5YWx5e2HMddv4c56vAeb2j5FC2WHhUv6Hbbz2Ys13f
	9NdH5ADarKWpNr7N/RmPY/L9Ea09VVna6ag4hBiHbPcupBBQsRBMUUI=
X-Received: by 2002:a05:6512:b14:b0:5c1:b12e:9767 with SMTP id 2adb3069b0e04-5c3861c9e10mr3137938e87.51.1796690576172;
        Mon, 07 Dec 2026 16:42:56 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a96ebd8asm198109e87.42.2026.12.07.16.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:42:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179668337328.43109.6911296838204536087.b4-review@b4>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Tue, 08 Dec 2026 03:42:37 +0300
Message-ID:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

The ARM platform series adds ARCH_CORTINA_ACCESS for this SoC. I will
use ARCH_CORTINA_ACCESS || COMPILE_TEST and default the early clock
provider to built-in on Cortina. That also avoids a recursive dependency
when the platform would otherwise select the clock driver.

The global syscon platform device already has a reset driver. I will
put the clock platform probe on a clock-controller child of that syscon
and keep the APB clock needed by the Cortex-A9 timer available early.
The PCIe gates can then use enable/disable operations on the MMIO
regmap. I have sorted the entries and fixed the register name and
local declaration order in the draft.

The vendor U-Boot and Linux code both use the same seven strap-selected
CPU, APB and AXI rates. Those tables do not identify their physical
parents or the input to each PCIe gate. I am checking that topology
before replacing the table with clock relationships.

Thanks,
Fil
