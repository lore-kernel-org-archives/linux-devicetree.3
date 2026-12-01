Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124388;
	b=rKUoYpJgajie62Nlll0jR90meEU95ivY2dK5sE6sC4zGVH2KArMCn2KW0azvtWTWbcwd
	 CtK79nEUlhrUe47ojwBUzPw9bhuzbObs8UMEUsp3uHdDZHxqAX/ltdIHndCmgO+4i2N3J
	 xoR1LvZjvdNibEpuYA0zAozAP7FkCWuVe6iE2gwiSHhpcXtQDDcfqKDxCgWmdha2MUau3
	 US6i1BuXkDlyr5MQCI6URG+wONJMh6AnrHaWm+pAIeZyXVEwvJEgO1TiT1V30hFczZjQf
	 /s0Jpd45eRCzfK1V0ie8NJ/akVoYMP4RCw+qf5GKQE2z4jl5poXQf/RbOVssBbsFXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
	b=JIRE1SS3nMQAQmzp9sDzvPv7tdo4u7KLESoIm+ns8/r/HwwqlfRkvzjKlNvib18SbHRZ
	 OaXZrWIE/3uPZBqGJAzqDg+cX4o8q9zg/G/f8pslU6Au8P8AY2QwG0eaEaPSwySx983cR
	 kRHjZNpizxieou7RP8FAQ/bYP8qOJcuKM7YAkBaE0IfyfbZMKR05ggSrd+s2o3Nq6lz3F
	 KqhD1Hh3LJB0IO1No4o9S7MOmbpBsIUqY/8Rt57owlVQY0jBJm0I85QJ28P/NQEj6UGpy
	 CJmMmh/jHukB1j3uiq2qq9WwohYHRiqbzTfCgtlFc6vzgNBsVLxLVNdsq/meSzD+WnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEWMP7nx;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91329606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91329606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEWMP7nx
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b573ae2265so855139c88.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=lEWMP7nxfqMqdfRUPTNquDs8qk8Ah8M53p4opL1jqjykQb20zwtKDrnsQcmbcvoiyx
         Ka9w64OKv4uYrEsiZb4RChuIUWXchDHP45uN1xsErvO06SR2iS1zG7AMTKcsxaWUw4ZQ
         VkAcWy0ifH6xnucCj7ibiaBoZpJpkewcFyK7sTw7P6luKuyqDaxE994sI7aFEMQP9Q0x
         6fSzX+v2scxrYdimJrDbetKTFG2ldRvQI9FRFQgscT/3vvx5a8xuwoZ7/PCLCjrnsbG8
         5bQnRQgS/IQv3/EiCauQD6kWAXxNsOawsb4IWqP9BQHeXxXU0l6hLgOryQvcjpRaglH/
         KlVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124388; x=1796729188;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=FNFk3xShJjsVbAF8ptoC9zgACsDSp+yNX9H2Z30MNohH4zvP2IQZ3fd6FCFPObVdPu
         +q4nBA26edAkQuyfSjxONJ9Gt52HHkF8T8ec9ZQVMCKfaSY7OQRdwu/wGtj6kx8MEPW9
         eKCPE2MUHGo0CqKGUkrthqIfAllPCnAceytszvlPuytCHJ1tMX9qVxmFYIQHbXut56C/
         M7l51Xm3oGd0tKmOEOX5GG8QtsF+48L6/bR8N/wexymGm3b8IVelmlMBBU+uqioAr3nK
         tkkbi9gF3ikvSSxL0q3ybPnu1TWWjTPUjgiiHeW2ngFuK3kY/lzP6jKaMaiPCoqCTXda
         dR8A==
X-Forwarded-Encrypted: i=1; AL+hErFR+vqXpfLdQYDjFng1FzHwIlCX2aCPTn6Gdv7rfQEp0W/AhI1uGgaVcwup+ZJYmUoMLg7iLoleq63O@vger.kernel.org
X-Gm-Message-State: APuU4Z/Crg+oatGSOyoVlHjjBU4hJuUF9fIgKSWCIwuC2qVIrM3mVbWG
	2lE7Z9TF8jNT0vHh9qu8Rmwh2x5TYyax93WeGq7oOT2Kd/YZThNWLwPc
X-Gm-Gg: AZFdTZdv7IGQVaP2bmQkSYvUeEfHA4G+1narDH9o/htTRbp3ocNgFQgE3vRU/uHID+O
	ywfQXKzAJj7MD/75kykClJtkzxEBcSWbxDm2t4fSCRgWcZTeHipKJOmbe69esCvCzRLmkh7vuM3
	DPKMhlXpO/mdXBv141ZTpO9FvUixGV+VAet5mKy18Cvz7J/RF5r+5hVn+JVcZa0Sz7nipWSU7cQ
	Vb7/uU69fcSetHtcSCqHXvW1+dWIIZ/6dbJPh9DCCfwquYS5xi8nCxwMSyHhkzu2VQtfVJGSdQV
	LSdMfrAMV+r37mrA2ESFp2qed2LiqfeFMdP407V94j3hoZNVw1UJnsbl49tQSjmBfI2U02xBXzq
	z/DCMCSFbftc43cBTaSoMsSU1ckeoj5OvdQmY506bvCQHLAPLOYnhNdx5CjZnw6XHoEUsjHEDin
	M4A2V84Z9DJpBXxtydikyAQtLk0ClIczCBHX0LU2fmEoEHqIlyDd3cEXbBWu0AyvvnizvUfyJA1
	//RQY5cKql13i+OlxGo44SaDFh2Jr+BX/HHnGi00ayGPDPzh2h1iKi4eW8Gf+gnMAYiWN0Kbemo
	Pgv3RMd8a2F3vqqcFfpW3mHscm9pi3o4POMHiuGg
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462;
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody
